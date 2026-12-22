package Datetime::Hash;

use strict;
use warnings;
use feature 'state';
use Exporter 'import';
require XSLoader;

our $VERSION = '1.1.0';

our @EXPORT_OK   = qw(format_datetime format_datetime_cached);
our %EXPORT_TAGS = ( all => \@EXPORT_OK );

XSLoader::load('Datetime::Hash', $VERSION);

use constant CACHE_LIMIT => 10_000;

sub format_datetime_cached {
    my @args = @_[0 .. 3];
    return undef unless defined $args[0];

    state %cache;
    state @queue;

    # length-prefixed, so no argument value can collide with a separator
    my $key = join '', map { defined $_ ? length($_) . ":$_" : '-' } @args;

    unless (exists $cache{$key}) {
        delete $cache{ shift @queue } if @queue >= CACHE_LIMIT;
        $cache{$key} = format_datetime(@args);
        push @queue, $key;
    }

    # a copy, so callers cannot modify the cached entry
    my $hit = $cache{$key};
    return $hit ? {%$hit} : undef;
}

1;
