use strict;
use warnings;

sub last_words {
    my ($line) = @_;
    my @words = grep { length } split /\s+/, $line;

    return join ' ', @words > 3 ? @words[-3 .. -1] : @words;
}

sub main {
    if (@_ != 1) {
        print STDERR "Usage: perl lastwords-pl.pl <file>\n";
        return 2;
    }

    my ($path) = @_;
    open my $fh, '<', $path
        or do {
            print STDERR "Error: cannot read '$path': $!\n";
            return 1;
        };
    binmode $fh, ':encoding(UTF-8)'
        or do {
            print STDERR "Error: cannot read '$path': $!\n";
            close $fh;
            return 1;
        };

    my $ok = eval {
        local $SIG{__WARN__} = sub { die @_ };
        while (my $line = <$fh>) {
            chomp $line;
            print last_words($line), "\n";
        }
        1;
    };

    if (!$ok) {
        my $error = $@ || 'invalid UTF-8 input';
        chomp $error;
        print STDERR "Error: $error\n";
        close $fh;
        return 1;
    }

    if (!close $fh) {
        print STDERR "Error: cannot read '$path': $!\n";
        return 1;
    }

    return 0;
}

exit main(@ARGV) unless caller;

1;
