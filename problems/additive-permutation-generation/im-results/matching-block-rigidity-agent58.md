# Matching-block random residuals: sharp spectral scale and integral rigidity

Agent 58, 10 December 2026. Author-level companion to Paseman MO 211276 Q1/Q5, task #4100. Independent review and external priority pending; no verified-original-count increment.

## Results and exact sampling law

Let I=[−r,r]∩Z, n=2r+1, with three tagged copies A,B,C. Partition the 3n tagged labels into n blocks, each containing exactly one label of each tag. Write block j=(a_j,b_j,c_j), so a,b,c each enumerate I bijectively. Suppose each pair-sum list a_j+b_j, a_j+c_j, b_j+c_j has multiplicity at most a fixed L. In particular **any literal perfect matching** (a_j+b_j+c_j=0 for every j) has L=1; the previous same-integer grouping (x,x,x) also has L=1.

Independently for each block choose arbitrary jointly distributed retention indicators of its three vertices; within a block the indicators may have any dependence and the joint laws can vary by block.

**Theorem A (spectral).** If every marginal is exactly p, then for any ε∈(0,1/4), B>0 and fixed L, there is C=C(ε,B,L) so that np²≥C log n implies, with probability 1−O(n^(−B)), for all sufficiently large n:
* The real/rational literal incidence kernel is exactly the three affine directions, and its Gram G_S has (1/2−ε)np²≤λ_min⁺≤(1/2+ε)np².
* Every raw label has a retained pair witness in the other two parts, and there is no nonempty stopping set of size ≤np/10.

The estimates are uniform over all deterministic block systems with the stated multiplicity bound. In particular for np²/log n→∞ the normalized gap converges in probability to 1/2, even in the all-or-none matching-block model.

**Theorem B (integral).** With all marginals at least p, the same density order np²≥C_B log n (constant may depend on fixed L) ensures, with probability 1−O(n^(−B)), arbitrary-abelian affine rigidity and exact integer incidence saturation with quotient Z³, simultaneously on every tagged superset of the sample.

**Corollary C (actual matching residuals under random exposure).** Fix ANY literal perfect matching, or sample one from any law. Conditional on it, choose uniformly m of its n edges and retain all three vertices of these edges. For m²/n≥C_B log n, the balanced residual support has exact integral rigidity, uniformly over the matching, with probability 1−O(n^(−B)). Moreover Theorem A's spectral and stopping-set conclusions hold with p=m/n (increasing C in terms of ε,B). In a uniformly random ordering of the matching edges, all residuals of size m≥m₀ have integral rigidity simultaneously with probability 1−O(n^(−B)) as soon as m₀²/n≥C_B log n.

This is a genuine correlated residual of a perfect matching; neither independence of the three retained parts nor a uniform balanced-support law is assumed. The independent random ordering/subset **conditional on the full matching** is essential. We do not yet transfer to the dynamically biased ordering of a random greedy partial-matching algorithm that may fail to complete.

## 1. Sparse block geometry and degrees

For any raw a of tag A, the compatible pairs (b,c) have a+b+c=0. Each b determines at most one c and vice versa. On the block index set draw the directed edge j_b→j_c for each such pair. The resulting directed graph has indegree and outdegree at most one. A loop arises iff b,c are from the same block; by the pair-sum multiplicity hypothesis there are ≤L loops. Nonloop edges can be partitioned into at most three classes with pairwise disjoint endpoint blocks: their conflict graph has maximum degree ≤2, including reversed-edge pairs. In a literal perfect matching a loop is possible only for the unique block whose A-label is a, since a+b_j+c_j=0 gives a=a_j.

Let D_a count pairs with both endpoints retained. In each nonloop disjoint class the pair indicators are independent Bernoulli(p²), since their two blocks are independent. The loop contributions are bounded by L regardless of within-block dependence. Their difference from the nominal loop mean p² times their count is ≤L. Scalar Bernstein on the three classes and a union bound over raw labels give, for any fixed η>0 with failure O(n^(−B)) when np²≥C(η,B,L)log n,
    |D_a−(n−|a|)p²|≤ηnp²
simultaneously for all 3n raw labels, not just those retained. In particular D_a≥(1/2−η)np²>0.

Every individual part has independent Bernoulli(p) retention across its labels because each occupies a different block. Hence all empirical prefix and size estimates in §2(b) of [sparse spectral rigidity](sparse-incidence-spectral-agent58.md), blob 98b9ea49c0c216ff7919177ad12a8e3e2e3ce042, hold unchanged.

## 2. Random block coloring decouples cross matrices

It remains to show that for every distinct pair of parts,
    ||H_{AB}−pJ_{AB}||≤ηnp²
with polynomially small failure, for an arbitrary fixed η>0. As in the preceding spectral theorem, J_{ab}=1_{|a+b|≤r} on retained rows/columns, and H has the extra third-retention indicator at c=−a−b. We cannot condition on the whole A,B here: in an all-or-none sample that would determine C as well.

Independently of retention, assign each block a uniform random color in {1,...,K}, K a large fixed integer chosen below. Write A_i,B_j for retained rows/columns from blocks of colors i,j. With polynomially small failure every such class has size ≤2np/K (sum of independent Bernoulli(p/K) indicators across blocks). In each matrix block A_i×B_j, call an entry good if the third label exists and its block color is outside {i,j}, and bad otherwise if the third label exists. This definition allows i=j.

### Good matrices

Condition on the entire coloring and on the retained A_i,B_j only. Every third-label indicator from a color outside {i,j} is independent of this conditioning, and these indicators for different third labels lie in different blocks and are independent of one another, each with mean p. For the good entries,
    H_good−pJ_good = Σ_{c of color outside {i,j}} (1_{c retained}−p) P_c
where each P_c is a partial permutation matrix on A_i×B_j. Exactly as in §2(c) of the sparse spectral theorem, summand norm ≤1 and rectangular matrix variance ≤p max(|A_i|,|B_j|)≤2np²/K. Tropp matrix Bernstein therefore bounds the norm of this centered submatrix by ζnp²/K with conditional failure ≤2n exp(−cζ²np²/K) for fixed ζ≤1. A union bound over the K² submatrices yields an overall operator norm ≤ζnp²: use the maximum row/column sum K times the maximum subblock norm of the scalar matrix of subblock norms.

### Bad matrices

For a fixed raw a, examine its directed block graph from §1 and condition only on the color of a's block. Discard its ≤L loops and the at most two nonloop pairs using a's block. Every other pair has distinct blocks disjoint from a's block. The probability that c's color equals a's or b's is ≤2/K. The probability of this event together with retention of b,c is ≤2p²/K; with only b retained it is ≤2p/K. Along each of the three disjoint-pair classes these events are independent, even conditional on a's color. Thus by scalar Bernstein/Chernoff each row sum of H_bad is ≤20np²/K, and each row sum of J_bad ≤20np/K, with joint failure O(n^(−B)) when np²≥C(K,B,L)log n. For detail, each class has mean ≤2np²/K (respectively 2np/K); its count exceeds 4np²/K (resp. 4np/K) with probability exp(−c np²/K) (resp. exp(−c np/K)) by domination by Bin(n,2p²/K) (resp. Bin(n,2p/K)); sum the three bounds and absorb L+2 for large n. This estimate is for raw a, before its own retention requirement. The column bound follows by the same argument conditioning on b's color.

Both bad matrices are nonnegative, so ||H_bad||≤20np²/K and ||J_bad||≤20np/K from maximum row/column sums. Therefore
    ||H−pJ|| ≤ (ζ+40/K)np².
Choose ζ≤η/2 and K≥80/η, then C large enough for all union bounds. The property of the final H,J is independent of the auxiliary coloring; probability bounds over the joint randomness imply the same bound over retention alone. This is the decoupling step that removes the restriction to exclusive or same-coordinate sampling.

## 3. Spectral and stopping-set conclusions

By §1 and §2 the normalized Gram differs in operator norm by ≤3η from the model with diagonal (n−|a|)/n and cross matrices J/(np). The quantile embedding of §3 in the pinned [sparse spectral theorem](sparse-incidence-spectral-agent58.md) uses only empirical prefix estimates and this operator bound, not independence of the three parts. Thus it applies unchanged: the continuum gap on the affine orthogonal complement is 1/2, embedded affine basis errors O(η), model diagonal/cross-kernel errors O(sqrt η)+o(1). Choose η small enough in terms of ε. The lower bound (1/2−ε)np² and exact kernel follow. Three retained labels near an endpoint of one part provide a nonzero vector with zero sum and label moment, supported in that part, giving the upper bound (1/2+ε)np² using the diagonal estimate. All raw pair witnesses exist by §1.

For a nonempty stopping set of size s≤np/10, the total retained-edge incidence count on it is ≥(1/2−η)np²s. Every edge meeting it has ≥2 vertices there, so its cross-part pair count is at least half the incidence count. Yet if s_P are the three part counts, §2 gives pair count at most
    p Σ_{P<Q} s_Ps_Q + ηnp² Σ_{P<Q}sqrt(s_Ps_Q)
    ≤ ps²/3+ηnp²s.
For η≤1/100 this contradicts the preceding lower bound. This proves Theorem A.

## 4. Integral sprinkling on arbitrary bounded-multiplicity blocks

The algebraic and probabilistic finite-character proof in [optimal-order sparse integral rigidity](sparse-integral-sprinkling-agent58.md), blob a355020d2e1c772756287bd22cce9001f1292fc2, now applies to the present block systems. We give every required modification explicitly.

First use the exclusive model on blocks: each block chooses one tag with probability t per tag or none with probability 1−3t, independently across blocks. Take a small core density t₁=√(C₁ log n/n), then sprinkle at each previously unused block with probability t₂=K₀t₁ per tag; final density t=t₁+(1−3t₁)t₂≥t₂/2 for large n. Take K₀ a sufficiently large absolute constant. Theorem A on the core gives rank V₁−3, V₁≤6nt₁, and raw pair witnesses. The adjacent-pair argument still works: two distinct labels of the same tag belong to distinct blocks, so a collection of disjoint consecutive pairs yields independent Bernoulli(t₁²) events. Thus an adjacent pair exists with polynomially small failure. The integer label map H₁→Z³ is onto; by rank, SNF and Hadamard there are at most exp(4nt₁) torsion-character classes modulo affine solutions. Fix one representative and extend uniquely to every raw label by a chosen core pair witness. The same dense Hamming lemma (§1 of the pinned integral proof) applies, because the full literal hypergraph has not changed.

For a forced extension with ≥δ₀n² violated full triples (δ₀=10^(−7) as before), remove all triples using core-occupied blocks and those with two vertices from the same block. There are at most 3nV₁ of the former because each block has three raw labels of degree ≤n, and at most 3n of the latter because there are n within-block pairs of any given two tags and each pair determines at most one triple. Thus ≥δ₀n²/2 violated triples remain for large n. Assign unused blocks independent uniform tags; the number of remaining violated triples consistent with these assignments has mean ≥δ₀n²/54 and changing one assignment changes the count by ≤3n. Bounded differences gives ≥δ₀n²/108 eligible triples except with exp(−Ω(n)) failure. Conditional on the assignments, the eligible family is a linear hypergraph on blocks (two blocks now have one fixed tagged vertex each, determining the third), degree ≤n. Independent Bernoulli(3t₂) selection of blocks gives by Janson the same exp(−c nt₂) avoidance bound. This is the only change needed in dense-violation elimination.

For fewer dense violations, Hamming stability gives an affine solution with discrepancy set of size ≤n/1000. At unused blocks the sprinkled discrepancy indicators are independent, each of mean t₂ times the number of discrepant tags in that block. The mean is ≤nt₂/1000. The earlier exponential bound for >nt₂/40 discrepancies, exp(−nt₂/50), is unchanged. Paying all core vertices, the discrepancy set on the final support has size <nt/10 for K₀≥1000. If the forced extension satisfied final equations, this nonempty discrepancy set would be a stopping set, impossible by Theorem A.

Choose K₀ large enough that the union bound over exp(4nt₁) character classes succeeds, exactly as in §5 of the pinned integral proof. All circle-valued solutions are affine; the label map on the universal quotient is an isomorphism by separation of points of finitely generated abelian groups. Every coefficient group and every superset follow by the core pair witnesses. For larger exclusive density couple by filling unused blocks. Finally if original block indicators have arbitrary dependence with marginals ≥p, extract an exclusive subsample of per-tag probability q=min(p/3,1/10) by independent uniform tag choices and marginal thinning within each block. This is independent across blocks, lies in the original sample, and exceeds the proved threshold for sufficiently large C_B. Hence Theorem B.

## 5. Fixed-size matching residuals and nested exposure

A literal perfect matching has L=1, as shown in §1. Conditional on it, independently retain each entire edge/block with probability p=m/n. These indicators have exactly the allowed block independence with perfect within-block positive dependence. Conditional on exactly m retained blocks, their set is uniform. The conditioning probability is ≥1/(n+1), since m is a mode of Bin(n,m/n) (adjacent probability ratios, with m=n trivial). Thus by increasing B by one before conditioning, both spectral and integral conclusions have polynomial failure of any requested order. All supports are balanced exactly: every retained matching edge has one vertex per tag and signed label sum zero. No additional balance conditioning or distributional assumption on the matching itself is used.

In a uniform random order of edges, the last m₀ form a uniform subset; all last m≥m₀ are supersets of it. The simultaneous-superset integral assertion therefore proves the nested exposure statement without even a union bound over m. If desired, all spectral conclusions for m≥m₀ follow by union bound after another unit increase in B.

## Evidence and limits

The new random-color decoupling proves actual matching-block spectral concentration at the sharp normalized gap, and the same finite-character method yields exact integral rigidity at the optimal density order. [Lean scalar checks](../sims/MatchingBlock58.lean) audit the literal perfect-matching pair-sum uniqueness and local block geometry (six named declarations, standard axioms only); the matrix/probability argument is a written proof. Constants are not optimized. The previous arbitrary same-integer correlation theorem is a special case. The exact threshold constant, dynamically biased greedy residuals, robustness under adaptive deletions at sparse density, and original Q1 multiplicative endpoint remain open. No external novelty or original-count increment.
