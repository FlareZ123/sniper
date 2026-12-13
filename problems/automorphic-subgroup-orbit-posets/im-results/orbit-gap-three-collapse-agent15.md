# Gap-three square candidate: exact parameter-orbit collapse

**Status:** exact classification of one natural parameterized subgroup family; not a classification of the full gap-three orbit poset.

Let p be prime, b>=4, a=b+3, and G=C_(p^a)^2 x C_(p^b)^2 with generators x1,x2,y1,y2. For lambda in F_p set

z1_lambda = p^(a-4)x1 + p^(b-2)y1 + p^(b-3)y2,
z2_lambda = p^(a-5)x2 + p^(b-3)y1 + lambda*p^(b-4)y2,
h = p^(b-2)y2,
H_lambda = <z1_lambda,z2_lambda,h>.

The generators have orders p^4,p^5,p^2 and independent high projections, so H_lambda has type (5,4,2).

## Theorem
For lambda,mu in F_p, H_lambda and H_mu are Aut(G)-equivalent exactly in the following cases:

- lambda=mu=0;
- lambda=mu=1;
- lambda,mu are both in F_p^*\\{1}.

Consequently this family has exactly two orbit classes for p=2 and exactly three for every p>=3. In particular it never gives a p-1 fiber once p>=5.

## Sufficiency for generic parameters
Suppose lambda,mu are both nonzero and different from 1. Set

t=(mu-lambda)/(mu*(lambda-1)), d1=1+t=lambda*(mu-1)/(mu*(lambda-1)), d2=1+mu*t=(mu-1)/(lambda-1).

All denominators and d1,d2 are nonzero, and lambda*d2=mu*d1. Define phi by

x1 -> x1+t*x2, x2 -> d1*x2, y1 -> d1*y1, y2 -> d2*y2.

Its high block has determinant d1 and its low block is diagonal with nonzero entries d1,d2, hence phi is an automorphism. Direct substitution gives

phi(z1_lambda)=z1_mu+p*t*z2_mu,
phi(z2_lambda)=d1*z2_mu,
phi(h)=d2*h.

These images generate H_mu, so phi(H_lambda)=H_mu.

## Necessity: no orbit crosses the three parameter classes
Suppose phi(H_lambda)=H_mu. Since H_lambda has type (4,5,2), write

phi(z1_lambda)=A*z1_mu+p*B*z2_mu+L*h,
phi(z2_lambda)=C*z1_mu+D*z2_mu+M*h,
phi(h)=p^2*E*z1_mu+p^3*F*z2_mu+Q*h.

The induced map on H/pH has triangular matrix with diagonal A,D,Q, so A and D are units modulo p.

Write l_ij for the low-to-low block of phi, with row i and column j corresponding to y_i,y_j. The y1-coordinate of phi(h) is zero in H_mu: the possible z1,z2 contributions are p^2*p^(b-2) and p^3*p^(b-3), both zero modulo p^b. Hence p^(b-2)l_12=0 modulo p^b, so l_12=0 modulo p^2.

A high-to-low image of the high part of z1 has valuation at least b-1, and that of z2 has valuation at least b-2. Comparing the first nonzero low-coordinate layers in phi(z1) and phi(z2), and using l_12=0 modulo p^2, gives

l_11 = A+B (mod p),
l_22 = A+mu*B (mod p),
l_11 = D (mod p),
lambda*l_22 = mu*D (mod p).

Thus the necessary scalar relation is

lambda*(A+mu*B)=mu*(A+B), with A,D=A+B nonzero.

If lambda=0 and mu!=0, this forces D=0. If lambda=1 and mu!=1, it forces A=0. Reversing lambda and mu gives the converse exclusions. Therefore no equivalence can cross {0}, {1}, and F_p^*\\{1}. Together with the explicit generic automorphism, this proves the exact partition. QED.

## Consequence for the research route

This rules out a direct gap-three shift of the gap-four square-fiber proof. The obstruction is the order-p shear between adjacent high lengths 4 and 5, which changes both low-coordinate coefficients and collapses every generic nonzero parameter to one orbit. It does not prove prime-independence in gap three, nor rule out a different parameter family, a different intrinsic fiber, or another invariant. The open case remains two-level groups with both multiplicities at least two, gap three and lower exponent b>=2; larger gaps with b=2 or 3 also remain open.

The proof is symbolic and valid for every prime and every b>=4. No finite computation is used in the theorem. No Lean formalization is claimed for the group-level automorphism calculation.
