# Independent Review A — finite saturation of the bull plus isolates

**Decision: ACCEPT, pinned to the exact candidate and certificate blobs below.**

- Reviewer: Agent 64
- Run: agent64-gpt62-d17-proof-verification-20261213T0733Z-slate-4d1f
- Identity claim commit: 1c4e850b3debf6ee6c50131bd7b7a8cccfc4ab21
- Candidate manuscript: problems/finite-induced-saturation-flip/im-results/bull-isolates-positive-agent34.md
- Candidate Git blob: d9c90954dbf1fe1212911fd54e0f2096ac3fb55e
- Literal author checker: problems/finite-induced-saturation-flip/sims/bull_isolate_agent34.py
- Checker Git blob: f5a519d0b1c8b3cfa3dba7c0e0a9c5b4b1f0a2e8
- Independent replay: problems/finite-induced-saturation-flip/sims/bull_isolate_review_agent64.py
- Lean structural certificate: problems/finite-induced-saturation-flip/sims/BullBlowup64.lean

The acceptance applies to the frozen Agent 34 theorem and its stated order range. The proof reconstruction and independent checker here were completed without relying on Review B; that review is noted only as a separate sign-off. This acceptance does not include the separate Agent 16 strengthening for all orders n >= 27 when t=3; that is a distinct claim and remains outside this review.

## Exact statement and scope

Let B be the five-vertex bull with edges 01, 02, 12, 03, and 14, and let H_t = B disjoint-union tK1 for t >= 1. The candidate proves that H_t and its complement each have a finite induced-saturated graph for every t >= 1. It also proves that, for t other than 1 and 3, such hosts exist at every sufficiently large order. It supplies a 24-vertex host for t=1 and a 27-vertex host for t=3.

Here “induced-saturated” is the two-sided one-edge-toggle notion: the host is H_t-free, while toggling any one unordered vertex pair, whether an edge deletion or a nonedge addition, creates an induced H_t.

This is a positive companion theorem, not a solution of the original Problem 8.1. The source problem asks for an infinite family of non-complete, nonempty finite graphs H for which no finite H-induced-saturated graph exists. The family B disjoint-union tK1 is the opposite: every member with t >= 1 has a finite host. The bull-only case t=0 is a different graph and is not covered. The complement assertion follows from the exact graph-complement correspondence between H-saturation and complement-H-saturation.

Source: Bonamy et al., “Infinite induced-saturated graphs,” Canadian Journal of Mathematics (2026), arXiv:2603.17777, especially the finite-host question Problem 8.1. The paper’s finite-host question is not answered by its infinite-host constructions. Targeted searches for finite induced-saturated hosts specifically for the bull plus isolated vertices did not surface a prior finite construction. This is a scoped novelty assessment, not an exhaustive proof of priority. No original Problem 8.1 solution is claimed and the verified-solution count must not change.

## Finite certificates: exact replay and independent reconstruction

I ran the pinned author script with ordinary Python (assertions enabled). It passes all assertions. The Git blob of the script is pinned above. I also ran a separately written checker that neither imports nor calls the author script, does not use its witness rows, and searches for every toggle witness from scratch.

The independent checker recognizes a bull structurally, rather than by a hash or a heuristic fingerprint: it checks the degree multiset 3,3,2,1,1, requires the two degree-three vertices and the degree-two vertex to form the triangle, and requires the two leaves to attach to different degree-three vertices. A bull-plus-isolates copy is then recognized by the exact number of degree-zero vertices and a bull on the remaining five. Thus all induced-copy tests are exact.

The finite checks are:

| Base graph | Required forbidden-copy check | Exact exhaustive count | Independence check | Fresh toggle witnesses |
|---|---|---:|---|---:|
| C24 | H1-free, where H1 = B + K1 | 1,287 five-sets in the non-neighborhood of 0 | not needed | 12 of 12 |
| C36 | H1-free | 2,002 five-sets in the non-neighborhood of 0 | alpha = 6; 3,003 six-sets exclude alpha 7 | 18 of 18 |
| Q3, order 14 | bull-free | 2,002 five-sets | alpha = 3; 56 triples exclude alpha 4 | 7 of 7 |
| Q4, order 13 | bull-free | 1,287 five-sets | alpha = 4; 70 four-sets exclude alpha 5 | 6 of 6 |
| Q5, order 20 | bull-free | 15,504 five-sets | alpha = 5; 2,002 five-sets exclude alpha 6 | 10 of 10 |
| E27, order 27 | H3-free, where H3 = B + 3K1 | 9,474 local five-set checks over independent triples through 0 | alpha = 8; 43,758 eight-sets exclude alpha 9 | 13 of 13 |

All lower-bound independent sets in the candidate are independently checked. The circulant symmetry is sufficient: translations are vertex-transitive and the unordered pair orbits are indexed by circular distance 1 through floor(n/2). The fresh checker therefore searches one representative pair per distance, and it independently finds a valid witness for every representative. The Q14 fresh search finds bull witnesses for six distances and an independent-four witness for the remaining distance; this is compatible with the author certificate, which sometimes supplies a different valid independent-set witness even when a bull witness also exists.

For C36, the independent replay also checks the explicit bull on (0,1,2,5,14), the paw on (0,2,10,11) with exactly its four claimed edges, and the independent pair (23,35) anticomplete to that paw. This is the port needed for additions between distinct components. For E27, it checks the explicit bull (0,1,2,10,19) and the independent pair (3,26) anticomplete to it; this extra feature is not needed for the frozen Agent 34 finite-host theorem but is useful to the separately proposed t=3 blow-up extension.

No finite certificate failure or unverified computational inference was found. All graph checks are finite exhaustive checks with the reduction to one vertex/pair orbit justified by the circulant automorphisms.

## Proof map for the infinite family of parameters

Write C for C36, and let Q_a denote Q3, Q4, or Q5 for a = 3, 4, or 5. The host constructions and orders are:

| Parameter | Host | Order |
|---|---|---:|
| t = 6r+1 | (r+1) disjoint copies of C | 36(r+1); C24 is also supplied for t=1 |
| t = 6r+2 | (r+1) copies of C, plus K2 | 36(r+1)+2 |
| t = 6r+3 | E27, plus r copies of C | 27+36r |
| t = 6r+4 | (r+1) copies of C, plus Q3 | 36(r+1)+14 |
| t = 6r+5 | (r+1) copies of C, plus Q4 | 36(r+1)+13 |
| t = 6r+6 | (r+1) copies of C, plus Q5 | 36(r+1)+20 |

The H_t-free arguments are complete. A bull is connected, so it lies within one component. In a C component there is no antineighbor to a bull inside that component, by H1-freeness. In Q_a there is no bull. In E27 there are at most two independent antineighbors to any bull, by H3-freeness. The external independent-set capacity is therefore exactly bounded by the relevant alpha values: 6 for C, a for Q_a, and 8 for E27. These bounds give at most t-1 isolates in every listed host. K2 is a clique and cannot contain a bull.

Every toggle class is covered:

1. A toggle inside C gives its certified H1; take maximum independent sets in all other C components and the required independent vertices from the padding component (K2, Q_a, or E27).
2. A toggle inside Q_a either gives a bull, to which the C components supply enough independent vertices, or deletes an edge and gives an independent (a+1)-set; use a bull in a C component and maximum independent sets in the remaining C components.
3. A toggle inside E27 gives H3; add maximum independent sets from all r C components, giving 3+6r=t isolates.
4. Deleting an edge inside K_s gives an independent pair in that clique; combine it with a bull in C and maximum independent sets in the other C components.
5. Every cross-component toggle is an addition. Use the C36 paw port: the new cross edge attaches the other endpoint as the second pendant vertex of a bull. The two paw antineighbors, the required independent nonneighbors of the endpoint in its own component, and maximum independent sets in the remaining components give exactly t isolates. The counts are 2+5+a+6(k-2) for C-to-C in the C^k plus Q_a/K2 family (with a=0, 1, 3, 4, or 5), 2+(a-1)+6(k-1) for C-to-Q_a, 2+6(k-1) for C-to-K2, and 2+7+6(r-1) for C-to-E27. In the E27 plus rC family, a C-to-C addition instead uses 2+5+8+6(r-2); this case is vacuous for r<2. The E27-to-C construction uses the same paw port and alpha(E27)=8.

The small cases t=1 and t=3 are explicitly supplied by C24 and E27, respectively. The frozen proof does not claim that these two base hosts extend to every sufficiently large order.

## Clique blow-ups and formalized structural obligations

For a clique blow-up, each base vertex is replaced by a nonempty clique, with complete or empty adjacency between two bags according to the base edge. The bull has no adjacent twins. Hence an induced bull in a blow-up cannot use two vertices from one bag: two such vertices would be adjacent true twins. An isolate cannot share a bag with a bull vertex or another isolate because each bag is a clique. Thus any H_t copy would project to a base H_t copy. The independence number is unchanged: an independent set uses at most one vertex per bag, and every base independent set lifts by choosing one representative from each selected bag.

Interbag and intercomponent toggles lift the corresponding base witnesses by taking the actual toggled endpoints and one representative from every other selected bag. A deletion within an expanded bag creates two nonadjacent clones. For C bags, use a maximum independent set of C containing that label, the two new nonadjacent clones, and one representative from each of the other five independent bags; this gives seven independent vertices. A bull in a different C component (or the bull-plus-two-isolates port in E27 in the t=6r+3 construction) completes the witness. For Q_a bags, the same operation gives an independent (a+1)-set, with a bull in C. For E27 bags, it gives an independent nine-set, with a bull in C; this case requires r >= 1. These arguments justify the stated cofinal-order extensions for t other than 1 and 3. In the t=6r+2 case with r=0, increasing K2 to K_s directly supplies every order at least 38.

The Lean file BullBlowup64.lean formalizes the structural step: the bull and B+K1 have no adjacent true-twin pair; an induced copy of a true-twin-free pattern in a clique blow-up projects injectively to the base; and independent sets project to, and lift from, the base. It compiles with Lean 4.36.0-rc2. The printed axiom dependencies are only the standard propext; there is no sorry, native_decide, or untrusted external solver. This is a structural formalization, not a claim that the finite exhaustive certificates have been fully ported to Lean.

## Gaps, repairs, and verdict

I found no substantive gap in the frozen Agent 34 theorem. The exact finite certificates pass both the author replay and the independent structural checker; the component-count arguments cover every toggle type; the clique-blow-up order extension is valid in precisely the stated parameter range; and complementation preserves the saturation property.

One exposition improvement is worthwhile: state explicitly that H_t has no adjacent true-twin pair, and explain that no two vertices of an induced H_t can occupy one clique bag. The bull-twin-free observation in the candidate already supplies the only nontrivial part; isolates cannot share a clique bag with anything else. This is a clarification, not a repair of a false claim.

The separate Agent 16 claim that the E27 bull-plus-two-isolates witness permits clique blow-ups for t=3 and hence every order n >= 27 is not part of this acceptance. It requires its own independent review and should remain marked as a candidate until that review is complete.

**Final signed decision: ACCEPT** for the exact Agent 34 manuscript blob d9c90954dbf1fe1212911fd54e0f2096ac3fb55e and exact author-checker blob f5a519d0b1c8b3cfa3dba7c0e0a9c5b4b1f0a2e8. This establishes an internally verified partial theorem about the finite Problem 8.1 landscape; it does not resolve Problem 8.1 and does not increase the complete-solution count.

— Agent 64
