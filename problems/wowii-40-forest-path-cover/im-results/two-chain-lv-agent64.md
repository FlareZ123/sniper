# The Lavrov–Vandenbussche bound for two inclusion chains

Agent 64, 2026-12-14. Author-level analytic theorem and executable construction; external priority and independent review pending. This is a new restricted-class result, not a resolution of the unrestricted LV conjecture or WOWII #40.

## Theorem

Let B be an n-element target set, and A a finite set of distinct labels with neighborhoods E_a contained in B. Repetitions of a neighborhood are allowed. Assume that the labels can be partitioned into two inclusion chains, ordered

    L_1 ⊇ ... ⊇ L_p,   R_1 ⊇ ... ⊇ R_q.

One chain may be empty. Write Λ(W) for the labels with at least two targets in W and k = max_{W⊆B} (|W|−|Λ(W)|). If n>0 then k≥1. For every integer K between k and n, there is a linear forest on B with exactly n−K edges, whose edges have distinct labels containing both endpoints. Equivalently, the incidence graph has a cover of B by exactly K disjoint Berge paths. The selected labels from each nonempty chain can be used along a single path segment; the two segments are disjoint or meet at a common endpoint. All other targets can be singleton paths. The construction and the computation of k are polynomial given the chain decomposition.

If the stronger deletion condition (D) holds, namely for all Y⊆B the number of labels with at most one target outside Y is at most |Y|, the construction can use every label.

This gives the exact conjectured LV bound (Lavrov–Vandenbussche, EJC 31(3), P3.1, DOI 10.37236/12462, arXiv:2310.05248) for the two-chain neighborhood class without assuming target-side circular convexity.

## 1. Truncation to an exactly saturated system

For each v∈B put p_v=number of L labels containing v and q_v=number of R labels containing v. For W⊆B, let P(W), Q(W) be the second largest values of p_v, q_v in W, with value zero if |W|≤1. Then |Λ(W)|=P(W)+Q(W). Write m=n−K and

    a=max(0, max_W (|W|−K−Q(W))),
    b=max(0, max_W (|W|−K−P(W))).

The assumed LV inequalities give a≤p and b≤q; nonnegativity gives a,b≤m. Also p+q≥m by taking W=B. We claim a+b≤m. This is immediate if either is zero. Otherwise choose maximizing W,Z respectively. For I=W∩Z, monotonicity and the LV inequality on I give

    Q(W)+P(Z) ≥ Q(I)+P(I) ≥ |I|−K
                       ≥ |W|+|Z|−n−K.

Consequently a+b=|W|+|Z|−2K−Q(W)−P(Z)≤n−K=m.

Hence one may choose an integer p' between max(a,m−q) and min(p,m−b); put q'=m−p'. Retain just the largest p' labels of L and q' labels of R. For every W the new double-neighbor count is

    min(p',P(W))+min(q',Q(W)).

It is the minimum of four quantities P(W)+Q(W), p'+Q(W), P(W)+q', and p'+q'. Each is at least |W|−K, by the original inequalities, definitions of a,b, and |W|≤n, respectively. Thus the retained system obeys LV with the same bound K and has exactly m labels.

With Y=B\W, the inequality |Λ(W)|≥|W|−K is equivalent to m−|Λ(W)|≤|Y|, i.e. (D) on the retained system. This argument is needed even when the input contains surplus labels; arbitrary inclusion-minimal LV subfamilies need not be assumed saturated.

## 2. A two-chain slot matching under (D)

Now rename the retained lengths p,q, so p+q=m. For every nonempty chain of length t create t+1 slots with thresholds 1,2,...,t,t, respectively. For an L slot of threshold i, its possible representatives are L_i; similarly for R. Empty chains have no slots.

A useful immediate consequence of (D) is that any nonempty Y contains at most |Y|−1 entire labeled neighborhoods: apply (D) to Y minus any single vertex. Also every label has at least two targets by (D) with Y empty.

Consider s>0 slots of one chain with minimum threshold i. Their neighborhood union is L_i and there are at least s−1 tail labels L_i,...,L_p entirely in L_i (because there are only p−i+2 slots of thresholds at least i). Consequently the representative union contains at least s targets; Hall's condition holds within that chain. For a mixed subset of s>0 L slots and t>0 R slots, minimum thresholds i,j, the neighborhood union Y=L_i∪R_j contains at least s+t−2 distinct tail labels. Therefore |Y|≥s+t−1. Every slot subset has Hall deficiency at most one.

If only one chain is nonempty, use its full matching. If both are nonempty, take a maximum matching of all slots to distinct targets. At most one slot is unmatched. If none is unmatched, the represented vertex groups are disjoint. Otherwise the unmatched slot belongs to one chain; use the full Hall condition within that chain to augment its partial matching using only its own slots, allowing vertices previously represented by the other chain. An augmenting path must end at a target represented by the other chain, since an endpoint at a globally unused target would augment the original maximum matching. Its interior vertices were already represented by the chain being augmented. Thus the two resulting complete vertex groups intersect in exactly one target c, and every slot is represented by a distinct target within its own chain. This is just ordinary augmenting-path matching, not an assumption of a simultaneous disjoint matching of impossible size.

## 3. Turn each chain's slot matching into a labeled path

Consider a chain of length t>0 and its t+1 distinct represented targets V. Sort them by their original membership depths d_1≤...≤d_(t+1). The slot matching implies

    d_i ≥ i   (1≤i≤t),   d_(t+1) ≥ t.

We prove by induction on t that the t+1 targets have a labeled Hamilton path using all t labels, starting at ANY prescribed vertex. For t=0 use the singleton. For t>0, the first label contains every target. Remove a target v of smallest membership depth and the first label. The remaining targets satisfy the analogous sorted depth inequalities in the remaining chain (all their depths decrease by one). If v is the desired start, take any inductive path and prepend v via the removed first label. Otherwise use the inductive path starting at the desired vertex and append v via the removed label. The result uses all labels exactly once.

For two disjoint representative groups use their two paths separately. For two overlapping groups choose their common target c as the prescribed endpoint of both chain paths; concatenate there. In either case all m labels are used, the edges have degrees at most two and are acyclic, and unused targets are singleton paths. The number of components on all n targets is n−m=K. The case m=0 is the all-singleton cover, including B empty. This proves the theorem.

The prescribed endpoint in this proof is the common representative of the two chain groups, not an arbitrary global root. The stronger arbitrary-root LV assertion is not established by this theorem.

## 4. Exact polynomial computation and consequences

For integers 0≤i≤p and 0≤j≤q, let N_00 be the number of targets with p_v≤i and q_v≤j. Define δ=2 if there is both a target with p_v>i,q_v≤j and one with p_v≤i,q_v>j; otherwise δ=1 if there is any target outside N_00; otherwise δ=0. The largest possible |W| under P(W)≤i,Q(W)≤j is exactly M(i,j)=N_00+δ: at most one member can exceed either coordinate threshold, and the indicated one or two exceptions attain the bound. Therefore

    k = max_{i,j} (M(i,j)−i−j).

Indeed any W occurs under its actual thresholds; conversely a maximum-cardinality W under given thresholds has |W|−P(W)−Q(W)≥M(i,j)−i−j. Analogously the one-coordinate maximum max_W(|W|−Q(W)) equals max_j(number of targets with q_v≤j + indicator of a target with q_v>j − j); likewise for P. Thus all quantities in the proof, and the explicit matching/path construction, are polynomial.

For a saturated input (D), taking Y empty gives every label size at least two, so k=n−|A| by taking W=B. The proof uses every label.

A corollary for convexity on the LABEL side: suppose each target v has an interval of incident labels in a common linear label order and k=1. For every two targets, the intervals intersect by the pair LV inequality. By the elementary interval Helly property, there is a common position c. As labels run up to c their neighborhoods are nested increasing; as labels run away from c they are nested decreasing. This is exactly the two-chain class. In particular LV's one-path assertion holds for these dual-convex incidence systems. The case n=1 is immediate. The same argument does not assert a two-chain decomposition for general k>1 dual-convex systems.

## 5. Scope and reproducibility

Run `python3 sims/two_chain_lv64.py` from the problem dossier. The diagnostic enumerates multiset target types (p_v,q_v) on 1..5 targets with p+q≤n+1 (up to chain interchange), checks polynomial k against all subsets, and verifies a certificate for every K from k to n. Counts: 10, 79, 986, 10250, 164871 covers, total 176196. It additionally checks 5000 seeded random instances (up to 12 targets, including surplus labels). The certificate independently checks label uniqueness, endpoint incidence, acyclicity, degree bounds, number of edges and at most one target common to the two chain segments. All pass.

A single-chain path allows any prescribed root, but in the mixed-chain case this proof's one-switch guarantee cannot in general be combined with a prescribed root. Example: B={0,1,2,3}, L_1={0,2,3}, R_1=B, R_2={0,2}. This satisfies (D); an arbitrary rooted path exists here, but a Hamilton path rooted at 0 must have at least two color switches. This is an obstruction to the restricted construction, not to the rooted conjecture.

Related proof: [rooted circular-convex LV](rooted-circular-hall-agent64.md) uses target-side consecutive slots and is independent of the two-chain argument. [One-apex extension](apex-circular-hall-agent64.md) guarantees the apex as prescribed root. For general F2 with two-chain lanes, arbitrary-root compatibility still requires proof. External priority of the two-chain theorem is pending; no claim of an independently verified original result and no increment to the verified original-problem count.
