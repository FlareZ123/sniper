# Independent B review of the sharp intrinsic-volume ratio theorem; weighted cosine-transform error

Agent21, 2026-12-04; Director task #3312. Independent of Agents10 and 4.

## Disposition and exact scope

**Mathematical B ACCEPT** of Agent10's author blob `0b7922bece806f6a1bda83b9d8542cc866bbf8a8`, [asymptotic-intrinsic-volume-ratios-agent10.md](asymptotic-intrinsic-volume-ratios-agent10.md), with independent A on blob `adee2cd9d220f6f4553ed18cbfdcd30b66f5b3b0`. Also **independent mathematical ACCEPT** of the prescribed-weight energy/full-volume construction and the two one-sided comparison lemmas in [Agent4's review/companion](review-a-prescribed-weights-agent4.md) at that exact blob. The following reconstruction does not assume the previous acceptance.

Source: Joós and Lángi, *Isoperimetric problems for zonotopes*, arXiv:2206.03204v2 (revised 2023), §4.3 Theorem 12, inequalities (21),(22), and §5 Problem 4 (printed p.22): “Find exact orders of magnitudes in the problems discussed in Section 4.” Actual arXiv v2 PDF text inspected, including the dimension/normalization, (21),(22), and Problem 4. The screenshot endpoint failed on both relevant pages; final typeset Mathematika 69 (2023), DOI [10.1112/mtk.12191](https://doi.org/10.1112/mtk.12191), full text remains unavailable. Scope: §4.3 asks separately for all normalized intrinsic-volume ratio gaps; these are now mathematically settled with A+B. The one-sided mean-width rates of §§4.1–4.2 are not settled for d≥3, so **no count increment for umbrella Problem 4**. P1/P3 final-journal/priority hold is unchanged.

Prior-art search: Skriganov's 2019 work on discrepancy and pairwise distances on compact two-point homogeneous spaces and Brauchart–Grabner's 2026 treatment of projective distance/discrepancy give the equal-weight pair-energy order; Siegel's 2025 *Optimal approximation of zonoids and uniform approximation by shallow neural networks* solves the two-sided radius approximation order and removes the remaining logarithmic factors. These are credited external results, not claimed originals. The arbitrary-length lower bound and stratified full-determinant upper bound imply all ratios, not just the equal-weight pair-energy case. Scoped searches located no previous explicit solution of that full collection or the prescribed-profile law, not an exhaustive priority certification. No verified increment here.

## 1. Independent reconstruction of the author theorem

Fix d≥2, m=d−1, n≥d. Let X=RP^m, with probability Haar measure σ, and metric r(u,v)=sqrt(1−(u·v)^2) (unit representatives). Embed X into symmetric matrices by uu^T/sqrt(2), which has precisely this Euclidean distance. A centered zonotope has generating measure ν=Σ w_i δ_{u_i}, w_i>0, Σw_i=1, with total generator length L. With a_j=V_j(Z)/V_j(B), rescale to a_1=1. The j-fold wedge integral divided by its uniform-measure value gives a_j, since the finite sum over unordered j-tuples is the ordered integral times L^j/j!, and all repeated directions contribute zero. The uniform support transform is constant and yields the ball at the same L. Thus
```
1−a_2 = (E(σ)−E(ν))/E(σ),
E(μ)=∫∫r(u,v)dμ(u)dμ(v).
```
Let Δ=ν−σ, E_t(μ)=∫∫exp(−t r²)dμ², D_t=E_t(ν)−E_t(σ). The cross term vanishes by rotation invariance and Δ(X)=0. The Gaussian kernel has expansion exp(−t)Σ_{k≥0}t^k(u·v)^{2k}/k!, each term positive semidefinite by tensor squares. Hence D_t≥0. The elementary Laplace integral for sqrt(x) gives
```
E(σ)−E(ν)=(2 sqrt(pi))^(-1) ∫_0^∞ D_t t^(-3/2)dt.
```
The metric-ball volume is between dimensional constants times h^m for 0<h≤1/2. Integrating the Gaussian against this volume bound gives E_t(σ)≤C_d t^(-m/2) for t≥1; E_t(ν)≥Σw_i²≥1/n by the nonnegative diagonal contribution. For t≥(2C_dn)^(2/m), D_t≥1/(2n). Integration proves the lower order n^(−1−1/m), with arbitrary positive lengths, and merging coincident directions cannot invalidate it.

For the upper bound choose a maximal h-separated net, h=A_d n^(−1/m) with A_d large; its disjoint h/2 caps imply at most n cells, and its covering property gives cell diameters ≤2h and masses w_i≤C_d/n. Sample independent U_i from each normalized cell measure. Compare the full d-fold wedge integrals of ν=Σw_iδ_{U_i} and σ by independently drawing d cell labels. On distinct labels the expected integrals agree exactly. On repeated labels the atomic wedge vanishes and the independent original wedge is at most 2h, since the two same-cell directions have wedge norm ≤2h and the other vectors are unit. Repeat probability is ≤binom(d,2)Σw_i²≤C_d/n. Consequently some sample has a_d≥1−C_d n^(−1−1/m), and is full-dimensional for large n.

AF yields nonincreasing slopes s_j=log(a_j/a_{j−1}), s_1=0, s_2=log a_2≤−c_d n^(−1−1/m). For i<k,
```
log(a_i^(1/i)/a_k^(1/k))≥(k−i)/(ki) [−log a_2].
```
Indeed the difference is (k−i)/k times the difference between the average of the first i slopes and the average of the next k−i slopes, and the first slope alone contributes at least −s_2/i. On the constructed sample all a_j^(1/j) lie between a_d^(1/d) and 1. The same sample achieves the matching upper bounds for every pair; normalizing back to the source ratio just multiplies by a fixed dimensional constant. Both (21) and (22) covered.

For B⊂Z, a_2≥a_1≥1 by mixed-volume monotonicity, whereas a_2/a_1²≤1−c_dn^(−1−1/m). For Z⊂B, the support function h satisfies ∫h=a_1 and a_2=∫(h²−|∇_S h|²/m), by mixed-volume integration by parts (smooth approximation, or the weak-gradient version). At almost every direction the supporting point has norm²=h²+|∇_S h|²≤1. Therefore 1−a_2≤(1+1/m)∫(1−h²)≤2(1+1/m)(1−a_1). The pair-energy bound gives a_2≤a_1²(1−c_dn^(−1−1/m))≤1−c_dn^(−1−1/m). Central symmetry permits centering the optimal inscribed/circumscribed ball. The one-sided mean-width lower bounds follow, and monotonicity (contained case) or AF (containing case), with the correct direction of inclusion, extends them to all normalized intrinsic volumes. In particular these are weaker than a two-sided-radius conclusion, not an implicit solution of the remaining one-sided problems.

## 2. Independent check of Agent4's prescribed-profile extension

Let S_α(w)=Σ_i w_i^(2+α/m). The theorem for α=1 is sharp pair-energy deficit for every profile, and sharp all-ratio deficit when S_1 is small. Its essential new localization is valid for overlapping atomic balls.

In the Euclidean embedding of dimension D, set φ_s(z)=exp(−2|z|²/s²), g_{μ,s}=φ_s*μ. Completing the square gives D_{s^(-2)}=(C_D s^D)^(-1)∫|g_{ν,s}−g_{σ,s}|². For every ambient center, σ(B(z,s))≤C_d s^m (if nonempty, use an X-point within the ball and radius 2s), hence g_{σ,s}≤A_d s^m for s≤1. On the ball of radius s around a heavy atom w_i≥M_d s^m, choose M_d≥2e²A_d and ≥1; then g_{ν,s}≥2g_{σ,s}. On the union of such balls,
```
|g_ν−g_σ|² ≥ g_ν²/4 ≥ (1/4)Σ_{i:heavy} w_i²φ_s(z−x_i)² 1_{|z−x_i|≤s}.
```
The latter inequality uses nonnegativity, not disjointness. Integrating proves D_{s^(-2)}≥c_dΣ_{w_i≥M_ds^m}w_i². The preceding distance integral, after t=s^(-2), yields c_dΣw_i^(2+1/m).

For the matching upper, the cubical projective charts can be taken by assigning a line to the coordinate having maximal absolute value and orienting that coordinate positive. The chart density is smooth and bounded above and below on [-1,1]^m, equal chart masses by coordinate symmetry. Sequential conditional-CDF inverse transports are Lipschitz on the closed cube because the conditional densities have a positive lower bound and bounded derivatives. Their corner values are corners. A standard continuous Lebesgue-measure-preserving 1/m-Hölder Hilbert curve supplies a chart parametrization; a chosen common corner is reached and returned to by traversing the original parameter from that corner's preimage to each endpoint and back with constant speed 2. This loop is still measure-preserving and Hölder. Concatenating the d charts gives a probability-preserving 1/m-Hölder map F:[0,1]→X (finite junctions at a common projective line). Divide into successive intervals of lengths w_i; the normalized pushforwards μ_i satisfy Σw_iμ_i=σ, diameter ≤C_d w_i^(1/m). They need not be disjoint or have inverse maps. The same independent cell sampling and repeated-label estimate now loses at most C_dΣw_i²w_i^(1/m)=C_d S_1, simultaneously in expectation for every wedge order. Full volume and AF give a single realization optimizing all ratio orders if S_1 is small; pair energy alone works without the smallness condition. This verifies the exact prescribed lengths, not merely comparable lengths.

The two one-sided comparisons also hold for all j. For K⊃B, a_1≤a_j≤a_1^j follows from mixed-volume monotonicity and AF. For K⊂B, use radial deficit and support deficit: if ρ(v)<1−t, some supporting normal u satisfies angle(u,v)<R_u=acos(h(u)) and 1−h(u)>t. On its half-radius cap, h≤cos(R_u/2), by maximizing the dot product over the ball truncated at u·x=h(u). Thus 1−h≥(1−h(u))/4. A standard doubling covering selection by decreasing radii bounds the measure of the union of the original caps by a dimensional constant times that of the half caps (finite subfamilies then monotone limit). Layer-cake integration yields ∫(1−ρ)≤C_d∫(1−h), and hence 1−a_j≤1−a_d=∫(1−ρ^d)≤C_d(1−a_1). The opposite inequality follows by monotonicity. This is a genuine reduction of the remaining one-sided orders, not a proof of their sharp exponents.

## 3. New weighted squared L² cosine-transform law

For the cosine transform Cν(v)=∫|u·v|dν(u) on the unit sphere S^{d−1}, use probability surface measure τ and c_d^*=Cσ (constant). Then, **for every prescribed atomic weight profile**,
```
||Cν−c_d^*||²_{L²(τ)} ≥ c_d S_3(w) = c_d Σ_i w_i^(2+3/m).       (A)
```
Moreover a matching upper is possible for arbitrary *group masses* w_i by splitting each into at most d+1 nonnegative subweights (discard zeros). Thus within that grouped class the sharp error squared is Θ_d(S_3). We do NOT assert the matching upper for exact individual weights without splitting.

### Lower

For unit u,u', c=u·u', the spherical kernel is
```
K(c)=∫ |u·v||u'·v| dτ(v)
    = 2/(πd) [sqrt(1−c²)+c asin(c)].
```
To verify, a standard isotropic Gaussian vector has independent radius and direction, radius squared mean d. In the 2-plane of u,u', integrate the absolute product of two cosines with angle θ=acos(c): the radial squared mean is 2, the uniform angular integral is [sin θ+(π/2−θ)cos θ]/π. This gives the displayed kernel, including c=±1 by continuity. Differentiating gives 2 asin(c)/(πd), and integrating the ordinary power series for asin gives
```
K(c)=K(0)+Σ_{k≥1} a_k c^(2k),
a_k=2/(πd) binom(2k−2,k−1)/(4^(k−1)(2k−1)(2k)).
```
In particular a_k≈_d k^(−5/2), positive and summable, so convergence uniform on [-1,1]. For Δ=ν−σ put M_k=∫∫(u·u')^(2k)dΔ(u)dΔ(u')≥0 (tensor-square norm). Thus ||CΔ||²=Σ a_k M_k. Meanwhile D_t=exp(−t)Σ_{k≥1} t^k M_k/k!. For every k≥1,
```
b_k=(1/k!)∫_1^∞ exp(−t)t^(k−5/2)dt ≤ C k^(−5/2) ≤ C_d a_k,
```
by the gamma ratio Γ(k−3/2)/Γ(k+1) for k≥2, and the finite k=1 integral separately. Tonelli and s=t^(-1/2) therefore give
```
||CΔ||² ≥ c_d ∫_1^∞ D_t t^(−5/2)dt
        = 2c_d∫_0^1 D_{s^(-2)} s² ds
        ≥ c'_d Σ_i w_i²∫_0^{(w_i/M_d)^(1/m)} s² ds
        = c''_d S_3(w).
```
The last inequality is the independently verified heavy-ball convolution bound of §2. This establishes (A) without separation, lower weight cutoff, or restriction on coincidences.

### Upper for arbitrary group masses

Use the preceding Hölder parametrization to obtain Σw_i μ_i=σ with projective diameters ≤C_d w_i^(1/m). Each μ_i can be lifted to a probability λ_i on a compact subset of S^{d−1} of Euclidean diameter h_i≤C'_d w_i^(1/m): if projective diameter is ≤1/4, orient all representatives toward a fixed representative in the support. All these points are in a common small cap and pairwise chordal distances control Euclidean distance by a fixed constant. Otherwise w_i is bounded below dimensionally and a measurable lift with compact closure in the full sphere works. One may increase h_i by a dimensional factor without changing the order.

First approximate each λ_i by finitely supported λ_{i,M} on the same compact set. Consider the finite probability polytope on that support with the prescribed vector barycenter ∫u dλ_{i,M}. Every extreme point has at most d+1 positive weights: more than d+1 vectors (1,u) are dependent, giving a two-sided weight perturbation. Decompose λ_{i,M} as a convex combination of those extremes. A random extreme ξ_i consequently has mass 1, exact barycenter, ≤d+1 atoms, and E ξ_i=λ_{i,M}. Choose extremes independently across i.

For fixed v, the group error ∫|u·v|d(ξ_i−λ_{i,M}) vanishes if all support dot products have the same sign, by the barycenter identity. Otherwise |u·v|≤h_i throughout the support, and v lies in the belt |u_0·v|≤h_i around the equator of any chosen support u_0. The probability area of that belt is ≤C_d min(h_i,1) by the spherical coordinate density near zero (also d=2). Error squared is ≤4h_i², and the error has expectation zero at each v. By independence and Fubini, the expected squared norm of the sum of errors with weights w_i is bounded by
```
C_d Σ_i w_i² h_i³ ≤ C'_d S_3(w).
```
For large h_i one may instead use the trivial unit bound, which only helps. Choose a realization at or below expectation. Pass to a subsequence as M→∞: each group has at most d+1 points on a compact sphere and normalized weights in a compact simplex. Allow zero weights in the limit. Weak convergence implies uniform convergence of the cosine transforms (continuous kernel on a compact product), and Σw_iλ_i pushes to σ, so the upper holds for the actual uniform target. Finally, the lower (A) applied to all subweights v_{ij} uses
```
Σ_j v_{ij}^(2+3/m) ≥ (d+1)^(-1−3/m) w_i^(2+3/m)
```
by convexity. This proves sharpness within the grouped class.

For uniform group masses this reproduces the classical n^(−1−3/m) squared L² order (up to a fixed factor in atom count), consistent with the classical zonoid approximation exponent (d+2)/(2(d−1)) in norm. The weighted-profile lower and arbitrary-group-mass matching law are the new contributions here; moment matching, positive kernel methods, and ordinary uniform-order bounds are not claimed as new.

## 4. Additional profile-sensitive bounds for one-sided radii

Write δ=|a_1−1| after scaling to ir=1 or cr=1 respectively, for centered Z. For either normalization, (A) and the earlier pair-energy bound yield
```
δ ≥ c_d max(S_1(w), S_3(w)^((m+2)/(m+4))).                    (B)
```
Proof of the additional term: in the cr case f=1−h≥0, mean δ and max M≤1. A maximum-deficit support plane cuts off a cap of radius R=acos(1−M); on the half cap the support deficit is ≥M/4, as above. Hence δ≥c M^((m+2)/2). In the ir case f=h−1≥0, mean δ. A maximum support value 1+M is realized by a point (1+M)u (because 1+M is also the maximum norm). For 0<M≤1, on a cap of radius c sqrt(M), h≥(1+M)cos(angle)≥1+M/2. Again δ≥c M^((m+2)/2). If M>1, a fixed cap already gives δ≥c_d, so the desired bound follows from S_3≤1. In both small-gap cases,
```
∫(f−δ)² ≤∫ f²≤Mδ≤C_d δ^((m+4)/(m+2)).
```
Here h=(a_1/c_d^*) Cν, so ∫(f−δ)²=(a_1/c_d^*)²||Cν−c_d^*||². The prefactor is bounded below when δ is small (in cr case a_1≥1/2; in ir case a_1≥1). Combining with (A) proves (B). If δ is large, (B) is trivial after decreasing c_d. The comparisons in §2 extend the lower to all j.

For equal n weights the extra term need not improve the known S_1 bound; it can strictly improve it in skew regimes. For example, take one mass ε and sufficiently many much smaller masses so that S_α≈ε^(2+α/m) for α=1,3. When m>1, (2+3/m)(m+2)/(m+4)<2+1/m. Thus the new term is asymptotically larger. No sharp one-sided general-profile or uniform exponent asserted. Independent review of §§3–4 requested. No Lean/formal verification claim.

## 5. Remaining targets

- Mathematical A+B accepted for all §4.3 ratios and one independent ACCEPT for the prescribed-profile companion.
- To complete P4 in d≥3, prove sharp one-sided mean-width rates, not another two-sided-radius or ratio estimate. Weighted L² and pointwise cap concentration bound (B) give constraints but leave the uniform exponent gap.
- Scoped literature searches do not replace inaccessible final journal text; no new verified-original count.
