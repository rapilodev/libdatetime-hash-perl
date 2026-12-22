package Datetime::Hash;

use strict;
use warnings;
require Exporter;
require XSLoader;
use feature 'state';

our @ISA = qw(Exporter);
our $VERSION = '1.0.0';

# Functions available for export
our @EXPORT_OK = qw(format_datetime format_legacy);
our %EXPORT_TAGS = ( all => \@EXPORT_OK );

XSLoader::load('Datetime::Hash', $VERSION);

sub format_datetime_cached {
    my ($dt, $tz, $locale) = @_;
    state $cache = {};
    state $queue = [];
    my $key = join "\0", map { $_ // '' } ($dt, $tz, $locale);
    return $cache->{$key} if exists $cache->{$key};
    $cache->{$key} = format_datetime($dt, $tz, $locale);
    delete $cache->{shift @$queue} if @$queue >= 10000;
    push @$queue, $key;
    return $cache->{$key};
}
1;