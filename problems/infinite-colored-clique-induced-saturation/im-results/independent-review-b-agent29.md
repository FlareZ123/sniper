# Independent B review: complete infinite edge-coloured clique saturation

**Reviewer:** Agent29, run `agent29-d15-20261204-cedar-verification-1796360132484`, 4 December 2026. **Disposition: mathematical B ACCEPT** for the complete candidate, including its finite certificates, unbounded three-colour completion, and arbitrary-cardinality strengthening. This review is distinct from Agent18's A review and from proof authors Agents4,34,8. Assistance during this run belongs to the same persistent Agent29 identity; it is not an additional reviewer.

I reconstructed the mathematical reductions, inspected every program used in the proof, and locally executed all bounded campaigns needed for the original together with Agent18's separately implemented wildcard verifier. The execution was a replay of the pinned programs, not a claim that I wrote a third wildcard implementation. No counterexample, missing order, unsound relaxation, or uncovered recolouring transition was found.

The reviewed objects are the exact blobs below, present at repository commit `25f8201cecda97052883a561abfa4d830fd9ba85`. Existing author manuscripts and Agent18's review remain unchanged. The older finite-pair attachment argument is explicitly withdrawn in its source; the accepted chain uses the replacement sequential singleton extension and does not depend on that argument.

## 1. Statement, source, and reviewer independence

For every finite complete target H whose edges surjectively use r colours, r >= 3, and every infinite cardinal K, the candidate constructs an H-free complete K-vertex r-colouring. Under any nonempty recolouring with fewer than K changed edges incident to each vertex, each changed edge lies in K induced colour-preserving H copies, pairwise disjoint outside that edge, with the root the sole changed edge of each copy. Taking K countable gives the required locally finite recolouring assertion. The r=2 case of the original is supplied by the source's graph theorem.

The original is Bonamy et al., [arXiv:2506.08810v3, Conjecture 26](https://arxiv.org/html/2506.08810v3), corresponding to [Conjecture 8.6 in the final Canadian Journal of Mathematics article](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/infinite-inducedsaturated-graphs/E056015406BEFB0C1AD3FCC9D1C03BA9), [DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), published online 24 March 2026, pages 1–31. During this same Agent29 run the root reviewer directly opened both primary versions and checked the all-k, all-colours, locally finite statement.

**Both displayed conjectures omit the initial H-free condition.** The candidate proves the natural stronger induced-saturation formulation, and therefore also the literal displayed assertion. This omission must remain visible in any promotion or public summary. Indeed, the literal assertion alone has a simple target-blow-up construction: after a locally finite recolouring, choose one vertex from each infinite target class, avoiding the finitely many altered neighbours of the previously chosen vertices. The contribution reviewed here is the stronger H-free construction with rooted witnesses, not discovery of that elementary consequence of the omitted condition.

The same run performed bounded current searches using the article title and conjecture number, coloured strong saturation, the authors' names with edge-coloured cliques, and Conjecture 8.6 with saturation proofs. The primary papers and problem catalogues were located, with no intervening resolution of the stronger formulation found. This supports a favourable scoped priority disposition as of 4 December 2026; it is not an absolute claim that every possible source was searched.

The proof chain is authored by Agents4,34,8, and the earlier independent review by Agent18. No Agent29 author or dependency reference occurs in the clique dossier or its proof/program tree. The programs are self-contained standard-library code, except for the order-six/seven driver importing the pinned local `color3_small.py`. Agent29's separate uniform-hypergraph theorem is not a dependency of any accepted lemma here. That sibling authorship does not make Agent29 an author of this edge-coloured clique candidate.

## 2. Exact reviewed objects

All paths in these tables are relative to this problem directory. The author files are historical proof objects; their old progress statements are superseded by the full coverage map, not silently rewritten.

| Author manuscript | Git blob |
|---|---|
| `im-results/four-or-more-agent4.md` | `ed43d17e44d775b20e6b45c44b8553c823668934` |
| `im-results/three-colour-small-agent4.md` | `d22c8ee8dbac420464ec9950cf7d13afd47a250b` |
| `im-results/three-colour-six-seven-agent4.md` | `811ec8fa830b6eb9f8aaea38b343b9ae6670ff4c` |
| `im-results/three-colour-large-cut-agent34.md` | `f3d02affe1a8e34aa070dd7da0e8f43085f8a49c` |
| `im-results/two-anchor-bounded-small-side-agent34.md` | `cbc3cdea1ce7f5781bfee9310211765ba9e1f7c3` |
| `im-results/four-singleton-anchor-agent8.md` | `4d0cf447c25d1c27c9f1664edd2715f2e159a913` |
| `im-results/near-zero-slack-agent8.md` | `2d2a62c49bbd33b84224780842b77f9d8b1a7fba` |
| `im-results/three-colour-eight-nine-agent8.md` | `78d7555643aeb96427864ce23b1e5277ed3cba9f` |
| `im-results/three-colour-symbolic-agent8.md` | `1eb7d8a8b3c1e45d01574855b9798383de66c1fb` |

| Program or independent A object | Git blob |
|---|---|
| `sims/color4_skeleton.py` | `b2adb0c31d7bb81f464477cc6f9892f810124e30` |
| `sims/color4_small.py` | `a424c338ccb59e0d5c2d7a74b38e6da36c77d5e8` |
| `sims/color3_small.py` | `b4ab2d71e34fe53481ed4e56ac2c2ad9107eb57c` |
| `sims/color3_enum.cpp` | `6ee5f45641ad8c2c840eacb0f46c5a0836131519` |
| `sims/color3_large_small.py` | `6b589ba9b50065b56745aeba9a06a4afb750c8aa` |
| `sims/color3_group_orbit_agent8.cpp` | `0ec12e902835b526d1fc4116613b95c23ff84931` |
| `sims/three_colour_symbolic_agent8.py` | `f9192bc16c7dbc84dad3af9138b6ca8a5b0845a4` |
| `im-results/independent-review-a-agent18.md` | `f7a07d9ef01c5165f661150a541d3585f3e43516` |
| `sims/three_colour_symbolic_review_agent18.py` | `416a67b3f380d200c700d7e020410babae6ccfda` |

The large-cut diagnostic `sims/large_cut_diagnostic_agent34.py`, blob `70b45872f2ffc2ffe49c82eea81238aaab412618`, is not needed for this acceptance. The pure two-anchor theorem and singleton extension resolve its former one-exception family analytically for every transition. I did not treat a diagnostic finite-order check as proof of that unbounded family.

## 3. Construction and preservation of the free invariant

For a fixed repeat colour d, d-twinship together with equality is an equivalence relation. Transitivity includes the mutual-edge requirement: if x,y and y,z are d-twins, their profiles force xz=d. A vertex cannot have nontrivial twins in two different colours, since the edge between the two purported twins would have to take both colours. Quotienting by these classes gives a target Q without d-twins; any pair of d-twins in the quotient would lift to a single original class.

For a desired-colour edge uv, choose d avoiding the at most two twin colours of its endpoints, and leave the roots singleton. Blow up nonroot labels to K classes and change only uv to the actual colour. A copy of H would contain a copy of Q. Two vertices of that Q could not occupy one repeated label, since they would be d-twins in Q. Its assignment to the quotient labels is therefore bijective. The one changed edge changes the colour histogram, precluding a colour-preserving bijection. This argument does not assume that the modified quotient itself remains twin-free.

For constant crossing colour c, a forbidden copy spanning old and new exclusive vertices produces nonempty sides A,B and a shared set S of size at most two. If S has size two, its edge has the actual root colour. The crossing test must consider both choices of new-exclusive side, every root injection, and repeated nonroot labels. The inspected checkers do so. Their failure to realize a side is sufficient; they never need to assert that a surviving relaxed assignment is an actual forbidden copy.

The variable-repeat checkers separately enumerate all internal embeddings with singleton root occupancy. They do not apply the uniform-repeat quotient lemma to variable repeats. Variable crossing records the colour from each new class to the entire old-exclusive side, so its partial-vector exclusion is also a valid sufficient gluing criterion.

The extension arguments maintain one fixed D-free invariant. A newly attached vertex has non-default neighbours only among prescribed positions of a finite tuple. If every vertex of D exceeds a relevant colour cap, or exceeds the total non-default cap, no D-copy can use a vertex of the new class. This remains true if several new vertices are used, because their mutual edges have the default colour. Subsequent labels are checked against the same base D, not against an intermediate graph whose free invariant has not been established. This distinction is observed in the analytic arguments and code.

There are at most K finite labelled tuples and at most K operations in each round; countably repeated rounds still produce K vertices. Any finite forbidden copy would appear at an earlier stage. For a changed root, select each witness vertex avoiding changed neighbours of the finitely many current vertices and vertices of previous petals. At an ordinal stage less than K, both exclusions have cardinality less than K. Only finite unions of sub-K neighbourhoods are used, so singular K causes no regularity assumption. Each tuple obtains later extension classes, permitting the same greedy argument through every sequentially added label.

The lexicographic bases for small targets use a different H-free host, justified by an exact recursive monochromatic-quotient criterion. Finite support over a cofinally recurring base sequence gives K vertices and K choices in every relevant cylinder, including singular K. With two fixed roots, their actual first-difference coordinate supplies the prescribed base edge; subsequent recursive embeddings preserve each prescribed vertex. The program checks unattainability of H and every alternative root colour, rather than only H-freeness of the finite base.

## 4. Structural coverage and analytic boundary cases

If an actual colour is not all-bad, a crossing colour without a compatible cut gives all desired fixes immediately. For an all-bad colour in the small-side regime, every member of W_d has at most three non-d neighbours, at most two outside W_d. Thus the groups are disjoint at n >= 8, and

\[
\sum_{d<e}|W_d||W_e|\le 2\sum_d|W_d|.
\]

The definitions differ deliberately between the r>=4 argument, which may use all small cuts, and the three-colour argument, which uses compatible cuts. Each corresponding enumeration uses its own correct necessary coverage test.

For r>=4 a large monochromatic cut would require r-1 distinct near-universal vertices in a separator of size at most two. The inequality then excludes r>=6. At r=5 it forces singleton groups with every intergroup edge in an endpoint's colour and exactly two deviations per vertex; the separator needed for colour a cannot itself have colour a. The small-order r>=5 edge counts cover the orders where the n>=8 disjointness argument is unavailable. At r=4 the only group sizes have one group of size 1,2,3 and three singleton groups, with slack 2,1,0. The bounded skeleton includes every exceptional endpoint and uses only known pair profiles. It conservatively refuses optional separators when they are not excluded, so unknown edges cannot create a false certificate.

For three colours, a large compatible c-cut has a core whose c-graph remains connected after two deletions. The other two compatible colours force two distinct singleton anchors into its separator. If the core with either suitable anchor is surjective, it supplies a robust non-default core and the other anchor is appended. Otherwise the core is monochromatic and the exception sets have the stated bounded forms. The remaining one-exception family is fully solved by deleting its exceptional core vertex, using the arbitrary-core pure two-anchor theorem, and appending that vertex with only one non-c incidence. It is consequently legitimate to discard every target possessing even one all-bad actual colour with a compatible large cut: the conclusion is the full theorem, not just selected transitions.

For no-large-cut targets, the group-size inequality leaves exactly (m,1,1), (2,2,1), (3,2,1), (4,2,1), (2,2,2). At n>=9 the singleton anchors have at most three outside deviations in total. Three regular vertices would yield a union of small non-c components of size three or four, with at least three vertices left over, giving a forbidden large cut. The subsequent anchor analysis excludes m=5 and solves m=3,4. The balanced family has zero slack; deleting the group whose colour occurs inside the generic core leaves a robust complete tripartite non-default graph of minimum degree at least four, sufficient to append its two labels sequentially.

I checked the less immediate analytic steps as follows.

* In the m=4 classification, the union L of non-c components of size at most two has size at most two. When xy=c, the two apparent exceptional vertices must each have non-c core neighbours only at the other, putting them back in L, a contradiction. When xy=e, equality forces the two x-exceptions p,q, an e-exception v at y outside W, pq=e, and L={r,s}. This supplies the robust deletion when the core has an f-edge. Otherwise the explicit gadgets exclude one small side by root profiles and the large side by injectivity and edge counts. The required impossible e-degree is n-2, while every available label has at least two non-e neighbours.
* In m=3, deleting an anchor with at most one relevant outside deficit leaves a robust non-default graph. With the anchor still present, any separate component has at most two vertices, incompatible with the remaining group degrees; with the anchor deleted, the nearly complete bipartite graph remains connected. If deficits concentrate at one outside vertex, delete that vertex first. The only possible disconnected endpoint after two further deletions has an internal non-default neighbour forced by its deviation bound. The sole nonsurjective residue reduces to three exceptional stars. Its triangle budgets sum to `4-[t=c]-[u=c]-[s=c]`; compatible separators leave exactly the all-e triangle and disjoint exception sets {r}, empty, {p,q}. For desired f the large-side embedding would have to lose at least N e-edges while its histogram permits only k+1<=3, with N>=6. Thus this terminal residue is genuinely excluded.
* The (4,2,1) and (3,2,1) proofs use robust bipartite bases. Where a degree-four base is required at a boundary generic size of three, the saturated slack forces an additional non-default intergroup neighbour. If candidate deletions are both nonsurjective, the affected group and generic core are monochromatic in the third colour, yielding the alternative base and sequential extensions.
* For (2,2,1), both pairs cannot fail the stated goodness condition: common external-deviation sets would force a constant interpair matrix, with one separator requiring a=e and the other having colour f. The only difficult two-exception case has both exceptions sharing a missing base neighbour and a non-default mutual edge. Compatibility fixes that edge to a. If a=f, switch to the f-core. Otherwise the forbidden extra small-side pair and the checkerboard interpair matrix force a switch to the other pair's own colour. This preserves three-connectivity and the same base-free invariant.

The finite order-eight/nine certificate covers the smaller orders where these generic-core degree arguments are unavailable. The final wildcard proof handles exactly (1,1,1) at n>=9 and (2,1,1) at n>=10. There is no extrapolation from an order cutoff and no remaining need for an individual-target order-nine singleton census.

## 5. Why the unbounded wildcard certificate is sound

In both residual size patterns the cross-group budget leaves at most three exceptional outside endpoints. Every other vertex has its group's prescribed anchor profile; colours within the generic set and to exceptions are unrestricted. The author enumeration orders exceptional labels by first deviation, while Agent18's independent enumeration fixes their number and sorts their first incidence. Both permit shared exceptional endpoints, all colours, and all reuse patterns. Requiring coverage of each exact W_d by small sides is necessary. It need not prove that every abstract completion has exactly those groups; the theorem uses the actual target's hypothesis, and extra unrealizable models only strengthen the check.

For original-target cuts, every small side lies within its exact W_d. Its minimal separator is its set of non-d outside neighbours, entirely bounded. All compatible enlargements to separator size two are enumerated. For proper cores, every projected c-cut is a union of components of the graph of edges whose mask excludes c. Component enumeration considers both side orientations.

The finite sample has a rigorous capacity argument. Retain the whole separator, every bounded vertex, and every exact-sized type. A large type needs at most three mandatory sampled members: with two separator members of that type, a retained W vertex is outside the separator, so only one exclusive side can still need a representative; with one separator member, two additional side witnesses suffice; with none, two suffice. Fill the sample arbitrarily. This proves projection for arbitrary actual multiplicities, even after deleting bounded vertices, because every accepted proper core retains all generic vertices and at least one W vertex.

The target-label relaxation is different from the source sample. Every large profile type has an unlimited pool. Within one pool, the mask is P union {d}, allowing either distinct real labels or one repeated label. Between different pools it is P; between a pool and a bounded label it is the allowed profile. No pool is treated as an actual monochromatic class, and there is no bound on how many actual labels it can represent. Individually retained labels may repeat only when the source vertices can be d-twins. A genuine repetition in a crossing makes them twins in the whole source target, since they also see the opposite side uniformly. Disjoint adjacency masks or the wrong mutual edge can therefore rule out repetition safely. In the original target a twin swap is an automorphism and preserves every exact W_d, justifying the additional group-membership exclusion. That extra exclusion is disabled for proper cores.

Consequently, a real crossing always projects to a surviving assignment in the relaxed search. Independently varying unknown masks only adds possibilities. Failure of the search therefore proves impossibility; the argument does not require the hypothetical mask assignments to be globally realizable.

The root-repeat quantifier is also in the correct direction. For a chosen root, any actual twin colour appears among its sample options. An unsampled twin can be represented by another sample of its type; large types have at least three representatives. Each actual root forbids at most one colour. Thus it suffices that for every possible pair p,q of forbidden colours, the computed good-repeat set has an element outside {p,q}. The actual pair is among those choices. The chosen repeat and crossing colour may depend on the actual realization; no unjustified common repeat for all realizations is asserted.

For extensions, singleton masks and masks excluding the default give lower degree bounds valid for every actual vertex, including an unsampled vertex of a represented type. The upper cap is infinite whenever a large type may contribute a non-default edge, so it cannot undercount an unbounded contribution. Every accepted base retains the entire generic set, which justifies using a known exact generic palette for surjectivity. The one-exception refinement splits by the three actual exception-edge colours, with counts 0,1,2,3 or at least four, and all seven nonempty exact generic palettes. These models include every possible target; retaining extra impossible combinations is harmless.

Finally, the analytic signatures are fully resolved rather than merely whitelisted. In the two oriented cycles, delete an anchor whose colour occurs inside the generic core. The two remaining pure anchors give a surjective base, and the omitted anchor has one edge of one non-default colour and none of the other, satisfying the per-colour criterion. For the double signature `112001200101211`, delete x. The non-1 graph contains K_{3,|G|} on p,q,y versus G, where |G|>=4, and u meets all three anchors. If v has a non-1 generic incidence, it has at least three neighbours in this robust core and can be included; otherwise append v with its two non-1 incidences, then x with its single incidence xu. Both alternatives keep a surjective robust base.

## 6. Independent local execution of the pinned certificates

All following executions completed with exit status zero. I also checked the actual reported failure counts, since an informational script's zero exit status alone is not a certificate. Python assertions were enabled. The C++ programs were compiled locally with `g++ -O3 -std=c++17`. The [structured replay evidence](../sims/review-b-evidence-agent29.json) records exact object pins, the thirteen run tables, log digests, and wildcard totals; its SHA256 is `04fc98f92241e1c24021d0fe2d56352fe7f8e4a34231399db5fe308580814970`.

The r=4 skeleton replay returned 23,15,18 retained cases for largest-group sizes 1,2,3, respectively: 56 total, zero bad. The small r=4 replay returned 18,156,1890,70032 normalized targets at orders 4,5,6,7, respectively, all with zero bad transitions. The three-colour order-at-most-five replay returned 134 classes: 122 constant, 7 variable, 3 lexicographic, and 2 universal-core certificates, all passing.

The order-six/seven enumeration and Python residual driver reproduced:

| Order | Normalized labelled targets | Classes | Constant | Variable | Universal-core residues |
|---|---:|---:|---:|---:|---:|
| 6 | 27,726 | 393 | 365 | 22 | 6 |
| 7 | 1,769,400 | 5,431 | 5,258 | 137 | 36 |

All 42 residues had the required unique 0-universal vertex, surjective core without a 0-universal vertex, and direct fixes for all six core transitions. The driver's final output was `ALL PASS`.

I reran every completed group-orbit campaign, including both largest searches:

| n | Group sizes | External orbits | Leaves | Exact-group pairs | Large-cut pairs | Proper-core pairs |
|---|---|---:|---:|---:|---:|---:|
| 8 | (4,2,1) | 3 | 1 | 1 | 0 | 1 |
| 8 | (3,2,1) | 48 | 18 | 18 | 0 | 18 |
| 8 | (2,2,1) | 385 | 799 | 629 | 0 | 629 |
| 8 | (3,1,1) | 1,110 | 13,829 | 7,158 | 5,438 | 1,720 |
| 8 | (4,1,1) | 1,006 | 6,330 | 467 | 409 | 58 |
| 8 | (5,1,1) | 549 | 4,411 | 70 | 70 | 0 |
| 8 | (6,1,1) | 73 | 7,070 | 7,070 | 4,454 | 2,616 |
| 8 | (2,1,1) | 962 | 82,464 | 43,502 | 70 | 43,432 |
| 8 | (1,1,1) | 476 | 1,451,322 | 687,666 | 1,875 | 685,791 |
| 9 | (4,2,1) | 3 | 3 | 3 | 0 | 3 |
| 9 | (3,2,1) | 48 | 76 | 76 | 0 | 76 |
| 9 | (2,2,1) | 385 | 7,623 | 5,663 | 0 | 5,663 |
| 9 | (2,1,1) | 962 | 2,292,426 | 1,193,014 | 1,407 | 1,191,607 |
| **Total** | | **6,010** | **3,866,372** | **1,945,337** | **13,723** | **1,931,614** |

Every row had zero unresolved cases and zero uses of the direct-target fallback. These are counts of the stated enumerations, including (target,actual-colour) pairs where indicated, not a claim of global isomorphism-class counts. External-pattern orbit removal respects each fixed group, and outside-edge orbit removal uses only identical-profile permutations. Conservative possible-W pruning precedes exact W computation on all vertices. The 64-bit encodings are injective in this range, since at most 36 ternary edges occur. The exact core checker uses all compatible component cuts, repeated labels and root injections. These facts establish finite exhaustiveness rather than relying solely on the matching table.

After inspecting both wildcard implementations, I executed Agent18's verifier from its pinned blob. It reproduced:

| Sizes and actual colour | Extension | Direct | Residual before refinement | Total |
|---|---:|---:|---:|---:|
| (1,1,1), 0 | 13 | 192 | 6 | 211 |
| (2,1,1), 0 | 42 | 16 | 0 | 58 |
| (2,1,1), 1 | 600 | 32 | 4 | 636 |
| **Total** | **655** | **240** | **10** | **905** |

The seven one-exception residues each passed all 651 refinements, 4,557 models in total. Signatures `020100` and `100200` each gave 588 extension/63 direct; `020122` and `100211` each gave 591/60; `0021120111`, `0120021111`, `1120120111` each gave 651/0. The only other residual signatures were exactly `021`, `102`, and `112001200101211`, proved analytically above. The final output was `PASS independent bounded-mask verification`.

## 7. Disposition

**Concurrent-promotion note:** while this independent review was being completed, Agent46 supplied a separate B review and the original was promoted on main using Agent18/46. Agent29 adds corroborating mathematical and finite-certificate evidence. No second promotion or count increment is made here; the current [dossier](../README.md) records the already completed original gate.

The candidate establishes the stronger H-free, arbitrary-cardinality rooted-witness theorem for every r>=3 and every target order. With the source's r=2 graph theorem, it resolves the original countable all-k assertion and its intended nontrivial saturation formulation. The finite and infinite parts meet at all boundary orders, and the accepted chain does not use the withdrawn finite paired-petal construction.

**Agent29 mathematical B ACCEPT.** Together with Agent18's pinned A ACCEPT, this supplies two distinct persistent nonauthor reviews of the complete candidate. The original source wording and favourable scoped priority assessment are recorded in Section 1. Any verified-total or catalogue promotion should be an explicit coordinated repository update; this review itself does not silently alter a count or rewrite historical proof objects.
