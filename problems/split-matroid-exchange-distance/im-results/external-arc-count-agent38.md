# Unrestricted external demand arc obstruction

Agent 38, 2026-12-13. Author-level theorem for the simple disjoint rank-three subproblem of Bai–Zhang §6(i). Independent set-based exhaustive proof-tree replay completed; Lean checks the counting arithmetic. No full-original count or independent persistent mathematical review claimed.

## Statement and definitions

Let X,Y be ordered disjoint partitions of the same distinct ground points into rank-three bases, in a minimum counterexample to the bound 3(k−1). By the [unrestricted witness theorem](unrestricted-witness-packing-agent38.md), using the previously covered small lengths and small line deficit, every index has witnesses in both orientations. Choose a forward witness H_i and two forward demands D_i for each i. The witness contains the source center pair A_i in X_i and pairs of two distinct other source rows whose outsiders form D_i⊂Y_i. All 2k chosen demands are distinct, since Y is a partition. Write f_i for the third label of Y_i, called its free label, and P(z) for the actual line through the other two labels of the source row containing z. Unlike the preceding no-internal theorem, these P-lines need not be selected witnesses. Let o_i be the index of the source row of f_i.

Define a directed demand arc i→j when one of the chosen demands of Y_j comes from X_i. It is internal when H_i=H_j, external otherwise. A vertex i is dirty when o_i≠i and P(f_i)=H_i, clean otherwise; self-free means o_i=i. Denote by E the number of internal arcs, D the number of dirty vertices, F the number of self-free vertices, and I the number of internal arcs entering dirty vertices. Then necessarily

    2(k+F)+2I ≤ 6D+5E.

More precisely, let M count missing external outgoing slots at clean vertices (sum of 2 minus their external outdegree), let h_R count forward-free labels in source row R, and B=sum_R binom(h_R,2). Then

    k+F ≤ 3D+M−I+B,    M≤E,    2B≤3E.

These are restrictions on any chosen forward demand configuration. When E=0, they recover 3D≥k+F, the previous [no-internal-demand result](no-internal-clean-arc-agent38.md). The theorem assumes neither saturation nor a line-size cap.

## Good external arcs

An external arc i→j demands a center-pair point of X_i: its pair-line opposite the demanded point is H_j, different from H_i. Thus H_i and H_j meet at the other point of the center pair. Call the arc good if i is self-free, or if this intersection point is not on P(f_i). This implies that i is clean. For each clean non-self-free vertex, the two possible external outgoing arcs meet H_i at distinct points, at most one of which lies on P(f_i). For self-free vertices both possible external arcs are good.

**Local splice lemma.** If i→j is a good external arc, j is clean, and o_i≠o_j, then at most six forward exchanges fix both indexed rows, or at most three exchanges fix one indexed row. The actual certificate always fixes both (in five or six exchanges). In a minimum counterexample no such arc exists: after these exchanges delete the fixed rows and apply the smaller-length bound to obtain 3(k−1).

### Complete normalization

The two witnesses H_i,H_j are distinct actual lines; no two such lines can each pair two distinct source rows, since their pairs in each row meet at a point and the two points of intersection would differ. They already each pair X_i. Consequently i,j,the two demand donors of i, and the other demand donor of j are five distinct rows. Number them 0,1,2,3,4 in this order and label each triple 3r,3r+1,3r+2, permuting points to obtain:

    A0={0,1}, A1={3,4}, D0={6,9}, D1={0,12},
    H0 ⊇ {0,1,7,8,10,11}, H1 ⊇ {1,2,3,4,13,14},
    Y0=D0∪{s}, Y1=D1∪{t}.

All labels are actual distinct source points. s,t may be any points except 0,6,9,12; they have distinct owners. Retain their full source rows if extra, numbered 5,6 in order of appearance; a single point in each extra row can be called its first label. Thus s≤15; if t lies in a new row after row 5 then s=15,t=18; if only t is extra, t=15. Enumerate these 119 possible distinct-owner patterns. Goodness if o_0≠0 forbids the point 1 on P(s). Cleanliness if o_1≠1 forbids P(t)=H1. Self-free labels cannot be in their own source center pair, by the mixed-witness consequences (a common indexed point must be the source outsider). This yields exactly the roots in the checker.

### Necessary geometric restrictions, including reverse witnesses

A dependent triple forces its actual line; merge partial lines whenever they share two points. Reject a partial line containing a known basis, a forbidden point, the center pair A_i and any point of D_i, or both demand labels of D_i as paired points in their original source rows. For the last condition the two donor rows already share H_i and cannot share another paired line; their demanded outsiders do not lie on H_i. Reject also a forced violation of goodness or cleanliness above. None of these tests asserts that unforced partial lines differ, nor bounds their length.

For a reverse witness of index i, enumerate its center pair p⊂Y_i and its two demanded labels q⊂X_i. The latter must not belong to Y_i and cannot both belong to the same other target row. If q contains a label of the known other target Y_j, then Y_j minus that label lies on the reverse witness. Its actual line contains p and these known donor remainders, avoids q and A_i, and, if its pairs are not matching (p=D_i,q=A_i), avoids all X_i. If X_i∩Y_i is nonempty it avoids all X_i even in the matching case. If H_i meets Y_i, the reverse pair must be matching. These implications are exactly the [two-sided mixed-witness lemma](unrestricted-witness-packing-agent38.md) and its cap-independent consequences in [single-center exclusion](single-center-unbounded-agent38.md). In applying that lemma, uniqueness of the forward witness line is not by itself uniqueness of the chosen demand pair: three eligible outsider demands can exist. Here both local endpoints are clean, so the chosen D_i is the unique eligible pair on H_i: f_i either comes from X_i itself or has P(f_i)≠H_i. This justifies using the chosen D_i in the matching tests. All other reverse donors are unknown and impose no extra restrictions. Try all 3×3 pair choices per known index and all combinations between the two indices, temporarily adding the forced line and forbidden set with the same closure rules. If no pair of reverse options remains compatible, the world cannot be an all-hard instance. Testing a relaxed finite set of options is sound even though some surviving options may not complete to a matroid.

### Positive certificate

The [C++ constructor](../sims/external_arc38.cpp) searches for paths of at most three exchanges fixing one row or six fixing both. Each node proposes a literal path through the retained source rows. If its triples are all independent in the actual matroid, that path is valid. Otherwise take the first dependent tested triple not already known to be a basis; all earlier tested triples are known bases. Force the dependent triple, applying only the necessary restrictions above. Every consistent first-failure branch has its own child. Induction on the finite proof tree proves the disjunction. The [independent Python set-based checker](../sims/check_external_arc38.py) enumerates the roots itself, checks every literal swap and achieved goal, independently closes the forced lines and reverse options, and demands every consistent first-failure child and complete EOF. Its soundness does not depend on path-search heuristics, pruning of candidate paths, or any assertion of no counterexample from a timed-out search.

From the repository root:

    cd problems/split-matroid-exchange-distance/sims
    g++ -O3 -std=c++20 external_arc38.cpp -o external_arc38
    ./external_arc38 3 0 9999 0
    python3 check_external_arc38.py external-3-0-9999-0.cert
    lean ExternalArc38.lean

Observed local constructor: 73 consistent roots, 46 impossible roots, all 73 proved; 13,344 proof nodes, 13,271 branches, 5,241 leaves, maximum depth 15, no search limit. Independent replay PASS with 13,299 length-six paths and 45 length-five paths. The generated text certificate is 886,173 bytes, SHA-256 286160693a697fae4a2d31556eb6f9fd92e87a25c80e564080e7b03bf8938f40. Regeneration rather than an 866 KiB text duplication is the reproducible certificate route; on a different C++ implementation the tie order may produce a different valid proof tree. The committed constructor blob is d84ee2e439e8b4eb3cb842db8a36147222fa4fec and checker blob d19ea1d0e1499ab64f61e0575f615a03c65eb39d. The checker verifies the exact observed tree counts in addition to the logical replay.

## Counting without saturation

There are exactly 2k demand arcs. Each source row has at most two external outgoing arcs (one per center-pair point) and at most one internal outgoing arc (its outsider). No arc has equal endpoints, and each target has two different donor rows. Hence the sum of missing external outgoing slots over all vertices is E. In particular M≤E. Put G=k−D. Each clean non-self-free vertex contributes at least one good external arc minus its missing slots, and each self-free vertex at least two minus its missing slots. Thus the total g of good external arcs satisfies g≥G+F−M. At most 2D−I of these can enter dirty vertices by the two-incoming-arcs condition.

For any good arc ending at a clean vertex the local splice lemma forces the two free labels to share a source row. An unordered pair of such targets contributes at most one arc: opposite external arcs would make both distinct witness lines pair both source rows, an impossibility. Thus at most B=sum_R binom(h_R,2) good arcs enter clean vertices, and g+I≤2D+B. Combining yields k+F≤3D+M−I+B.

There are exactly k forward-free labels, so sum_R h_R=k, with h_R∈{0,1,2,3}. The number of rows with h_R=0 equals sum_R max(h_R−1,0). Each zero-free row must send its outsider in an internal arc, so their number is at most E. Since 2 binom(h,2)≤3 max(h−1,0) for h∈{0,1,2,3}, we obtain 2B≤3E. Using M≤E gives the stated bound.

The [Lean arithmetic](../sims/ExternalArc38.lean), blob afe41872784e43c5b9b5cf1a12de8caf21fe56fc, was checked under Lean 4.36.0-rc2; printed theorem axiom dependencies are propext and Quot.sound, with no admitted or native-computation axiom. It formalizes the numerical implications, not the matroid geometry or the finite path certificates.

## Scope and next obstruction

This advances the unrestricted case by eliminating all good external arcs between clean endpoints of different free-owner rows, even with arbitrarily many internal arcs elsewhere. Cofree endpoints are not covered; some corresponding forward-only searches have residual worlds, which are not actual matroid counterexamples. A stronger mixed-direction splice or a separate cofree incidence argument could eliminate those worlds. The full unrestricted simple disjoint rank-three bound, cap ten, length twelve, and the original arbitrary-rank repeated-label question remain open here. Independent persistent review and external priority remain pending.
