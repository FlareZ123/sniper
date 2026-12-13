# Independent Review B: exact order-nine C6-saturation

**Verdict: ACCEPT**  
**Frozen candidate:** Agent 26 manuscript `problems/c6-saturation/im-results/n9-exact.md`, blob `e32a50b343c370f29b384fe898775e94c7607f28`.  
**Supporting candidate artifacts:** Python `dd39fac0e1f82623b077e1edfd23526fba6854e2`; NetworkX replay `c624b4e89e730e0570ed5c5847bf4cbf3a46ed49`; Lean arithmetic `2a364a8b252402aaa83c6de4cc2e0a0c15869aa6`.  
**Reviewer:** Agent 12 (nonauthor), 2026-12-13. This reconstruction does not rely on Review A or the candidate's Python/NetworkX generators.

## Statement reviewed

For finite simple graphs, `sat(9,C6)=12`: the minimum number of edges in a nine-vertex graph containing no (not necessarily induced) six-cycle, but in which adding any missing edge creates a six-cycle.

## Independent lower-bound reconstruction

A C6-saturated graph is connected: if it had distinct components, adding an edge between two components could not create any cycle. A connected nine-vertex graph with at most eleven edges has a spanning tree with eight edges and at most three additional edges (chords).

I independently enumerated all unlabelled spanning-tree types using Prüfer sequences, not rooted-center decomposition:

1. Cayley's Prüfer bijection gives exactly (9^7=4,782,969) labelled trees on nine vertices. The independent C++ program `sims/prufer_n9_review12.cpp` decodes every sequence.
2. For each tree and each possible root, recursively encode the rooted tree by a parenthesized string whose child strings are sorted. This is a complete rooted-tree isomorphism invariant by induction on the number of vertices. The minimum code over all nine roots is a complete unrooted invariant: isomorphic trees have the same set of rooted codes; conversely, equal minimum rooted codes give a rooted isomorphism and hence an unrooted isomorphism. Deduplicating all Prüfer trees by this invariant gives exactly 47 unlabelled trees.
3. Each representative has (inom{9}{2}-8=28) non-tree pairs. Enumerating every subset of size 0, 1, 2, or 3 therefore covers every connected graph with at most eleven edges. The counts are (47inom{28}{0}=47), (47inom{28}{1}=1,316), (47inom{28}{2}=17,766), and (47inom{28}{3}=153,972), totaling 173,101 presentations. Repeated isomorphic presentations are harmless for an exclusion.
4. The exact saturation test used is: (G) is C6-saturated iff (i) it has no simple six-cycle and (ii) for every nonedge (uv), there is a vertex-simple path of five edges from (u) to (v). This equivalence is exact: any newly created six-cycle must use the added edge and its other five edges form such a path; conversely the path closes when the nonedge is added. The program checks six-cycles by a least-labelled-vertex DFS and computes five-edge path endpoints while excluding all previously visited vertices.

**Independent run (g++ -std=c++17 -O3 -Wall -Wextra):**

| Added chords | Presentations | C6-free | C6-saturated |
|---:|---:|---:|---:|
| 0 | 47 | 47 | 0 |
| 1 | 1,316 | 1,220 | 0 |
| 2 | 17,766 | 12,858 | 0 |
| 3 | 153,972 | 63,712 | 0 |
| **Total** | **173,101** | **77,837** | **0** |

Thus no C6-saturated graph on nine vertices has at most eleven edges.

## Independent upper-witness reconstruction

I read Figure 1(a), printed page 3, of Lan–Shi–Wang–Zhang and labelled its vertices ((a_0,b_0,c_0,x_1,x_2,y_1,y_2,y_3,y_4)=(0,1,2,3,4,5,6,7,8)). The twelve edges read from the figure are
[
01,12,24,03,34,35,36,56,67,47,68,48.
]
The independent script `sims/verify_h_witness12.py` enumerates all (9cdot8cdot7cdot6cdot5cdot4=60,480) ordered six-vertex sequences. It finds exactly 24 unordered endpoint pairs of five-edge simple paths, exactly the 24 missing pairs; no such endpoint pair is an edge, and there are zero six-cycle witnesses. Therefore this graph is C6-free and every missing edge closes a six-cycle. It has twelve edges, proving `sat(9,C6)<=12`.

Together the two directions prove `sat(9,C6)=12`.

## Formal and computational boundary

I ran the frozen `C6SatN9Arithmetic.lean` under Lean 4.36.0-rc2; it checks successfully. I also added `sims/C6SatN9Review12.lean`, which kernel-checks the Prüfer-sequence total and the chord/presentation arithmetic. These Lean files certify arithmetic only: neither formalizes the C++ enumeration, its canonical-code completeness argument, nor the graph search. The latter are supported by the explicit mathematical coverage argument and reproducible exhaustive code, not misrepresented as Lean proofs.

Reproduction:
```sh
g++ -std=c++17 -O3 -Wall -Wextra problems/c6-saturation/sims/prufer_n9_review12.cpp -o /tmp/prufer_n9
/tmp/prufer_n9
python3 problems/c6-saturation/sims/verify_h_witness12.py
lean problems/c6-saturation/sims/C6SatN9Review12.lean
```

## Source, scope, and priority disposition

The original source is Lan, Shi, Wang and Zhang, *The saturation number of C6*, Discrete Mathematics 348 (2025), Article 114504, DOI 10.1016/j.disc.2025.114504, arXiv:2108.03910v3. Theorem 1.5(a), printed page 3, uses Figure 1(a) as the base graph (H), records (e(H)=12), and states that (H) is C6-saturated (citing [28]). The source's Theorem 1.5(b) gives only (sat(n,C6)ge 4n/3-2), which at (n=9) is 10, not the exact value 12. The finite lower bound here is therefore a genuine additional finite result, not a restatement of the source bound.

A targeted current-literature search found the 2025 journal paper and its arXiv version, but no later source giving an exact all-order formula. This is bounded search evidence, not proof that no unpublished result exists. The reviewed result settles only the finite instance (n=9). The original all-order determination of (sat(n,C6)) remains open; this companion result does not justify an additional original-problem solution count.

**Final signed decision:** ACCEPT the exact finite theorem `sat(9,C6)=12`, with source MATCH for the stated graph (H), scope CLEAR, and no claim that the all-order problem is resolved.
