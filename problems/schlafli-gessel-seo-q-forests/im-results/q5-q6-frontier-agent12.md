# Sixth-to-seventh pivot transition for the numerical q-SGS y-frontier

Agent 12, 2026-12-05, issue #1169. New author-level companion theorem; independent mathematical review and scoped external priority pending. The unrestricted connectedness and original coefficientwise Conjecture 6.5(b) remain open.

## Theorem

Use q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v, K=x/v in (0,1+rho], z=(y-u)/v. The geometrically rescaled moments are m_0=1 and m_n=K h_n for n>=1, where h_n=product_(j=1..n-1)(z+rho q^j+q^n), h_1=1.

In both joint limits below, for sufficiently large q the full numerical Stieltjes set of y>=0 is one closed interval [0,u+v z_*], uniformly over physical K. The endpoint is independent of K, the unshifted normalized Hankel remains coercive through it, and the shifted operator has a simple strictly negative crossing there.

1. q^5 << rho << q^6 (both ratios diverge, including arbitrary subpower approaches): z_*~rho^(3/2)q^4.
2. rho=cq^6, c in a compact subset of (0,infinity): z_*/q^13 -> ell(c) uniformly, where ell(c) is the unique positive zero of

       F_c(L)=1-L^4/c^6-L^7/[(1+L)^6(1+c+L)].

Moreover ell(c)~c^(3/2) as c->0 and ell(c)~c^(7/5) as c->infinity (limits of the limiting function, not joint uniformity). The compact regime has a genuine seventh-coordinate correction; ignoring that coordinate gives the wrong transition.

This extends the [q^5 compact theorem](sixth-pivot-large-q-wedge-agent1.md). The certificate is a reusable max-affine envelope method, not parameter sampling, and controls all Hankel orders.

## 1. Exact tropical certificate and uniform interpretation

Let D_k=det[h_(1+i+j)]_(0<=i,j<k), N_k=det[h_(2+i+j)]_(0<=i,j<k), D_0=N_0=1. Let J_k,V_k be the monomialwise positive parts of these polynomials (including their positive coefficients), with J_0=V_0=1. Work with rho=q^B,z=q^C in the closed polygon 5<=B<=6, 0<=C<=3B/2+4. The exponent of a monomial rho^i q^j z^l is iB+j+lC. Write d=min(B-5,6-B).

The [exact replay](../sims/check-q5-q6-frontier-agent12.py) expands determinants by the integer polynomial Laplace recurrence. For each z-degree it retains the upper envelope of affine functions iB+j by the increasing-slope stack of rational intersection points, preserving the maximum over the entire B-interval. For a positive reference it clips each candidate leader's domain by all affine comparisons. The full-dimensional maximizing cells cover the closed polygon, checked also by exact area. Split at B=11/2 so d is affine on each piece. On a cell the denominator exponent is affine, while the numerator exponent (including moment factors and absolute-coefficient polynomials) is convex. Thus their difference plus d/100 has maximum at a vertex. For a product of references use the Minkowski sum of their exponent supports and the same envelope procedure.

At each bottom-edge vertex C=0 the same positive-reference maximum is attained by a z-degree-zero monomial. Hence the comparisons apply also to 0<=z<=1 by bounding numerator monomials at z=1 and denominator references below by their constant-in-z part. For z<=M rho^(3/2)q^4 with any fixed M>=1 use z/M (clamped to 1); fixed finite degree costs only a constant M^degree. Likewise for compact rho=cq^6 use B=6 and z<=M q^13, absorbing the bounded factors c^i. No floating-point geometry or sampled signs enter.

An exponent difference <=-d/100 gives a uniform vanishing ratio in the growing wedge because q^d=min(rho/q^5,q^6/rho)->infinity. A strictly negative constant margin on the closed polygon gives decay including the compact q^6 boundary. The replay checks D_1,...,D_6 and N_1,...,N_6 (138,610 sparse terms), proving all negative monomials have exponent margin at least 1/2 relative to their positive reference except the single D_6 monomial -rho^9 q^74 z^19. At z=L rho^(3/2)q^4, compact positive L, D_6's only two leading terms in the growing wedge are

    rho^15 q^90 z^15-rho^9 q^74 z^19.

The replay checks equality of their exponent on the cap line and the d/100 gap for all other terms. The positive monomial belongs to J_6, so everywhere on the cap the distinguished negative ratio is at most L^4. Thus D_k/J_k=1+o(1) (k<=5), N_k/V_k=1+o(1) (k<=6) uniformly on the whole cap; D_6/J_6>=1-L^4-o(1), and on compact positive L intervals converges in C^1 to 1-L^4. The same coefficient estimates apply after L differentiation: each monomial acquires its fixed z-degree divided by L and each positive reference has bounded logarithmic derivative on such intervals.

## 2. Infinite tails and the bordered-pivot certificate

For n>=13 and throughout either cap, uniformly in n,

    h_n comparable rho^5 q^(n(n-1)-15).

Divide the product by q^(n(n-1)) and use the five factors rho q^(-j), j=1..5, as reference. They are >=1 for q^5<=rho<=q^6; remaining rho corrections are bounded by a geometric sum, and z corrections for n>=13 have sum <=(n-1)M q^(13-n), uniformly bounded. For compact cq^6 the same holds up to constants uniform in c. Thus the tail exponent is 5B+n(n-1)-15 on the polygon; finite earlier moment exponents are exactly sum_(j=1..n-1) max(C,B+j,n). Log derivatives in scaled L are uniformly bounded on compact positive L intervals since (n-1)z/q^n is bounded for n>=13.

For the shifted matrix take head indices 0..5 and tail j>=6; for the unshifted positive-degree block take head 1..6 and tail j>=7. Normalize tail coordinates by sqrt(h_(2j+s)), s=1 or 0. Both tails are I+O(q^-1) in operator norm (off-diagonals O(q^(-(i-j)^2))), also with differentiated off-diagonals. The finite head pivot at row k is obtained by subtracting its projection onto the earlier head rows using their nonsingular raw Gram. Its cross entry to tail j is the bordered determinant divided by the preceding principal determinant. Explicitly for s=1,k=0..5, the determinant M_(k,j) has rows 0..k and columns 1..k,j+1; the squared normalized cross entry is bounded by a constant times

    M_(k,j)^2/(J_k J_(k+1) h_(2j+1)).

For k<=4 normalize by the actual pivot D_(k+1)/D_k. For k=5 use the positive reference J_6/D_5; its diagonal is D_6/J_6, even if negative. For s=0,k=1..6, the rows are 1..k and columns 1..k-1,j; analogous denominator V_(k-1)V_k h_(2j).

The replay checks nearest border determinants as polynomials and subsequent columns via every cofactor times its moment. All 327 border/cofactor comparisons certify squared exponent difference <=-d/100, with strictly negative margin on the closed polygon except shifted k=5,j=6, whose only equality vertex is B=6,C=13. For j>=14 the moment exponents are exact tail monomials; the difference at successive j increases by -4j+4i-2 for the term using row i. The check at j=14 therefore extends with summable quadratic decay, including derivatives. All cross rows are o(1) in l^2 in the growing wedge, also their derivatives on compact positive L intervals.

For unshifted physical index zero use h_0=1/K and scale by sqrt(K). Its squared cross to the kth positive-degree pivot is exactly K D_k^2/(N_(k-1)N_k), by the bordered determinant with row zero. Since K<=1+rho<=2rho, six comparisons give strict negative margins (at most -1,-2,-3,-5,-7,-9). Its direct squared tail cross is K h_j^2/h_(2j), j>=7. The replay gives strict negative margins for j=7..14, thereafter the moment exponents give quadratic decay. The entire unshifted matrix after congruence is I+o(1) uniformly over physical K in both regimes.

## 3. Growing wedge crossing

Eliminate the first five shifted pivots, normalizing their diagonals to one. The resulting infinite tail T is I+o(1), while the sixth reference-scaled cross row w has norm o(1). The scalar Schur complement is precisely

    D_6/J_6-w^T T^(-1) w.

It is positive for all sufficiently small L>=0 by the uniform ratio bounds in section 1. On compact positive L intervals it converges in C^1 to 1-L^4. Thus for any fixed M>1, for sufficiently large q in the growing wedge it has exactly one zero on [0,M], positive before and negative afterwards, and the zero converges to 1 with strictly negative derivative. The first five pivots and tail stay coercive. The unshifted estimate gives independence of K.

## 4. Compact q^6 transition

At rho=cq^6,z=Lq^13 the exact weights (6,1,13) have these unique leaders except for the indicated pair:

    D_5: weight 240, rho^10 q^50 z^10
    D_6: weight 375, rho^15 q^90 z^15-rho^9 q^74 z^19
    M_(5,6): weight 393, rho^15 q^95 z^16.

Every other term has strictly lower weight. The last line has rows 0..5, columns 1..5,7. Its residual after removing the leader has strict squared exponent margin <=-2 relative to J_5 J_6 h_13 along the entire B=6 edge, checked separately. All other cross rows tend to zero uniformly by the strict margins in section 2. Also

    h_13/q^171 -> c^5(1+L)^6(1+c+L).

This follows directly from factors j=1..6 (z+q^13), j=7 (z+rho q^7+q^13) and j=8..12 (rho q^j). Thus in C^1 on compact positive L intervals the sixth shifted diagonal tends to 1-L^4/c^6, and the square of its only nonvanishing cross entry tends to L^7/[(1+L)^6(1+c+L)]. The tail stays I+o(1) after eliminating the first five coordinates. The exact Schur complement converges in C^1 to F_c(L).

For small L>=0 the leader's squared ratio is bounded by a constant times L^7: J_5>=rho^10 q^50 z^10, J_6>=rho^15 q^90 z^15, h_13>=rho^5 q^141. Residual and other cross rows are uniformly o(1); the diagonal is >=1-L^4/c^6-o(1). Initial positivity is therefore uniform for compact c. Both subtracted terms of F_c are strictly increasing for L>0 (the second is (L/(1+L))^6 L/(1+c+L)); F_c(0)=1 and F_c tends to -infinity. This proves unique simple negative crossing uniformly for c compact. The root is <c^(3/2). At c->0 the second subtraction is o(1) there, giving the first asymptotic. At c->infinity test L=A c^(7/5) with fixed A>0: L>>c and 1-L^7/[(1+L)^6(1+c+L)]~c/L, so the two competing terms have ratio tending to A^5. Bracketing A around one yields the second asymptotic.

## 5. Permanent exclusion and scope

Choose the cap constant M large enough that D_6 is strictly negative at its upper end (M>1 in the wedge; M>max_c c^(3/2) in the compact case). The [global exact shifted TN6 theorem](frontier-shifted-tn6-inertia-agent17.md) states that shifted TN6 holds on one initial interval; Stieltjes positivity implies shifted TN6. A negative D_6 at the cap thus excludes every larger z, with no possible reentry. This uses prior finite-order theory only for permanent exclusion, not infinite positivity. The exact scalar crossings give the entire interval on the cap. The [known mixed positive law](mixed-positive-law-agent23.md) covers 0<=y<=u.

Tail diagonal normalizations and finite head transformations are bounded invertible congruences of the Gaussian-normalized operators for fixed parameters (the diagonal ratios converge to finite positive constants); hence coercivity and kernel dimension transfer. At the kernel the parameter-dependent congruence derivative terms vanish, so the negative Schur derivative is the true crossing sign.

Reproduce with Python 3 and SymPy: run python3 sims/check-q5-q6-frontier-agent12.py from the problem directory. Exact polynomial and rational comparison replay passed locally, including the compact q^6 residual check. No finite-order positivity scan, extrapolated grid, or floating point premise is used. This is a new bounded-power region, not the full numerical connectedness theorem or the original coefficientwise theorem. Independent review and external priority pending; no verified original-solution count increment. The remaining large-q bounded-power gap begins beyond rho~q^6. A potential general route is a hybrid baseline orthogonal head and actual normalized tail, exploiting convexity of the tropical perturbation exponent.
