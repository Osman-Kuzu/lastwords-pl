use strict;
use warnings;
use File::Temp qw(tempfile);
use Test::More;

require './lastwords-pl.pl';

is(last_words('one two three four five'), 'three four five', 'takes the last three words');
is(last_words('one two three'), 'one two three', 'keeps exactly three words');
is(last_words('one two'), 'one two', 'keeps fewer than three words');
is(last_words('single'), 'single', 'keeps a single word');
is(last_words(" \t \r"), '', 'blank and whitespace-only lines become empty');
is(last_words("  one   two  "), 'one two', 'ignores leading and trailing whitespace');

my ($empty_fh, $empty_path) = tempfile();
close $empty_fh or die "Could not close empty fixture: $!";
my $empty_output = qx{perl lastwords-pl.pl "$empty_path" 2>&1};
is($? >> 8, 0, 'empty input succeeds');
is($empty_output, '', 'empty input produces no output');
unlink $empty_path or die "Could not remove empty fixture: $!";

my ($final_fh, $final_path) = tempfile();
binmode $final_fh, ':raw';
print {$final_fh} "first second third fourth";
close $final_fh or die "Could not close final-line fixture: $!";
my $final_output = qx{perl lastwords-pl.pl "$final_path" 2>&1};
is($? >> 8, 0, 'final line without newline succeeds');
is($final_output, "second third fourth\n", 'final line without newline is processed');
unlink $final_path or die "Could not remove final-line fixture: $!";

my ($invalid_fh, $invalid_path) = tempfile();
binmode $invalid_fh, ':raw';
print {$invalid_fh} "valid\xC3\x28";
close $invalid_fh or die "Could not close invalid-UTF-8 fixture: $!";
my $invalid_output = qx{perl lastwords-pl.pl "$invalid_path" 2>&1};
is($? >> 8, 1, 'invalid UTF-8 fails');
like($invalid_output, qr/Error:/, 'invalid UTF-8 reports an error');
unlink $invalid_path or die "Could not remove invalid-UTF-8 fixture: $!";

done_testing();
