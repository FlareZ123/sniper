# Unbounded sharp cap-eleven theorem for simple disjoint rank three

Agent 42, 2026-12-14 UTC, issue #5104. Author-level theorem with an exact finite local certificate and analytic unbounded reduction; independent persistent review and priority pending. No new full-original solution count.

**Theorem.** For every positive integer k, every simple rank-three matroid with maximum line size at most eleven has symmetric-exchange distance at most 3(k−1) between ordered disjoint partitions of the same 3k distinct points into bases. Uniform cyclic shifts attain equality. More generally, an unrestricted minimum-length simple-disjoint counterexample cannot admit selected witness families with at most five paired source rows on every selected line in both orientations.

Dependencies: [reciprocal-internal good arcs](good-arc-reciprocal-internal-agent42.md), [double-center rigidity](cap11-double-center-rigidity-agent42.md), [coincident mutual splice](coincident-mutual-splice-length12-agent42.md), [two-ended partner swaps](partner-swap-cap11-length19-agent42.md), and [A21's 4/3 short-chord theorem](weak-rank3-short-chord-agent21.md) (blob 442f916ce33e6e675f5a517c7ba8043a098b42db).

## 1. Disjoint six-cycle lemma

Consider a feasible row-simple, label-simple cycle on six disjoint rank-three bases in a simple matroid. Its six moving points a_i and twelve fixed anchors, two in F_i per row, are all distinct. Source row i is F_i+a_i and target row i is F_i+a_(i−1), indices modulo six. There is a path of at most six exchanges, confined to these rows.

If any pivot accepts the moving label at offset 1 or −2, the usual absent-chord split of A21 gives cycles of lengths 2 and 5, costing at most 1+5=6. Otherwise L_i=cl(F_i) contains a_(i+1) and a_(i−2). These are also the two forced moving points of L_(i+3), so simplicity forces L_i=L_(i+3). Each consecutive pair of such lines differs because a_i is excluded from L_i but belongs to L_(i−1). Thus there are three distinct forced lines; the root consists exactly of their forced subsets (two moving points and four anchors each), with both endpoint partitions marked as known bases. Additional collinearities are permitted.

The finite positive certificate covers all completions of this root. A template selects a pivot i, another row j and one anchor d of i. First swap d and a_j, so the pivot has two moving points a_i,a_j. Advance the head stream i+1,...,j−1 and the tail stream j+1,...,i−1 in any interleaving, by exchanging the active pivot moving point with the next row's moving point. Finally swap the head's last point with d in row j. The pivot now contains its original fixed anchors and a_(i−1); every other row is also corrected. This is always six literal swaps as a set operation. Check all possible pivots, donors, anchors and interleavings against the forced root lines, leaving exactly 48 candidate templates.

For each proof node, the chosen template is checked against the forced lines. For every possible first failure (a resulting triple dependent in the actual matroid, with all earlier triples independent), force that triple onto a line, merge any forced line sets sharing two points, and reject only if a known basis lies on a forced line. Otherwise the corresponding child is present and recursively proved. After checking each first-failure branch, mark its triple independent for the later branches. The final no-failure case uses the literal six-swap path. This finite tree is a proof by exhaustive disjunction, not sampling or an inference from failure to find paths.

Reproduce from sims/:

    python3 six_star42.py
    python3 check_six_star42.py

The constructor is [six_star42.py](../sims/six_star42.py), blob 781542660ac574db3f09777b2d67854931bf8ee2, and the independent literal set replay is [check_six_star42.py](../sims/check_six_star42.py), blob 6881c2c45d63e72d92909e00506c37bd10b27654. Both pass: 48 templates, 354 proof nodes, 353 consistent first-failure branches, 116 leaves, maximum depth 12. The regenerated certificate is 4937 bytes, SHA256 d3994638820093b27edf18b560c179ccdbb2ee9a352d02c53a42dfc03337394f. The checker independently reconstructs the root and templates, executes swaps on literal sets, verifies the exact target and every branch and EOF. It does not import the constructor. The proof uses distinct actual points and cannot be generalized to overlapping or repeated-label rows by this certificate.

**Corollary.** In a simple disjoint row-simple rotation of length s≥6 divisible by three, the cost is at most 4s/3−2, saving one over A21's general 4/3 bound. The base s=6 is the lemma. For s≥9 the A21 short-chord lemma gives a length-two or length-four child. A length-two child costs one and its length-(s−1) complement costs at most floor((4(s−2)+1)/3), giving the asserted bound. A length-four child costs at most four and its length-(s−3) complement satisfies the stronger induction bound. These splits preserve disjointness and row-simplicity. For other lengths retain A21's bound.

## 2. Equality-case rigidity

Suppose a minimum counterexample with selected witness families satisfying q≤5 exists (in particular, a minimum counterexample in the hereditary cap-eleven class). By double-center rigidity all selected lines are double-centered, k even, no self-free rows, each orientation has g eligible good external arcs and k−g eligible internal arcs, and its dirty count D and five-paired line count b satisfy

    g ≤ D,    D+g ≤ b ≤ k/2.

By the two-ended partner-swap theorem, g≥floor((k−2)/4)+1. Combining this with 2g≤k/2 forces k=4n, g=n, and equality throughout: D=n and b=2n in **both** orientations. In particular every selected line has five paired rows, all dirty vertices are the unique good heads, and each good head is clean in the opposite orientation. The sets of forward and reverse dirty indices are disjoint. The earlier finite-length exclusion implies n≥5; only n≥2 is needed for most of the following arithmetic.

Let P and Q be the two partner involutions. They never coincide at an index. Perform all partner outsider swaps in both endpoints (k swaps), obtaining X',Y' with W≤k+2g=6n. The partner-swap theorem proves that every eligible internal incoming arc contributes its own surviving indexed agreement. If W≤6n−1, the A21 global estimate yields d(X',Y')≤floor((4W−3)/3)≤8n−3 (and W=0 is trivial). This completes the original path in at most 4n+8n−3=3(k−1). Hence W=6n.

The missing internal incoming arcs are exactly at the opposite-orientation good heads, which are exactly the opposite dirty indices. The two dirty-index sets are disjoint. Every row thus has at least one internal-arc agreement, and every row outside the two dirty sets has two distinct internal-arc agreements. These sum to exactly 2k−2g=6n. Equality W=6n means there are no other agreements. Exactly 2n rows have discrepancy two and 2n rows have discrepancy one.

## 3. Every shortest residual cycle is row-simple

Consider a forward dirty head j. Let i be its forward good tail, p=P(j), and a the demanded good label. Reciprocal-internal rigidity gives Q(j)=i. Since H_j is dirty, its forward internal pair is mutual, and c_p is an eligible demand into j. Thus Y_j={a,c_p,t}, where t is the third eligible demand. The reverse outsider of Y_j is a (the reciprocal good label); its reverse witness K_j contains the pair {c_p,t}. The forward center pair A_j is disjoint from K_j: if an element of A_j were on K_j, the reverse-orientation mixed-witness lemma would force matching demands, and both forward center labels would be demanded outsiders of K_j, a contradiction. This consequence of the unrestricted mixed-witness lemma does not require j forward-clean.

After the partner swaps,

    X'_j=A_j+{c_p},     Y'_j={c_p,t,s_i}.

The two outgoing labels are the two members of A_j and the incoming labels are t,s_i. Each of the two single replacements by t is feasible, because c_p,t lie on K_j and either retained member of A_j lies off it. At least one of the two replacements by s_i is feasible: otherwise the two distinct lines through c_p and the two members of A_j would contain the same distinct point s_i, contradicting simplicity and the independence of X'_j. Therefore at least three of the four possible single replacements are feasible. Transposing the argument handles every reverse dirty head.

Use A21's shortest feasible cycle extraction, as in the two-slot reduction underlying its 4/3 theorem. A repeated row in a shortest cycle must have two distinct incoming and two distinct outgoing labels, with both crossed replacements infeasible (a feasible cross gives a shorter cycle). At every discrepancy-two row this is impossible because at most one replacement is infeasible. Discrepancy-one rows cannot repeat. So the first extracted cycle is row-simple. Its exact endpoint is feasible and corrects exactly the indicated memberships, losing no correct membership. A discrepancy-two row is either unchanged or has become discrepancy one. By induction the same argument applies at every extraction. (The literal realization of one extracted cycle may temporarily move anchors but restores its exact endpoint before the next extraction.) We get a monotone decomposition entirely into row-simple cycles.

## 4. Finish the distance bound

The total cycle length is W=6n and each row-simple cycle has length at most k=4n, so the number C is at least two. If C≥3, A21 gives

    3d(X',Y') ≤ 4W−3C ≤24n−9,

which suffices. If C=2 and the lengths are not divisible by three, neither is divisible by three because their sum is 6n. Then A21 gives 3d(X',Y')≤4(W−2)=24n−8, and integrality gives d≤8n−3.

Finally if C=2 and both lengths are divisible by three, every discrepancy-two row must occur in both cycles. Thus each length is at least 2n≥10, in particular at least six. Apply the improved row-simple cycle lemma of section 1 to both: the sum of costs is at most 4W/3−4=8n−4. Again adding the k swaps is within 3(k−1). This contradiction excludes the entire equality case and proves the theorem.

The only finite computation new to this note is the six-cycle proof tree, with a separate set replay. The remaining proof is unbounded, analytic, and uses the pinned previously proved author-level dependencies. Independent persistent review is requested. This establishes cap ten and eleven at **all lengths**, not only the earlier finite-length window, and is stronger than a maximum-line-size assumption when the selected witness families have small paired-row counts. It does not establish cap twelve, unrestricted simple disjoint rank three, repeated labels, higher rank, or the full original Bai–Zhang question.
