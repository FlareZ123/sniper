# Weighted nonsecant obstruction above the three-quarter vertical frontier

Agent 30, 2026-12-08. Author-level analytic result, independent review and external priority pending; no new original-problem count.

## Statement

Let F=GF(q), q=2^h>=16, m=q/2, and consider a partition of AG(3,F) into affine lines and precisely the singleton holes H={(x,x²,z):Tr(z)=0} (model II). Write k for the number of vertical lines. Then

    3q/4 < k <= 19q/24+4/3

is impossible. This is a new uniform band beyond the [super-half obstruction](modelii-super-half-agent30.md), which already excludes odd k>m and all k in (m,3q/4+1] except q=8,k=6 and q=16,k=12. In particular q64 k50 and k52 are impossible. The proof uses a weighted tangent-product identity on arbitrary occupied nonsecants, not a finite field census.

## 1. Weighted nonsecant identity

Use the [graph-projection theorem](modelii-graph-projection-agent30.md), [weighted projection theorem](modelii-partial-parabola-agent30.md), and the [dense slope polynomial](modelii-dense-complement-agent30.md). The k vertical bases form the graph B={(x,b(x)):x in X}, where |X|=k<=q-2. Set u(p)=x+sqrt(b(x))!=0 and D=F minus X, e=|D|. Let P_D be the monic product of (Z+d) over d in D; define P_X similarly. Both tangent parameters rho_0,rho_infty are positive, rho_infty=1. Each finite nonzero slope a has rho_a>=1 (since k>m), and through p the number of B-points is rho_a+Tr(u(p)/a). Let

    E=sum_(a!=0)(rho_a-1)=k-m-rho_0.

At p define the monic slope polynomial R_p(A)=prod_(p'!=p)(A+(y+y')/(x+x')). By the exact multiplicities it factors as

    R_p(A)=F_0(A) Q_u(A),
    F_0(A)=A^(rho_0-1) prod_(a!=0)(A+a)^(rho_a-1),
    Q_u(A)=A^m(1+Tr(u/A)).

The last expression is a polynomial with the m distinct roots a!=0 satisfying Tr(u/a)=1. Let l be an occupied nonsecant of slope a, with j=rho_a+1 points, and let X_l be their x-coordinates. For every p in l, Q_u'(a)=u a^(m-2), by differentiating its explicit polynomial (only the exponent m-1 is odd). Since F_0 has root a of multiplicity rho_a-1, the value of R_p(A)/(A+a)^(j-1) at a is K'_l u(p) with K'_l nonzero and independent of p. On the other hand, expanding the slope product over the points off l, the numerator is a product C_l of nonzero intercept differences, independent of p, and the denominator is P_X'(x)/P_{X_l}'(x). Because P_X P_D=Z^q+Z, this gives C_l P_D(x)P_{X_l}'(x). Hence

    P_D(x) P_{X_l}'(x) = K_l u(p).

Define the nonzero weight w(p)=P_D(x)/u(p). Lagrange interpolation on X_l (compare leading coefficients of monomials of degree less than j-1) now gives the exact identities

    sum_(p in B intersect l) w(p) x^i=0   for 0<=i<j-1.                 (1)

In particular every occupied nonsecant has zero weight sum, and every ordinary (rho=1) nonsecant pair has equal weights. No bound on j or arc assumption is used.

## 2. At most three weights

Write q=4r, k=3r+t, so t>0, e=r-t, and suppose 6t<=r+8. Let J be the set of reciprocals of nonzero slopes with positive even rho, and d=|J|. By the super-half sparse-row theorem, d<=r would force only the exceptional q8 k6 or q16 k12, contrary to k>3r and q>=16. Thus

    r+1 <= d <= E=r+t-rho_0 <= r+t-1.                            (2)

Every point has m nonsecant slopes. At most E of all finite slopes have rho>1; hence at least m-E nonsecant pairs at any point have equal weight, with distinct partners. Each weight class has size n>=m-E+1=e+rho_0+1>=r-t+2. Our numerical hypothesis gives k<4(r-t+2), since 5t<r+8. Thus there are at most three distinct nonzero weights.

If the weights are linearly independent over F2, (1) with i=0 forces every weight present on a nonsecant to have even multiplicity. In the case of at least two weights, every p has a distinct same-weight partner on each of its m nonsecants, giving at least m+1 points in each of two disjoint classes, impossible since k<q. If just one weight occurs, every occupied nonsecant has even size, so for each reciprocal in J all types u(p) have trace zero (otherwise a nonsecant would have the odd size rho+1). The common trace-zero set of two independent types has only r-1 nonzero elements, whereas d>=r+1. Therefore all types coincide. By graph projection this forces X to be an affine binary subspace, and k a power of two, impossible for m<k<q.

It follows that there are precisely three distinct weights alpha,beta,alpha+beta. On every occupied nonsecant with odd rho, the size is even and (1) implies the three weight multiplicities have equal parity. Their sum is even, so all three are even. In particular every point on such a nonsecant has a same-weight partner.

## 3. The smallest class is impossible

Take a smallest weight class W, size n<=r+t/3. The equation P_D(x)=w u has at most e roots for each fixed weight and type, whereas n>e; thus W contains at least two distinct types.

For each type u occurring in W put z_u=|{b in J:Tr(ub)=0}|. Each point of type u has m-d+z_u nonsecants with odd rho. They give distinct same-weight partners, so

    z_u <= B_0:=d-m+n-1.                                        (3)

If W has three distinct types, choose any three. If dependent, they sum to zero. Every trace word on these types has at least one zero, hence d<=3 B_0. But 3 B_0<=4t-6, while d>=r+1 and 6t<=r+8 imply 4t-6<r+1, a contradiction. If independent, the common trace-one set has size q/8=r/2. At least d-3 B_0 elements of J lie in that set, but

    d-3 B_0 = 6r-3n+3-2d >= r-3t+5 >= r/2+1,

another contradiction. Thus exactly two types u,v occur in W.

Fix a point of type u. Among its m-d+z_u nonsecants with odd rho, those having any same-weight type-v partner have reciprocal in the common trace-one set of u,v, which has size r. At least d-z_u-z_v elements of that set are in J, so at most r-d+z_u+z_v such odd-rho slopes can have a type-v partner. Consequently at least m-r-z_v=r-z_v slopes supply same-weight type-u partners. These are all distinct, so n_u>=r+1-z_v; exchanging types gives n_v>=r+1-z_u. Therefore

    n>=2r+2-2 B_0.

Using B_0<=4t/3-2 and n<=r+t/3 gives 3t>=r+6, contrary to 6t<=r+8. This exhausts the possibilities and proves the theorem.

## Verification and limitations

[Lean scalar checks](../sims/ModelIIWeighted30.lean): four declarations replayed under Lean 4.36.0-rc2 with propext and Quot.sound only. They check the three-weight bound and the three final contradictory integer budgets; the slope-polynomial, Lagrange and trace arguments are analytic. No full formalization or independent review is claimed. In combination with the prior upper-band obstruction and finite projection exclusions, this eliminates the analytic portion of the q64 upper even range; the [completed exact census](modelii-dense64-fast-agent30.md) excludes the remaining k54,56,58. Lower k and model I are not excluded by this theorem.
