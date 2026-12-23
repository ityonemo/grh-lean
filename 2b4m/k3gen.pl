#!/usr/bin/perl
# k3 generator. Usage: perl gen.pl <spec.pl>   (run from examples/grh-lean/2b4m)
# spec.pl is a perl file calling: need(...), mirror(...), alias(...), expand(...), leaf(...).
use strict; use warnings; use File::Spec; use File::Basename;
my $ROOT = '.';
my $NEEDFILE = 'mathlib-k3.b4m';
my %IMPORT = (); # name => path (root relative)
my @gaps;

sub slurp { my $f = shift; open my $h, '<', $f or die "open $f: $!"; local $/; my $t = <$h>; close $h; $t }
sub spit { my ($f, $t) = @_; open my $h, '>', $f or die "write $f: $!"; print $h $t; close $h }
sub kebab { my $s = shift; $s =~ s/([a-z0-9])([A-Z])/$1-$2/g; $s =~ s/_/-/g; lc $s }

# alias name => root-relative path of a theory file
sub register { my ($name, $path) = @_; $IMPORT{$name} = $path }

sub ensure_import {
  my ($file, $name) = @_;
  my $path = $IMPORT{$name} or die "unknown theory $name";
  my $t = slurp($file);
  return if $t =~ /^theory \Q$name\E <<</m;
  my $rel = File::Spec->abs2rel(File::Spec->rel2abs($path), File::Spec->rel2abs(dirname($file)));
  my $line = "theory $name <<< \"$rel\"\n";
  if ($t =~ m{^((?:.*\n)*?theory [^\n]*\n)(?!theory )}m) { my $p = $-[0]; my $pre = $1; $t = $pre . $line . substr($t, length($pre)); }
  elsif ($t =~ /\A((?:\/\/[^\n]*\n)*)/) { my $h = $1; $t = $h . "\n" . $line . substr($t, length($h)); }
  spit($file, $t);
}

sub ante_parts {
  my $a = shift; # theory:Fact[:Pred]  or  :Fact[:Pred] (same file)
  my ($th, $fact, $pred) = split /:/, $a, 3;
  $pred //= $fact . 'Holds';
  return ($th, $fact, $pred);
}

sub body {
  my ($name, $pred, $antes, $file) = @_;
  my $internals = "${name}Internals";
  my (@lines, @steps, @labels);
  my $hole = "hole $internals:\n";
  if (@$antes) {
    for my $a (@$antes) {
      my ($th, $fact, $p) = ante_parts($a);
      my $q = $th ne '' ? "$th.$p()" : "$p()";
      $hole .= "  $q ->\n";
      my $lab = kebab($fact);
      push @labels, $lab;
      my $cite = $th ne '' ? "[using theory($th) $fact]" : "[by cite $fact]";
      push @steps, "  \@$lab |\n    $q\n    $cite\n";
    }
    $hole .= "  $pred()\n";
    my $conc = "  \@conclusion |\n    $pred()\n    [using specialize $internals " . join(' ', @labels) . "]\n";
    return ($hole, "proof\n" . join('', @steps) . $conc . "qed\n");
  } else {
    $hole .= "  $pred()\n";
    return ($hole, "proof\n  \@conclusion |\n    $pred()\n    [by cite $internals]\nqed\n");
  }
}

# remove a hole block "hole NAME ... \n  stmt\n\n" from text, return (text, conclusion line)
sub cut_hole {
  my ($t, $name) = @_;
  $t =~ s/^hole \Q$name\E\b[^\n]*\n((?:[ ]+[^\n]*\n)*)\n?//m or die "no hole $name";
  return ($t, $1);
}

# need(name, std, quote, opaque, rowNames, usedin): append to mathlib-k3.b4m
sub need {
  my %o = @_;
  my $name = $o{name};
  my $t = -e $NEEDFILE ? slurp($NEEDFILE) : "// examples/grh-lean/2b4m/mathlib-k3.b4m — Mathlib results the closing-wave proofs use, each a nullary predicate quoting the Mathlib statement and a hole citing the std theorem it becomes.\n\n";
  die "dup need $name" if $t =~ /^hole \Q$name\E\b/m;
  $t .= "// $o{quote}\n// opaque: $o{opaque}\n\npred ${name}Holds()\n\nhole $name cites \"$o{std}:$name\":\n  ${name}Holds()\n\n";
  spit($NEEDFILE, $t);
  return if $o{rows} eq 'x';
  my $row = "| $o{rows} | $o{states} | `$o{std}:$name` | no | `$o{used}` |\n";
  push @gaps, $row;
}

# mirror(file, name, quote, opaque, antes): append theorem+Internals pair to file
sub mirror {
  my %o = @_;
  my $file = $o{file}; my $name = $o{name}; my $pred = "${name}Holds";
  my $t = slurp($file);
  die "dup $name in $file" if $t =~ /^theorem \Q$name\E\b/m;
  for my $a (@{$o{antes}||[]}) { my ($th) = ante_parts($a); ensure_import($file, $th) if $th ne ''; }
  $t = slurp($file);
  my ($hole, $proof) = body($name, $pred, $o{antes}||[], $file);
  $t =~ s/\n*\z/\n\n/;
  $t .= "// $o{quote}\n// opaque: $o{opaque}\n\npred $pred()\n\n$hole\nintheory $name\n\ntheorem $name: $pred()\n$proof";
  spit($file, $t);
}

# alias(file, name, th, fact): g7-style bare hole -> pred alias + theorem citing theory(th) fact
sub alias {
  my %o = @_;
  my ($file, $name) = ($o{file}, $o{name});
  ensure_import($file, $o{th});
  my $t = slurp($file);
  ($t) = cut_hole($t, $name);
  my $predfact = $o{pred} // "$o{fact}Holds";
  my $base = $o{base} // $name;
  $t =~ s/^pred \Q${base}Holds\E\(\)\n/pred ${base}Holds = $o{th}.$predfact\n/m or die "no pred ${base}Holds in $file";
  # insert theorem where the hole was: just after the pred line
  my $thm = "\nintheory $name\n\ntheorem $name: ${base}Holds()\nproof\n  \@conclusion |\n    ${base}Holds()\n    [using theory($o{th}) $o{fact}]\nqed\n";
  $t =~ s/^(pred \Q${base}Holds\E = [^\n]*\n)/$1$thm/m;
  spit($file, $t);
}

# expand(file, name, antes): rewrite bare hole into Internals hole + theorem
sub expand {
  my %o = @_;
  my ($file, $name) = ($o{file}, $o{name});
  for my $a (@{$o{antes}||[]}) { my ($th) = ante_parts($a); ensure_import($file, $th) if $th ne ''; }
  my $t = slurp($file);
  ($t) = cut_hole($t, $name);
  my $pred = "${name}Holds";
  my ($hole, $proof) = body($name, $pred, $o{antes}||[], $file);
  my $thm = "$hole\nintheory $name\n\ntheorem $name: $pred()\n$proof";
  $t =~ s/^(pred \Q$pred\E\(\)\n)/$1\n$thm/m or die "no pred $pred in $file";
  spit($file, $t);
}

sub leaf {
  my %o = @_;
  my ($file, $name) = ($o{file}, $o{name});
  my $t = slurp($file);
  $t =~ s/^(hole \Q$name\E) cites "[^"]*":/$1:/m or die "no cited hole $name";
  spit($file, $t);
}

sub quote_of {
  my ($file, $name) = @_;
  my $t = slurp($file);
  $t =~ m{^// ([^\n]*)\n// opaque: ([^\n]*)\n\npred \Q$name\E(?:Holds|Statement)?\(\)}m or die "no quote for $name in $file";
  return ($1, $2);
}

# reexpand(file, name, pred, antes): the hole NAMEInternals (cited) gets antecedents and the theorem NAME specializes it
sub reexpand {
  my %o = @_;
  my ($file, $name, $pred) = ($o{file}, $o{name}, $o{pred});
  for my $a (@{$o{antes}}) { my ($th) = ante_parts($a); ensure_import($file, $th) if $th ne ''; }
  my $t = slurp($file);
  my $int = "${name}Internals";
  $t =~ s{^hole \Q$int\E\b[^\n]*\n((?:[ ]+[^\n]*\n)*)}{__HOLE__\n}m or die "no hole $int";
  my ($hole, $proof) = body($name, $pred, $o{antes}, $file);
  $t =~ s{__HOLE__\n}{$hole}m;
  $proof =~ s{^proof\n}{};
  $t =~ s{(theorem \Q$name\E:[^\n]*\n(?:[ ]+[^\n]*\n)*?proof\n)(?:  [^\n]*\n|    [^\n]*\n)*?qed\n}{$1$proof}m or die "no thm $name";
  spit($file, $t);
}

sub finish { open my $g, '>>', $ENV{K3GAPS} or die; print $g @gaps; close $g }

my $spec = shift or die "spec";
do "./$spec" or do { die "spec error: $@ $!" };
finish();
