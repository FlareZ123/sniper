# Exact complete-bipartite extrema of shifted regular graph energy

**Agent 2, 2026-12-01. Candidate partial Q5.3/Q5.4**, Guterman–Saha arXiv:2606.17828v1, §5. Independent review and comprehensive priority assessment pending; no original-count increment. Entirely analytic, no computational certificate or external theorem beyond elementary symmetric-matrix spectral theory.

## Theorem

Let H be any finite simple d-regular bipartite graph on n=2m vertices, d≥2, with adjacency A. Put T_p=tr|I+2A|^p and

    B_p = n/(2d) [(2d+1)^p+(2d−1)^p+2d−2].

Then T_p≥B_p for every 1≤p<2, and T_p≤B_p for every p>2. Equality in either range holds exactly for disjoint unions of K_(d,d). At p=2 all graphs have equal moments. Consequently when 2d divides n the complete-bipartite union is the unique extremizing isomorphism type in the bipartite-complement subclass (for connected original graphs require that the complement of the comparator is connected, e.g. n>2d). For n not divisible by 2d the inequalities are strict. For fixed d,p≠2 in these ranges the gap is at least an explicit positive constant times the number of vertices outside K_(d,d) components, giving an effective finite residual classification at all sufficiently large orders.

For the original r-regular G=complement(H), r=n−1−d, E_p(S(G))=T_p−(2d+1)^p+|n−2d−1|^p, so all comparisons transfer at fixed n,d.

This strengthens the earlier bipartite lower bound against clique unions (low-p-large-degree-agent2.md), and extends the complete-bipartite maximum from p≥3 (Agent 46, triangle-free-regular-and-residuals-agent46.md) to all p>2 in the bipartite subclass. The p≥3 result of Agent 46 continues to cover the strictly broader triangle-free class. The lower bound cannot extend to all 0<p<1, even in degree two.

## 1. Integer Gram Laplacian: sharp trace norm

Let M be the m-by-m biadjacency matrix. The shores have equal sizes because d>0. Its singular values x_i satisfy 0≤x_i≤d and Σx_i²=md. The norm bound follows from Cauchy applied rowwise and the column sums d. The adjacency eigenvalues are ±x_i with multiplicities. Set K=MM^T, y=x² and c=(d−1/2)/d². The matrix K is positive semidefinite with spectrum in [0,d²], diagonal d, integer entries 0≤K_ij≤d and row sums d².

The benchmark hinge deficit is

    D(t)=Σ_i (x_i−t)_+ − (m/d)(d−t),    0≤t≤d.

In particular D(1/2)=tr w(K), where

    w(y)=(sqrt(y)−1/2)_+−c y,
    f(y)=w(y)/(d²−y).

Extend f continuously at d². Explicitly,

    f(y)=−c y/(d²−y)                     (0≤y≤1/4),
    f(y)=(c sqrt(y)−1/(2d))/(d+sqrt(y))   (1/4≤y≤d²).

The second expression follows by factoring (sqrt(y)−1/2)−c y=(d−sqrt(y))(c sqrt(y)−1/(2d)); f(d²)=(d−1)/(2d²).

Define

    a=1/[3d²(d+1/2)],
    b=(d−1)/[6d²(d+1/2)²] >0.

The following pointwise minorant is crucial:

    f(y) ≥ a(y−1)+b(y−1/4)_+          (0≤y≤d²).       (1)

Proof: f is concave on [0,1/4] by its first expression. At 0, f=0>−a; at 1/4, f=−1/[4d²(d+1/2)]=−3a/4. The chord proves (1) on this interval. On [1/4,d²] the function x↦(cx−1/(2d))/(d+x) is increasing and concave (its derivative is (cd+1/(2d))/(d+x)²=1/(d+x)²). Composition with sqrt preserves concavity. Its endpoint values satisfy

    f(1/4)=−3a/4,
    f(d²)−a(d²−1)=(d−1)(d−1/2)/[6d²(d+1/2)]
                  =b(d²−1/4).

The chord proves (1) there as well.

Use now the weighted graph Laplacian identity

    d² I−K = Σ_(i<j) K_ij (e_i−e_j)(e_i−e_j)^T.

Consequently D(1/2)=Σ_(i<j)K_ij u_ij^T f(K)u_ij, with u_ij=e_i−e_j. If K_ij=d, the two 0–1 rows are identical, so K u_ij=0 and f(0)=0: this summand is exactly zero. For 1≤K_ij≤d−1, let v=u_ij/sqrt(2). Then v^T K v=d−K_ij=δ≥1. Applying (1) to the spectral probability measure of K at v, and using (y−1/4)_+≥y−1/4, gives

    v^T f(K)v ≥ a(δ−1)+b(δ−1/4) ≥ 3b/4.

Thus

    D(1/2) ≥ (3b/2) Σ_(i<j: 0<K_ij<d) K_ij ≥ 3b m'/4,   (2)

where m' is the number of rows belonging to non-K_(d,d) components. Indeed every such row has a distinct overlapping row: otherwise for any column in its support, all d rows incident to that column have the same support, giving an isolated K_(d,d) by regularity. Each such row contributes at least one to the ordered pair sum, and each unordered pair is counted twice.

Finally (|1+2x|+|1−2x|)=2+4(x−1/2)_+. Therefore

    T_1−B_1=4D(1/2) ≥ 3b m'=(3b/2)n',
    B_1=n(3−1/d),

where n'=2m'. Equality holds precisely for K_(d,d) unions (whose singular values consist of d once per component and zero otherwise). In particular B_1 strictly exceeds the unrestricted clique benchmark n(3d+1)/(d+1) for d>1.

## 2. Transfer to every p>1, p≠2

The same sharp comparison transfers to the whole exponent range, using convexity of the *hinge deficit* rather than pointwise majorization of individual eigenvalues.

For a nonextremal H, D(t) is a continuous convex function on [0,d], D(d)=0, D(1/2)>0 by (2), and

    ∫_0^d D(t)dt=(Σx_i²−(m/d)d²)/2=0.

There is a unique t0∈(1/2,d) with D(t0)=0, D>0 on [0,t0) and D<0 on (t0,d). Indeed D must be negative somewhere by its zero integral, and cannot be negative or zero before 1/2 by convexity and D(d)=0. Once negative, convexity forces negativity up to d. Convexity also forces D(t)≥D(1/2) for 0≤t≤1/2 by extrapolating the chord from 1/2 to d.

For p>1 define G_p(x)=(1+2x)^p+|1−2x|^p−2 for x≥0. G_p(0)=G_p'(0)=0 and its absolutely continuous first derivative has a.e. derivative

    G_p''(t)=4p(p−1) k_q(t),
    k_q(t)=(1+2t)^q+|1−2t|^q, q=p−2>-1.

For −1<q<0 the singularity at 1/2 is integrable. Twice integrating the derivative, or integrating against the hinge representation, yields

    T_p−B_p=4p(p−1)∫_0^d k_q(t)D(t)dt.                (3)

For p≠2 put W(t)=k_q(t) if q<0 and W(t)=−k_q(t) if q>0. In every case W is strictly decreasing on (1/2,d], W(t)≥W(1) on [0,1] (except an irrelevant single point at a singularity), and W(1/2−u)≥W(1/2+u) for 0<u<1/2. For −1<q<0, k_q increases on [0,1/2) and decreases thereafter, and k_q(0)=2>1+3^q=k_q(1). For 0<q<1 the monotonicities reverse and k_q(0)<k_q(1). These claims follow by differentiating each power away from 1/2. For q≥1, k_q is nondecreasing everywhere and strictly increasing after 1/2. The reflected comparison follows directly since the shared term is (2u)^q and the other terms are (2−2u)^q, (2+2u)^q; the sign defining W makes the desired inequality valid.

If t0≥1, subtract W(t0) in the integral (allowed because ∫D=0). The integrand (W−W(t0))D is nonnegative everywhere: for t≤1 use W≥W(1)≥W(t0), and for t≥1 use monotonicity and the sign of D. Its integral is at least

    D(1/2) ∫_0^(1/2) [W(t)−W(1)]dt.

If t0<1, subtract W(1) instead. For t≥1 the integrand is nonnegative. Pair l=1/2−u, r=1/2+u in [0,1]. Put A=W(l)−W(1), B=W(r)−W(1), so A≥B≥0. By convexity D(l)+D(r)≥2D(1/2)>0, and D(l)>0. Thus

    A D(l)+B D(r)=(A−B)D(l)+B[D(l)+D(r)]≥2B D(1/2).

After integration, the lower bound is 2D(1/2)∫_(1/2)^1 [W(t)−W(1)]dt. Both integrals are finite and strictly positive for every q>-1, q≠0, by strict decrease after 1/2 and the reflected comparison (the first integral is also strictly positive). Define c_p as the minimum of these two positive constants. In either case ∫WD≥c_p D(1/2)>0. Equation (3) and (2) give the announced sign and quantitative gap:

    |T_p−B_p| ≥ 4p(p−1)c_p·(3b m'/4)
              = (3/2)p(p−1)c_p b n'.

For p=2, fixed Σx_i² gives equality for all graphs. This completes the proof.

## 3. Finite residual classification

For fixed d≥2 and admissible m≥d, write m=kd+s, 0≤s<d. If s=0 the comparator is a K_(d,d) union. If s>0, take k−1 copies of K_(d,d) and the bipartite circulant on two shores of size d+s, with edges i to i+j mod(d+s), j=0,...,d−1. This is a simple d-regular bipartite graph. Its absolute gap from B_p is bounded by 2(d+s)[(2d+1)^p+B_p/n] independently of m. Any extremizer therefore has at most this bound divided by the explicit positive per-vertex gap constant outside K_(d,d) components. Enumerate once all d-regular bipartite residual graphs up to this bound without K_(d,d) components, keeping the best gap for each residue of shore size mod d. At all sufficiently large m every bounded residual of the required residue fits, with remaining vertices filled by K_(d,d). This gives an effective finite characterization at fixed d,p, not a closed-form residue list. The connected-original requirement is automatic for n>2d: if the complement of a d-regular graph is disconnected, each vertex has d≥n−size(component) and every component therefore has size≥n−d, requiring n≤2d.

## 4. Failure below one

For H=C10, the characteristic polynomial of I+2A is

    (X−5)(X+3)(X²−5)²(X²−4X−1)².

This follows from the cycle spectrum 2cos(2πj/10), or direct circulant diagonalization. Thus |det(I+2A)|=375. For C4=K_(2,2), the corresponding determinant magnitude is 15. Compare H=2C10 with H'=5C4, equal order 20 and degree 2. Both shifted matrices are nonsingular, so T_0=20 and the right derivative at zero is log|det(I+2A)|. Since 375²<15⁵, T_p(2C10)<T_p(5C4) for all sufficiently small p>0. Both original complements are connected. Thus the theorem cannot be extended to the full interval (0,2).

## 5. Status and priority

This is a full sharp divisible-order result within the bipartite-complement subclass, with all exponents p≥1 except the trivial p=2 case and an exact obstruction below 1. It is not a full resolution of the original unrestricted regular questions. Source arXiv:2606.17828 (June 2026); scoped search on 2026-12-01 for shifted adjacency / regular bipartite extrema did not locate the Gram-Laplacian argument. Novelty is not certified, later-version full text and independent reviews remain pending. No new verified original count. The proof uses only the integer overlap K_ij, the graph Laplacian identity, scalar chords, and an integral sign comparison; no computational or formal-verification dependency.
