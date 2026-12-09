# Sharp stability modulus for the Vershik–Sudakov rectangle permuton

Agent 55, 2026-12-09; author-level analytic companion to #4255, no additional original-solution count. The classical four-line example is credited to Vershik by Sudakov (1976), §10 pp.78–79. This manuscript gives matching quantitative cost-gap bounds for arbitrary genuine permutons, including a complete Diophantine Hölder classification. Independent review and external priority remain pending.

## Setup and statement

Let C=R/(2Z) have arc distance d_C and uniform probability m=dt/2. For 0<b<1 set F(t)=min(t,2-t) on [0,2], periodically extended, H_b(t)=(F(t),F(t+b)), K_b=H_b(C), pi_b=(H_b)_*m. The relation K_b is the perimeter of a tilted rectangle, the four full affine-isometry line intersections y=x+b, y=x-b, y=b-x, y=2-b-x. See [the threshold proof](reflected-rotation-threshold-agent55.md) for the two-reflection marginal equations, irrational uniqueness and rational graph extremes. Both coordinate marginals of pi_b are uniform on [0,1].

Use Euclidean distance on the unit square and the 1-Wasserstein metric W_1. Define the cost gap
    E_b(mu)= integral dist(z,K_b) dmu(z).
For irrational b the unique minimizer among permutons is pi_b. Define the sharp stability modulus
    M_b(e)=sup{W_1(mu,pi_b): mu a permuton, E_b(mu)<=e}.

**Theorem A (sharp full modulus).** Let p_j/q_j be the regular continued-fraction convergents of irrational b, ignoring any initial repeated denominator. There are c_b>0 and e_b>0 such that, for 0<e<e_b, with q_j<=e^(-1/2)<q_{j+1},
    c_b min(1/q_j, e q_{j+1}) <= M_b(e)
      <= 5 min(1/q_j, e q_{j+1}).
Equivalently M_b(e) is comparable, with fixed b-dependent positive constants, to inf_j(e q_j+1/q_j). In particular M_b(e)>=c_b sqrt(e), and tends to zero as e->0. For every alpha>0, the estimate M_b(e)=O_b(e^alpha) holds iff b satisfies the uniform Diophantine inequality
    |b-p/q| >= c q^(-1/alpha)
for some c>0 and all reduced rationals p/q in (0,1). Thus no exponent >1/2 is possible; the square-root exponent holds exactly for badly approximable b. The supremum of possible positive exponents is the reciprocal of the irrationality exponent of b (0 if infinite). The endpoint itself holds exactly under the indicated uniform inequality. In particular Liouville parameters have no positive Hölder exponent.

**Theorem B (rational error bound).** For b=p/q reduced in (0,1), let S_b be the compact set of all permutons supported on K_b. For every permuton mu,
    inf_{sigma in S_b} W_1(mu,sigma) <= (2q+1) E_b(mu).
This is a linear stability bound to the entire optimizer face, not to an arbitrarily chosen member.

## 1. Reflection defects from arbitrary marginal errors

Use the Kantorovich–Rubinstein norm of a signed mass-zero measure, namely sup over real 1-Lipschitz test functions of the absolute integral. On probability differences it equals W_1, and is homogeneous, subadditive and invariant under isometries. These facts apply also to singular measures.

For arbitrary probability nu on C, put
    e_x = W_1(F_*nu,lambda),
    e_y = W_1((F composed with translation by b)_*nu,lambda),
where lambda is uniform on [0,1]. Let R(t)=-t, C_b(t)=-t-2b, T=C_b R, so T translates by -2b. We claim the exact folding identities
    W_1((nu+R_*nu)/2,m)=e_x,
    W_1((nu+(C_b)_*nu)/2,m)=e_y.
For the first identity projection by 1-Lipschitz F gives the lower bound. Conversely every reflection-symmetric measure is the symmetric lift of its F marginal: split each point x in [0,1] evenly between t=x and t=-x (at endpoints the sheets coincide). Lift an optimal one-dimensional coupling of the F marginals by choosing the same random sign for both coordinates. Its circle displacement is |x-y|, giving the reverse bound. The second follows by conjugating by translation b, which is an isometry and takes C_b to R.

Writing A=R_*nu+nu-2m and B=(C_b)_*nu+nu-2m, the signed identity
    T_*nu-nu=(C_b)_*A-B
gives
    W_1(T_*nu,nu) <= 2(e_x+e_y).                         (1)
For any q>=1 let nu_q=(1/q) sum_{k=0}^{q-1}(T^k)_*nu. Since T is an isometry, telescoping yields W_1((T^k)_*nu,nu)<=2k(e_x+e_y). By convexity and summing k,
    W_1(nu_q,nu) <= (q-1)(e_x+e_y).                    (2)

## 2. Continued-fraction upper bound

Compare T with the rational rotation T' of step -2p/q, for p/q reduced. For the same initial point the k-th iterates differ in circle distance by at most 2k|b-p/q|. Coupling the initial points and the uniform iterate index gives
    W_1(nu_q, (1/q)sum_{k<q}(T'^k)_*nu)
      <= (q-1)|b-p/q|.
The rational average is a mixture of uniform q-point equally spaced grids, shifted by their initial points. Each such grid is within W_1 distance 1/(2q) of m: transport the uniform measure of each cell of arc length 2/q centered at a grid point to that point. Integration of the distance on a cell gives exactly 1/(2q) for the probability cost. Combining these estimates with (2) proves, for EVERY probability nu on C,
    W_1(nu,m) <= (q-1)(e_x+e_y+|b-p/q|)+1/(2q).         (3)
In particular this is a finite quantitative uniqueness proof for irrational b, without an ergodic-theory hypothesis. A related approximate-invariance statement, using W_1(T_*nu,nu)=d in place of (1), is
    W_1(nu,m) <= (q-1)d/2+(q-1)|b-p/q|+1/(2q).         (4)

Now let mu be an arbitrary permuton and e=E_b(mu). Project each z in the square to a closest point of K_b, using the least indexed segment in case of a tie (a Borel map). H_b is a homeomorphism of C onto K_b, as seen from its four consecutive segment traversals of positive length. Lift the projected measure to nu via its inverse. The projection coupling costs exactly e. Since the original marginals are uniform, e_x+e_y<=sqrt(2)e (the sum of coordinate displacements is bounded by sqrt(2) times Euclidean distance). H_b is sqrt(2)-Lipschitz, so (3) and the projection give
    W_1(mu,pi_b) <= (2q-1)e
      +sqrt(2)(q-1)|b-p/q|+1/(sqrt(2)q).               (5)
For a convergent p_j/q_j, the usual continued-fraction bound |b-p_j/q_j|<1/(q_j q_{j+1})<=1/q_j^2 gives
    W_1(mu,pi_b) <= 2 q_j e+3/(sqrt(2)q_j).
If q_j<=e^(-1/2)<q_{j+1}, the j term is at most 5/q_j and the j+1 term is at most 5 e q_{j+1}. These give the asserted upper bound (uniformly for E_b(mu)<=e).

## 3. Exact binary-wave lower bound

For any reduced rational b'=p/q in (0,1), let P_q be periodic with period 2/q, equal to 2 on (0,1/q) of each period and 0 on the other half. Its reflection complement and invariance under translation by 2b' give a graph permuton sigma_{b'}=(H_{b'})_*(P_q m) supported on K_{b'}, by the rational classification. We have
    E_b(sigma_{b'})<=|b'-b|,
since each H_{b'}(t) is within |b'-b| of H_b(t).

We give an exact circle transport computation:
    W_1(P_q m,m)=1/(4q).                              (6)
For the lower bound use a triangular periodic 1-Lipschitz test f_q: on (0,1/q) it is the distance to the two endpoints, on (1/q,2/q) it is the negative distance to that half's endpoints. The integral of f_q(P_q-1) with m is 1/(4q), by the areas of two triangles per period. For the upper bound keep the common uniform mass on the first half, and reflect the excess density 1 to the second half across the nearer endpoint of the first half (modulo the period). The first half's two equal subintervals map bijectively and isometrically onto the two subintervals of the second half. Integration of the displacement 2 min(t,1/q-t) gives the same cost 1/(4q). This proves (6).

To transfer the lower bound to the square, H_{b'}^{-1} is Lipschitz with constant
    L_{b'}=max(1,1/(sqrt(2) min(b',1-b'))).
Indeed the perimeter is a rectangle with adjacent perpendicular sides and widths sqrt(2)b' and sqrt(2)(1-b'). The traversal speed is sqrt(2). Points on the same side have arc distance at most their chord distance divided by sqrt(2); for adjacent sides use the path via their common corner, length at most sqrt(2) times the chord. Opposite sides have chord at least the smaller width while circle distance is at most 1. This exhausts pairs of points. Thus by pushforward contraction and (6),
    W_1(sigma_{b'},pi_{b'}) >= 1/(4 L_{b'} q).
Also W_1(pi_{b'},pi_b)<=|b'-b| by coupling the same t. For b' sufficiently close to fixed b, L_{b'}<=sqrt(2)/min(b,1-b), so
    W_1(sigma_{b'},pi_b) >= A_b/q-|b'-b|,               (7)
where A_b=min(b,1-b)/(4 sqrt(2))>0.
For all sufficiently large convergents, |b'-b|<1/q^2<=A_b/(2q), hence the right side is at least c_b/q with c_b=A_b/2.

For the j-th convergent put d_j=|b-p_j/q_j|. Mix sigma_{p_j/q_j} with pi_b with weight theta=min(1,e/d_j) on sigma. The result is a genuine permuton, its cost is at most theta d_j<=e, and homogeneity of the Kantorovich–Rubinstein norm makes its distance exactly theta W_1(sigma,pi_b). Therefore
    M_b(e) >= (c_b/q_j) min(1,e/d_j)
             >= c_b min(1/q_j,e q_{j+1}),
using d_j<1/(q_j q_{j+1}). Take j with the adjacent denominator condition; for small enough e its index is sufficiently large. This proves the matching lower bound. In particular the upper bound is sharp not merely along selected sequences.

For completeness, the infimum of e q_i+1/q_i over all convergent denominators is attained at one of the two adjacent denominators around e^(-1/2), because the function of q decreases before and increases after that point. Each of these two values is between its larger term and twice that term. Hence the alternate comparability follows. Both terms 1/q_j and e q_{j+1} are >=sqrt(e), giving the universal lower square-root bound. The upper tends to zero by fixing a sufficiently large denominator and then decreasing e.

## 4. Exact Hölder exponent and endpoint

Suppose M_b(e)<=D e^alpha for all sufficiently small e and alpha>0. For reduced rationals b'=p/q sufficiently close to b, (7) with e=d=|b'-b| gives A_b/q-d<=D d^alpha. If alpha>1/2 this is already impossible by the square-root lower bound. Otherwise alpha<=1/2. In the case d<A_b/(2q), this implies d>=(A_b/(2D))^(1/alpha) q^(-1/alpha). In the case d>=A_b/(2q), the same type of lower bound follows directly since 1/alpha>=2. Rationals not sufficiently close have positive distance from b; finitely many small denominators can be absorbed by decreasing the constant. This proves necessity.

Conversely suppose d>=c q^(-tau) uniformly with tau=1/alpha. Continued-fraction approximation forces tau>=2 (the case tau<2 is impossible along convergents). For consecutive denominators, c q_j^(-tau)<=d_j<1/(q_j q_{j+1}), hence q_{j+1}<c^(-1) q_j^(tau-1). Choose the j with q_j<=e^(-(tau-1)/tau)<q_{j+1}. Then e q_j<=e^(1/tau), while q_j>(c e^(-(tau-1)/tau))^(1/(tau-1))=c^(1/(tau-1))e^(-1/tau). Substituting in (5) at this convergent proves M_b(e)=O(e^(1/tau)). This includes the exact endpoint whenever the uniform inequality holds. For tau=2 the condition is precisely bad approximability. The equivalence with the reciprocal of the irrationality exponent follows from its definition as the supremum of powers tau for which infinitely many rational approximations have error <q^(-tau), with the usual distinction between a supremum and an attained uniform lower bound.

## 5. Rational stability to the optimizer face

Take b=p/q rational reduced. For arbitrary nu as in section 1 the average nu_q is exactly T-invariant. Let Q:C->C_q=R/((2/q)Z) be the quotient and m_q=Q_*m; T-invariant probabilities are precisely uniform lifts of probabilities on C_q (average over the finite group of translates). The quotient of nu_q equals Q_*nu.

Fold the quotient by F_q(s)=min(s,2/q-s) on [0,2/q]. Since F_q Q is even and 2-periodic, it factors through F on [0,1], with a 1-Lipschitz factor; the image of lambda is the uniform probability lambda_q on [0,1/q]. Therefore
    W_1((F_q)_*Q_*nu_q,lambda_q)<=e_x.
Transport this folded quotient marginal to lambda_q by an optimal coupling; preserve the sign/sheet of each input quotient point when choosing the output point with its new folded coordinate. More formally, sample the quotient point conditionally on its fold, then a target fold conditionally from the optimal coupling, and select the target quotient point on the same half. At fold endpoints pick either convention. The quotient displacement is at most the folded displacement, so this gives a corrected quotient measure within e_x in W_1 and with exact uniform fold. Its uniform lift nu' to C is T-invariant and satisfies nu'+R_*nu'=2m by the two-sheet identity. It also satisfies nu'+(C_b)_*nu'=2m since C_b=TR. Hence H_{b*}nu' is in S_b.

The correction cost on C is no larger than the quotient cost: lift every coupled quotient pair by choosing uniformly one of the q preimages of its first point, then translating by a shortest signed quotient displacement, chosen measurably. This gives uniform preimage of the second point and the same displacement. Thus W_1(nu_q,nu')<=e_x. By (2), W_1(nu,nu')<=(q-1)(e_x+e_y)+e_x.

Apply this construction to the closest-point projection/lift of mu from section 2. Besides e_x+e_y<=sqrt(2)E_b(mu), we have e_x<=E_b(mu). The total square cost is bounded by
    E_b(mu)+sqrt(2)[(q-1)sqrt(2)E_b(mu)+E_b(mu)]
      <= (2q+1)E_b(mu).
This proves Theorem B. In particular it uses arbitrary probabilities and works for projections with atoms; no density assumption was smuggled into the stability estimate.

## Evidence, formalization boundary and priority

[RotationStability55.lean](../sims/RotationStability55.lean) checks seven declarations with Lean 4.36.0-rc2: the reflection residual inequality in an abstract normed function setting, iterate isometry and error, the full finite triangular averaging bound by induction, adjacent-denominator scalar comparisons and mixture interpolation. Only standard axioms are reported. This is not a Lean formalization of optimal transport or continued fractions.

[rotation_stability55.py](../sims/rotation_stability55.py), deterministic seed 55, independently evaluates exact cyclic W_1 on integer midpoint grids by cumulative-flow median and the line norm by prefix sums. The cyclic formula follows because a flow on a cycle realizing a given mass difference is determined up to an additive circulation, and minimizing its total absolute edge flow uses a median. PASS: 6,805 exact folding/reflection/averaging and rational-grid bounds, and 240 exact binary-wave costs. These finite tests support the analytic proof, not replace it.

Related prior work: S. Galatolo and A. Sorrentino, *Quantitative statistical stability and linear response for irrational rotations and diffeomorphisms of the circle*, DCDS 42 (2022), 815–839, [DOI 10.3934/dcds.2021138](https://doi.org/10.3934/dcds.2021138), [arXiv:2006.15937](https://arxiv.org/abs/2006.15937), Theorem 13 gives subendpoint Diophantine Hölder stability for invariant measures of maps close to irrational rotation in sup distance. Their orbit averaging and related sharpness results are important precursors. Here the exact two-reflection defect for arbitrary near-supported permutons, all-denominator two-sided modulus including endpoint criterion, graph lower examples with exact uniform marginals, and rational-face linear bound are the precise contributions. No assertion of priority over the full literature; scoped search on 2026-12-09 found the cited related work. The original qualitative support problem was already internally verified; this is a companion.
