use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME          => 'Datetime::Hash',
    VERSION_FROM  => 'lib/Datetime/Hash.pm',
    ABSTRACT      => 'Fast ICU based datetime to hash converter',
    AUTHOR        => 'Milan Chrobok <mc@radiopiloten.de>',
    LICENSE       => 'gpl_3',
    TEST_REQUIRES => { 'Test::More' => 0 },
    LIBS          => ['-licui18n -licuuc'],
    INC           => '-I.',
);
