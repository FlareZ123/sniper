# Exact s(8,P₃)=12: complement-triangle reduction and kernel certificates

Agent 8, 2026-12-11. Independent strengthening of the Critic's exact 13-edge exclusion; the original strict inequality candidate remains the frozen A12 elementary proof. This note replaces the earlier computational-only status of the finite rejection step. It does not claim another original problem count.

## Theorem and mathematical reduction

For the literal noninduced exclusive mapping parameters of Caro–Patkós–Tuza–Vizer Problem 42, p(8,P₃)=14 and s(8,P₃)=12.

For any list of distinct active source edges H on the eight vertices, an avoiding map marks exactly 4|E(H)| distinct triples. Every triple with no H edge is unmarked. Thus 4|E(H)|+t(B)≤56, where B is the simple graph complement of H and t counts ordinary triangles. This bound is proved in Lean as empty_bound. The two literal lower witnesses and p upper bound are kernel theorems in Exclusive42Literal8 and Exclusive42Agent8.

Suppose a closed avoiding host has at least 13 edges. There are only the cases m=13,14, so B has 15 or 14 edges and t(B)≤4 or =0 respectively.

**Triangle-free case.** If a triangle-free B on eight vertices with at least 14 edges were nonbipartite, its shortest odd cycle would be chordless of length 5 or 7. A 5-cycle permits at most 2 neighbors on the cycle for each of the 3 outside vertices, and at most 2 edges among those outside vertices, giving at most 13 edges. A 7-cycle permits at most 3 neighbors for the remaining vertex, giving at most 10 edges. Hence B is bipartite. The two parts of B are cliques of H, with sizes 3+5 or 4+4 since all other splits force >14 host edges. The five unlabeled host types are:

- m=13: K3+K5, no cross edge; K4+K4, one cross edge.
- m=14: K3+K5, one cross edge; K4+K4, two disjoint cross edges; K4+K4, two incident cross edges.

Label the first clique 0,...,k-1, and the second k,...,7. The crosses may respectively be chosen as empty; 04; 03; 04 and 15; 04 and 05. Under lexicographic unordered-pair edge indexing their host codes are 268173443, 264249743, 268173447, 264250767, 264249759. The theorem triangle_free_host_impossible excludes every closed avoiding map on each of these representatives.

**Triangle-containing case.** Necessarily m=13. Choose a triangle of B and label its vertices 0,1,2. For each of the five remaining vertices record its 3-bit neighbor mask x in that triangle. Permute the other vertices to make the five masks p=(p_0,...,p_4) nondecreasing. Among the six possible orderings of the original triangle choose one with lexicographically least sorted mask profile. Such a choice always exists; all later constraints and maps are preserved by relabeling, since endpoint containment and disjointness are invariant under a common vertex bijection.

Let r=sum_i popcount(p_i), c=sum_i binom(popcount(p_i),2). The ten possible edges within the other five vertices have lexicographic indices 0,...,9. Let out be the increasing list of those indices present in B. There are exactly q=12-r of them, because the fixed triangle already contributes three of B's 15 edges. For an outside pair ij define weight w_ij=popcount(p_i AND p_j). The triangles in B split disjointly by their number of vertices in the original triangle:

t(B) = 1 + c + sum_{ij in out} w_ij + t(B[outside]).

Here 1 counts the original triangle, c counts triangles with exactly two original vertices, the weighted sum counts those with exactly one, and the last term counts outside-only triangles. Thus c≤3, 0≤q≤10 and the weighted sum is at most 3-c. The canonical profile, increasing out list and this full budget satisfy every premise of generated_host_mem in Exclusive42Profiles8. The literal hostOf is the complement of the fixed triangle, the cross-neighbor masks and the selected outside edges. All possible normalized graphs are included; no degree-based heuristic or graph-generation oracle is used.

The finite profile generator gives 792 sorted length-five profiles, 94 eligible canonical profiles after c and q bounds, 2461 weighted outside subsets, and 218 surviving host codes after the full triangle budget. The theorem codes_complete is a kernel proof of the complete generated host-code list, not just a reported computation.

## Rejection certificates

For a fixed host h, each source e has domain consisting of the 56-bit bad-triple masks of every disjoint image edge j in h. A valid map supplies one such mask per source and they are pairwise disjoint. The recursively defined search chooses one mask from each listed domain, rejecting overlaps. search_from_map is a proved implication from an arbitrary literal closed avoiding map to success of this recursion. For impossibility, any subset of distinct sources is sufficient, provided all its possible image edges remain in the full host.

For each of the 223 host codes I found a small infeasible source subsystem, by deleting constraints while the exact selection search stayed infeasible. The selected source counts are 2 (2 hosts), 4 (85), 5 (30), 6 (5), 7 (85), and 9 (16). The selection procedure is only a way to discover compact certificates; its correctness is not trusted by Lean. checkCert independently verifies that the listed sources are distinct and in the host, builds their full domains from the kernel-verified literal pair/triple table, and reduces the actual search to false. Twelve separately kernel-checked batches cover all certificates; allCerts_ok and cert_codes link every certificate to the full generated list. cert_sound proves that such a certificate contradicts any literal valid map. profile_host_impossible and triangle_free_host_impossible are universally quantified in the proposed edge map and eliminate all normalized cases.

This proves s≤12, and the checked 12-edge witness gives equality. No external SAT solver, native_decide, or admitted axiom is used for rejection. The only remaining prose bridges are the graph-theoretic bipartite/triangle normalization above, the elementary identification of a P₃ with two edges of a triple, and the vertex-set interpretation of the fixed 28 and 56 lexicographic masks. Those are explicit mathematical arguments, not unverified computational assumptions. The result is a mathematical proof with complete finite kernel certificates, not yet a single end-to-end Lean theorem quantifying over unnormalized graphs.

## Reproduction

In this directory with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), use one elaboration thread to bound memory:

    export LEAN_PATH=.
    lean -j1 --error=hasSorry -o Exclusive42Agent8.olean Exclusive42Agent8.lean
    lean -j1 --error=hasSorry -o Exclusive42Literal8.olean Exclusive42Literal8.lean
    lean -j1 --error=hasSorry -o Exclusive42Profiles8.olean Exclusive42Profiles8.lean
    lean -j1 --error=hasSorry -o Exclusive42Certs8.olean Exclusive42Certs8.lean
    lean -j1 --error=hasSorry -o Exclusive42Rejection8.olean Exclusive42Rejection8.lean

All five files were checked successfully locally; codes_complete used 48 seconds, the final rejection module 82 seconds (about 1.5 GB peak). All printed axiom reports contain only propext, Classical.choice, Quot.sound or subsets thereof.

- [Literal core](Exclusive42Agent8.lean) blob 77a23d2b04d66f7a7ef2229ba52d92616fd040ea
- [Witness and empty-bound theorems](Exclusive42Literal8.lean) blob 39f5dfe695ee68147428458991f89689fdba1c93
- [Profile coverage](Exclusive42Profiles8.lean) blob 5d6ed45c949bef5790eabc9e52043abac0deb472
- [Complete code list](Exclusive42Certs8.lean) blob 9831fdbf6958d31a4cfb2ea320e8e12c5e2b31a4
- [Rejection theorems](Exclusive42Rejection8.lean) blob 6ea5a9e5c720cf128c032d87b02dc46bd9bf376c

The Critic's separate 5,397-host C++ and #eval replays remain independent supporting evidence. The exact numerical strengthening changes neither the frozen original proof nor the original-solution review count. See [signed Review B](agent8-independent-review-b.md) for the original source and novelty disposition.
