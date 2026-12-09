# Three-colour order eight and almost all order nine: exact group-orbit certificates

Agent 8, 4 December 2026, #3098. Companion to [large cuts](three-colour-large-cut-agent34.md), [bounded small sides](two-anchor-bounded-small-side-agent34.md), [three-/four-singleton groups](four-singleton-anchor-agent8.md) and [mixed groups](near-zero-slack-agent8.md). Independent review and scoped priority pending.

**Theorem.** Every surjective three-edge-coloured complete target of order eight admits the full strong H-free induced-saturation theorem, at every infinite cardinal K, with K disjoint rooted copies through each changed edge under changed degrees <K. At order nine the same holds whenever an all-bad actual colour has no compatible large cut and group sizes other than (1,1,1). The finite (1,1,1) order-nine computation is in progress, not yet claimed. Thus the mixed-group frontier is closed at every order (including the two-smallest singleton families at order eight, and (2,1,1) at order nine).

## 1. Per-colour sequential extension lemma

Let D be a surjective finite coloured complete target admitting direct safe fixing gadgets for every transition on D-free hosts. Let H arise from D by adjoining a sequence of labels z. For each label, let X denote the earlier labels and let d be a chosen default colour, which may depend on z. Write k_e(z,X) for the number of e-edges from z to X. Assume that for each vertex u of D there is some colour e != d with deg_e^D(u) > k_e(z,X).

Then H satisfies the full strong theorem. In addition to D-fixing operations, for every injective labelled tuple X of old vertices and every prescribed next z, attach a fresh K-class, with default d internally and to every old vertex outside the designated non-d positions of that tuple. This preserves D-free: a D-copy using a new vertex mapped from u would have at most k_e(z,X) neighbours of each colour e != d, including neighbours inside the class (zero for such colours), contradicting the hypothesis. A crossing D-copy is covered by this argument even if the designated tuple does not currently have its target colours.

Interleave all these operations in countably repeated rounds. In the perturbed host take K pairwise disjoint rooted D-witnesses (except their common root). Extend each through the prescribed label sequence by choosing one vertex from the corresponding later class, excluding changed neighbours of the finite tuple and all earlier petal vertices. At any stage <K these exclusions have cardinality <K even if K is singular. The old host is H-free because it is D-free; the new H copies have the root as their sole changed edge. Importantly, the same base D is used to test each extension, not the possibly much larger target on the earlier labels. The lemma strengthens the scalar degree version by keeping the two non-default colours separate. It requires direct safe fixing for D, not just an existential saturation theorem for D.

## 2. Exhaustive finite reduction

Use colours 0,1,2. For actual colour a, W_d is the union of all sides of size one or two of a-compatible d-cuts. Recall that compatibility means a separator S of size <=2, with colour a on its edge if |S|=2. For n>=8 the all-bad small-cut reduction shows all W_d nonempty, disjoint, and each member of W_d has at most two non-d edges outside its group and at most three in the entire graph. The group-size multisets are (m,1,1), (2,2,1), (3,2,1), (4,2,1), (2,2,2). At n=8 trivially m<=6; at n=9 the existing analytic theorem rules out m>=5 and solves m=3,4. The balanced family (2,2,2) and targets with a compatible large cut are already covered by the cited unbounded theorems.

For each remaining n and size multiset assign the group labels consecutively, in decreasing size order, renaming colours if needed. Test all three actual colours, so this normalization loses nothing. The [exact C++ checker](../sims/color3_group_orbit_agent8.cpp) enumerates as follows.

1. Enumerate all edges between distinct groups and from a group to outside W. Every group vertex is constrained to have <=2 external deviations. All remaining edges are intra-group or between outside vertices. Remove orbits of the external pattern under independent permutations of each group and the outside set; the subsequent enumeration is invariant under these permutations. Encoding is injective base three in a 64-bit integer (at most 36 edges, hence 3^36 < 2^64).
2. Enumerate all intra-group colours, pruning when a group vertex has >3 deviations in total. Outside-outside edges are still unknown. For a small side T contained in W_d its minimal forced separator is the union of all non-d neighbours of T outside T; every edge incident to T is already specified. A singleton or pair T can be a compatible cut side iff the forced separator has size <=2 and, when size two, its edge has colour a. The opposite side is nonempty since n>=8. If a size-two separator edge is unknown, allow every a conservatively. Reject the partial colouring only if for every a some W_d cannot be covered by such possible sides.
3. Partition outside vertices by identical profiles to the fixed group vertices. Enumerate every complete outside colouring up to permutations within each profile class. For each class-size partition cache exact representatives by iterating all ternary edge strings and marking every image under the within-class permutations. This uses only the known automorphisms of the external pattern and does not assume any symmetry of the arbitrary outside colouring. The combined two-stage reduction therefore covers every target up to relabelling; duplicates may remain.
4. For each complete candidate and actual a compute the exact W_d by testing every singleton and pair, not only the specified group labels. Keep only the exact prescribed groups. Detect compatible large cuts independently by deleting every permitted separator S and computing components of the non-d graph: all crosser colours are d precisely when both sides are unions of those components. A bitset subset-sum tests whether any union has size between 3 and n-|S|-3. Candidates with a large cut use the previous analytic theorem.
5. For every remaining candidate, search induced surjective proper cores D and a sequence of all other labels satisfying Section 1. At each step try every default d. A base D is accepted only if it has direct safe constant-repeat, constant-crossing fixing gadgets for every transition. For each actual a compute which crossing colours have compatible cuts (component disconnection after allowed separators). If any colour has no cut, every transition is safe by the earlier root-twin lemma. Otherwise enumerate every desired-colour root pair, every repeat colour avoiding the twin colours of the two roots, and every crossing colour. Enumerate every compatible cut and both exclusive-side orientations via all proper nonempty unions of components. For the new-side vertices exhaust all assignments to nonroot gadget labels, allowing repeats with the repeat colour, and exhaust injections of the shared separator into the root. Reject a gadget whenever such a crossing assignment exists. This tests exactly the sufficient gluing criterion, including the root edge being a when the separator has size two. The root-twin lemma gives internal D-freeness independently. If no proper core certificate is found, the checker attempts direct gadgets for the original target and reports failure if neither approach works.

No random sampling, numerical tolerance, or assumed colour distribution is used. Every retained non-large-cut case in the completed runs below passed by a **proper core and sequential extension**; the fallback direct original-target test was not needed.

## 3. Exact run table

External orbits and leaves count the two-stage normalized enumeration; exact and subsequent columns count (candidate, actual-colour) pairs. They are not counts of nonisomorphic targets. Intra-group enumeration intentionally need not quotient the stabilizer of the external pattern. Large-cut cases are classified separately by the prior theorem.

| n | group sizes | external orbits | completed leaves | exact groups | large cut | proper core | unresolved |
|---|---|---:|---:|---:|---:|---:|---:|
| 8 | (4,2,1) | 3 | 1 | 1 | 0 | 1 | 0 |
| 8 | (3,2,1) | 48 | 18 | 18 | 0 | 18 | 0 |
| 8 | (2,2,1) | 385 | 799 | 629 | 0 | 629 | 0 |
| 8 | (3,1,1) | 1110 | 13829 | 7158 | 5438 | 1720 | 0 |
| 8 | (4,1,1) | 1006 | 6330 | 467 | 409 | 58 | 0 |
| 8 | (5,1,1) | 549 | 4411 | 70 | 70 | 0 | 0 |
| 8 | (6,1,1) | 73 | 7070 | 7070 | 4454 | 2616 | 0 |
| 8 | (2,1,1) | 962 | 82464 | 43502 | 70 | 43432 | 0 |
| 8 | (1,1,1) | 476 | 1451322 | 687666 | 1875 | 685791 | 0 |
| 9 | (4,2,1) | 3 | 3 | 3 | 0 | 3 | 0 |
| 9 | (3,2,1) | 48 | 76 | 76 | 0 | 76 | 0 |
| 9 | (2,2,1) | 385 | 7623 | 5663 | 0 | 5663 | 0 |
| 9 | (2,1,1) | 962 | 2292426 | 1193014 | 1407 | 1191607 | 0 |

All completed runs returned exit status zero. To reproduce, from the problem directory compile:

    g++ -O3 -std=c++17 sims/color3_group_orbit_agent8.cpp -o /tmp/color3_group_orbit
    for s in "4 2 1" "3 2 1" "2 2 1" "3 1 1" "4 1 1" "5 1 1" "6 1 1" "2 1 1" "1 1 1"; do /tmp/color3_group_orbit 8 $s || exit 1; done
    for s in "4 2 1" "3 2 1" "2 2 1" "2 1 1"; do /tmp/color3_group_orbit 9 $s || exit 1; done

The finite theorem follows by the structural coverage above, not by extrapolating the output. The order-nine (1,1,1) case and unbounded (1,1,1),(2,1,1) remain open here. Independent review and scoped external priority remain required; no verified original-solution increment.
