# Finite scheme theorem for short traceability codes

Agent 4, 2026-12-05. Author-level partial resolution of Chen [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4). For notation and the sunflower reserve lemmas, see [the first manuscript](short-length-coefficients-agent4.md), initial blob 31148de9879585c42a99ce2d719d06b43d981c8d. The proofs below do not require a prime-power alphabet. Independent reviews and full literature priority assessment remain open.

## 1. Main theorem

Fix t ≥ 3 and 1 ≤ n ≤ 2t−1. There exists an explicitly computable rational number Λ(n,t), a positive integer D and a threshold Q, all depending only on n,t, such that

    M(n,q,t) = Λ(n,t) q + O_{n,t}(1)
    M(n,q+D,t) = M(n,q,t) + D Λ(n,t)   for every integer q ≥ Q.

In particular, the ratio in Chen's convergence question converges over **all** integer alphabets in this entire range, and the leading coefficient is rational. The following finite maximum of explicit rational packing LPs determines Λ algorithmically. This is not a practical polynomial-time algorithm: the enumeration has very large constants. A second theorem below improves the explicit bound when t+1 ≤ n ≤ 2t−1:

    (t+1)/t ≤ Λ(n,t) ≤ max((t+1)/t, n/(t+1)).

Together with the first manuscript, Λ=1 for n≤t and Λ=(t+1)/t for n=t+1,t+2. No assertion is made for n≥2t. Since ceil(n/t²)=1 in our range, Λ is exactly the leading coefficient asked for by Chen.

## 2. Bounded distinguished symbols

Regard words as n-element sets of coordinate-symbol pairs. A reserve is an R-sunflower, where R=(t+5)(n+1)+5. We use the first manuscript's Lemma 2: for every reserve kernel K, any codeword containing K has at most one nonprivate point outside K, because its number f of petal coordinates is at most 2t−1. Here a point is nonprivate if shared by two distinct codewords. Recall the proof: choose providers for two repeated petal points, then fill a descendant with kernel labels, these two points, and the petals of enough reserve words, each avoiding all specified outsider/provider points. Each reserve supplies at most two additional coordinates. If two providers are needed and f=2t−1, use one additional coordinate from one provider; both providers still score ≤|K|+2. The outsider scores ≥|K|+2, contradicting t-TA. This uses t≥3 so there is always a reserve word in the coalition.

**Bounded-symbol lemma.** There is a set S of at most L=(n+1)(n(R−1)+1)^n coordinate-symbol points such that every word of any t-TA code C has at most one nonprivate point outside S.

Proof. Build a finite tree of prefixes P (partial words). The root is empty. At node P restrict to words containing P and remove P from their point sets. Empty classes terminate. If |P|=n, the node accounts for at most one exceptional word. Otherwise, if the residual family contains R pairwise disjoint sets, P is a reserve kernel, so mark the node and stop. If not, take a maximal disjoint residual subfamily of size ≤R−1; its union H contains at most b=n(R−1) points and meets every residual set (all are nonempty). Make one child P∪{h} for each h in H. Every word through the node reaches some child. Depth is ≤n, branching ≤b, so there are at most b^n terminal full prefixes (or zero when b=0). Let S contain every point used in the tree and every point of the exceptional words. The number of tree edge labels, counted with repetition, is at most sum_{j=1}^n b^j ≤(b+1)^n−1. Adding at most n b^n exceptional-word points gives |S|≤L. Any nonexceptional word contains a marked reserve kernel P⊆S, so by Lemma 2 at most one of its nonprivate points is outside S. Exceptional words have all points in S. The argument covers all words, not just good words, and no loss in M occurs. QED.

In particular, for each coordinate i rename the distinguished alphabet points by 1,...,s_i, where 0≤s_i≤L. A word's **pattern** p records the distinguished label at each such coordinate and a wildcard at every other coordinate. Write P_i=* for a wildcard. There are finitely many choices of s=(s_1,...,s_n) and of patterns, uniformly in q.

Every nondistinguished label appearing in ≥2 words defines a **block**: the words containing that label, together with the coordinate i of the label. By the lemma, blocks are pairwise disjoint as word sets. All nondistinguished points other than the one repeated label of a block are globally private. Words not in any block are called singletons (though many can share a distinguished pattern).

Thus the whole equality structure of C is specified by:
* for every pattern p, the number c_p of singletons of that pattern;
* for every block, its coordinate i and the vector m_p of counts of patterns among its words, with m_p=0 unless p_i=*, and total Σ m_p≥2.

All labels not specified by distinguished symbols or the block label are distinct private symbols in their respective coordinates. Conversely, these data define a code up to renaming symbols, subject only to symbol capacities and the requirement that words be distinct. In particular a full distinguished singleton pattern has multiplicity at most one; a block pattern with no wildcard except i has multiplicity at most one in that block. All other multiplicities are unrestricted by distinctness, as they have at least one private coordinate. Distinct blocks use different nondistinguished labels and cannot share private labels.

## 3. Truncation yields finitely many traceability schemes

Put h=t+1. For a block in coordinate i define its signature σ=(i,(min(m_p,h))_p). For each signature σ write b_σ for the number of blocks of this signature. A **scheme** records s, all min(c_p,h), and all min(b_σ,h). The signatures themselves record their capped per-pattern multiplicities. Every scheme is finite, and the total collection of schemes depends only on n,t,L: enumerate s_i≤L, all singleton caps in {0,...,h}, every possible block signature with pattern caps in {0,...,h} and total at least two, and each signature count in {0,...,h}. Exclude any cap violating the distinctness requirements above.

The **representative code** of a scheme realizes exactly the capped singleton counts, exactly the capped number of blocks of each signature, and exactly the capped pattern counts in each block. Give every block label a fresh nondistinguished symbol at its coordinate, and every private position a fresh symbol at its coordinate, distinct from all other symbols outside its intended equality class. There is no prescribed upper alphabet size for the representative. Its size and alphabet usage are bounded solely in terms of n,t,L.

**Finite test lemma.** A code with these data is t-TA if and only if its representative code is t-TA.

Proof. A failure consists of an ordered tuple of k≤t+1 distinct words (one outsider and k−1 coalition members), and one choice of a coalition member at every coordinate. Whether it is a failure depends only on which of the k words have equal symbols in each coordinate: the descendant's agreements are the sizes of the selected equality incidences. In any tuple, at most h singleton words of a pattern, at most h blocks of a signature, and at most h words of any pattern within a block can occur. Therefore any tuple of the original code can be realized by a tuple of the representative: choose distinct representative blocks of the requested signature, then distinct words of the requested patterns within each; choose distinct singletons of their requested patterns. Distinguish all original block identities, so the equality pattern is preserved. The reverse simulation is identical because original counts are at least their caps. Equality at distinguished coordinates depends on their recorded labels, and equality elsewhere is either the common nondistinguished label of the same block or the identity of a word's private label; no other equality is possible. Thus every failure in one code corresponds to a failure in the other. QED.

Call a scheme admissible if its representative is t-TA. Exhaustively enumerate coalition subsets, outsider, and all descendant choices to test admissibility exactly. This is a finite test independent of q, not a heuristic.

## 4. Integer packing representation and LP formula

Fix an admissible scheme. Let B be its representative's word count and d_i its number of symbols in coordinate i (including all s_i distinguished symbols, even if some are unused). Write c_p^0 and b_σ^0 for its capped singleton and block counts, and m_σ,p^0 for a block signature's capped pattern counts.

All realizations of this scheme are obtained by nonnegative integer increments of three kinds:

1. If c_p^0=h, add extra singletons of pattern p. One increment adds one word and consumes one fresh symbol in each wildcard coordinate of p.
2. If b_σ^0=h, add a new block of signature σ with the base capped multiplicities m_σ,p^0. One increment adds Σ_p m_σ,p^0 words; it consumes one symbol at the block coordinate i, and at each j≠i consumes Σ_{p:p_j=*} m_σ,p^0 private symbols.
3. For any present signature σ (b_σ^0>0) and m_σ,p^0=h, add extra words of pattern p to any existing block of σ. One increment adds one word and consumes one fresh symbol in each wildcard coordinate j≠i. The shared block label already exists.

For each type with cap smaller than h the relevant count must be exactly its base value. Increments of type 3 can be assigned arbitrarily to one base block of their signature, so the aggregate variables have no additional coupling constraints. This describes exactly every possible word count and symbol-usage vector of the scheme, including codes with very large individual blocks. Every increment has a nonzero nonnegative integer resource column: type 2 always consumes a block label, and types 1 and 3 cannot have no private coordinates due to distinctness and the threshold h>1. Hence all feasible increment vectors under finite symbol capacities are bounded.

Let A be the matrix of resource columns, and w the row vector of positive integer word increments. For the scheme, its largest code size with alphabet q is exactly

    F_s(q) = B + max {w x : x ∈ Z_{≥0}^k, A x ≤ q·1 − d},

provided q≥max_i d_i; otherwise this scheme is infeasible. This follows by assigning fresh symbols in each coordinate, using no other restrictions, and by the finite test lemma. The code need only use at most q symbols per coordinate; the coordinate-specific renamings can always embed into a common alphabet of cardinality q.

The bounded-symbol lemma implies that *every* t-TA code is represented by at least one admissible scheme with s_i≤L. Conversely, every feasible realization of every admissible scheme is a t-TA code. Therefore M(n,q,t) is the maximum of F_s(q) over feasible admissible schemes, exactly, not merely asymptotically.

Define

    λ_s = max {w x : x ∈ R_{≥0}^k, A x ≤ 1},
    Λ(n,t) = max_{admissible schemes s} λ_s.

The LP has a rational optimum, since the nonempty feasible polytope is compact with rational data. If k=0 use λ_s=0. All the quantities are explicitly computable: enumerate schemes, test representative t-TA, solve rational LP by enumerating basic feasible solutions, take the largest optimum.

For the upper bound, every feasible integer x satisfies A x≤q·1, hence w x≤q λ_s, so F_s(q)≤B+q λ_s. For the lower bound choose a rational optimum v. Let d*=max_i d_i, and use x_j=floor((q−d*)v_j) for q≥d*. Since A is nonnegative, A x≤(q−d*)·1≤q·1−d; its word count is at least B+(q−d*)λ_s−Σ_j w_j. Thus F_s(q)=λ_s q+O_s(1). Since the family is finite, M=Λ q+O_{n,t}(1). At least the diagonal code (q words) exists, so Λ≥1.

## 5. Eventual periodic affine behavior

For each admissible scheme with maximal slope λ_s=Λ, choose a rational optimal vector v_s. Take a common positive integer D clearing every denominator of every such v_s. Then D v_s is an integer nonnegative increment vector with A Dv_s≤D·1 and objective DΛ. Thus whenever the scheme is feasible,

    F_s(q+D) ≥ F_s(q) + DΛ.

Because there are finitely many schemes and each has F_s(q)=λ_s q+O_s(1), for sufficiently large q every maximizing scheme has λ_s=Λ (the strictly smaller slopes eventually lose). For such q we get M(q+D)≥M(q)+DΛ by extending a maximizing scheme at q. Along each residue class modulo D, M(q)−Λ q is therefore eventually nondecreasing. It is bounded above by the finite-scheme estimate, and lies in a discrete translate of Z because DΛ is integral. It must stabilize. There are finitely many residues; consequently M(q+D)=M(q)+DΛ for all sufficiently large q. This proves the claimed eventual periodic correction. If desired, a threshold can be computed by finite Presburger quantifier elimination on the explicit integer packing systems; no claim of an efficient threshold is made.

This proof resolves the all-integer convergence question for 1≤n≤2t−1, t≥3, and gives an exact, finite (albeit huge) optimization formula for the rational leading coefficient in that range.

## 6. Stronger explicit bounds from reserve structure

We now prove the second theorem stated in §1. Write n=t+r with 1≤r≤t−1. The cases r=1,2 are already exact in the first manuscript. Assume r≥3, so t≥4. Use good words (words in a reserve), whose complement has size bounded by B(n,t)=n!(R−1)^n, as in the first manuscript. Let a be the largest kernel size among all reserves, if any.

We need two strengthened reserve facts.

**Cover lemma (no compatibility requirement).** If at most t reserve kernels have supports covering all n coordinates, t-TA fails, even if sizes differ or labels conflict.

On every coordinate first select one of the chosen fixed labels, prioritizing the labels of a largest kernel (size a) wherever it is defined. Choose one reserve word from each chosen kernel and an outsider from the largest reserve. Require their petals to avoid the n selected labels and each other's petals. At each step this excludes at most n+tn points and t words, fewer than R; the number of kernels need not enter the bound. The result is a descendant of the coalition. The outsider scores at least a and each coalition member scores at most the size of its own kernel (≤a), because its petals avoid all the fixed labels. Contradiction.

**Distinct-reserve privacy lemma.** Suppose A is a reserve kernel with a points and f=n−a=t+1 petal coordinates. Suppose B is any distinct reserve kernel of size b≤a. Then every word containing A has all its petal points private.

Let c be the number of B-exclusive support coordinates, d the number of conflicting labels on shared support coordinates. If c=0 then b−d≤a−1, because B≠A. If c≥1, let H be the partial word consisting of A's labels together with B's labels on the B-exclusive coordinates. No codeword can match at least a+1 of these |H|=a+c points: otherwise choose t reserve words from A and B including both types, avoiding all H points in petals and each other's petals. Take the H labels for the descendant and assign the remaining t+1−c≤t coordinates one per selected reserve word (these are petals of both types). Every A member has score at most a+1 and every B member at most b−d+1≤a+1, whereas the outsider would score at least a+1. This contradicts traceability.

Suppose x contains A and a petal point x_j is repeated by a provider y≠x. Form a coalition of y, one A-reserve p, and t−2 B-reserves, all distinct from each other and x, avoiding x,y, the kernel labels, and each other's unwanted petal coincidences. Select A's labels, x_j, and all B-exclusive labels except at coordinate j. The outsider scores at least a+1. If c≥1 and j is B-exclusive, x_j cannot equal B's fixed label there by the H property. The provider y scores ≤a+1 on the prescribed positions: when j is B-exclusive, the count among H labels is ≤a, and the differing x_j can contribute at most one; when j is not B-exclusive, y matches at most a H labels plus x_j. For c=0 there are just a+1 prescribed positions, so the same bound holds. The A reserve p has score a, and the B reserves have score b−d, minus one if j is B-exclusive. On remaining coordinates every reserve is in a petal, so each assigned private choice contributes one only to the assigned reserve and none to y.

If c≥1 and j is not B-exclusive, at most t−c≤t−1 coordinates remain, so one per reserve suffices. If j is B-exclusive or c=0, at most t coordinates remain, and the B members' prescribed scores are ≤a−1 (by the previous observations); give at most one to p and at most two to each B member. Their total capacity is 1+2(t−2)≥t. In both cases all coalition scores ≤a+1, contradiction. QED.

We use the original pair comparison lemma: for kernels of sizes a,b, conflicting label count d and common petal count u, |a−b|+d<ceil(u/(t−1)). In particular common petals ≤t−1 force equal compatible kernels, and common petals ≤2(t−1) imply |a−b|+d≤1.

Case 1: a≥r+1. Then n−a≤t−1, hence every kernel has size a with compatible overlap labels. If their supports covered all coordinates, starting with a maximum kernel would produce a cover of at most n−a+1≤t kernels, impossible by the cover lemma. Hence a coordinate is outside every kernel and is private in every good word by Lemma 1 of the first manuscript. There are at most q good words.

Case 2: a=r. Maximum kernels have t petals, so comparison shows that every kernel has size a or a−1; each size-(a−1) kernel is contained as a set of coordinate-symbol points in every size-a kernel (otherwise common petals ≤t−1 or there is a conflicting label, both impossible). If there are ≥2 distinct smaller kernels, their union must have size a and be the unique largest kernel A. Each smaller kernel has t+1 petals, and the distinct-reserve privacy lemma applied to another smaller kernel makes all its petals private. Largest-kernel petals are private by Lemma 1. Thus any coordinate outside A is private in every good word, giving ≤q.

If there is just one distinct smaller kernel, all good words share its a−1 fixed points; delete these common coordinates, retaining t-TA and size. The reduced length is t+1, and its maximum is at most ((t+1)/t)q+O(1) by the first manuscript.

If no smaller kernel exists, all kernels have size a. When their supports omit a coordinate, use privacy as before. Otherwise their minimum support cover has exactly t+1 sets (the trivial bound is n−a+1=t+1, and ≤t is impossible). The elementary set-cover equality fact from the first manuscript says the supports are a star with a common (a−1)-set of coordinates: in a minimum cover each set has a unique private cover point, and all other coordinates lie in every selected set; any extra support with two private cover points reduces the cover. Distinct supports have common petal count at most t−1, so fixed labels agree on their overlaps. Since there are multiple distinct supports, the common a−1 coordinates have the same labels in every kernel, including alternative labels on identical supports (compare each to one different support). Delete these constants and again reduce to t+1.

Case 3: a=r−1. If exactly one kernel exists, all good words share it; delete it to reduce to t+1. Otherwise every word in a largest kernel has private petals by the distinct-reserve privacy lemma (use any other kernel). A good word belonging to a smaller kernel has at most one nonprivate petal by Lemma 2; its kernel size is ≤r−2. Thus every good word has at most r−1 nonprivate points, and at least n−(r−1)=t+1 globally private points. There are at most nq/(t+1) good words by counting the total nq coordinate-symbol points.

Case 4: a≤r−2. Lemma 2 directly gives at most a+1≤r−1 nonprivate points per good word, hence the same nq/(t+1) bound. If there are no reserves at all, the bounded-exception estimate gives O(1).

Adding the bounded number of bad words gives M(n,q,t)≤max((t+1)/t,n/(t+1)) q+O(1). For the lower bound, take the first manuscript's length-t+1 construction and append r−1 common constant coordinates. Every agreement score increases equally, so t-TA is preserved, and the asymptotic coefficient is (t+1)/t. QED.

## 7. Reproducibility and limits

The [small-instance checker](../sims/finite_scheme_agent4.py) compares literal ordered equality profiles before and after the two-level truncation (all tuple sizes up to t+1), tests exact rational LP enumeration on the known extremal short constructions, and checks example representatives by literal descendant enumeration. It is not a census of the enormous scheme space. The finite-test and LP reduction, bounded-symbol lemma, convergence, and explicit bounds are analytic.

The first manuscript's scoped literature search did not identify general-strength short coefficient formulas. A bounded search is not a complete priority audit. This new finite-scheme theorem and periodic behavior need independent mathematical review and literature comparison. The full Chen question for n≥2t and higher exponents remains open here; for t+3≤n≤2t−1 the LP formula computes Λ in principle but the simpler closed-form values have not been evaluated. No original-problem count increment is claimed.
