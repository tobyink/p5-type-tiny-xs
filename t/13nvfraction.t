=pod

=encoding utf-8

=head1 PURPOSE

Numbers with a fractional part are not integers, whatever type perl
uses for its NVs. On perls built with C<-Dusequadmath> the NV is a
C<__float128>, and checking its string form through C<Gconvert> (which
takes a C<double>) let values such as 1.5 pass C<Int>.

=head1 COPYRIGHT AND LICENCE

This is free software; you can redistribute it and/or modify it under
the same terms as the Perl 5 programming language system itself.

=cut

use strict;
use warnings;
use Test::More;

use Type::Tiny::XS;

for my $nv ( 1.5, 2.25, 0.1, 1234.5678 ) {
	ok !Type::Tiny::XS::Int($nv)               => "Int: no $nv";
	ok !Type::Tiny::XS::PositiveInt($nv)       => "PositiveInt: no $nv";
	ok !Type::Tiny::XS::PositiveOrZeroInt($nv) => "PositiveOrZeroInt: no $nv";
	ok !Type::Tiny::XS::Int(-$nv)              => "Int: no -$nv";
}

my $three = 1.5 * 2;
ok Type::Tiny::XS::Int($three)               => 'Int: yes 1.5 * 2';
ok Type::Tiny::XS::PositiveInt($three)       => 'PositiveInt: yes 1.5 * 2';
ok Type::Tiny::XS::PositiveOrZeroInt($three) => 'PositiveOrZeroInt: yes 1.5 * 2';

done_testing;
