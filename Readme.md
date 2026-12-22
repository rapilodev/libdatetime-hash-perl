# Datetime::Hash

A Perl XS extension that uses **ICU** to turn an epoch or a date string into a
hash of date parts and localized names, without the overhead of `DateTime`
objects. Useful for feeding ICS, RSS (RFC 822) and ISO 8601 output from one call.

## Usage

```perl
use Datetime::Hash qw(format_datetime format_datetime_cached);
binmode STDOUT, ':encoding(UTF-8)';

my $dt = format_datetime("2025-12-17 13:15:00", "Europe/Berlin", "de_DE")
    or die "invalid date";

print "$dt->{weekday_long}, $dt->{date_name} $dt->{time_hm}\n";
```

Input formats, all output keys and the changes since 1.0.0 are described in
[docs/libdatetime-hash-perl.md](docs/libdatetime-hash-perl.md)
(installed as `man 3pm libdatetime-hash-perl`).

## Installation

### Debian / Ubuntu package

```bash
sudo apt install build-essential debhelper libicu-dev
dpkg-buildpackage -us -uc -b
sudo apt install ../libdatetime-hash-perl_1.1.0_*.deb
```

### From source

```bash
perl Makefile.PL && make && make test
sudo make install
```

## Development

`./build-docs.sh` regenerates the man page (needs `pandoc`).

## Author

Milan Chrobok <mc@radiopiloten.de>

## License

GPL-3.0+
