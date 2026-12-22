---
title: LIBDATETIME-HASH-PERL
section: 3pm
header: Datetime::Hash
footer: Datetime::Hash 1.1.0
date: 2026-12-22
---

# NAME

Datetime::Hash - fast, thread-safe ICU based datetime to hash converter

# SYNOPSIS

    use Datetime::Hash qw(format_datetime format_datetime_cached);

    my $dt = format_datetime("2025-06-16T12:00:00", "Europe/Berlin", "de_DE");

    print $dt->{weekday_long};    # Montag
    print $dt->{date_name};       # 16.06.2025

    my $ev = format_datetime_cached(1735210800, "UTC", "en_US", "start_");
    print $ev->{start_month_long};    # December

# DESCRIPTION

A Perl XS extension that uses ICU to parse a date and return its parts in one
hash. ICU handles are kept per interpreter (MY_CXT) and reused while the time
zone and locale stay the same. Changing either one rebuilds them, so sorting
large batches by zone and locale is faster than alternating between them.

# FUNCTIONS

Nothing is exported by default.

## format_datetime($input, $tz, $locale, $prefix)

All arguments but the first are optional. **undef** or an empty string selects
the default.

- **$input**: epoch seconds or a date string, see INPUT FORMATS.
- **$tz**: ICU time zone ID such as "Europe/Berlin" or "GMT+02:00". Default "UTC".
- **$locale**: ICU locale ID such as "de_DE". Default "de_DE".
- **$prefix**: string put in front of every key.

Returns a hash reference, or **undef** if the input is not valid, the time zone
is unknown, an argument is too long (zone: 127 bytes, locale: 156 bytes), or the
result lies outside the years 1 to 9999. It does not die on bad data.

## format_datetime_cached($input, $tz, $locale, $prefix)

Same result, memoized (up to 10,000 entries per thread, oldest removed first).
Every call returns its own copy of the hash. Failures are cached too.

# INPUT FORMATS

**Numbers**, or strings that look like one, are epoch seconds. Decimals are
allowed. Note that "20251226" is therefore an epoch, not a date.

**Date strings** must match this form completely:

    YYYY-MM-DD[(T| )HH:MM[:SS[.fff]][Z|(+|-)HH[[:]MM]]]

All fields have a fixed width and are range checked. A date without a time means
00:00:00. With Z or an offset the string names an exact instant, which is then
converted to $tz. Without one it is local time in $tz.

Daylight saving: a local time that is skipped moves forward by the gap
(02:30 becomes 03:30 in Europe/Berlin). A local time that occurs twice resolves
to the second occurrence.

# OUTPUT KEYS

| Key | Example | Description |
|:----|:--------|:------------|
| year, month, day | 2025, 12, 26 | calendar date as numbers |
| hour, minute, second | 23, 45, 0 | time as numbers |
| epoch | 1766789100 | Unix time, whole seconds |
| dow_iso | 5 | day of week, Monday = 1 |
| doy | 360 | day of year |
| date | 2025-12-26 | |
| time | 23:45:00 | |
| time_hm | 23:45 | |
| datetime | 2025-12-26 23:45:00 | |
| iso8601_basic | 20251226T234500 | |
| rfc5545 | 20251226T234500 | same value, local time for ICS |
| date_name | 26.12.2025 | medium date of the locale |
| weekday_long, weekday_short | Freitag, Fr. | localized |
| month_long, month_short | Dezember, Dez. | localized |
| rfc822 | Fri, 26 Dec 2025 23:45:00 +0100 | always English |
| rfc3339 | 2025-12-26T22:45:00Z | always UTC |

All values are in $tz except rfc3339. Localized values are Perl character
strings: encode them on output, for example with
`binmode STDOUT, ':encoding(UTF-8)'`. Their exact spelling depends on the
installed ICU version. Numeric fields use the proleptic Gregorian calendar;
locales with another default calendar (such as th_TH) use it for localized
values.

# CHANGES IN 1.1.0

Callers of 1.0.0 should check the following.

- format_legacy was removed.
- Invalid dates, trailing text and unknown time zones now return undef.
- Localized values are character strings instead of UTF-8 bytes. Remove any
  extra decoding of these values.
- Numeric strings and fractional epochs are accepted.
- Date-only input and dates up to 1970 are accepted.
- Offsets are honoured for the space separated form as well.
- Single digit fields such as "2025-1-5" are not accepted.

# THREAD SAFETY

Safe with Perl ithreads. Each thread creates its own ICU handles.

# DEPENDENCIES

ICU (libicui18n, libicuuc); libicu-dev to build.

# AUTHOR

Milan Chrobok <mc@radiopiloten.de>. License: GPL-3.0+.
