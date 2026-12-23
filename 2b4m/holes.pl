#!/usr/bin/perl
# Classifies every `...Internals` hole under this directory and checks it against the branch-ending standard (WAVES.md).
#   expanded : the proof uses `specialize H step...` (antecedents listed)
#   bare     : the proof uses `by cite H`
# A bare hole is a verified leaf (an entry `file :: H :: leaf...` in LEAVES.md), or carries a `cites "std/..."` or
# `cites "grh-2b4m still needs ..."`. Anything else is a violation, and so is any `still needs` cite: zero violations means the proof graph is logically closed down to std-need holes and leaves. Usage: perl holes.pl [-v]
use strict; use warnings; use File::Find;
my $verbose = grep { $_ eq '-v' } @ARGV;
my (%verdict, %fromb);
if (open my $lv, '<', 'LEAVES.md') {
  while (<$lv>) { if (/^(\S+\.b4m) :: (\S+) :: (.*)$/) { $verdict{"$1 :: $2"} = $3 } }
}
if (open my $bu, "<", "BREAKUP.md") {
  while (<$bu>) { if (m{^\| `([^`]+\.b4m)` \| `(\w+)` \|[^|]*\| (leaf|expanded|frontier)\b}) { my ($p,$h)=($1,$2); $h.="Internals" unless $h =~ /Internals$/; $verdict{"$p :: $h"} //= $3; $fromb{"$p :: $h"}=1 } }
}
my (@files, %holes);
find({ wanted => sub { push @files, $_ if /\.b4m$/ }, no_chdir => 1 }, '.');
my %n; my @viol; my %seen; my %stdcite;
for my $f (sort @files) {
  (my $rel = $f) =~ s{^\./}{};
  open my $fh, '<', $f or next; local $/; my $t = <$fh>; close $fh;
  my %cite;
  while ($t =~ /^hole (\w+)(?: cites "([^"]*)")?\s*:/mg) { $cite{$1} = defined $2 ? $2 : '' ; $seen{"$rel :: $1"} = 1; my ($hn, $ct) = ($1, $2); if (defined $ct) { $stdcite{$ct}++ if $ct =~ m{^std/}; push @viol, "$rel :: $hn (cite has no provisional std path: $ct)" if $ct =~ /not yet named|Mathlib uses not yet cited|uses Mathlib/; push @viol, "$rel :: $hn (open need-hole, closure fails: $ct)" if $ct =~ /still needs|unread/i } }
  for my $h (sort keys %cite) {
    next unless $h =~ /Internals$/;
    my $bare = ($t =~ /by cite\s+\Q$h\E\b/) ? 1 : 0;
    my $spec = ($t =~ /specialize\s+\Q$h\E\b/) ? 1 : 0;
    my $c = $cite{$h};
    my $key = "$rel :: $h";
    my $v = $verdict{$key} // '';
    my $class;
    if ($spec && !$bare) { $class = ($v =~ /\bpartial\b|not stated|request/i) ? 'expanded-partial' : 'expanded' }
    elsif ($c =~ /^grh-2b4m still needs/) { $class = 'grh-need' }
    elsif ($c =~ m{^std/}) { $class = 'std-need' }
    elsif ($v =~ /^leaf/) { $class = 'leaf' }
    else { $class = 'UNMARKED'; push @viol, "$key (bare, no cite, no leaf verdict)" }
    $n{$class}++;
    push @viol, "$key (cites a grh-need but LEAVES.md says leaf)" if $class eq 'grh-need' && $v =~ /^leaf/;
    push @viol, "$key (expanded but verdict is partial: add need-holes)" if $class eq 'expanded-partial';
    print "$class\t$key\n" if $verbose;
  }
}
for my $k (sort keys %verdict) { push @viol, "$k (LEAVES.md names a hole that does not exist)" unless $seen{$k} || $fromb{$k} }
print "$_ $n{$_}\n" for sort keys %n;
my %gaps;
if (open my $gp, '<', 'GAPS.md') { my $g = do { local $/; <$gp> }; $gaps{$_} = 1 for $g =~ m{(std/[\w/\-.]+\.b4m:\w+)}g }
for my $c (sort keys %stdcite) { my ($p) = $c =~ m{^(std/[\w/\-.]+\.b4m:\w+)}; push @viol, "std cite not in the GAPS.md Part 2 table: $c" unless $p && $gaps{$p} }
if (grep { $_ eq '-c' } @ARGV) { printf "%3d  %s\n", $stdcite{$_}, $_ for sort keys %stdcite }
print "violations: ", scalar(@viol), "\n";
print "  $_\n" for @viol;
