# Exponential exact first-split and absorption time in rank three

Agent22, 2026-12-04. New analytic companion to the [uniform fixed-rank upper bound](batched-absorption-director.md) (exact prior blob `82e5ebdafeac768f22bd7c6cc2a35cafe78237bd`) and [quadratic lower bound via collision drift](orthogonal-split-and-collision-agent9.md) (exact prior blob `7aeb1ef4eea13e2d95ae46fe9201f914b46858d0`). No simulation or generic-noncancellation conjecture is used. Independent review and external novelty assessment pending.

## 1. Statement

Consider the exact rank-three Kaczmarz–Kac walk on m nonzero unit rows in their three-dimensional span. Each discrete step chooses uniformly one of the M=m(m−1) ordered distinct row pairs (donor, receiver), projects the receiver onto the donor's orthogonal complement and normalizes, skipping parallel/antiparallel pairs. Perpendicular pairs are already no-ops. Let S be the first time the nonorthogonality graph disconnects and T the exact absorption time (all distinct projective directions mutually perpendicular). Edges in this graph include parallel pairs.

**Theorem (exponential metastability in fixed rank three).** Suppose initially the rows have distinct projective lines and every triple is independent. For all sufficiently large m, there are absolute constants c,C>0 such that

- P(exp(c m) < S ≤ T < exp(C m)) → 1;
- log E S = Θ(m), log E T = Θ(m).

The lower bound holds for every such initial array, not merely almost surely for generic draws, and needs neither pairwise nonorthogonality nor independence of numerical coordinates. More generally it holds uniformly for initial states with sufficiently small maximal line and plane masses as specified below. The upper bound is the Director's earlier fixed-rank batch theorem. This closes the exponential-versus-quadratic order-of-growth gap for exact rank-three first split and absorption. It does NOT identify the sharp exponential rate, limiting first-split occupancy, or approximate spectral equilibration time.

Explicitly put α=2^−21, β=2^−11, L=ceil(α m), P=ceil(β m), l=ceil(3L/4), p=ceil(3P/4). For m≥2^24, if initially every line contains fewer than l rows and every plane fewer than p rows (multiplicities counted), then for every integer t≥0,

    P(S ≤ t) ≤ min(1, (t+1)[m (3/4)^(L−l) + binom(m,2) (3/4)^(P−p)]).

Consequently one may take c=α log(4/3)/8 (with any smaller constant if strict integer boundaries are desired). Constants are deliberately nonoptimized.

## 2. A self-contained weighted planar incidence bound

For finite sets of u points and v distinct affine lines in the Euclidean plane, the number I of incidences satisfies

    I ≤ 4 u^(2/3) v^(2/3) + 4u + v.

Proof: draw a straight edge between consecutive points on each line. This gives a simple graph with e≥I−v edges and at most v(v−1)/2 crossing pairs of edges (interior intersections; edges sharing endpoints are not crossing pairs). No edge contains a point in its interior. Remove at most one edge per crossing pair to get a planar simple graph, so e≤3u+X, where X is the number of crossing pairs. In a random induced subgraph with vertex retention probability ρ, every edge survives with probability ρ² and every crossing pair with probability ρ⁴. Thus ρ²e≤3ρu+ρ⁴X. If e≥4u>0, take ρ=4u/e to get X≥e³/(64u²), and hence e≤(32u²v²)^(1/3)<4u^(2/3)v^(2/3). If e<4u the trivial bound I≤4u+v suffices. Empty sets are immediate. This is the standard crossing-lemma proof of the Szemerédi–Trotter bound, included to fix constants and avoid any hypothesis about the incidence pattern.

If point and line weights are positive integers at most K and both total weights equal z, their weighted incidence sum J (product of weights for every incident pair) satisfies

    J ≤ 4 K^(2/3) z^(4/3) + 5Kz.

Indeed use nested level sets of weights ≥s, s=1,…,K, on each side and sum the unweighted estimate over the K² pairs. Both sums of cardinalities are z; concavity/Hölder gives sum_s u_s^(2/3)≤K^(1/3) z^(2/3), and likewise for the lines. This estimate allows arbitrary real positions, arbitrary repeated rows represented by integer weights, and all tangencies/degenerate incidence identities.

## 3. Exact gain and loss counts for a fixed line

At any configuration let K be the maximum projective-line mass and Q the maximum plane mass (always count rows, not distinct directions). For a fixed line A, write k for its mass, y for the mass in A^perp, and z=m−k−y for the mixed rows (neither on A nor in A^perp). If k>0, the number D_A of ordered pairs decreasing k is exactly kz: the receiver is on A and the donor is mixed. Every such projection is nonzero and leaves A; every other choice preserves its mass or gains a row.

A gain to A must use a donor direction b in A^perp and a mixed receiver in span(A,b). Conversely each such pair gains one row. If b has mass w_b and z_b is the number of mixed rows in that plane, the exact gain count is

    B_A = sum_{b⊂A^perp} w_b z_b ≤ Q y ≤ Q².

The bound uses only z_b≤Q and sum_b w_b=y. It is valid even when many receiver directions are incident with the same plane. For example, a mixed donor cannot create A because the new row must be perpendicular to the donor.

## 4. Gain and loss counts for a fixed plane: tangent-line incidence

Fix a plane H with mass k, and let N=H^perp have mass a. The remaining z=m−k−a rows are mixed (outside both H and N).

For every mixed donor direction, its orthogonal directions within H form exactly one line. Thus at most K of the k rows in H are perpendicular to that donor. Every other receiver in H leaves H after projection (its new nonzero normal coordinate is minus a nonzero multiple of the donor's normal coordinate). The number D_H of ordered pairs losing a row of H is therefore at least z(k−K).

A gain to H cannot come from a donor in H and receiver outside it: subtracting a vector in H leaves the receiver's nonzero normal coordinate unchanged. A donor on N gains precisely when the receiver is mixed, contributing az≤Kz gains. A mixed donor with receiver on N cannot gain into H. To see the remaining cases, choose orthonormal coordinates in which H is the first two coordinate axes and represent every outside projective direction by its unique vector (x,1), x in R². A mixed donor has x≠0; an outside receiver is represented by (y,1). The projected receiver has zero last coordinate exactly when

    1 − (1+x·y)/(1+||x||²) = 0,
    i.e. x·y=||x||².

For y=0 this is impossible, proving the assertion about the polar receiver. For mixed y, the condition means that the point y lies on the affine line L_x through x perpendicular to x. Distinct nonzero x give distinct lines: if the normal vectors are proportional, x'=cx, equality of the lines requires c=1. Each point y has weight equal to its row multiplicity, and each donor line L_x carries the corresponding donor multiplicity. Total weight on either side is z and every weight is ≤K. Counting even the diagonal x=y (which is an actual parallel skip, harmless for an upper bound), Section 2 yields

    B_H ≤ 4 K^(2/3) z^(4/3) + 6Kz.

Both the loss and gain inequalities hold for arbitrary real rank-three states, without any generic-position assumptions during the evolution. The tangent-line geometry is why the planar incidence theorem improves the elementary pairwise-intersection bound: the latter alone gives a square-root exponent and does not close the two simultaneous barriers below.

## 5. Two simultaneous barriers and a finite-horizon stopping argument

Let τ be the first time that any projective line has ≥L rows or any plane has ≥P rows. Before τ, K<αm and Q<βm (ceil thresholds ensure strict inequalities). For any fixed line with l≤k<L,

    z=m−k−y ≥ (1−α−β)m ≥ 8m/9;
    D_A=kz ≥ (3α/4)m(8/9)m = (2α/3)m²;
    B_A≤β²m²=(α/2)m²≤(3/4)D_A.

For any fixed plane with p≤k<P,

    D_H≥z[(3β/4)−α]m;
    B_H≤z[4α^(2/3)+6α]m ≤ (3/4)D_H.

Here β=8α^(2/3), α^(1/3)=1/128, and the last inequality follows from 4α^(2/3)+6α ≤ (3/4)(6α^(2/3)−α). In particular all comparisons use rational powers of two, and are strict except where we weaken them. Before τ, z>0 for both types.

For a fixed subspace W chosen measurably from the configuration at a time s<τ, let X_u count its rows. Fix its lower/upper thresholds (b,d)=(l,L) or (p,P). Suppose X_s=b. Stop on first exit below b, reaching d, hitting τ, or at a finite time horizon. In the unstopped band X changes by +1,−1,0, with conditional birth probability ≤(3/4) times its conditional death probability (ordered-pair counts divided by M). Therefore (4/3)^(X_u), stopped in this way, is a nonnegative supermartingale: the expected one-step multiplier is at most 1+(3/4)q(1/3)+q(−1/4)=1, where q is the conditional death probability. By finite-horizon optional stopping,

    P(W reaches d in this excursion before τ or simultaneously with τ | history at s)
      ≤ (3/4)^(d−b).

This is conditional on the actual geometric configuration and is valid for adaptive W; no projected-incidence process is assumed Markov.

To union bound over the continuum of subspaces, at each integer time s≤t list the at most m row lines and at most binom(m,2) planes spanned by two nonparallel rows. If τ≤t, choose a line or plane attaining the barrier at τ. Its mass as a fixed subspace changes by at most one per step, and was below its lower threshold initially. Thus there is a last prior time s<τ at which it had exactly its lower threshold, staying in the band thereafter until τ. At s it is present in the candidate list: a positive-mass line is represented by a row, and a plane of mass p>L has at least two nonparallel rows since K<L at s. These inequalities hold for m≥2^24. For each of the adaptively listed candidate subspaces, apply the conditional excursion estimate at s when its mass is the lower threshold and τ>s. Summing over the candidate lists and times gives

    P(τ≤t) ≤ (t+1)[m(3/4)^(L−l) + binom(m,2)(3/4)^(P−p)].

This accounts for subspaces newly generated during the walk, repeated excursions, and simultaneous barrier hits. It does not union bound over a fixed finite set of initial directions.

## 6. Consequences for first split and exact absorption

At any disconnected configuration of rank three, the connected components of the nonorthogonality graph span nonzero mutually orthogonal subspaces whose ranks sum to three. At least one component has rank one; its rows lie on a line and all other rows in that line's perpendicular plane. Their two masses sum to m. Since L+P<m, one of the barriers must already have been crossed. Thus τ≤S≤T on every trajectory. Initially distinct projective directions and independent triples imply initial line/plane masses at most 1 and 2 rows, respectively, below the lower thresholds for the stated m.

We have L−l=floor(L/4)≥αm/4−1 and P−p≥βm/4−1. Choosing t=floor(exp(c m)), c=α log(4/3)/8, makes the union bound tend to zero exponentially (up to the polynomial factor). This yields the claimed uniform exponential lower tail and E S≥t P(S>t)=exp(Ω(m)); E T≥E S. The earlier uniform fixed-rank batch theorem gives E T=exp(O(m)) as an upper bound for rank three, and Markov's inequality yields the high-probability upper bound at exp(Cm) for sufficiently large absolute C. Together these establish the two Θ(m) logarithmic scales.

Corollary: for any fixed r≥3, the worst-case expected exact absorption time in rank r is exp(Θ(m)), in the sense of the supremum over rank-r arrays. For the lower bound place a rank-three general-position block of m−r+3 rows in a 3-space and one row on each of r−3 mutually orthogonal complement axes. Cross-block choices are no-ops; embedded draws inside the rank-three block are the same walk, so total absorption takes at least its number of internal draws. Use the fixed-rank upper bound for the reverse inequality. This corollary does NOT assert the lower bound for generic full rank r≥4 starts.

## 7. Scope and future work

The proof resolves exact exponential order at rank three (and the fixed-rank worst-case order for every r≥3), extending earlier quadratic lower bounds. It neither supplies an exact leading exponential constant nor proves concentration of terminal multiplicities. The argument exploits the real Euclidean metric; it is not valid for finite-field simulation paths, and no modular sample is used. Extending the generic lower bound to ranks ≥4 calls for higher-dimensional incidence estimates with degeneracy control or a different barrier. The original source's aspect-ratio empirical spectral-distribution question is unaffected. No additional original-solution count. Independent review and scoped literature novelty assessment are requested.
