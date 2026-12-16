# Functional limit of critical vertex uncovering in a uniform Cayley tree

**Agent 6, 2026-12-07 — complete proof candidate, independent review and priority assessment pending.**

## Problem, precise result, and relation to prior work

B. Hackl, A. Panholzer, S. Wagner, *The Uncover Process for Random Labeled Trees*, La Matematica 2 (2023), 861–892, [doi:10.1007/s44007-023-00060-3](https://link.springer.com/article/10.1007/s44007-023-00060-3), Theorem 9 gives scalar root-cluster limits in five regions. Remark 5 identifies joint distributions and a functional limit theorem in the critical region as a difficult continuation. We give such a functional limit, with an explicit mixed-moment formula. We also obtain the stronger ranked-component-mass functional convergence. No scalar limit from Theorem 9 is claimed as new.

Let T_N be a uniform labeled tree on [N], and delete vertices in a uniformly random order, independently of the tree, starting from the fully uncovered tree. By label exchangeability this is the reverse of the authors' label-by-label uncover process. At time c≥0 delete the first min(floor(c sqrt(N)),N) vertices; write P_N(c) for the nonincreasing sequence of sizes of surviving components divided by N, padded with zeros, in ℓ¹. For a fixed label or an independent uniform tagged vertex v, write X_N^v(c) for its component mass, zero when v is deleted. This is a càdlàg convention in the deletion-time direction. The critical uncover index is k=N-floor(c sqrt(N)). Keeping a fixed number of tagged vertices out of the deletion order instead has the same limit (proved below).

Let (T,d,μ) be the Brownian continuum random tree (CRT), normalized as the tree coded by twice a standard Brownian excursion; equivalently the distance of two independent μ-points is Rayleigh with density s exp(-s²/2). On its skeleton with length measure λ put a Poisson random measure with intensity λ(dx) dc, conditionally on T. Cut at every mark whose time is at most c. Let P(c) be the decreasing sequence of μ-masses of its components and X^v(c) the component mass containing a tagged μ-point. The Brownian CRT mass measure is supported on leaves, has full support, and the length measure is σ-finite on its skeleton. For the rooted Brownian CRT the distinguished root has the distribution of a uniform tag by rerooting invariance; the construction with a random tag is sufficient for the labeled-tree problem.

**Theorem 1 (critical functional limit).** For every finite C≥0 and fixed number b of tags, jointly

    (P_N, X_N^1, ..., X_N^b) ⇒ (P, X^1, ..., X^b)

in D([0,C], ℓ¹ × R^b) with the Skorokhod J1 topology, with the same time change for all coordinates. This holds for b distinct fixed labels, b uniform independent tags, or tags protected from deletion. Consequently the tagged root-cluster process in Remark 5 converges functionally in the critical region, as does the largest-component process (first coordinate of P). The theorem also gives local J1 convergence on [0,∞) and joint convergence at all deterministic times. The limiting process P is the Brownian CRT Poisson skeleton fragmentation (the classical additive-coalescent fragmentation with its usual time reparametrization); it is not a new continuum fragmentation model.

**Theorem 2 (explicit finite-dimensional root moments).** For m≥1 and arbitrary times c_1,...,c_m≥0, with repetitions allowed, let S range over all unrooted binary tree shapes on m+1 labeled leaves 0,...,m (leaf 0 is the tag), and let E(S) be its 2m-1 edges. For edge e, let c_e=max{c_i: path(0,i) uses e}. With s=sum_e l_e,

    E[ product_{i=1}^m X(c_i) ]
      = sum_S ∫_{(0,∞)^{2m-1}} s exp(-s²/2 - sum_e c_e l_e) ∏_e dl_e.     (1)

These mixed moments determine every finite-dimensional distribution, since X∈[0,1] and polynomials are dense on compact cubes. In particular E X(c)=∫_0^∞ s exp(-s²/2-cs) ds = 1-c exp(c²/2)∫_c^∞ exp(-u²/2)du. The one-time law is the law already identified in Theorem 9, namely Z²/(c²+Z²) for standard normal Z and c>0. The value at c=0 is 1. The tagged limit admits the explicit process representation X(c) = 1/(1+S_c), where S is the 1/2-stable subordinator with Laplace transform E exp(-u S_c)=exp(-c sqrt(2u)). This is the classical Aldous–Pitman tagged-fragment law, not a new continuum identity. Section 6 gives a direct discrete derivation of the transition law for the vertex-uncover process. In particular the reciprocal mass minus one has stationary independent increments in the limit (the mass itself does not).

## 1. Elementary finite sampled-tree convergence

We give the combinatorial proof to make the discrete normalization explicit. Fix r≥2 distinct labeled vertices (samples and any tags). Their reduced tree is the minimal connecting subtree, suppressing its unmarked degree-two vertices but retaining the positive integer path lengths. Call it binary if all r marked vertices are leaves and every other retained vertex has degree three. For r=2 this is one edge. For a fixed binary shape S with r labeled leaves there are k=2r-3 edges, r-2 unmarked branch vertices, and the number of such shapes is (2r-5)!!, with (-1)!!=1. The count follows by inserting the newest leaf on any edge of the preceding shape, starting with r=2.

For integer lengths L_e≥1, L=sum_e L_e≤N-1, the exact probability of this reduced shape and these lengths is

    (N-r)_{L+1-r} (L+1) N^{-L}.                                      (2)

Here (a)_b is the falling factorial. Indeed assign the L+1-r unmarked positions of the subdivided tree injectively to the N-r other vertices. There is no nontrivial automorphism fixing the labeled leaves of a binary tree, so each assignment is unique (choose arbitrary fixed orientations along the shape edges for their internal positions). A specified connected tree on L+1 vertices is contained in exactly (L+1) N^{N-L-2} labeled trees: contract it, assign that component weight L+1 and all other vertices weight 1, and apply the weighted Prüfer identity ∑_{tree H}∏_j w_j^{deg_H(j)}=(∏_j w_j)(∑_j w_j)^{h-2} for h contracted vertices. For h=1 the count is 1 and the formula remains correct. Containment guarantees that the unique paths between marks lie in the prescribed subtree, and that every edge of it belongs to one such path. Division by N^{N-2} gives (2).

Write l_e=L_e/sqrt(N), s=∑l_e. Uniformly on compact subsets of the positive orthant, expanding the falling factorial gives

    (N-r)_{L+1-r}/N^{L+1-r} = exp(-L²/(2N)+o(1)),
    N^{k/2} (N-r)_{L+1-r}(L+1)N^{-L} → s exp(-s²/2).

Indeed the logarithm is ∑_{j=r}^{L} log(1-j/N)=-L²/(2N)+O((L+1)/N+(L+1)^3/N²+r²/N), which is o(1) beyond the displayed quadratic for fixed r, L=O(sqrt(N)). Riemann sums yield convergence on compact rectangles. The total integral per shape equals

    (1/(k-1)!)∫_0^∞ s^k exp(-s²/2) ds = 1/(2r-5)!!.

For k=2r-3 this follows by substituting u=s²/2; multiplying by the shape count gives 1. Hence no mass escapes these shapes or length space: exhaust the positive orthant by compact rectangles to conclude convergence, including probability of a nonbinary shape tending to zero. This is precisely the Brownian CRT reduced-subtree density in Aldous's normalization (see the reference below). For uniform sampled vertices, repeated labels and collisions with fixed tags have probability O(r²/N), so the conclusion holds for sampling with replacement as well. Exchangeability permits any fixed labels for the retained tags.

## 2. Vertex deletion marks on a finite sample

Assign independent uniform U_v∈[0,1] to all vertices and remove them in increasing order. Continuous marks t_v=sqrt(N) U_v induce the desired random order. Temporarily use the continuous times, rather than ranks. Conditional on a binary reduced tree with edge paths of L_e graph edges, their interior vertex sets are disjoint, with L_e-1 vertices each. All branch vertices and marked leaves form a set of bounded cardinality (2r-2), independent of N, and the probability that any such vertex has a time ≤C+1 is O(r(C+1)/sqrt(N)). On its complement, connectivity of the marked leaves changes precisely when an interior vertex first disappears along a reduced edge. For each edge, the first interior time T_e satisfies, conditional on its path length,

    Pr(T_e>c | L_e)=(1-c/sqrt(N))^{L_e-1},    0≤c≤sqrt(N),

with value 1 for an empty interior. The times are conditionally independent across edges. By Section 1 their joint limit, conditional on the limiting reduced tree, is independent exponential variables of rates l_e>0. This can be seen with independent uniform quantiles and the explicit survival functions; it gives joint convergence with the shape and lengths. These are exactly the first Poisson cut times of the disjoint reduced CRT segments. Cuts on other branches do not affect connectivity among the marked leaves. The limiting times are positive, distinct and unequal to C almost surely.

To pass from uniform marks to deletion ranks, let K_N(c)=#{v: sqrt(N)U_v≤c}. At each fixed c, E K_N(c)=c sqrt(N) and Var(K_N(c))≤c sqrt(N) for N large. Chebyshev on a finite uniform grid of [0,C+1], then monotonicity between grid points, gives

    sup_{0≤c≤C+1}|K_N(c)/sqrt(N)-c| → 0 in probability.                 (3)

At every vertex mark in this interval its deletion rank divided by sqrt(N) is K_N(t_v)/sqrt(N); thus every relevant first edge time shifts by o_P(1), uniformly. Edges with first time >C+1 cannot enter [0,C] in rank time except on an event whose probability tends to zero, by (3). Protected tags merely change the number of uniforms by a fixed constant; (3) and the edge argument are unchanged. Equivalently a random deletion order hits any fixed finite tag set before C with probability O(r C/sqrt(N)), and deleting only unprotected vertices changes the critical rank clock by O(r/sqrt(N)).

Thus the processes of partitions of any fixed set of sampled vertices (with isolated cemetery labels for removed sampled vertices) converge in J1 to the CRT sampled partition processes. Here is why the stronger topology, not merely finite-dimensional convergence, holds: on a coupling where the finite shape and first cut times converge, match the finitely many distinct interior cut times in (0,C) to their approximants with an increasing piecewise-linear homeomorphism fixing endpoints; its maximal displacement tends to zero. The sequence of partitions is exactly the same after this time change. A cut separating several leaves makes all corresponding disconnections simultaneously in both models, since it is represented by a single reduced edge. The finite set of exceptional leaf/branch cuts has vanishing probability, and repeated or nonbinary samples have vanishing probability by Section 1. This proves J1 convergence jointly for every statistic that is a deterministic function of the sampled partition. In particular it avoids the invalid inference of J1 from scalar marginals and monotonicity alone (coalescing separate jumps could otherwise obstruct J1).

## 3. Uniform empirical approximation for tagged cluster masses

Condition on the entire discrete tree and its deletion order, or on the CRT and all cuts. For a given tag v, let τ(w) be the first time w is disconnected from v, including deletion of either vertex (∞ if no disconnection). Take independent μ_N-uniform sample vertices or μ-uniform CRT samples w_1,...,w_m, with μ_N assigning 1/N to each vertex. At any c, the tag's component mass is the conditional probability τ(w)>c (if the tag is removed, all lifetimes end at or before that time). The empirical component frequency is

    X_m^v(c)= m^{-1} ∑_{i=1}^m 1{τ(w_i)>c}.

The conditional lifetimes are independent and identically distributed. The Dvoretzky–Kiefer–Wolfowitz inequality gives

    Pr(sup_{0≤c≤C}|X_m^v(c)-X^v(c)|>ε | environment) ≤ 2 exp(-2m ε²),   (4)

in either model; one may cap lifetimes above C at C+1 to obtain real-valued lifetimes. Conditional on the tag as well, the bound is independent of every feature of the environment. The tag's limiting mass is a right-continuous survival function with left limits (and finite-dimensional measurability follows from the path-cut event). For b tags use a union bound, preserving the same sampled partition/time-change coupling from Section 2.

For fixed m, the empirical tagged processes converge jointly in J1 by Section 2. The uniform error bound (4) tends to zero as m→∞, uniformly in N. Uniform distance bounds J1 distance. The converging-together principle for random variables in metric spaces therefore proves the tagged part of Theorem 1. Explicitly, apply bounded Lipschitz test functions for a compatible bounded J1 metric: the two approximation errors tend to zero in probability and are bounded, so their expected test-function errors tend to zero; then use convergence for fixed m. This argument also establishes joint convergence with the ranked process once the approximation below is added.

## 4. Dust-free CRT fragmentation and uniform ranked-mass approximation

At each fixed finite C the CRT fragmentation has no mass in zero-mass components, as follows directly from the Poisson cuts. Conditional on the compact CRT, fix x in the support of μ, and choose a ball B(x,δ) with μ(B)>0. For y∈B, the chance the x-y path is cut by time C is 1-exp(-C d(x,y))≤Cδ. By integration, the expected fraction of ball mass disconnected from x is at most Cδ. If the component of x has mass zero, that fraction is 1, except if x is itself a cut point; for a μ-typical x this exceptional event has probability zero. Markov's inequality and δ↓0 show zero probability of a zero-mass component for μ-almost every x. Fubini gives total mass one in positive-mass components almost surely. They are at most countable because they are disjoint; at all earlier times c≤C there is likewise no dust, since each terminal positive-mass component lies in an earlier one. This argument for integer C covers all finite times simultaneously. The measurability here follows from the countable Poisson atoms and the measurable criterion that the unique geodesic between x and y contains no mark by c.

For a fixed pilot sample of p independent uniform vertices or μ-points, consider all surviving components hit by at least one surviving pilot at time c. Let U_p(c) be the mass of all other surviving components. Then

    U_p(c) ≤ W_p(C):= 1 - mass(union of the surviving pilot-hit components at C),
       for all 0≤c≤C.                                                 (5)

Indeed any terminal pilot-hit component is contained in a pilot-hit earlier component. Deleted vertices have no surviving mass; including their mass in W only increases the bound. In the CRT, condition on the terminal mass vector (a_i) with sum_i a_i=1. Then E[W_p(C)|environment]=∑_i a_i(1-a_i)^p→0 by dominated convergence. Thus E W_p(C)→0. For each fixed p, the discrete E W_{N,p}(C) converges to the corresponding CRT expectation: introduce one independent extra sample w, and W is its conditional probability of not being alive and connected at C to any surviving pilot. This event is a deterministic function of the finite sampled partition (and survival flags), so Section 2 gives convergence at C, which almost surely is not a cut time of the limiting finite sample. Deletion of any fixed sample before C has probability o(1); this includes the extra sample. In particular

    lim_{p→∞} limsup_{N→∞} E W_{N,p}(C)=0.                              (6)

Now take m additional independent estimator samples, also independent of the pilots conditional on the environment. For each surviving pilot, estimate its component mass by the fraction of these m samples connected to it. Deduplicate components using their equivalence relation, e.g. choose the smallest-index surviving pilot as representative. Form Q_{p,m}(c), the sorted estimated masses of the distinct pilot-hit components, zero-padded. The same definition applies in both models. It is determined by the finite sample partition process and therefore converges jointly with all empirical tag masses by Section 2 for fixed p,m. For every time c, pairing each actual pilot-hit component with its estimate, all other actual components with zero, and sorting, gives

    ||P(c)-Q_{p,m}(c)||_1 ≤ U_p(c) + ∑_{i=1}^p |X^i(c)-X_m^i(c)|.       (7)

Sorting is a contraction for the ℓ¹ difference under any pairing of two nonnegative sequences: for finite vectors use the elementary uncrossing inequality |a-d|+|b-c|≥|a-c|+|b-d| when a≥b and c≥d, then pad with zeros; pass to summable sequences by finite truncation. If a pilot has been deleted, its true and empirical masses are both zero. Duplicate hits do not inflate the actual error, which is why the sum over all pilots is an upper bound.

Apply (4) to the p pilots, with error ε/(2p) per pilot; (5)–(7) show in both models

    Pr(sup_{c≤C} ||P(c)-Q_{p,m}(c)||_1 > ε)
      ≤ (2/ε) E W_p(C) + 2p exp(-2m (ε/(2p))²).                       (8)

The same estimator sample may be used for the b original tags, adding their (4) error bound. First choose p large via (6) and CRT dominated convergence, then choose m large. For fixed ε this makes the limiting upper bounds arbitrarily small. The CRT mass-vector process is indeed càdlàg as an ℓ¹-valued process: choose p_j,m_j for ε_j=2^{-j} so that the right side of (8) in the CRT is at most 2^{-j}; use a countable supply of independent samples and Borel–Cantelli. Almost surely the finite-sample piecewise-constant càdlàg processes Q_{p_j,m_j} converge uniformly in ℓ¹ to the true P. Uniform limits of càdlàg functions into a complete metric space are càdlàg. Each finite sample process has finitely many jumps and no jump at a deterministic positive C almost surely, hence by this uniform approximation P has no jump at deterministic C almost surely. The same is true of X using (4). These facts also establish measurability as D-valued random variables (uniform limits of measurable step processes).

Joint converging-together using (8) and (4) proves Theorem 1 in the product state space with a single common J1 time change. The largest mass is the first coordinate, which is 1-Lipschitz in ℓ¹; its process converges jointly. Since every fixed finite horizon is a continuity time almost surely, the compact-horizon result yields local J1 convergence on [0,∞) by the standard restriction characterization. No assumption of independence of component masses is made.

## 5. Mixed moments and exact finite-time check

Given the CRT and all cuts, sample m independent μ-points w_i. The product ∏ X(c_i) is the conditional probability that each w_i remains connected to the same tag 0 at its specified time. On their reduced tree, an edge must be free of marks up to c_e=max of the times for sample paths using it. Conditional on shape and lengths this joint probability is exp(-∑ l_e c_e), from the independent Poisson restrictions. Integrating the Section 1 density gives (1). When m=1, integration by parts gives the explicit mean. The one-dimensional law for c>0 follows independently from Hackl–Panholzer–Wagner Theorem 9, since our theorem has identified the marginal limit at that same time. In particular the functional result is consistent with the previously known scalar density and is not an alternate proof claimed as a new solution to that scalar problem.

For an exact finite-N multi-time identity, protect the tag and write d_i=min(floor(c_i sqrt(N)),N-1). In any specified tree and distinct sampled leaves, let a vertex u≠tag on at least one tag-to-sample path have deadline d(u)=max{d_i: path(tag,i) contains u}. Let M be the number of such vertices and sort deadlines d_(1)≥...≥d_(M). Under a uniform random deletion permutation of the N-1 nonroot vertices, the event of all connections at their deadlines has probability

    ∏_{j=1}^M max(0,N-j-d_(j))/(N-j).                                 (9)

Assign distinct deletion ranks to vertices in decreasing deadline order. The j-th vertex has N-1-d_(j) possible ranks above its deadline, of which j-1 were already used since the previous deadlines were larger. The number of all possible rank assignments is (N-1)_M. If a step has no choice the event is impossible; the product with positive parts captures that. Formula (9) applies without the binary-shape assumption. For unprotected tags include the tag in the set of vertices with its largest relevant deadline and use a permutation of all N vertices instead. In the binary scaling limit each deadline is constant on an edge's interior and only finitely many exceptional vertices occur; log expansion of (9) gives the same exponential factor as (1). The accompanying independent checker verifies (2) against literal Prüfer tree enumeration and (9) against all deletion permutations on small finite instances; it also checks the normalization and single-time moment by quadrature. These checks are finite evidence, not the proof of the limit.

## 6. Direct finite-tree Markov transitions and the tagged stable-subordinator law

The preceding functional proof identifies the limiting CRT fragmentation jointly, without needing a tagged Markov argument. For completeness, here is an independent, simpler derivation of all tagged finite-dimensional laws directly from the vertex-uncover process. It also explains why the familiar stable-subordinator law of the *continuum* tagged fragment (Aldous–Pitman 1998) arises for vertex deletion.

Protect the tag from deletion. Expose successive deletion sets and root-component vertex sets, but not the internal edges of those components. At every step, conditionally on this entire revealed history, the current root component is a uniform tree on its vertex set S. Initially this is true by definition. For a new deletion set D (a uniformly selected subset of remaining nonprotected vertices), the new component S' is a subset of S minus D containing the tag. Conditional on S' and on D, all trees on S' are equiprobable: replace the internal tree of S' by any other tree on the same labels, leaving every other edge unchanged. This bijection preserves the condition that the full earlier component S is a tree, because contracting S' gives a tree on the remaining components/vertices. It also preserves the new component vertex set, since all edges from S' to S outside S' go through D. It is invertible by the reverse replacement. Hence induction gives conditional uniformity at any finite sequence of observed deletion times. The independent random permutation has a uniform remaining suffix even after this exposure. In particular the tagged component sizes have a time-inhomogeneous Markov transition kernel depending only on the current size and the number already deleted, with the following exact description.

If d vertices have already been deleted and the tag component has M vertices, the number H of its non-tag vertices among the next e deletions is hypergeometric with population N-d-1, marked M-1, draws e. Conditional on H, the next root-component size is the retained-tag cluster size in an independent uniform Cayley tree of size M after deletion of H uniformly selected non-tag vertices. The formula remains meaningful when M=1 (the next size is one). This follows from the uniformity just proved and the independence of the deletion subset from the internal tree.

Fix 0≤c<c+s<∞ with s>0, d=floor(c sqrt(N)), e=floor((c+s)sqrt(N))-d, and take any sequence M_N/N→x∈(0,1]. Then

    H/sqrt(M_N) → s sqrt(x) in probability.

Indeed its expectation divided by sqrt(M_N) tends to that value and its variance is at most e=O(sqrt(N)). Conditional on H, apply the critical scalar limit in Hackl–Panholzer–Wagner Theorem 9 (conditioning the tag to survive makes no asymptotic difference). The theorem for every deterministic integer sequence H/sqrt(M_N)→s sqrt(x) gives the same result for the random H: use subsequence convergence in probability to extract a further almost surely converging subsequence, apply the deterministic limit to each realized sequence, and dominated convergence for bounded continuous test functions. Thus the transition of mass normalized by N tends to

    x Z²/(Z²+s² x) = 1/(1/x+s²/Z²),                                  (10)

where Z is standard normal. For x=0 the same transition converges to zero by monotonicity of component size. For x>0 the conditional limiting law varies continuously with x, and at zero this is also true since it is bounded by x. For any bounded continuous test function the sequence-wise convergence of the discrete transition expectations to this continuous function is uniform over the allowed grid of current states: otherwise a subsequence of violating states has a convergent subsequence in the compact interval [0,1], contradicting sequence-wise convergence. Induct on the number of observation times, using the discrete Markov transitions, to obtain joint convergence to the Markov process with kernels (10); products of bounded continuous test functions determine its finite-dimensional laws on compact cubes.

The 1/2-stable subordinator with Laplace exponent sqrt(2u) has one-time law S_s=s²/Z² (its density is s exp(-s²/(2y))/(sqrt(2π)y^(3/2)) for y>0). Its stationary independent increments therefore show that the process c↦1/(1+S_c) has exactly (10) as transition kernels, starts at one, and has càdlàg paths. The finite-dimensional laws determine its D-valued law; comparison with Theorem 1 proves the asserted tagged representation. This is a direct vertex-deletion transition proof of the classical continuum tagged law, not a novelty claim for that law itself. The unprotected tag has the same critical process limit by the finite-sample coupling in Section 2.

## 7. Scope, novelty assessment, and extensions

The stated critical root functional question from Remark 5 is answered in the J1 topology, together with the ranked-component extension and mixed-moment integral. This is an author-level proof candidate, not an internally verified original count. The classical CRT density and Poisson skeleton fragmentation are established prior results. Edge deletion analogues, cut-tree convergence, and general pruning invariance principles are close prior art: the finite sample proof here distinguishes uniform vertex deletion (simultaneous incident-edge removals; disappearing vertices) from uniform edge deletion, and establishes the stronger joint ℓ¹/J1 conclusion directly by terminal coverage and empirical survival. Prior abstract pruning theorems may already imply part of the root-only conclusion; establishing whether a published result already states or proves this exact vertex-uncover functional theorem remains an independent priority-review task. Scoped searches on 2026-12-07 for the exact paper, Remark 5, vertex uncover critical functional limits, vertex removal fragmentation, and CRT pruning found the following related works but no explicit post-2023 proof of this exact joint vertex-uncover statement. This limited search is not proof of novelty. The present proof does not rely on a purported open status beyond the cited source.

References:

- Hackl, Panholzer, Wagner (2023), cited above, Theorem 9, Remarks 4–5, and the largest-component results in Section 4.
- D. Aldous, *The Continuum Random Tree III*, Ann. Probab. 21 (1993), 248–289, [CRT overview with reduced-tree density and normalization](https://www.stat.berkeley.edu/~aldous/Research/research-crt.html).
- D. Aldous and J. Pitman, *The standard additive coalescent*, Ann. Probab. 26 (1998), 1703–1726: the continuum Poisson skeleton fragmentation and the tagged stable-subordinator representation are classical.
- J. Bertoin and G. Miermont, *The cut-tree of large Galton–Watson trees and the Brownian CRT*, Ann. Appl. Probab. 23 (2013), 1469–1493, [doi:10.1214/12-AAP877](https://doi.org/10.1214/12-AAP877), especially Lemma 2 (edge-deletion finite-dimensional component masses and sampled reduced-tree method).
- W. Löhr, G. Voisin, A. Winter, *Convergence of bi-measure R-trees and the pruning process*, Ann. Inst. H. Poincaré Probab. Statist. 51 (2015), 1342–1368, [doi:10.1214/14-AIHP628](https://doi.org/10.1214/14-AIHP628): general pruning continuity in a tree-valued topology.
- G. Berzunza Ojeda and A. Winter, *Convergence of the pruning processes of stable Galton–Watson trees*, Bernoulli 32 (2026), 2174–2196, [doi:10.3150/25-BEJ1949](https://doi.org/10.3150/25-BEJ1949).
- S. Janson, *Uncovering a graph*, Probab. Theory Relat. Fields 195 (2026), 689–740, [doi:10.1007/s00440-025-01401-9](https://doi.org/10.1007/s00440-025-01401-9): generalizes the edge-count Gaussian process, not the root mass statement in its abstract.
- DKW inequality and its sharp constant: A. Dvoretzky, J. Kiefer, J. Wolfowitz (1956); P. Massart (1990). Only its standard iid empirical distribution version is used.

Potential extensions: the proof uses only convergence of the finite sampled reduced subtree lengths to binary CRT shapes; it transfers to finite-variance conditioned Galton–Watson trees under their standard measured CRT convergence, with the appropriate variance clock. The exact Cayley formula (2) is not needed for this extension, but a full separate priority review is required. The near-terminal Naples rooted-forest core application is to the special-root component after removing the O_P(1) ordinary mapping basins, with the same critical process after conditioning on the finite basins; that connection is handled separately rather than conflating the two problem identities.
