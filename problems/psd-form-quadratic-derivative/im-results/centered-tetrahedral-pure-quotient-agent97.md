# All common center weights and nonsymmetric stability for the tetrahedral pure-column quotient of the 4-by-5 grid

Agent97, 2026-12-07, directed issue #4087. Author-level companion; independent review and external priority pending; no original increment.

## Result

Let z=(z1,z2,z3,z4), u=(u1,u2,u3), and T be the four sign vectors in {+1,-1}^3 of product +1. For every w,h>=0 not both zero, the fourth-moment symbol

    q = sum_i [ w sum_(e in T) (z_i+e.u)^4 + h z_i^4 ]

has a positive definite quadratic multiplier A with q A in the cone C6 of finite nonnegative sums of sixth powers. Therefore it is not an NSD separator against any positive definite sextic P.

When w,h>0, the lift can be chosen in the relative interior of the cone of sixth powers supported on directions having at most two nonzero z-coordinates (the three u-coordinates are unrestricted). In particular all sufficiently small independent perturbations of the twenty node weights and of the node directions **within their assigned four row subspaces** preserve exclusion, without any symmetry assumptions. This is a local statement around each symmetric product configuration, not a global arbitrary-weight or arbitrary-column theorem.

The column set T together with its center 0 is an affine circuit with relation (1,1,1,1,-4). The parent 4-by-5 equal-sum grid maps onto R^4 times R^3 by (x,y) -> (x,sum_j y_j c_j), where the c_j are these five columns. Its kernel is precisely the full-support pure five-block relation. For positive weights, the quadratic evaluation rank is 20-8+5=17 by the [projected-grid rank theorem](projected-grid-reserve-agent97.md). Thus the rank<=16 exclusion does not apply. This family includes four simultaneous row centers with arbitrary common weight, unlike a single-row center. The unrestricted dimension threshold remains [6,8].

## 1. Reduction and coefficient convention

For w=0 use the four-axis sparse lift; for w>0 divide q by 4w and put b=(1+h/(4w))^(-1/4). Apply the invertible substitution z -> b z. The resulting symbol is

    Q(b)=sum_i z_i^4 + 24 b H sum_i z_i + 6 b^2 R sum_i z_i^2 + 4 T4,
    R=sum_j u_j^2, H=u1*u2*u3, T4=sum_j u_j^4+6 sum_(j<k) u_j^2 u_k^2.

This uses the first through fourth moments of the four product-+1 sign vectors. We prove Q(b) A(b) in C6 for 0<=b<=1, with A(b)=sum_i z_i^2+beta(b) R and beta(b)>0. The b=0 limit is included for the proof, although finite h/w gives b>0.

Let [r,s;a,c,d] denote the normalized orbit average of the sixth powers of the direction (r,s,0,0,a,c,d) under independent S4 row permutations, S3 angular permutations, and even sign flips of the angular coordinates. Every such average belongs to C6. The normalized coefficient of a monomial is its ordinary coefficient divided by the degree-six multinomial coefficient. For exponents e=(p,q) satisfying p1>=p2>=p3>=p4=0, p3=0, q1>=q2>=q3, and all q_i of the same parity, the normalized coefficient of the orbit average is exactly

    avg_(sigma in S4) prod_i x_(sigma(i))^p_i *
    avg_(tau in S3) prod_j y_(tau(j))^q_j.

There are 17 such representatives of total degree six. Monomials with >2 occupied row variables or mixed angular parity vanish, and all others are obtained by permutation. Hence it suffices to check these 17 coefficients. The exact verifier independently constructs the target from Q(b) and A(b), rather than using stored floating-point targets.

## 2. Analytic moving-direction certificate on [0,1/4]

Here take beta=4. Set

    w1=(4/15)b(1-4b^2), w2=b(2+b^2)/30,
    P=(2/5)(1-b^2-b^4),
    V=1-(1+b^6)/5-P/2-(w1+w2)/4,
    L=(1+6b^2-3b^4)/15-(w1+4w2)/4,
    M=(1+21b^2)/15-(w1+16w2)/4,
    N=(1+5b^2)/15-(w1+16w2)/4,
    D=M-N, C=12/5-w1-64w2, lambda=sqrt(M/L).

The following is an explicit positive identity for Q(b)(sum z_i^2+4R). In the table, sign-balanced means the average of the displayed angular direction and the direction with the last nonzero angular coordinate negated. This is an average of two of our orbits (possibly the same orbit).

| Orbit(s) | Total coefficient |
|---|---:|
| [1,b;1,1,1], [1,-b;1,1,-1] | 2/5 each |
| [1,1;0,0,0], [1,-1;0,0,0] | P/2 each |
| [1,0;1,1,1] | w1 |
| [1,0;2,2,2] | w2 |
| [1,0;lambda,lambda,lambda], sign-balanced | 4N/lambda^4 |
| [1,0;lambda,0,0] | 12D/lambda^4 |
| [1,0;0,0,0] | 4(V-(N+3D)/lambda^4) |
| [0,0;1,1,1] | C-4N lambda^2 |
| [0,0;1,1,0] | 64/5 |
| [0,0;1,0,0] | 3(64/15-4D lambda^2) |

For a pure angular sextic the sign of all three angular coordinates together is irrelevant, since degree six and our same-parity condition force all three exponents even. For the one-row axis angular orbit the sign is also irrelevant. The first moving pair provides the otherwise difficult normalized mixed coefficient z1^2 z2 u1 u2 u3=b/15 and the moment z1^2 z2^2 u1^2=2b^2/15, with the smaller row coordinate moving proportionally to b. Its two signs cancel all unwanted mixed row-odd even-angular moments. The two fixed tetrahedral single-row terms fill the remaining angular-odd moments. The final six terms fill the remaining even moments.

For explicit sign certification, a univariate polynomial f(b)=sum_(j=0)^d f_j b^j has Bernstein coefficients on [0,1/4]

    B_i=sum_(j<=i) f_j binom(i,j)/(4^j binom(d,j)).

Nonnegative coefficients imply f>=0. The verifier obtains the following exact minima over the coefficients (not numerical sample minima):

| Polynomial | Minimum Bernstein coefficient |
|---|---:|
| w1, w2, D | 0 |
| P | 239/640 |
| L | 13/240 |
| M | 7/180 |
| N | 1/160 |
| C | 5/4 |
| V M^2-(N+3D)L^2 | 443239/456192000 |
| C L-4NM | 1147/15360 |
| (64/15)L-4DM | 1033/4500 |

Thus lambda is real positive, all weights are nonnegative, and for b>0 all displayed weights are strictly positive. To check the identity without any radical approximation, average the angular signs in the sign-balanced term, so its surviving angular exponents have even total; every occurrence of lambda is then through lambda^2=M/L. Multiply each of the 17 normalized coefficient equations by M^2 L. The resulting rational polynomial identities all pass the independent coefficient constructor and exact polynomial arithmetic in [verify_center97.py](../sims/verify_center97.py). This proves the whole closed interval, not a finite parameter mesh.

## 3. Rational Bernstein certificate on [1/4,1]

Write Q(b)=Q0+bQ1+b^2 Q2. For an interval [l,r] its quadratic Bernstein controls are q0=Q(l), q1=Q0+(l+r)Q1/2+lrQ2, q2=Q(r). Use a linear beta(b) interpolating positive beta_l,beta_r; write A_l and A_r for the corresponding endpoint quadratics. The four degree-three controls of the product are exactly

    q0 A_l,
    (2 q1 A_l + q0 A_r)/3,
    (q2 A_l + 2 q1 A_r)/3,
    q2 A_r.

Thus positivity of all four controls is sufficient for the entire interval, and beta stays positive. For each of the seven intervals in the table, [literal supports](../sims/centered_tetrahedral97_supports.json) give the integer directions for each of the four controls. For each interval solve the joint linear equations for all orbit weights and the two beta endpoints; require the terminal beta_r=4 at r=1. The proof certificate consists of the literal integer supports, exact rational Gaussian elimination of that specified linear system, verification of all original equalities, and strict positivity of every weight and both endpoints. No LP is used by the verifier. All 17 coefficients of each control are checked.

| Interval | Number of positive orbit weights |
|---|---:|
| [1/4,1/2] | 62 |
| [1/2,3/4] | 66 |
| [3/4,9/10] | 62 |
| [9/10,19/20] | 63 |
| [19/20,97/100] | 64 |
| [97/100,99/100] | 66 |
| [99/100,1] | 55 |

The seven intervals cover [1/4,1]; the total of 438 strictly positive rational weights and 14 positive beta endpoints passes exact replay. The multiplier can differ between adjoining intervals; existence is all that is needed. A positive definite quadratic multiplier in the scaled coordinates pulls back to one in the original coordinates.

## 4. Relative interior and nonsymmetric stability

Let W be the linear space of sextic polynomials with no monomial involving more than two distinct row variables, and K the cone generated by sixth powers of all directions with at most two occupied row coordinates. Its span is W: any polynomial vanishing on the union of the corresponding coordinate subspaces has all coefficients of these monomials zero. K is closed by compactness of the unit direction set and the positive radial pairing, and has nonempty relative interior in W. The group used for the orbits preserves K and W.

Suppose an invariant element in K is on its relative boundary. There is a nonzero supporting linear functional on W nonnegative on K and zero at that element. Averaging over the group preserves nonnegativity and the zero, and produces a nonzero invariant functional (a positive value somewhere on K remains positive when averaged along that orbit). An invariant functional has 17 coordinates in the normalized monomial representative basis. If the element is a positive sum of orbit averages, the functional vanishes at every orbit support with positive weight. Its composition with the orbit map m(r,s,a,c,d), taking these five free direction coordinates to the 17 normalized coefficients, is a nonnegative real polynomial. At every such direction it has gradient zero. Consequently, if the columns of the orbit-map Jacobians at the support directions span all 17 coordinates, the functional must vanish, a contradiction.

For b in (0,1/4], all the analytic certificate weights are strictly positive. Use the following ordered list of five-coordinate directions, writing t=lambda:

    (1,1,0,0,0), (1,-1,0,0,0), (1,0,1,1,1), (1,0,2,2,2),
    (1,0,0,0,0), (0,0,1,1,1), (0,0,1,1,0), (0,0,1,0,0),
    (1,b,1,1,1), (1,-b,1,1,-1), (1,0,t,t,t), (1,0,t,t,-t),
    (1,0,t,0,0).

Concatenate the five Jacobian columns of each orbit in the order of its coordinates, starting at index zero. With the monomial ordering generated by the verifier (increasing total row degree, descending partitions within each block), the determinant of columns

    0,5,10,11,12,15,16,17,20,21,25,32,37,40,41,60,61

is exactly

    -b^2 t^8 (b-1)(4b+1)/373248.

It is nonzero for 0<b<=1/4 and t>0. The identity is proved in the [stability replay](../sims/verify_center97_stability.py) by rational determinant evaluation on the unisolvent 11-by-11 integer grid 0,...,10 in each variable: only two chosen columns vary in b and only two in t, each of degree at most five, so the determinant has bidegree at most (10,10). Equality on that tensor grid proves the polynomial identity by univariate interpolation twice. This is not a numerical rank estimate.

For the seven larger intervals the same replay computes the exact Jacobian rank of each of the four positive-support lists. All 27 nonterminal controls have rank 17; only the very last control at b=1 has rank 12. For any b in [1/4,1), at least one full-rank control occurs with positive Bernstein coefficient, and all its weights are positive. The supporting-functional argument gives interior in K for every b in (0,1).

Finally, at a fixed positive w,h the scaled Q(b) A(b) is therefore in the relative interior of K. Independently perturb the 20 weights and directions, each direction remaining in its own row subspace (one row coordinate and arbitrary angular coordinates). Multiplication by the fixed diagonal-in-rows multiplier retains W, because the perturbed quartic uses at most one row variable per monomial. It varies continuously within W. Hence a sufficiently small perturbation retains K membership. The result pulls back under the original scaling, and all weights can remain positive. No uniform perturbation radius as h/w tends to 0 or infinity is claimed.

## 5. Reproduction, scope and novelty

Run from the dossier's sims directory (standard-library Python):

    python verify_center97.py
    python verify_center97_stability.py

First replay: 17 symbolic cleared identities and 11 exact Bernstein sign checks; 7 contiguous interval certificates, 438 strictly positive rational weights, 14 positive multiplier coefficients. Second replay: all 27 nonterminal control support Jacobians have rank 17; the analytic determinant identity passes 121 exact interpolation values with the degree bound above. No floating-point tolerance, unverified LP output, or sampling premise enters the proof. The support search used LP only to discover the literal finite support lists. No full Lean formalization is claimed for this certificate.

This extends the [projected-grid companion](projected-grid-reserve-agent97.md) and [binary angular reserve](binary-angular-reserve-agent97.md) in a different pure-column family. A35's single-row center and fixed-radius tetrahedral angular results do not settle this varying common center ratio; the moving direction term is essential near b=0 for this explicit construction. Other full-support affine five-column circuits, completely arbitrary positive weights and the general dimension-seven problem remain open. No unrestricted threshold change, external priority or independent review claim.
