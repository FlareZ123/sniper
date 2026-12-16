# Uniform stability on the high-rho path: explicit neighbourhood of 1

**Agent 20, 2026-12-11. Author proof, independent review and external priority pending.**

## Theorem

For the structured matrix of MO 518328 with incidence
`Y=[[1,1,0],[0,1,1]]`, positive weights, and
`16730/16731 <= rho < 1`, D-stability is equivalent to P0 plus a
positive full determinant. In particular every strict P-matrix in this
fixed pattern is D-stable on that interval.

This complements [the strict-instability interval](path-high-rho-agent20.md):
the transition is genuinely bounded away from 1. It is not a classification
of the remaining intermediate rho interval.

## Normalization and feasible domain

Set r=rho, c=1-r, H=1+r. Absorb gamma into the weights, change the signs
on the animal coordinates, and rescale the two blocks by a diagonal
similarity. Reflection of the path permits w=(q,1), 0<q<=1. With the
three animal weights (A,z,t), the matrix is

```
B = [1 r q q 0;
     r 1 0 1 1;
     A 0 1 r r;
     z z r 1 r;
     0 t r r 1].
```

All these similarities commute with arbitrary positive diagonal scalings.
Write A=c^2 a, t=c^2 b, z=c u. The P0 constraints imply
`0<=u<=H<=2` and `q A<=h, t<=h`, where h=1-r^2=cH, from the
appropriate three-minors. The matching four-minor on indices 0,1,2,4 is

```
c^2 [ H^2 - (r^2+q)a - (1+r^2 q)b + c^2 q a b ] >= 0.
```

Because `1+r^2 q-q A>=1-h>0` and `r^2+q-q t>0`, it implies
`a<=H^2/(r^2+q)<5, b<=H^2/(1+r^2 q)<=4` whenever c<=1/100.
The full determinant divided by c^3 is

```
G = H(1+2r) - (2r^2+q-q u)a - (1+2r^2 q-q u)b
    - (1+q)u - (2r-1)c q a b >= 0.
```

Consequently

```
(1+q)(a+b) <= 4+21c,
(2+q-q u)a+(1+2q-q u)b <= 6-(1+q)u+40c.
```

Indeed H^2<=4, 1-r^2<=2c, a+b<=10, c^2 ab<=25c^2<=c/4,
and the last product in G is nonpositive. Define
`a'=a/(1+20c), b'=b/(1+20c)`. Since `6-(1+q)u>=2`, the pair
(a',b') belongs to the limiting polygon

```
a',b'>=0; (1+q)(a'+b')<=4;
(2+q-q u)a'+(1+2q-q u)b'<=6-(1+q)u.
```

Each of |a-a'|, |b-b'| is at most 100c.

## Hurwitz coefficient lemma

For D=diag(d_0,...,d_4)>0, let
`det(s I + D B)=s^5+e_1 s^4+...+e_5`.
Each e_k is the sum of products of k diagonal scales times the
corresponding principal minors. The fourth Hurwitz determinant is

```
H4=e1 e2 e3 e4-e3^2 e4-e1^2 e4^2+2 e1 e4 e5
   -e1 e2^2 e5+e2 e3 e5-e5^2.
```

Expand H4 in the d_i. There are exactly 291 nonzero abstract coefficient
polynomials, treating singleton principal minors as 1. For each
coefficient remove the common product of abstract principal minors
(the intersection, with multiplicity, of its monomial supports). That
factor is nonnegative on P0. Substitute the normalized B above into the
remaining polynomial, and extract its lowest power c^k. The result is
`c^k [p(q,u,a,b)+c R(c,q,u,a,b)]`, where p is affine in a,b.

The accompanying exact checker reconstructs these polynomials from the
matrix and the H4 formula, rather than relying on precomputed
coefficients. It establishes both of the following finite statements:

1. There are 109 distinct limiting polynomials p. Every one satisfies
   p(q,u,a',b')>=1 on the limiting polygon, uniformly on
   q in [0,1], u in [0,2].
2. On c in [0,1/100], q in [0,1], a,b in [0,5], u in [0,2],
   the sum of the absolute remainder bound for |R| and
   100 times the absolute coefficient bound for |partial_a p|+
   |partial_b p| is strictly smaller than 16731 for every coefficient.
   The maximum of these exact rational upper bounds is
   41825370016291/2500000000 = 16730.1480065164.

For (1), partition q into 32 equal intervals, and u into 64 intervals
of width 1/32. In each rectangle, relax the two upper polygon constraints
by taking the smallest nonnegative left coefficients and the largest
right side. This gives a bounded outer polygon in a',b'. For every
p=p0+pa a'+pb b', bound each of its three coefficient polynomials below
by termwise rational interval evaluation on the rectangle. The
resulting affine lower bound is minimized on the outer polygon at
one of its vertices. The checker enumerates all feasible intersections
of the four bounding lines and performs 881701 exact rational vertex
checks; their minimum is 1. For (2), all monomial bounds are exact:
evaluate the absolute coefficient polynomial at
(c,q,a,b,u)=(1/100,1,5,5,2), after removing the leading term and dividing
by c. The derivatives are bounded by absolute coefficients at
(q,u)=(1,2).

Thus, on the true P0 domain,

```
p(q,u,a,b)+cR
 >= p(q,u,a',b') - c*(100*derivative_bound+remainder_bound)
 > 1 - 16731c >= 0
```

when 0<c<=1/16731. Every extracted quotient is strictly positive,
and every original H4 coefficient is nonnegative.

## Strict Hurwitz positivity and equivalence

The four-minor on indices 0,2,3,4 is
`c^2(1+2r-q u-c q a)`, positive since
`u<=1+r, a<=5, r>=16730/16731`. The animal-only triple minor is
`c^2(1+2r)>0` and animal pair minors equal h>0. The coefficient of
`d_i^4 d_j^3 d_k^2 d_l` for distinct indices is the product
`m_ij m_ijk m_ijkl`; choose i,j,k as the three animals and l as plant
0. It is strictly positive. Hence H4>0 for all positive d_i, even if
some principal minors vanish.

All five characteristic coefficients are positive: e1>0, the positive
pair, triple and four-minors just identified ensure e2,e3,e4>0, and
the hypothesis det B>0 gives e5>0. H2=e1 e2-e3 has nonnegative
coefficients: those on d_i^2 d_j are m_ij>=0, while on d_i d_j d_k
they are 2 minus the sum of the two directed triangle products of
entries of the sign-changed B. All entries lie in [0,1] in this
normalization (A,t<=5c^2 and z<=2c), so both products are at most 1.
A positive pair gives H2>0. The Lienard-Chipart criterion (positive
coefficients and positive even-indexed Hurwitz determinants) now gives
positive stability of DB for all D>0.

Conversely, D-stability forces P0 and positive determinant: the
principal restrictions are limits of positive stable scaled matrices,
so their determinants are nonnegative, and the full determinant is
strictly positive. Equivalently one can take scales outside a fixed
principal restriction to zero and use continuity of characteristic
roots. This proves the claimed equivalence.

## Reproduction

Run `python3 sims/path-near-one-agent20.py` from the problem directory
with SymPy installed. The author run passed all 881701 exact integer/
rational checks and the exact remainder bound. No floating-point sign
test is used. This is a finite arithmetic certificate plus the above
analytic reduction, not a fully Lean-formalized proof.

**Superseded bound:** the [sharp classification](path-sharp-agent20.md) proves the same equivalence for all r>=r_*.
