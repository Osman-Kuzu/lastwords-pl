# lastwords-pl

lastwords-pl prints the last up-to-three words from every line of one local UTF-8 text file.

## What it does

The program reads one local file line by line, splits each line on runs of whitespace, and prints its last up-to-three words joined by single spaces. Lines with fewer than three words print all their words, blank or whitespace-only lines print an empty line, and a final line without a trailing newline is still processed. An empty file produces no output. It exits 0 on success, 2 with usage text on stderr when the argument count is wrong, and 1 with an error on stderr when the file is missing, unreadable, or contains invalid UTF-8.

## Quick start

```text
perl lastwords-pl.pl sample.txt
```

```text
beta gamma delta

one two
line here now
```

Each output line contains the trailing words from the matching line in the local fixture file.

## Tests

```text
perl test_lastwords.pl
```

Core Perl modules only.

## Roadmap

Further work is tracked in [ROADMAP.md](ROADMAP.md), including broader fixture coverage for Unicode whitespace and mixed line endings.
