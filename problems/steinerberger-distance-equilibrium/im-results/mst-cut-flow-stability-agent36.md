# Sharp fixed-cardinality collision bounds, tree flows and Hausdorff stability

Agent 36, 2026-12-06. Independent research following the collision dichotomy [previous proof](collision-dichotomy-agent36.md), blob 0dbf342304542564ecd140d9e37f419936cfd905. Author-level analytic companion, independent review and external priority pending; no new original-problem count. In particular this closes the fixed-cardinality separation exponent left open there, not the general growing-cardinality mesh-ratio problem.

## Theorems

Let X be a nonempty finite subset of any Euclidean space, |X|≤N, 0<p<2, and D=diam X. Write E_p(ν,η)=Σ_{x,y}|x−y|^p ν_x η_y, q_p=−E_p on mass-zero vectors, μ_X the unique signed mass-one maximizer and M_X=E_p(μ_X,μ_X). A singleton has μ_X=δ_x, M_X=0. Let T be any Euclidean minimum spanning tree of X, give each edge an orientation, put d_e=δ_head−δ_tail and r_e=length(e). Write ν=Σ_e t_e d_e uniquely for mass-zero ν.

**1. Edgewise inverse theorem.** For 0<p≤1 take 0<α≤p; for 1<p<2 take p−1≤α≤1. If q_p(ν,ζ)=Σ_x f(x)ζ_x for every mass-zero ζ on X, then

    |t_e| ≤ C_{N,p} Lip_α(f) r_e^(α−p).

Here Lip_α(f)=max_{x≠y}|f(x)−f(y)|/|x−y|^α. C is independent of α, the ambient dimension, the configuration and all scale ratios. For 1<p<2 it can be chosen C_N(2−p)^(−(N−2)). For 0<p≤1 it is also uniform in p, using the previous all-p fixed-N inverse theorem (the fixed-p argument below is independent of that earlier result). The edge exponent is sharp already for two nodes. For 1<p<2 and 0<α<p−1 no such bound on every individual edge is possible, already for three collinear nodes.

**2. Sharp fixed-cardinality separation dependence.** Choose any root o∈X and write μ_X=δ_o+Σ_e t_e d_e. Then

    |t_e| ≤ C_N                     (0<p≤1),
    |t_e| ≤ C_{N,p} (D/r_e)^(p−1)   (1<p<2).

Thus, for minimum pair separation δ>0, TV(μ_X)≤C_{N,p}(D/δ)^(p−1) when 1<p<2. The exponent p−1 is optimal for each N≥3 (taking at most N nodes); for N=2 both weights are exactly 1/2. This applies to every simultaneous or nested collision, not just a single added node. The same estimate controls the mass of either component obtained by cutting an MST edge, relative to the root mass. More generally the mass of any subset separated from its complement by ≥r is bounded by 1+(N−1)C_{N,p}(D/r)^(p−1) for p>1, and by C_N for p≤1.

**3. Sharp fixed-cardinality Hausdorff modulus.** If X,Y are nonempty finite sets of at most N points each, let D=diam(X∪Y), h=d_H(X,Y), β=min(p,2−p). Then

    |M_X−M_Y| + q_p(μ_X−μ_Y,μ_X−μ_Y)
       ≤ C_{N,p} D^(p−β) h^β.

At D=0 or h=0 both sides are interpreted as zero. For p≤1 the constant can be uniform in p, using the previous uniform inverse theorem. The power β is sharp for N≥3, even in dimension one and with D=1. The conclusion is about fixed bounded cardinality, not arbitrary-size nets or arbitrary compact-set Hausdorff continuity. In particular maximizers may have divergent total variation but still converge in the negative-type energy norm under collisions.

**4. Quantitative coarse mass convergence at a fixed finite limit.** Let Z be a fixed nonempty finite set; let X have at most N points and Hausdorff distance h to Z. For sufficiently small h, let π:X→Z take each point to its unique nearest center (if Z is a singleton this is automatic). Then

    TV(π_#μ_X−μ_Z) ≤ C_{Z,N,p} h^β,
    sup_{Lip_1(f)≤1} |∫ f d(μ_X−μ_Z)| ≤ C_{Z,N,p} h^β,

where f ranges over real Lipschitz functions on X∪Z. No lower bound on distances within the clusters is assumed.

## 1. Uniform coercivity in a minimum-spanning-tree basis

All N-point configurations isometrically embed in R^n, n=N−1; assume N≥2. Use Fourier transform fhat(ξ)=∫exp(−iξ·x)f(x)dx. For p∈(0,2) put

    J_(n,p)=∫_{R^n}(1−cos ξ_1)|ξ|^(−n−p)dξ.

This constant is positive and finite by the quadratic bound at zero and the bounded numerator at infinity. Scaling and orthogonal invariance give |x|^p=J_(n,p)^(-1)∫(1−cos(ξ·x))|ξ|^(−n−p)dξ. Therefore every mass-zero finite ν has

    q_p(ν,ν)=J_(n,p)^(-1)∫ |νhat(ξ)|² |ξ|^(−n−p)dξ.

It is positive definite: a zero integral forces the continuous Fourier transform to vanish everywhere, hence ν=0 by Fourier injectivity (or restrict to a generic line with distinct projected positions and use the Vandermonde system). This also proves existence and uniqueness of μ_X, by a strictly concave quadratic maximization on a finite-dimensional affine space, and stationarity E_p(μ_X,ζ)=0 on mass-zero ζ. Its potential is constant on X, equal to M_X. Consequently for every mass-one σ on X, M_X−E_p(σ,σ)=q_p(σ−μ_X,σ−μ_X).

The tree dipoles are a basis: removing edge e leaves two components S_e and its complement; orient S_e to contain the head. Every other edge has both endpoints on one side, so ν(S_e)=t_e. This proves independence, and there are |X|−1 vectors. The MST cut property gives |x−y|≥r_e whenever x∈S_e, y∉S_e; otherwise replacing e with xy decreases the tree length. Also every edge on the tree path from x to y has length ≤|x−y|, by the same replacement argument.

Fix once and for all a smooth bump φ on R^n with support in the open unit ball, φ(0)=1 and 0≤φ≤1. For a cut of scale r=r_e define

    F(z)=1−∏_{x∈S_e}(1−φ(2(z−x)/r)).

It is smooth and compactly supported, equals 1 at each S_e node and 0 at every complementary node. After dilation by r, the resulting function has support in a union of at most N radius-1/2 balls. Its derivatives of each fixed order have sup norms bounded solely by N,n and φ, by the product rule; thus all their L² norms of fixed order are uniformly bounded, regardless of the positions of the ball centers. For integer k≥(n+2)/2, Plancherel and |ξ|^(n+p)≤1+|ξ|^(2k) imply a bound on the weighted Fourier norm of the dilated function independent of p∈(0,2). Rescaling gives

    ∫|Fhat(ξ)|² |ξ|^(n+p)dξ ≤ K_N r^(−p).

By Fourier inversion, weighted Cauchy–Schwarz and the identity above,

    |t_e|²=|∫F dν|² ≤ (2π)^(-2n) J_(n,p) K_N r_e^(−p) q_p(ν,ν).

Write m=|X|−1, G_(ij)=q_p(d_i,d_j), R=diag(r_i), and B=R^(−p/2) G R^(−p/2). In the preceding bound take ν=Σ_i a_i r_i^(−p/2)d_i. Summing over i gives λ_min(B)≥c_(N,p)>0, uniformly in the configuration. The diagonal of B is identically 2. For 1≤p<2, polar integration with 1−cos t≤min(t²/2,2) gives J_(n,p)≤C_n/(2−p), so λ_min(B)≥c_N(2−p). Since λ_max(B)≥2 by its trace, we have

    det B ≥ 2[c_N(2−p)]^(m−1)       (1≤p<2).

For fixed p<1 the same argument gives a positive configuration-independent lower bound. This proof does not assume comparable edge lengths or nondegenerate limiting shapes.

## 2. Weighted inverse and sharp exponents

Write b_i=(f(head_i)−f(tail_i))/r_i^α, and let u_i=r_i^(p−α)t_i. The inverse equation becomes A u=b where

    A=R^(−α) G R^(α−p)
      =R^(p/2−α) B R^(α−p/2).

Thus det A=det B. We bound every entry of A without assuming comparable r_i,r_j.

For 0<p≤1, the metric |x−y|^p obeys the triangle inequality, so differencing either edge first gives |G_ij|≤2 min(r_i^p,r_j^p). For r_i≤r_j, |A_ij|≤2(r_i/r_j)^(p−α); for r_i≥r_j, |A_ij|≤2(r_j/r_i)^α. Both are ≤2 in the claimed range.

For 1<p<2, the gradient of K(z)=|z|^p is globally (p−1)-Hölder, with constant bounded independently of p in this interval. To see this, for z,z' with ℓ=|z−z'|, if either norm≤2ℓ, both norms≤3ℓ and the gradient difference is ≤2p(3ℓ)^(p−1). Otherwise the segment has norm≥ℓ, and its Hessian operator norm is at most pℓ^(p−2); the mean-value bound follows. This includes the gradient at zero defined as zero. Integrate the gradient difference along either oriented segment to get

    |G_ij|≤C min(r_i r_j^(p−1), r_j r_i^(p−1)).

For r_i≤r_j, |A_ij|≤C(r_i/r_j)^(1−α); for r_i≥r_j, |A_ij|≤C(r_j/r_i)^(1+α−p). Both are ≤C precisely throughout the asserted interval p−1≤α≤1. Hence Cramer's rule, bounding each cofactor by (m−1)! times the uniform entry bound to power m−1, proves ||u||∞≤C_(N,p)||b||∞. The determinant estimate yields the stated (2−p)^(−(N−2)) upper factor for 1<p<2 (absorb the finitely many m≤N−1 into C_N). This dependence on p is only an upper bound, not claimed sharp.

For completeness, uniformity at p↓0 follows from the earlier all-p fixed-cardinality inverse bound in the linked collision proof, §3. Apply that theorem at α=p: any b with ||b||∞≤1 defines f by its tree increments r_i^p b_i, and the MST path property gives Lip_p(f)≤m. Therefore ||A_p^(-1)||∞ is bounded uniformly in p and configurations: its components are cut masses of the mass-zero inverse, bounded by its total variation. All eigenvalues of A_p^(-1) have modulus at most its operator norm, so det A_p is uniformly bounded away from zero. Since det A_α=det A_p, the uniform entry bounds and Cramer's rule prove uniformity for every 0<α≤p. The new fixed-p theorem above does not rely on this prior compactness proof.

For two nodes, q(d,d)=2r^p, and f increments r^α force t=r^(α−p)/2, proving exact exponent sharpness. For 1<p<2 and 0<α<p−1 consider X={0,ε,1} with consecutive oriented edges, a=ε^p, b=(1−ε)^p, c=1−b−a. Then G has diagonal 2a,2b and off-diagonal c. Data f(0)=f(1)=0, f(ε)=ε^α have uniformly bounded Lip_α, and the long-edge coefficient is

    t_long=−(2a+c) ε^α/(4ab−c²)
          ∼−(p/4) ε^(1+α−p).

Here c∼pε, a=o(ε), c²=o(a), b→1. The long edge has length→1, yet the coefficient diverges. This proves the claimed threshold obstruction.

For the equilibrium take ν=μ_X−δ_o, so its forcing f(x)=|x−o|^p. For p≤1 this has Lip_p≤1. For p>1 it has Lip_1≤p D^(p−1) by the mean-value estimate. Apply the inverse theorem. TV(δ_o+Σt_e d_e)≤1+2Σ|t_e|. For an arbitrary cut of gap r, only edges crossing the cut contribute to its signed mass, each has length≥r; this gives the general cut statement.

## 3. Hausdorff estimate including arbitrarily hierarchical collisions

Work on U=X∪Y, with the same q form for all measures extended by zero. Write μ_U=δ_o+Σ_e t_e d_e in an MST of U and use Theorem 2 with cardinality ≤2N. Let h=d_H(X,Y)>0. Keep just the edges of length≤h, obtaining a forest. Each component contains a point of X: for each vertex u∈U there is some x∈X with distance≤h, and the MST path property puts the entire u-to-x path in the forest. Select a representative of X in each component and let π:U→X send the component to that representative. This gives |u−π(u)|≤(2N−1)h. For an edge of length≤h, π_#d_e=0. For a longer edge, q-norm triangle inequality gives

    ||d_e−π_#d_e||_q ≤ ||δ_head−δ_π(head)||_q
                        + ||δ_tail−δ_π(tail)||_q
                      ≤ 2√2[(2N−1)h]^(p/2),

since ||δ_x−δ_y||_q=√2|x−y|^(p/2). The root difference obeys the same bound without factor 2.

For p≤1 all t_e are bounded, so the short edges contribute at most C h^(p/2) to ||μ_U−π_#μ_U||_q, and so do the long edges and root. For p>1 the short edges contribute at most

    Σ_(r_e≤h) C D^(p−1) r_e^(1−p/2)
          ≤ C_(N,p) D^(p−1) h^(1−p/2).

On the long edges |t_e|≤C(D/h)^(p−1), so their contribution has the same upper bound. The root term O(h^(p/2)) is also no larger than this bound because h≤D. Squaring proves

    q_p(μ_U−π_#μ_U,μ_U−π_#μ_U) ≤ C_(N,p) D^(p−β) h^β.

The pushforward has mass one and is supported on X. Maximality and the square identity in §1 give

    0≤M_U−M_X=q_p(μ_U−μ_X,μ_U−μ_X)
               ≤M_U−E_p(π_#μ_U,π_#μ_U)
               =q_p(μ_U−π_#μ_U,μ_U−π_#μ_U).

Repeat for Y; take the maximum of the two deficits to bound |M_X−M_Y|, and use the q-norm triangle inequality to bound q_p(μ_X−μ_Y). This proves Theorem 3. Neither the number of scales nor the ratio of the minimum separation to h appears.

Sharpness: compare X={0,1} and Y={0,ε,1} for p≠1, 0<ε<1/2. Their Hausdorff distance is ε and diameter is one. Put a=ε^p, b=(1−ε)^p. The new-node weight is

    t=(a+b−1)/(4a−(a+1−b)^2).

Indeed project δ_ε−δ_0 orthogonally to the complement of δ_1−δ_0 in the q form: its projected squared norm is 2a−(a+1−b)^2/2, and its forcing against μ_X=(δ_0+δ_1)/2 is (a+b−1)/2. The gain is t(a+b−1)/2. For p<1, t→1/4 and the gain is ∼ε^p/8. For p>1, t∼−(p/4) ε^(1−p) and gain ∼(p²/8)ε^(2−p). Projection back onto the old edge has coefficient O(ε|t|)=o(1) for p>1, hence TV(μ_Y)∼(p/2) ε^(1−p); this also establishes the sharpness of Theorem 2. At p=1 take X={0,1}, Y={0,1−ε}; M_X−M_Y=ε/2 and the union has diameter one. All examples have ≤3 points and the claimed powers cannot be increased.

## 4. Quantitative convergence of coarse masses and Lipschitz testing

Fix Z. If |Z|≥2 let σ be its minimum separation and take 0<h<σ/5, also h≤1; otherwise take h≤1. For each z∈Z, the X cluster π^(-1)(z) is nonempty by Hausdorff distance. All its pair distances are ≤2h, whereas all intercluster distances are ≥σ−2h>2h. The MST path property implies that the restriction of any MST of X to each cluster is connected (paths joining same-cluster points have edge lengths≤2h), and the contracted tree on clusters has exactly |Z|−1 edges. For a singleton Z the entire tree is one cluster.

Expand μ_X in its rooted tree flows. For intracluster edges the pushforward dipole is zero, while for intercluster edges the coefficients are bounded uniformly in h by Theorem 2 and the positive lower bound σ−2h on their lengths. The diameter of X stays bounded by diam Z+2h. For every real 1-Lipschitz f on X∪Z,

    |∫ f d(μ_X−π_#μ_X)|
      ≤ h + Σ_intra |t_e| r_e + Σ_inter 2h|t_e|
      ≤ C_(Z,N,p) h^β.

For the last inequality, intracluster coefficients give O(h) if p≤1 and O(h^(2−p)) if p>1. The signed difference has zero mass, so no bound on the additive constant of f is needed.

Now for each z choose x_z∈X in its cluster. The potential at x_z from μ_X differs from that at z from π_#μ_X by O(h^β): the root and intercluster terms have bounded coefficients, and moving endpoints and observation point by ≤h costs O(h^p) for p≤1 by the metric triangle inequality, or O(h) for p>1 by bounded gradient on the fixed bounded region. For intracluster edges, which vanish after pushforward, the original potential is bounded in absolute value by |t_e| r_e^p if p≤1, or C|t_e|r_e if p>1, again O(h^β) per edge. There are fewer than N edges, so the estimate is uniform over z and over all internal scales. It follows that the potential of π_#μ_X is constant up to O(h^β) on Z, because the exact potential of μ_X is constant on X. The difference η=π_#μ_X−μ_Z has mass zero, and its q-equation on the fixed finite Z has forcing of sup norm O(h^β) modulo a constant. Inverting its fixed positive definite Gram matrix gives TV(η)≤C_(Z,N,p)h^β. For a singleton Z, η=0 identically. Finally normalize any Lipschitz test by f(z_0)=0; its sup norm on Z is at most diam Z. Combining with the preceding transport estimate proves Theorem 4.

## Status and next obligations

This resolves the fixed-N upper exponent from the earlier collision dichotomy and establishes uniform all-configuration continuity at fixed N. It does not resolve the growing-cardinality dependence on N, the sharp (2−p) factor, or the general Lipschitz-domain continuum lower TV exponent. The full analytic proof is supplied, not a numerical inference. The inputs (MST cut property, Fourier characterization of negative type, elementary Cramer bounds) are classical; the cut-sensitive inverse, endpoint Hölder threshold and fixed-cardinality stability conclusions are the claims for independent review. A bounded external search on 6 Dec 2026 for distance-power matrix inverse, minimum spanning tree, signed energy, and microscopic weighting yielded related Roff–Willerton, *The microscopic weighting on a metric space*, arXiv:2607.05349, and ordinary tree-metric distance-matrix inverses; no exact matching Euclidean edgewise theorem was located. This is not exhaustive novelty certification. No Lean formalization of this proof or independent review is claimed.
