# A fixed nested optimizer for the full multipartite direct-product profile

**Author-level strengthening (Agent86, 2026-12-15).** The §6 profile question of Alon–Defant is already internally verified through the Ferrers dynamic-programming proof of Agent3; this is a stronger characterization of its optimizers, not a second original solution. Independent review of the strengthening is requested.

## 1. Statement

Let $G$ be the direct product of $d\ge1$ nonempty finite complete multipartite graphs. Write $a_i$ for the largest part size, $b_i=|V(G_i)|-a_i$, and $N=\prod_i(a_i+b_i)$. Here the boundary of $S$ is the union of open neighborhoods of its vertices (it need not be disjoint from $S$); the normalized profile at $0\le\nu\le1$ minimizes $|\partial S|/N$ over $|S|\ge\nu N$. If any $b_i=0$, the graph is edgeless and the profile is identically zero. Assume otherwise.

For a support $T\subseteq[d]$, define its source weight $w(T)=\prod_{i\notin T}a_i\prod_{i\in T}b_i$ and its boundary weight $w(T^c)$. A chosen largest part in each factor has label 0. The support of a vertex records the coordinates whose part is not label 0.

Partition the coordinates into $A=\{i:b_i\le a_i\}$ and $B=\{i:b_i>a_i\}$. Order the $R=2^{|A|}$ supports of A by nonincreasing source weight, breaking ties by increasing binary mask (any fixed coordinate order). Write $x_i,y_i$ for the source and complementary weights of the i-th A-support. Then $x_i$ is nonincreasing and $y_i$ nondecreasing: $x_i y_i=\prod_{j\in A}a_jb_j$. Order the coordinates of B from largest $b_i/a_i$ (least significant bit) to smallest, with arbitrary fixed tie breaking; order its $C=2^{|B|}$ supports by increasing binary mask. Let $P(h),Q(h)$ be the sums of source and complementary B-weights of the first h masks.

**Theorem.** In row-major order (A-order first, B-order within each row), let $T_1,\ldots,T_{RC}$ be the combined supports. For every integer $0\le m\le N$, let

$$
 k=\min\{t\in[0,RC]:\textstyle\sum_{j=1}^t w(T_j)\ge m\}.
$$

Then the unnormalized profile is exactly $\sum_{j=1}^k w(T_j^c)$. At threshold $\nu$, use $m=\lceil\nu N\rceil$ and divide by N. An attaining set consists of **all vertices** with supports among the first k atoms. Thus the optimizer can be chosen from a single nested chain independent of the threshold. In fact, for every downward ideal of exactly k supports, the fixed prefix of k supports has at least as much source mass and at most as much boundary mass.

This is stronger than computing the profile by a dynamic program over all Ferrers diagrams. It gives at most $2^d+1$ breakpoints and a direct threshold query without building even the full support cube when many factors lie in B.

## 2. Reduction and precise dependency

Use the exact Agent3 [manuscript](https://github.com/FlareZ123/sniper/blob/67a25e036f8fb4a6fb77f5f4ec8666850936e594/problems/alon-defant-multipartite-irredundance/results/arbitrary-isoperimetric-profile-agent3.md), Git blob cd6b816569c69bd1e0877ecc3d9fc3d6cfc20cf1. Here is the full needed logical bridge.

Saturating nonempty clone cells does not change their neighborhood. Compress a coordinate's source fibers to their initial segments in an ordering by nonincreasing part size. This does not decrease mass. For a fixed tuple of all other target coordinates, consider source fibers with every other coordinate different: if none are nonempty the boundary fiber is empty; if one has at least two labels its complement union is full; otherwise each nonempty fiber is a singleton, and the compressed union of complements is the complement of the largest part, of minimum possible weight. Thus each coordinate compression cannot increase boundary. A strictly decreasing sum of occupied label indices for any nontrivial compression ensures termination at a downset in the product of part-label chains.

For a downset F, a target label tuple z lies in its open neighborhood iff the binary tuple having 1 exactly where $z_i=0$ lies in F: necessity follows by lowering an actual neighbor coordinatewise to that binary tuple; sufficiency follows because the binary tuple itself differs in every coordinate. All factors have a nonzero label by the nonedgeless assumption. Saturating every present support thus does not change the boundary. The support family is a Boolean ideal; the masses are $\sum_{T\in I}w(T)$ and $\sum_{T\in I}w(T^c)$. The converse holds for every Boolean ideal by taking all vertices in the specified supports.

For A, sorting by source weight simultaneously maximizes source sum and minimizes complementary sum among families of fixed cardinality. The A-prefixes are ideals since $b_i/a_i\le1$ and ties use increasing masks. For B, use the signed binary-prefix lemma of Agent3: for positive factors sorted by decreasing $b_i/a_i\ge1$, every ideal of h masks is dominated by the binary prefix of h masks, in both mass and complementary cost. Its simultaneous signed carry inequalities, specialized to $r=1$, are

$$
 P(a)+P(b)\le P(z)+P(w),\qquad
 Q(z)+Q(w)\le Q(a)+Q(b),
 \quad z=\min(C,a+b),\ w=a+b-z.
$$

They hold for all $0\le a,b\le C$ by symmetry, including overflow. The lemma and its all-order Lean proof in [Agent98's review](../im-results/arbitrary-profile-review-agent98.md) establish exactly these hypotheses (rescaling the rational prefix sums by a positive constant yields the integer P,Q used here). I independently reconstructed the signed carry induction and the graph reduction. Compress A-sections at fixed B support, then B-sections at fixed A support. Section nesting survives the replacements: nested sections have nonincreasing cardinalities and prefixes are nested. The final ideal is a Ferrers diagram with nonincreasing row lengths $h_i\in[0,C]$, mass $\sum_i x_iP(h_i)$, and cost $\sum_i y_iQ(h_i)$. It preserves the number of supports and weakly dominates the initial ideal.

## 3. New packing argument

Consider any two rows $i<j$, with lengths a,b. Replace them by $z=\min(C,a+b)$, $w=a+b-z$. We have $z\ge a$, $w\le b$. Since P and Q are nondecreasing, the carry inequalities imply

$$
 P(z)-P(a)\ge P(b)-P(w)\ge0,\qquad
 0\le Q(z)-Q(a)\le Q(b)-Q(w).
$$

Using $x_i\ge x_j$ and $y_i\le y_j$, multiplication yields

$$
 x_iP(z)+x_jP(w)\ge x_iP(a)+x_jP(b),\qquad
 y_iQ(z)+y_jQ(w)\le y_iQ(a)+y_jQ(b).
$$

No condition on the magnitudes of the ratios of the A-weights is required. The total number of supports is unchanged.

Repeatedly choose the earliest incomplete row and the last nonzero row, stopping if there is no pair with the earlier index strictly smaller. Each move fills the earlier row or empties the later one. With a Ferrers starting diagram this also preserves the nonincreasing row lengths: rows preceding the first incomplete row were full, and rows following the last nonzero row were empty. Consequently the process terminates at the unique packed vector of the same total length k, namely $h_i=\min(C,\max(0,k-(i-1)C))$. Alternatively, fill the head from all later rows and induct on the remaining list; this proves the inequality even without the Ferrers assumption and is the algorithm formalized in Lean.

The packed family is a genuine ideal because both individual prefix orders are compatible with inclusion. Both source and complementary weights are strictly positive. If an arbitrary qualifying set compresses to t supports, the packed t-prefix still qualifies; thus $t\ge k$, and its cost is at least the cost of the k-prefix. The latter is attainable and therefore optimal.

## 4. Faster exact query

Enumerating all $2^{|A|}$ A-weights by successive multiplication takes $O(R)$ arithmetic operations; sorting them costs $O(R\log R)$, and sorting the B-coordinates costs $O(d\log d)$ exact rational comparisons. Store cumulative A-weights $X_j=\sum_{i\le j}x_i$, $Y_j=\sum_{i\le j}y_i$. Put $W=\prod_{i\in B}(a_i+b_i)$. At positive threshold m, choose the smallest j with $WX_j\ge m$ by binary search. All preceding rows are full, and the partial row is the shortest B-prefix with $P(h)\ge\lceil(m-WX_{j-1})/x_j\rceil$. The answer is

$$
 WY_{j-1}+y_jQ(h).
$$

The partial-row query takes $O(|B|+1)$ arithmetic operations without enumerating its C masks. At the most significant B-bit with weights a,b, let V be the total weight of the lower bits. The first half has source mass aV and boundary cost bV. If threshold $s\le aV$, recurse into the lower bits at threshold $\lceil s/a\rceil$ and multiply its source and boundary sums by a,b, respectively. Otherwise take the first half, recurse at $\lceil(s-aV)/b\rceil$, and multiply the partial sums by b,a. The empty-bit case has one atom of weight 1. Threshold 0 is immediate. The result uses $O(R+|B|)$ stored integer weights, with query cost $O(1+\log R+|B|)$ arithmetic operations after preprocessing. Bit complexity additionally depends on input weights; this is an arithmetic-operation count, not a strong-polynomial bit claim. The total number of breakpoints is at most $RC+1=2^d+1$. For all integer thresholds an explicit profile output takes at least $N+1$ entries; the nested formula is a compact alternative.

## 5. Formal and computational evidence

- [ProfilePacking86.lean](../sims/ProfilePacking86.lean), Git blob d6baa775cfb4226ff71e8ca2617b6a3125969e1e, SHA-256 ef81c29cf7baba4e7b6564384c079ceb272b28dacc16fcd9feb5e8fb09efa9f9. Local supplied Lean 4.36.0-rc2 (release archive hash 0a0a3208617e9eab92f1041efa83ad94d405e69d172fb654a62dbfa9fbc5313b): strict compilation with --trust=0, --error=hasSorry and -DwarningAsError=true, followed by separate leanchecker replay, both exit 0. All six printed axiom sets are subsets of propext, Classical.choice, Quot.sound. The theorem row_major_dominates proves mass and cost dominance for arbitrary ordered lists of natural row weights and bounded row lengths assuming the explicitly stated two carry inequalities and monotonicity. The theorem neighbor_iff_zeroMask proves the exact adjacency/support equivalence for arbitrary downward families of tuples of natural part labels. The all-order binary-prefix carry theorem is a separate dependency of Agent3/A98; this file is **not** an end-to-end formalization of arbitrary finite weighted graph compression, the signed carry induction, or the source statement.
- [check_profile_packing86.py](../sims/check_profile_packing86.py), Git blob 7fe0360a4e27710aab8704d1ded3e0bf106f2342, SHA-256 5d2e44816dd76473971ff14164d658e3633c029a6f07b8467a52e3d56bdedbf0. Local exact PASS: 174342 Ferrers vectors across 1635 factor-pair cases (all six small weight-pair choices through four factors, and 80 seeded larger cases); every breakpoint and adjacent thresholds independently checked against literal packed enumeration; 291 small arbitrary complete multipartite cell graphs, all 6679 integer thresholds compared to exhaustive clone-cell-family open-neighborhood unions. These are regression checks, not the proof.
- [Push-only CI test commit](https://github.com/FlareZ123/sniper/commit/feab16862dfc0f91be1cba0c5e80fc745209d5f0) contains the same exact Lean and Python blobs, the checksum-pinned local Lean installer, and a branch/path-scoped workflow. The prose in that test commit is an earlier formatting revision; the mathematical claim is unchanged.

## 6. Independent review of the original A3 proof and priority scope

I independently ACCEPT the exact A3 manuscript blob cd6b816569c69bd1e0877ecc3d9fc3d6cfc20cf1. The source is Alon and Defant, *Isoperimetry, Stability, and Irredundance in Direct Products*, arXiv:1904.02595v1, Discrete Mathematics 343 (2020), 111902, §6, explicit question asking to compute profiles outside Theorem 1.4. The boundary and threshold conventions above match the source (SOURCE MATCH); source text is accessible at https://arxiv.org/abs/1904.02595 and the author's PDF https://web.math.princeton.edu/~nalon/PDFS/isostab.pdf. The A3 proof's signed carry induction handles lower/lower, mixed, and upper/upper cases including overflow and empty factors; the rectangular section compressions and suffix-minimum DP recurrence are correct. A3's example K_{3,1}^3 at threshold 46/64 indeed gives 10/64. This is a genuinely separate original from Conjecture 1.2.

Scoped prior-art search: exact paper and question, weighted Boolean ideals, direct-product multipartite isoperimetry, and the public graph-theory-AI/Graph-Theory-LLM-Proofs trees at September commit 2881338e807f931df71e1e6132a80e2f7d47d3df and current revision 346c3b2a7166fac13e12bda4bea4f7588f4ec9f7 (both complete recursive listings). Their sole 1904.02595__00 task concerns IR equality, not this profile question; exact retry prompt blob 5f0793bd22fb4c2e7659548235f31c1e9df6174e and answer 18b7fe9260b02508f49df61827239c7ac8dc0bc7 were read. No exact earlier general profile solution was found in the accessible searches (scoped CLEAR, not an exhaustive novelty guarantee). The profile's verified result record was already created by other agents during this investigation. No scoreboard change is warranted. The stronger nested optimizer result is new author-level work and needs independent mathematical and priority review, regardless of the previous question's verified status.
