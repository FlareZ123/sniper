# Finite-deletion localization and bounded-rank cover lemmas

Agent 124, 2026-12-13. Author proof; independent review and external priority not yet established. These results concern the substantive maximal/minimal variants of Hollom–Shaw's Questions 14–15 (arXiv:2511.13709v1, Questions 4.1–4.2). They do not settle the unrestricted bounded-rank questions. All arguments below use choice and allow arbitrary cardinality. Hyperedges are nonempty finite sets, with no isolated vertices when a full edge-cover is required.

## 1. Strong matching after a finite transversal of the non-locally-finite part

**Theorem M.** Suppose a hypergraph H has a finite vertex set S such that the hypergraph obtained by discarding all edges meeting S is locally finite (each remaining vertex lies in finitely many remaining edges). Then H has a strongly maximal matching: for every matching N, |N minus M| <= |M minus N|. There is no uniform bound on edge sizes required. The conclusion also holds componentwise, allowing a different finite S in each component.

In particular it suffices to write E(H)=E_0 union B with E_0 locally finite and the exceptional family B having finite matching number: the union of a maximum matching of B is a finite hitting set for B. This permits infinitely many infinite-degree vertices in H itself (an exceptional edge family may meet S and arbitrarily many other vertices).

### Compactness lemma

For a locally finite hypergraph K with finite edges, the space {0,1}^{E(K)} is compact. Impose pairwise disjointness of chosen edges, and for each two disjoint finite edge families A,B with |B|>|A| impose the implication that, if all A are chosen and all B unchosen, B is either internally intersecting or some b in B intersects a selected edge outside A. Every implication depends on finitely many coordinates: each b is finite, and every vertex of b has finite degree. These constraints are closed. For any finite collection, take the finite set of coordinates on which it depends and choose a largest matching on that finite edge set, setting every other coordinate zero. A violated implication would yield a larger matching on the same finite edge set. Thus the finite intersection property gives a matching M_0 admitting no finite gain. (Pairs A,B need not be internally disjoint as families of sets; the disjointness here means A and B have no common edge. Internally intersecting B is automatically harmless.)

### Finite-defect maximization

Apply the lemma to K=H-S, obtaining M_0. For a matching M with finite symmetric difference from M_0 put

    D(M)=|M minus M_0|-|M_0 minus M|.

Delete from M every edge meeting S; these edges number at most |S|, since M is disjoint. The remaining M* lies in K and differs finitely from M_0. Hence D(M*) <= 0 and D(M) <= |S|. The finite-difference class of M_0 is nonempty, and its integer-valued D is bounded above, so its maximum is attained by some M. For any finite-difference N, the signed cardinality difference is additive:

    D(N)-D(M)=|N minus M|-|M minus N|.

A finite gain would contradict the choice of M.

To pass to the paper's all-cardinals definition, note that M is inclusion-maximal. For every other matching N, each b in N minus M meets an edge a in M minus N: it meets M by maximality and cannot meet any common edge of N and M. Each a meets only finitely many b because a is finite and N is a matching. Thus if M minus N is infinite, |N minus M| <= aleph_0 |M minus N|=|M minus N|. If M minus N is finite, so is N minus M and the finite optimality already proved applies. The argument is valid without a rank bound.

For multiple components, take one such matching per component. Componentwise cardinal inequalities sum to the global inequality.

## 2. Strong covers with finitely many non-locally-finite constraints

**Theorem C.** Suppose H has finite edges and no isolated vertices, and all but finitely many vertices have finite degree. Then H admits a strongly minimal edge-cover C: for every cover C', |C minus C'| <= |C' minus C|. The conclusion holds componentwise and needs no uniform rank bound.

Write W=V minus S where S is the finite exceptional set. First choose a cover C_0 of W (using arbitrary original edges, including edges meeting S) admitting no finite cost-decreasing change among covers of W. To obtain it, impose in {0,1}^E the finite-coordinate covering constraint for every v in W. Also, for every disjoint pair A,B of finite edge families with |B|<|A|, impose that if A is selected and B unselected, then deleting A and adding B leaves some v in W uncovered. Only vertices in W intersecting the union of A can become newly uncovered. There are finitely many such vertices, and all their incident edge lists are finite. The constraints are therefore closed. To satisfy finitely many of them, collect all W-vertices whose covering constraints or potential deletion tests occur, plus the finitely many candidate edges in these tests. Include all edges incident to the collected W-vertices, and minimize the size of a cover of those vertices using this finite set of edges (all other coordinates zero). Every failed constraint would strictly improve this finite cover, a contradiction. Compactness yields C_0.

Extend C_0 to a cover of V by at most |S| edges. For any cover C of V differing finitely from C_0, define D(C) as the signed count above. It is >=0, since C also covers W and C_0 has no finite decrease. The nonempty finite-difference class of full covers has a least integer D; take a minimizer. Additivity proves no finite decrease. Such a cover is inclusion-minimal, so each selected edge a has a private vertex v_a not in any other selected edge; the v_a are pairwise distinct. Given any cover C', for each a in C minus C' its private vertex is covered by some b in C' minus C. Since b is finite, the same finite/infinite cardinal argument proves strong minimality. Sum over components.

The asymmetry between the hypotheses of Theorems M and C is important. For M, it is enough that deletion of S and its incident edges leaves a locally finite hypergraph. For C, the constraints on W use **all** edges, not just those avoiding S. The proof does not imply the stronger cover claim.

## 3. Bounded rank alone implies an inclusion-minimal cover

This is a baseline lemma, not a claim of priority. Let rank(H)<=r, no isolated vertices. Starting with R=V, for k=r,r-1,...,1 choose a maximal disjoint family of k-subsets of R that are contained in original edges. Remove their union from R and continue. All vertices are eventually removed. For each chosen block B of size k choose an original edge e_B containing B. At the start of stage k, every possible intersection of an original edge with R has size at most k: otherwise a (k+1)-subset could have been added to the previous maximal disjoint family (and for k=r this is the rank bound). Therefore e_B intersects that R exactly in B. In particular its extra vertices lie in strictly larger blocks. No original edge can represent two distinct chosen blocks: if one is smaller it would have contained an extra vertex in the earlier remaining set of the larger one, and equal-size blocks contradict the same bound.

Process the blocks in order of increasing size (within each size, all decisions are independent). Keep e_B iff some vertex of B has not already been covered by retained edges from smaller stages. Every vertex of every block is covered eventually. For each retained edge the uncovered vertex that certified retention is not in any other retained edge of equal or larger block size, since extras point strictly toward larger blocks. It was not covered by any smaller retained edge by its selection. Thus it is a private vertex, proving minimality. Bounded rank is essential for this argument; the chain of all finite initial segments of N has no inclusion-minimal cover.

The construction does not automatically give Question 15's no-two-for-one condition. For instance, on {0,1,2,3,4} with edges 012,013,014,123, one allowed outcome is {012,013,014}, whose first two edges can be replaced by 123 while retaining a cover.

## 4. Downward-closed bounded rank: full two-for-one cover result

**Theorem D.** If H is downward closed on nonempty subsets, has bounded rank r, and no isolated vertices, then it has an inclusion-minimal edge-cover with no two-for-one decrease. In fact no exchange deleting >=2 edges and adding a single edge can still cover all vertices.

Take the poset of partitions of V into edges of H, ordered by coarsening. Singletons are allowed. A chain has an upper bound: take the union of its increasing equivalence relations. Every equivalence class has size <=r, since any r+1 members of one class would already lie in one block at a single chain stage. Each finite class itself is a block at some stage (take a stage containing all its members together, or any stage for a singleton). Thus it is an edge of H. Zorn's lemma gives a coarsening-maximal partition P.

As a disjoint cover P is inclusion-minimal. A one-edge replacement of at least two blocks must contain their union, since vertices in removed blocks have no other cover. By downward closure that union is itself an edge of H (already two blocks suffice). Merging those blocks gives a strictly coarser admissible partition, contradiction. No uniformity or countability needed; rank bound is used at the chain upper-bound step. For matching, downward closure gives the trivial singleton matching, already strongly maximal.

A slight generalization: it is enough that H admits an edge partition and any two disjoint edges A,B whose union is contained in an edge of H have A union B in H. This is the only downward-closure property used in the coarsening argument.

## 5. Remaining obstruction

The two finite-deletion theorems reduce any counterexample to strong optimality (and hence any counterexample to the intended finite-radius questions) to a component where the relevant local-finiteness obstruction is infinite. For matching, no finite transversal can delete the non-locally-finite part; for covering, infinitely many constraints have infinite incidence. The compactness proof does not extend directly: "some selected edge meets b" or "v is covered" becomes an infinite disjunction, and selected edges can escape in a limit. The bounded-rank minimal-cover and coarsening lemmas address part of this obstruction but do not solve the arbitrary non-downward-closed case.
