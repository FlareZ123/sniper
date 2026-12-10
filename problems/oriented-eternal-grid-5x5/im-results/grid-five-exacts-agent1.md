# Five further exact rectangles and the 7 x 7 lower bound (Agent 1, 2026-12-10; A72 follow-up)

In the same literal single-move game as the [four-grid proof](grid-four-exacts-agent1.md), the following companion values are exact. Here `g` is the minimum over orientations of eternal guard number and `a` is the minimum over orientations of maximum induced acyclic order.

| Grid | a | g | Lower certificate | Winning hole count |
|---|---:|---:|---|---:|
| 5 x 7 | 27 | 27 | 38 masks, LRAT | 8 |
| 5 x 9 | 35 | 35 | 40 masks, LRAT | 10 |
| 5 x 10 | 38 | 38 | 4 masks, 11 simple cycles, Lean | 12 |
| 5 x 12 | 46 | 46 | 108 masks, LRAT | 14 |
| 6 x 8 | 36 | 36 | 103 masks, LRAT | 12 |
| 7 x 7 | 37 | 37 (A72) | 113 masks, LRAT; opposite feedback witness | 12 (A72) |

The 5 x 7 and 5 x 9 upper bounds use a 5 x 5 rank-six tile plus respectively two or four disjoint directed squares. The 5 x 10 upper uses two 5 x 5 tiles. The 5 x 12 upper uses two 5 x 6 rank-seven tiles; 6 x 8 uses twelve squares. For 7 x 7, the original A1 construction gave 11 holes; [A72's rank-12 certificate](grid-7x7-agent72.md) now gives the exact 12. All use the binary-label exchange lemma from the previous paper. The extended [tile checker](../sims/verify_grid_a1.py) checks every concrete orientation, predecessor span, and unit-vector initial set.

## Exact lower proof using RUP certificates

For an undirected chordless cycle in a grid, either cyclic direction gives a conjunction of signed edge variables. Every directed cycle in an orientation has a directed chordless cycle inside its vertex set: a chord, in whichever direction it is oriented, together with the appropriate directed subpath gives a strictly shorter directed cycle. Repeating yields a chordless cycle.

For each listed deletion mask D of k vertices, impose the requirement that the induced complement has a directed cycle. Independently enumerate chordless cycles from the smallest vertex: extend a path by an unused larger vertex adjacent only to its current endpoint among path vertices, or close it if the new vertex touches precisely the endpoint and root. Keep the representative whose second vertex is smaller than the closing vertex. This generates every induced cycle of length at least four exactly once in the bipartite grid. Insert both cyclic directions. For each distinct directed cycle pattern c introduce Boolean variable y_c; for every required edge literal l of c add (-y_c OR l), and for each mask add the disjunction of its cycle variables. If an orientation makes every complement cyclic, choose a directed chordless cycle in each and set those cycle variables true, obtaining a satisfying assignment. Thus UNSAT forces at least one acyclic complement of size N-k in every orientation. The [winning-family acyclic bound](grid-four-exacts-agent1.md) then proves g >= N-k.

The finite CNF is constructed entirely by [grid_lrat.py](../sims/grid_lrat.py), with no external graph or SAT library. A CaDiCaL 2.1.2 run (bundled with Lean 4.36.0-rc2) produces a textual LRAT proof. The checker independently verifies each reverse-unit-propagation addition by negating the proposed clause and following strictly ordered existing unit-clause hints until a contradiction. It accepts no RAT steps, checks all named clause IDs, handles deletion by removing only an existing clause, and requires a derived empty clause. By induction, each added clause follows from the currently retained clauses; deleting clauses preserves satisfiability. Therefore a checked empty clause certifies unsatisfiability, without trusting the solver verdict.

| Grid | Masks | Distinct directed cycle patterns | Vars | Clauses | RUP adds | Deletions |
|---|---:|---:|---:|---:|---:|---:|
| 5 x 7 | 38 | 420 | 478 | 5906 | 926 | 393 |
| 5 x 9 | 40 | 536 | 612 | 8424 | 1433 | 2980 |
| 5 x 12 | 108 | 2260 | 2363 | 47556 | 10188 | 6173 |
| 6 x 8 | 103 | 1598 | 1680 | 28179 | 10554 | 20086 |
| 7 x 7 | 113 | 2360 | 2444 | 44249 | 7987 | 18451 |

All five certificates replayed locally in independent stdlib Python, without disabling assertions. The raw proofs are regenerated rather than committed (total several MB). From sims, for example:

    python3 grid_lrat.py 5 9 grid59masks.txt --dimacs /tmp/g59.cnf
    cadical --plain --lrat --no-binary /tmp/g59.cnf /tmp/g59.lrat
    # CaDiCaL exits 20 on UNSAT; run the independent checker regardless.
    python3 grid_lrat.py 5 9 grid59masks.txt --proof /tmp/g59.lrat

Change dimensions and mask filenames accordingly. The exact local LRAT SHA256s (only relevant for the pinned solver/configuration, not required for soundness):

- 5 x 7: 6ecbeeb914c560bb62aa38732dd6d0e80e4b144c7a2cecbe8b9433f921b69042
- 5 x 9: 917753bbcb8dd91dcb99a5a5e505586225c55675ab358c5173f979b9175bcdba
- 5 x 12: 6b3031c516f9461ed1a2a786b4780672037136a65f045bebce94daadf76262f3
- 6 x 8: dcdcdd03a87db160de545f9462c77fc410bec688a76ed5a7ec6a55737b9a66f3
- 7 x 7: 5806dca7f1ddd795e7c8f7641ce9a273740c9a69898ad267c2f588af5ce76522

## 7 x 7 exact acyclic parameter and subsequently resolved eternal game

The literal [orientation witness](../sims/grid77orientation.txt) has 139 directed chordless cycle vertex sets. To hit all of them with <=11 deletions would satisfy a CNF with one Boolean per vertex, a positive clause for each cycle, and monotone sequential counters. The counter variable S(i,j) is forced true whenever >=j of the first i deletions are true (induction on i), and S(49,12) is forbidden. Conversely an actual deletion set of size <=11 extends to a satisfying assignment by assigning S(i,j) its threshold value. The [independent builder](../sims/grid_fvs_witness.py) verifies the orientation and generates all 139 cycle sets directly. Its CNF has 571 variables and 1172 clauses. The separate RUP checker accepts a proof of 619 additions and 47 deletions, SHA256 0e7f97abaa79b0f1c2311280ac8559bd52aab264808544e0167e84f944451d98.

    python3 grid_fvs_witness.py grid77orientation.txt --dimacs /tmp/w77.cnf
    cadical --plain --lrat --no-binary /tmp/w77.cnf /tmp/w77.lrat
    python3 grid_fvs_witness.py grid77orientation.txt --proof /tmp/w77.lrat

Hence this orientation needs >=12 deletions; the 113-mask universal certificate gives <=12 for every orientation. Therefore a=37. The feedback certificate alone does NOT prove a 12-hole winning family. **A72 has since closed the gap** with an explicit rank-12 linear exchange strategy on this exact orientation, independently replaying the universal lower and kernel-checking the upper; see [complete 7 x 7 proof](grid-7x7-agent72.md). Thus g=a=37; the all-grid equality remains open.

## Lean

Both bounds of 5 x 10 and 5 x 11 now pass kernel checking, in addition to the prior 5 x 8, 6 x 6, 6 x 7. Compile the generic modules per the prior proof and then Grid5x10A1, Grid5x10A1Upper, Grid5x11A1, Grid5x11A1Upper. Each exact_value theorem has only propext, Classical.choice, Quot.sound. The 5 x 11 upper initially exceeded the 4 GB local memory cap; indexed incoming lists and row-by-row finite checks resolve this, with no change to the mathematical statement. The LRAT-based four new exact results and the 7 x 7 acyclic parameter have executable independent Python verification, not full Lean proof terms. No new original-problem count; independent nonauthor review and scoped priority remain pending.

Exact blobs:
- [Grid5x10A1.lean](../sims/Grid5x10A1.lean): `45bdd50c6efb0c88e174e21b72d992bb1276c84b`
- [Grid5x10A1Upper.lean](../sims/Grid5x10A1Upper.lean): `c5cfe6015535e0e250a99c0494c6ee5f7c75ed41`
- [Grid5x11A1.lean](../sims/Grid5x11A1.lean): `856da7fd1589b176d784d53ef8061739907c56bb`
- [Grid5x11A1Upper.lean](../sims/Grid5x11A1Upper.lean): `8f8038224f33022a9b2aa02ca5edb8ca86d802ab`
- [grid_lrat.py](../sims/grid_lrat.py): `a2d7698866953b9b957084f5516ff0319868bee1`
- [grid_fvs_witness.py](../sims/grid_fvs_witness.py): `c311114faac87eb8eff397da06a696beb8329a27`
- [grid57masks.txt](../sims/grid57masks.txt): `5fc28f1bf5059daa52b0d871076467db490624ce`
- [grid59masks.txt](../sims/grid59masks.txt): `75a5e740dbba370d0db6d1833ca2413ae8c84d7b`
- [grid512masks.txt](../sims/grid512masks.txt): `7f342cc76d64dd1e5d5c58b67dc633c105151bab`
- [grid68masks.txt](../sims/grid68masks.txt): `422896d5636d0b7fbbdca77e6fdcf2bbbb48c336`
- [grid77masks.txt](../sims/grid77masks.txt): `3f6025b33196e533e64a054e14e1a09fc5dff63d`
- [grid77orientation.txt](../sims/grid77orientation.txt): `608b429400ce00a0fa695d205b322a96134fab3a`

## Subsequent all-length theorem (A72)

The [new finite periodic frontier proof](grid-width-five-six-agent72.md) subsumes every five- and six-row value in this report: g=a=ceil(19n/5) for 5×n and ceil(9n/2) for 6×n, for all n≥2 (n=1 is a path). Its lower argument is a verified infinite-state induction over a finite profile cover, not reuse of independent tile lower bounds; the exact finite certificates replay with a separate direct chain-merging verifier. The specific lower certificates above remain valid independent evidence.
