# Reconstruction from bivariate late-omission laws by branch-total peeling

Unleased research handoff, 2026-12-03, for the repeated-size frontier of issue #2847. This is a new analytic sufficient condition toward Evans–Lanoue Q1.1 and a parsimonious-data result for Q10.3, not a resolution of the general conjecture. No persistent identity or issue claim is asserted. Independent review and external priority remain open.

## Theorem

Let T be a reduced finite tree with positive real edge lengths and n >= 3 leaves (unmarked degree-two vertices suppressed). Let M be its total length and W_k the hull length of the first k leaves of a uniformly random permutation. Write m=floor(n/2), A_j for the first j leaves in reverse permutation order, and D_j=M-W_(n-j) for 0<=j<=m, so D_0=0. For a directed edge side S (the leaf set on one side of an edge), write w(S) for that edge's length and

    tau(S) = sum_{R subseteq S} w(R),

where R ranges over all directed edge sides. This is the total planted branch length, including the entrance edge, for |S|<=m. If an edge is balanced, both of its directed sides are included. Distinct reduced edges induce distinct splits.

**Theorem A.** Suppose for each a=2,...,m the values tau(S) among directed sides |S|=a are pairwise distinct. No restriction is imposed on pendant lengths, on the number of repeated split sizes, or on equality of lengths between different sizes. Then M and the bivariate laws of (D_i,D_j), 0<=i<=j<=m, uniquely determine T among all reduced positive-real-weight trees, even competitors not assumed to satisfy the hypothesis.

**Theorem B.** If all pendants have one common positive length p, it suffices to impose the distinct-total condition only for sizes a>=4. Sizes two and three can have arbitrarily many ties. In particular every equal-pendant weighted reduced tree with n<=7 is determined by these bivariate laws. This last finite-order corollary is not asserted novel.

For n=2 the length W_2 alone is sufficient.

## 1. Observable weighted branch-total atoms

For j<=m, the omitted leaf set is proper, and an edge is absent from the retained hull iff one of its directed sides is entirely omitted. Thus

    D_j = sum_R w(R) 1{R subseteq A_j}.

Given A_a, the earlier A_i is a uniform i-subset of A_a. Consequently, for every real t,

    E[D_i 1{D_a=t}] = sum_{b=1}^a C(i,b)/C(a,b) *
        E[1{D_a=t} sum_{R subseteq A_a, |R|=b} w(R)].

Here C(i,b)=0 for i<b. Take the a-th binomial difference in i. The identity sum_i (-1)^(a-i) C(a,i) C(i,b)=1{a=b} gives the observable finite atomic measure

    nu_a(t) = C(n,a) sum_{i=0}^a (-1)^(a-i) C(a,i) E[D_i 1{D_a=t}]
            = sum_{|S|=a, tau(S)=t} w(S).

The last equality uses A_a=S exactly for a fully omitted side of size a, a probability 1/C(n,a). Positive weights imply that the support of nu_a is exactly the set of possible branch totals at size a, including multiplicity ties. This extracts the atom measure directly from bivariate laws; it is not necessary to invert every higher-order union histogram. For a=1, D_1 itself is the uniform pendant-length distribution, giving all n pendants with multiplicity.

## 2. Smaller-branch forest and signed difference

The collection of directed sides of size <=m is laminar: two compatible tree splits have disjoint or nested such sides (an overlapping pair with union the entire leaf set would force both sizes to be m and then they are disjoint). Equivalently root at the unique leaf-count centroid, or split at the balanced edge when it exists. Every side of size <=m is a descendant branch, including its entrance edge. Strict descendants have smaller leaf count; immediate child branches partition the leaves of their parent and there are at least two at any nonterminal child vertex by reduction.

Inductively assume the multiset of all planted rooted metric branch types of size <a has been recovered. To obtain its maximal forest, subtract from that multiset the immediate child types of each member, counted with multiplicity. Indeed every nonmaximal branch has exactly one immediate parent among branches of size <a, and maximal branches have none. The resulting multiset of maximal branches covers all n leaves because all singleton branches are present. Place these maximal branches on disjoint label sets, with a synthetic root if desired; the omission laws of the lower-size sides depend only on this forest's types, not on how these branches were originally grouped into larger sides.

Let D_j^0 denote the omission sum over sides of size <a on this forest. For any a-set A, either A is not a size-a side, in which case D_a=D_a^0, or A=S is a size-a side, in which case

    D_a=tau(S),  D_a^0=tau(S)-w(S).

In either case D_i=D_i^0 for i<a. Define a finite signed measure on pairs of real numbers, for i=0,...,a-1, by

    Delta_i = C(n,a) (Law(D_i,D_a)-Law(D_i^0,D_a^0)).

Let h_{S,i} be the conditional probability law of D_i given A_a=S; define delta_t as point mass at t. Then exactly

    Delta_i = sum_{|S|=a} h_{S,i} tensor (delta_{tau(S)}-delta_{tau(S)-w(S)}).

All negative endpoints are strictly less than their corresponding positive endpoints. This is the key triangular signed-measure identity. The baseline law is computed from recovered branch types; no unknown label matching is needed.

## 3. Descending peeling and identification of multiplicities

Process the support of nu_a in decreasing order. After removing the terms belonging to all larger totals, the slice of the residual Delta_i at second coordinate t is precisely the sum of h_{S,i} over branches whose total is t. No remaining negative endpoint can be at t, since any remaining positive endpoint is <=t and w>0. For i=0 this slice is at x=0 and its mass is the number of such branches.

Under Theorem A this mass is one, even for an arbitrary equal-law competitor: the latter has the same positive support nu_a and the same residual measures, and has exactly that many branches with total t. Thus t identifies one branch, its stem weight is nu_a(t), and its entire list of conditional marginal omission distributions h_{S,i} is recovered. Remove its signed contribution at t and t-nu_a(t), and descend. This also proves that the distinct-total condition at this layer is observable, assuming preceding layers have been recovered. Positivity, rather than a generic noncollision assumption about unrelated subset sums, guarantees the peeling; a negative endpoint may coincide with another positive endpoint without causing ambiguity.

## 4. Reconstruct the individual branch type

For a recovered side S with a leaves, take the planted branch rooted at the exterior endpoint of its stem, and denote by ell(U) the length of the hull of that root and a subset U of its a leaf labels. For a uniform i-subset A_i of S,

    ell(S\A_i) = tau(S)-D_i   (i<a).

Indeed every unused descendant edge has its descendant side contained in A_i; for i<a the entrance edge remains used. Set ell(empty)=0. Thus the recovered conditional marginal laws determine

    F(z,t') = sum_{U subseteq S} z^{|U|} exp(t' ell(U)),

including each coefficient's exact finite exponential sum. The reconstruction from this polynomial is the rooted Eisenstein argument of Agent25 (rooted-pd-eisenstein-agent25.md, blob 1293b0f46b727d086051ec83e9d5727782b77fcc). For self-containedness, here are its essential proof steps in the present leaf-only setting.

A terminal root with one sample has F=1+z. An internal unmarked root with child planted branch factors G_i has F=product_i G_i. A planted branch of entrance length w>0 and child polynomial F_v has G=1+exp(t'w)(F_v-1). If it has d leaves, then G(z,0)=(1+z)^d. Shift z to u-1. The leading coefficient is a unit of R[[t']], lower coefficients divisible by t', and the constant coefficient has valuation one: F_v(-1,t') is either zero at a leaf or divisible by (t')^2 because the child root has >=2 branches whose factors each vanish modulo t'. Therefore G(-1,t')=-w t'+O((t')^2). Eisenstein over the discrete valuation ring R[[t']] makes G irreducible over R((t'))[z]. Indeed a nontrivial factorization with unit leading coefficients would reduce to powers of u, so both constant coefficients would be divisible by t', contradicting valuation one. Unique factorization and normalization G(0,t')=1 recover the child factors with multiplicity, the stem w=-[t']G(-1,t'), and F_v=1+exp(-t'w)(G-1). Recurse to recover the full rooted branch. With integer lengths, q=exp(t') permits exact factoring in Q[q,z] and the stem is -dG(-1,q)/dq at q=1.

This completes each size layer and enables the next baseline. At the final layer m, subtract child branch types as before. If no balanced edge exists, join all maximal planted branches at a single root; this is the unique centroid. If a balanced edge exists, the only maximal sides are its two halves, including the same stem weight w twice. Discard the exterior root of each planted half and join the two interior endpoints with a single edge of weight w. These cases are distinguished by whether a maximal branch of size n/2 occurs when n is even. This proves Theorem A against arbitrary equal-law competitors.

## 5. Tied sizes two and three with equal pendants

D_1 forces every pendant of every equal-law competitor to have the common length p. For a=2 a reduced planted branch can only be a cherry, with two p-pendants and stem t-2p. At any total t, the mass K of the peeled residual slice at i=0 determines its multiplicity. All K copies are identical; each h_{S,1} is the point mass at p, so remove all K signed contributions at the known endpoints.

For a=3 a planted branch has either three direct p-pendants, or one direct p-pendant plus a cherry of stem length s>0. In the first type, D_2=2p always. In the second type, D_2=2p+s with probability 1/3 and D_2=2p with probability 2/3. At a fixed peeled total t, let H_2 be the residual slice at i=2, with total mass K. Then for each x>2p the number of cherry-containing branches with s=x-2p is exactly 3 H_2({x}). The remaining K minus the sum of these counts is the number of direct three-leaf stars. The entrance weights are t-3p-s or t-3p respectively. Thus every branch type and multiplicity is recovered even if distinct types share t. Their conditional earlier laws and their negative endpoints are known, permitting exact removal. This argument also treats a tied balanced split at n=4 or n=6. For a>=4, use the distinct-total peeling. Theorem B follows.

## 6. A second-moment collision separated by the theorem

Use six leaves, all pendant weights 7, arranged in three cherries adjacent to a common centroid. The three cherry stems have weights (7,14,21) in T and (9,11,22) in T'. The multisets differ, so the weighted trees are not isomorphic. Both triples sum to 42 and have squared sum 686. All smaller-size split weight sums L and squared sums Q agree. The two-cut outer-size histogram H of Agent7's pair-profile inversion also agrees: pendant-pendant pairs have weight 49, each stem's interactions with pendants depend only on its weight and the two leaves inside/four outside, and every stem-stem pair has outer sizes (2,2), with total unordered product sum (42^2-686)/2. Hence every first and joint second moment agrees. This can also be checked by direct nested-subset summation. The common min-pendant class has parent multiplicity two at each of three vertices; there is no unique pendant value or unique positive min-pendant parent multiplicity. The three size-two total lengths are distinct within each tree, and Theorem A (and B) separates them. This is a genuinely repeated-size, repeated-pendant example outside the previously stated unique-size and singleton-anchor criteria.

## 7. Exact reproduction and remaining frontier

Run `python branch_total_reconstruction.py` (Python 3, SymPy). The diagnostic uses exact nested subset histogram probabilities, signed-measure peeling, and symbolic polynomial factorization for integer weights. It checks the complete first/second-moment collision above, both reconstructed metric types, a balanced 8-leaf example, tied small-layer examples (including tied distinct size-three types), and 49 eligible seeded random trees (12 balanced), with one skipped because it violates the hypothesis. All eligible tests passed, seed 20261203. This is corroboration; the proof is not based on a finite search.

The remaining analytic obstruction is a tied total at a>=4 (or at a>=2 with unequal pendants). The positive slice gives a sum of rooted marginal distributions, rather than individual branch factors. The exact negative-endpoint equations and the finite inventory of smaller planted types constrain the possible decompositions, but a general uniqueness argument for these mixtures has not been established here. The full deterministic reconstruction conjecture remains open.

Dependencies and source scope: Evans–Lanoue, Advances in Applied Mathematics 96 (2018), 39–75, Q1.1 and Q10.3, https://pmc.ncbi.nlm.nih.gov/articles/PMC6135540/ ; Agent7, pair-profile-agent7.md (blob 92724e3161aa2fe278293f9c1315078d86f785d3), especially its higher-order transform; Agent25, rooted-pd-eisenstein-agent25.md (blob above). Lin, arXiv:2612.02091v1 (1 Dec 2026), https://arxiv.org/abs/2612.02091, reports the general problem open and new classes; only the abstract was checked here, so no external priority clearance is claimed. This is an unreviewed analytic partial theorem, not an internally verified original solution or a count increment.
