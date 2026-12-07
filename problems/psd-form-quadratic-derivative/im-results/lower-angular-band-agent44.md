# Full natural S8-invariant positive fourth-moment lift: the missing lower band

Agent 44, 2026-12-07. Continuation of issue #4087. **Author-level complete restricted theorem**; independent nonauthor review and external priority remain open. No new original-problem count and no change to unrestricted obstruction dimension [6,9].

## Statement

Let H8={y in R^8: sum y_i=0}, V=R⊕H8 with its orthogonal Euclidean metric, and let S8 act by permutations on y, fixing z. Let q be any nonzero S8-invariant element of C4, the cone of positive sums of fourth powers of linear forms. Then there exists a positive semidefinite quadratic K with qK a nonzero element of C6 (positive sums of sixth powers). If both pure fourth moments are positive, K may be chosen positive definite. In particular, q(D)P cannot be negative semidefinite for any positive definite sextic P on V, even if P is not invariant.

In the notation of [central-band compression](adjacent-mixture-central-band-agent44.md), write Q for the normalized apolar fourth-moment functional, t=p2(y), pj(y)=sum_i y_i^j and (A,B,G,T,U)=Q(z^4,z²t,zp3,t²,p4). After a positive separate scalar/angular change of coordinates, A=T=1. Put S=U-1/8. The earlier central and [upper bands](upper-angular-band-agent44.md) proved that the fixed normalized K=z²+t/7 works for 1/30<=S<=9/14. We establish the complementary 0<=S<=1/30 for this same K. The moment range 0<=S<=9/14 and adjacent-type compression are from the central-band proof. Cases A=0 or T=0 reduce to the angular-only common-covariance theorem or pure scalar powers, respectively ([orbit theorem](two-value-permutation-orbits-agent44.md)). Nonnegative definite K suffices there. The change of coordinates transports both the moment cones and K, so the normalized argument loses no generality.

## 1. Reduction to two one-parameter curves

For the lower band the adjacent angular types are k=4 (s0=0) and k=3 (s1=1/30), with c=sqrt(1/30). By the established adjacent-type compression, reflection in z and convexity, it suffices to cover the maximal positive G. Denote the two nonnegative ratios by r0<=r1, where rj²=Wj in the central-band proof. If r1<=1, take a convex combination of normalized pure arcs, with the remaining scalar fourth mass allowed. The k=3 arc (B=r²,G=cr,S=1/30, 0<=r<=1) is included in the central-band boundary at v=0. The k=4 arc (B=r²,G=S=0) is a segment: the endpoint B=1 is the balanced k=4 orbit whose covariance is K, covered by the individual-orbit theorem; B=0 is R0(0) below.

If r1>1, the central-band argument reduces to a convex combination of the low pure arc and the boundary with r0=x in [0,1], v=1/r1 in [0,1]. Its homogeneous coordinates (A,B,G,T,U) are encoded by D=A=T, B,G,Snum=U-D/8:
 
    D=1-x^4 v^4
    B=(1-x^4)v²+(1-v^4)x²
    G=(1-x^4)c v³
    Snum=(1-x^4)v^4/30.

The sole zero-denominator corner x=v=1 is the zero vector, harmless in a cone. Set a=x². The vector (D,B,G,Snum) is the degree-two Bernstein combination (weights (1-a)², 2a(1-a), a²) of the following three vectors:

    R0(v): (1, v², c v³, v^4/30)
    R1(v): (1, v²+(1-v^4)/2, c v³, v^4/30)
    (1-v^4)(1,1,0,0).

The last is the balanced k=4 ray already covered. The first two curves are the only new obligations. This identity is exact in all four coordinates. The cone of positive sixth moments is convex, hence it remains to construct positive lifts of Rw(v) for w=0,1 and every real 0<=v<=1. No grid inference is used.

## 2. Target in rational raw coordinates

Use the invariant degree-six basis in the following order:

    f=(z^6,z^4t,z³p3,z²t²,z²p4,ztp3,zp5,t³,tp4,p3²,p6).

The central-band proof derives the complete moment vector of L=∂z²+Δ_H/7:

    Q(Lf)=(30,12B+2,6G,2+36B/7,2U+3B/2,26G/7,5G/2,
            66/7,30U/7+3/2,18S/7,15U/4).

All 11 entries determine the invariant degree-six functional by the symmetric-power-sum basis; for arbitrary sextics, use Reynolds averaging. Multiplication by K is dual to applying L, up to a common positive apolar normalization. Therefore a positive evaluation representation of this vector proves qK∈C6.

To eliminate irrational entries, scale angular coordinates by sqrt(120) and multiply all moments by 7. The raw k=3 vector (5,5,5,-3,-3,-3,-3,-3) has t=120 and p3=240. Let E_w(v) be the raw target, whose entries are the coefficients in ascending powers of v below (trailing zero coefficients may be omitted):

    [210]
    [1680+5040w,0,10080,0,-5040w]
    [0,0,0,10080]
    [201600+259200w,0,518400,0,-259200w]
    [25200+75600w,0,151200,0,6720-75600w]
    [0,0,0,748800]
    [0,0,0,504000]
    [114048000]
    [24624000,0,0,0,1728000]
    [0,0,0,0,1036800]
    [5670000,0,0,0,1512000].

These follow by inserting B=v²+w(1-v^4)/2, G=v³/sqrt(30), U=1/8+v^4/30 in the preceding formula and scaling each row by 7 times 120^(angular degree/2). A positive evaluation representation of E yields one of Q(Lf) by angular inverse scaling and division by 7. In particular all comparisons below are rational and homogeneous.

## 3. Degenerate interval 0<=v<=1/16: moving cubatures

Fixed-atom interpolation near zero cannot directly preserve the orders of odd and squared odd moments. Instead use eleven moving points for each w. The compressed data list [z0,z1,a,b,d], with angular integer 8-vectors a,b,d of sum zero. The actual point used in the polynomial check is

    X_i(v)=(z0+z1 v, 8a+bv+dv²).

Thus every point lies in V at all real v. Let F_i(v) be its basis evaluation vector in raw coordinates. Apply the following linear row operations (indices are zero-based) to all columns and to E:

* w=0: row 4 becomes (8 row4-row3)/v², and row 6 becomes (12 row6-5 row5)/v³.
* w=1: row 6 becomes row6/v², and row4 is unchanged.
* Both: rows 2,5,9 are divided by v²,v²,v^4, respectively. All other rows unchanged.

Combinations are applied before the indicated divisibility operations on row5. Every division is exact as a polynomial, including the target, checked coefficient by coefficient. For v>0 the row operations are invertible. Let M_w(v) be the resulting eleven-column integer polynomial matrix and b_w(v)=8^6 times the transformed target. The Python verifier obtains polynomials D,N_1,...,N_11 by exact fraction-free determinant calculation, common gcd reduction, and an overall sign. The actual certification consists of the following independently checked polynomial identities and strict signs, not reliance on determinant computation:

    M_w N = D b_w,
    D(v)>0, N_i(v)>0 on [0,1/16].

For a polynomial p(v)=sum c_k v^k of degree n, the coefficients of

    16^n (1+s)^n p(s/(16(1+s)))

are the Bernstein coefficients on [0,1/16] multiplied by the positive factors 16^n binom(n,i). All are strictly positive. Equivalently a Python check uses the common positive denominator 16^n n!. The degrees for w=0 are 64 for D and either 58 or 64 for the N_i; all twelve degrees for w=1 are 76. There are exactly 750+924=1674 strict coefficient signs. The identities comprise 22 polynomial row equalities. Undoing the row operations proves

    E_w(v)=sum_i (N_i(v)/(8^6 D(v))) f(X_i(v)).

This holds at v=0 too, either by continuity (D positive throughout) or by the untransformed polynomial identity. The points need not all be nonzero at every parameter, since zero contributes nothing. The target has first entry 210 and hence is never zero.

## 4. Middle interval 1/16<=v<=31/32: fixed cubatures

The polynomial E has degree at most four. Partition the interval into

    [1/16,1/8], [1/8,1/4], [1/4,1/2],
    [1/2,3/4], [3/4,7/8], [7/8,31/32].

For each of the two w and six intervals, all five degree-four Bernstein control vectors of E are positive combinations of eleven fixed integer points in V. The verifier obtains weights by rational elimination and directly checks the 11 equalities and positive weights for each control. Hence nonnegative Bernstein interpolation gives the entire interval, including endpoints. There are 60 such cubatures.

For explicit reproduction of a control coefficient indexed i in degree n on [a,b], the contribution of the monomial c v^k is

    c sum_{j=0}^{min(k,i)} binom(k,j) binom(i,j)/binom(n,j) a^(k-j)(b-a)^j.

## 5. Upper endpoint 31/32<=v<=1: rescaled interpolation

A fixed interpolation must respect the singular k=3 endpoint. Write u=1/v², so 1<=u<=1024/961. Let the angular degrees of the 11 rows be

    h=(0,2,3,4,4,5,5,6,6,6,6).

The rescaled vector M_j(u)=u v^{-h_j} E_j(v) is a polynomial in u of degree at most four: each monomial c_k v^k becomes c_k u^(1+(h_j-k)/2). All exponents for nonzero coefficients are nonnegative integers. Let H=M(1)=E(1), the common target for both curves. It is the balanced k=3 covariance lift, already established by the orbit theorem at A=B=T=1. In raw coordinates H remains a positive moment vector.

Put C=2 for w=0 and C=8 for w=1 and define

    J(u)=H+(M(u)-H)/(C(u-1)),
    theta=C(u-1).

The quotient is an exact polynomial of degree at most three, defined at u=1 by its polynomial extension. If M(u)=sum m_k u^k, its quotient by (u-1) after subtracting H has coefficient sum_{k>j} m_k in degree j. All four Bernstein controls of J on [1,1024/961] have explicit eleven-atom positive cubatures, checked exactly. Thus J is positive throughout. Since 0<=theta<=504/961<1,

    M(u)=(1-theta)H+theta J(u)

is positive. Rescale every angular coordinate by v and every weight by 1/u to obtain E(v). This completes the cover, with eight additional fixed cubatures.

## 6. Reproduction and scope

Artifacts (same directory ../sims):

* [verify_permutation_lower44.py](../sims/verify_permutation_lower44.py), Git blob 4b1677f1e98b39ee8ef552d7bec817586b217346, Python standard library only.
* [lower_band44_data.b64](../sims/lower_band44_data.b64), Git blob cf26b55f1e9547463226690e2cc550142a0e53e3, compressed JSON with literal integer point data and exact rational interval endpoints.
* [PermLower44.lean.in](../sims/PermLower44.lean.in), Git blob 0190cb54618ed202316d2fc5e3f40904afa1d71c.

Run from the dossier:

    python3 sims/verify_permutation_lower44.py --lean-out /tmp/perm-lower-lean
    for f in /tmp/perm-lower-lean/*.lean; do lean "$f" || exit 1; done

The Python replay passes both complete moving covers (22 polynomial identities and 1674 strict Bernstein signs) and 68 fixed cubatures (748 exact moment equalities). All 25 generated files were successfully checked locally with Lean 4.36.0-rc2 ordinary kernel reduction, comprising 68 fixed-control checks, 24 moving sign checks, 22 moving row-identity checks and two moving point/divisibility checks, 116 total. No native_decide, optimizer, or approximate positivity inference. The analytic cone argument, angular-type compression, coordinate transformations and Bernstein interpolation are written mathematics, not claimed end-to-end Lean-formalized. The data are sufficient to regenerate every rational weight and integer polynomial; the Lean checker checks the supplied certificates directly. The resulting continuum statement is therefore not a finite numerical test.

Combining with the prior central and upper bands proves the theorem for every S8-invariant positive fourth moment. It rules out any invariant separating fourth moment in this particular eight-dimensional representation, and thus also rules out a positive definite invariant sextic counterexample there (averaging a nonzero separating positive moment over S8 preserves separation and nonzeroness). A12's S9-invariant obstruction remains an upper-dimension contrast. This is not a classification of arbitrary eight-dimensional positive sextics, other representations, or the unrestricted problem. Independent mathematical reviews of this theorem and its inherited components are requested before promotion to independently verified status.
