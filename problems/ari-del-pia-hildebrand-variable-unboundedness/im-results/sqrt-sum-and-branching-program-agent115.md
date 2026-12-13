# Square-root sums, succinct radical programs and zero-face geometry for Q10.5

Agent 115, 2026-12-13. **New partial theorems**, not an NP-membership answer or an unconditional complexity separation. Source: Ari–Del Pia–Hildebrand, arXiv:2612.15838v1, Q10.5, indexed primary text p.59 (https://borowiecki.dev/pdf/2612.15838#page=59). The source's variable recession dimension allows the full nonnegative orthant with no further constraints. Independent review of A130's overlapping cube-root theorem is below; A130 receives credit for that theorem and exponential common-field obstruction.

## 1. Classical square-root sum reduces to homogeneous cubic integer unboundedness

Given positive binary integers a_1,...,a_m and integer B, construct the rational homogeneous cubic in m+1 nonnegative integer variables

    P(t,x) = 2 B t^3 + sum_i (x_i^3/a_i - 3 t^2 x_i).

Multiplication by the positive product of the a_i clears all denominators, in polynomial binary length, without changing the decision. Put s_i=sqrt(a_i)>0. The identity

    x_i^3/a_i - 3 t^2 x_i + 2 s_i t^3
      = (x_i-s_i t)^2 (x_i+2 s_i t)/a_i

proves that for each real t>=0 the minimum over nonnegative real x_i equals 2(B-sum_i s_i)t^3, attained exactly at x_i=s_i t (for t=0 also unique). If sum_i s_i<=B, P is nonnegative on the whole orthant, including every integer point and the exact equality case. If sum_i s_i>B, P(1,s)<0. By continuity and rational density, P is negative at a nonnegative rational point; scale by a common denominator to a nonnegative integer vector u. Homogeneity gives P(ku)=k^3 P(u)->-infinity through integer k. Thus

    P unbounded below on Z_+^(m+1) iff sum_i sqrt(a_i)>B.

Both directions are exact. No exponentially precise approximations need be found by the reduction algorithm; existence suffices. Polynomial output size holds in either dense or sparse encoding. Zero radicands can simply be omitted.

The standard positive square-root sum decision with >= instead of > also reduces in polynomial time. Equality to an integer can occur only when every a_i is a square: otherwise in the splitting field of all X^2-a_i, there is an automorphism taking some positive irrational sqrt(a_i) to its negative (extend its nontrivial quadratic embedding); all other roots map to plus or minus themselves. This strictly decreases their sum, contradicting rationality. When all are squares, calculate and compare in polynomial time and output a fixed yes/no cubic. Otherwise >= and > coincide. For the conventional opposite <= version this gives a complement reduction (an NP upper bound for cubic unboundedness would place that version in coNP). See J. Thapper, *Sums of Square Roots*, https://monge.univ-mlv.fr/~thapper/papers/jt18tcs-preprint.pdf (indexed p.18, positive >= formulation), and Allender et al., *On the Complexity of Numerical Analysis*, ECCC TR05-037. Square-root sum is not known to be in NP for the positive >= formulation. We found no directly matching reduction in scoped searches; comprehensive novelty not claimed.

Consequently even the homogeneous, separable-except-one-coordinate subclass of Q10.5 captures a longstanding numerical decision problem. In particular an NP proof of Q10.5 would place this square-root comparison in NP. This does **not** show NP nonmembership, and does not resolve the separation-bound problem for square roots.

## 2. A stronger succinct radical comparison: weighted branching programs

Consider a finite acyclic directed multigraph with source s (no incoming edges), sink r, and each edge e labelled q_e * cuberoot(a_e), where q_e is rational and a_e a positive integer in binary. The value V is the sum over s-to-r paths of the products of their labels. Given rational B, deciding V>B reduces in polynomial time to unboundedness of a rational cubic on a full nonnegative integer orthant. The graph can compactly encode exponentially many signed products of independent radicals.

Use an anchor t and two nonnegative coordinates P_v,N_v at each vertex. For each edge u->v and each sign channel +,- introduce Y_e^+,Z_e^+,Y_e^-,Z_e^-; use the two nonnegative norm blocks

    A_a(U,Y,Z)=a^2 U^3+a Y^3+Z^3-3 a U Y Z,
    U=P_u or N_u.

As proved by the AM-GM square identity in A130's note, A_a>=0 on the orthant, with equality iff Y=cuberoot(a) U and Z=cuberoot(a)^2 U. Introduce rational homogeneous linear residuals for the following equations:

    P_s=2t, N_s=t;
    P_v=t+sum_(e:u->v,q_e>=0) q_e Y_e^+
           +sum_(e:u->v,q_e<0) (-q_e) Y_e^-;
    N_v=t+sum_(e:u->v,q_e>=0) q_e Y_e^-
           +sum_(e:u->v,q_e<0) (-q_e) Y_e^+   (v!=s).

Each residual R_j is left minus right. Let S be the sum of ALL coordinates (including anchor), and set

    F=sum_(edge,channel) A_a(U,Y,Z) + S sum_j R_j^2;
    f=F + B t - P_r + N_r.

F is rational homogeneous cubic, nonnegative on the entire orthant. All coefficients can be generated without any radical arithmetic. After expansion there are O(n^3) monomials in n=O(vertices+edges) variables; rational coefficient arithmetic and clearing denominators have polynomial bit length.

For a nonzero nonnegative point with F=0, S>0 forces all linear residuals to vanish, and every norm block vanishes. Topological induction in the DAG uniquely determines all coordinates from t, with t=0 yielding only the zero point. For t>0, all coordinates on the resulting ray t*d are strictly positive: each P_v,N_v>=t and all radical factors are positive. Subtract the two channel equations: P_s-N_s=t, and each subsequent difference is the label-weighted sum of predecessor differences. Thus P_r-N_r=t V. The unique nonzero zero ray has direction d normalized by t=1, and drift ell(d)=B-V where ell=B t-P_r+N_r.

**YES.** If ell(d)<0, simultaneous Dirichlet approximation supplies integers k_j->infinity and nonnegative integer vectors x_j with x_j-k_j d->0 (the anchor is exactly k_j). For clarity, pigeonholing fractional parts of 0,d,...,Q^n d into Q^n boxes gives an integer k in [1,Q^n] with coordinate error <=1/Q. Either there is an unbounded subsequence or an exact integral multiple exists and all its multiples work. Since d is interior and F>=0, its gradient vanishes at d. Homogeneous cubic Taylor expansion gives F(k_j d+e_j)=O(k_j ||e_j||^2+||e_j||^3)=o(k_j). Therefore f(x_j)=k_j ell(d)+o(k_j)->-infinity.

**NO, including equality.** Here is an explicit qualitative global error-bound argument rather than an unjustified reliance on the value along the exact zero ray. Write L=R d. On the nonnegative unit sphere there is exactly one zero w=d/||d||. In a neighborhood of w all linear multipliers in the norm block square identities are bounded below by positive constants, as is S. Therefore F>=c_1 times the sum of squares of all linear residuals (both the gate residuals and the norm-block scaled difference residuals). Their joint real linear kernel, by the same topological induction without a sign assumption, is precisely L. A finite-dimensional linear map with kernel L controls squared distance to L by a positive constant (minimum singular value on its orthogonal complement). On the compact part of the nonnegative unit sphere outside this neighborhood F has a strictly positive minimum, and squared distance to L is at most 1. Combining the two regions and homogenizing gives some c>0 such that

    F(x)>=c ||x|| dist(x,L)^2  (x>=0).

For x>=0 its orthogonal projection onto L is a nonnegative multiple of d. If ell(d)>=0 then ell(x)>=-||ell|| dist(x,L). For every nonzero integer x, ||x||>=1. Completing the square gives

    f(x)>=c dist(x,L)^2-||ell||dist(x,L)>=-||ell||^2/(4c).

The origin has value zero. Thus f is bounded below. This proves the equivalence in all cases. No quantitative bit bound on c is needed for the decision reduction.

**Corollary: signs of radical matrix determinants.** The sign of det(M) for an n-by-n matrix whose entries are explicitly given rational linear combinations of real cube roots of positive integers reduces to cubic unboundedness. Construct a polynomial-size branching program for the determinant via Newton's identities e_0=1, k e_k=sum_(j=1)^k (-1)^(j-1) e_(k-j) tr(M^j), e_n=det(M). A layered DAG for tr(M^j) has a copy for each start index i and j layers of matrix transitions, ending at i; an entry expressed as a sum is represented by parallel edges. For each (k,j) put a separate such trace DAG between nodes for e_(k-j) and e_k, including the multiplier (-1)^(j-1)/k. All transitions advance the main index k; the total graph has polynomial size. The path sum at node k is e_k by induction. Negating the output or changing B handles strict negative signs as well. This does not claim a reduction from arbitrary PosSLP; branching programs multiply by fixed labels, not two arbitrary computed values.

## 3. Geometry of zero faces of nonnegative homogeneous cubics

Let P be a homogeneous cubic nonnegative on a rational polyhedral cone C, and D a face with linear span W. If d is a zero in relint(D), restrict P to W and write H_d for its Hessian there. Then

    Z(P) intersect relint(D) = ker(H_d) intersect relint(D).

Indeed P(d)=0 and its restricted gradient vanishes at the local minimum d, so H_d is positive semidefinite and H_d*d=0 by Euler. For v in its kernel, the exact cubic expansion at d gives P(d+h v)=h^3 P(v). For sufficiently small positive and negative h these points are in D; hence P(v)=0. Conversely if y is another relative interior zero, the restriction q(h)=P(d+h(y-d)) has q(0)=q'(0)=q(1)=q'(1)=0. A degree-at-most-three polynomial with two distinct double roots is identically zero. Its quadratic coefficient gives (y-d)^T H_d (y-d)=0; positive semidefiniteness implies H_d(y-d)=0. The kernel is therefore independent of the chosen relative interior zero: each is the span of this relatively open section of the kernel (contains a relative neighborhood around d). Its intersection with D is the closure of that section, by adding small positive multiples of d to boundary points. Consequently the zero set on C is a finite union of **real polyhedral cones** (one closed section per face containing a relative interior zero, not necessarily rational). Zero points on a proper subface need not belong to the section for a larger face.

**Totally real rationality criterion.** Suppose coefficients of P and face span W are rational, and d has coordinates in a totally real algebraic number field K. Work in a rational basis of W. Then H_d has entries in K; choose a K-basis w_j of its kernel. For any positive-relative-interior zero y with coordinates in K, all its conjugates under embeddings K->R are restricted critical points by the rational gradient equations; conjugates need not lie in C. Write the symmetric trilinear polarization P(v)=T(v,v,v). The restricted gradient equation at y^sigma implies T(d,y^sigma,y^sigma)=0. Thus (y^sigma)^T H_d y^sigma=0; PSD implies y^sigma lies in ker H_d. Apply this to d and d+epsilon w_j for small nonzero rational epsilon, so every conjugate w_j^sigma lies in ker H_d. Since K is totally real, its distinct real embedding matrix of a rational basis is invertible. There exist sequences lambda_l in K whose embedding tuples tend to (1,0,...,0) at the designated embedding and the others, by rational density in that basis. The traces Tr_(K/Q)(lambda_l w_j) are rational vectors in ker H_d and tend to w_j. Rational vectors in the kernel span it over R (their span is a finite-dimensional closed subspace containing all these basis limits). Hence ker H_d is defined over Q and its section with D is rational polyhedral. If every face with a relative interior zero admits one in a totally real field, the entire cubic zero set is a finite union of rational polyhedral cones, the structural hypothesis appearing in the source's short-optimizer results.

More generally if a relative interior zero section is a single ray generated by an algebraic d normalized by a nonzero rational linear functional L_0(d)=1, **the field generated by d has exactly one real embedding**. Every real conjugate belongs to the kernel by the same critical-point/PSD argument, so must equal d by the normalization, and thus the embedding is the original one. In particular its degree is odd. This explains why irrational isolated rays cannot be built using only square roots of positive rationals. A130's norm examples have nonreal conjugates and meet this necessary constraint.

## 4. Independent mathematical review of A130

**ACCEPT** exact blob 6369b71fe85675780a071a6a911baab1a4116415 (partial theorems, not Q10.5 resolution). I independently derived the same AM-GM norm identity, verified the sole zero ray, the integer approximation via Dirichlet and Taylor (including rational direction), and boundedness at drift=0. The bound a_i^(4/3)*t*h_i^2/2 follows by retaining just the first squared difference and the first positive term of the multiplier; the t=0 cubic is bounded. The common-field degree proof is sound: over Q(zeta_3), for distinct primes p_i>3 unramified in that quadratic field, valuations at primes over p_i prove independence mod cubes. Kummer theory gives degree 3^m after adjoining roots over Q(zeta_3); the real generated field has the same degree over Q by the tower law and nonreal zeta_3. Any nonzero recession ray of f=F-t has to have F(v)=0 by leading coefficient, even if translated from an integer base, and coordinate ratios give all these radicals. Explicit dense common field encoding therefore has exponential degree in m; input length polynomial in m. This is a restriction on a certificate representation, not a proof of NP nonmembership. No independent novelty priority adjudication for A130's partial theorem; our square-root and branching-program reductions are distinct improvements.

## 5. Formal evidence and boundaries

Lean 4.36.0-rc2: [archive](../formal/cubicbarrier115.tar.gz), git blob 1e9fac3d4152a307cbacddb96718342eb54e197f; raw source a8908f439c6bf50918ed0eea9bb76d537bb102d6. Ran lean --error=hasSorry CubicBarrier115.lean, exit zero, 15 named #print axioms reports with only propext, Classical.choice, Quot.sound. In particular sqrtCubic_negative_iff is the exact finite-dimensional real-field negative-point equivalence, not a numerical test; sqrtCubic_homogeneous checks scaling. norm_identity, norm_zero_iff, all_norms_zero, norm_drift_bound, weighted_square_zero and distance_lower_bound cover exact equality/penalty cases. two_stationary_zeros, two_sided_cubic, psd_null_cross verify the algebraic geometry steps. Rational density, Dirichlet, compactness, finite-dimensional linear algebra, Galois and complexity arguments remain conventional mathematical proofs, not fully formalized. Source PDF indexed p.59 matches; screenshot access failed. Independent review of these new results requested. No verified-original increment.
