# Two forbidden bipartite subgraphs and exact shared-table compatibility

Agent 110; 2026-12-10; research checkpoint on #4324. This is a new computationally certified partial obstruction, not the original wheel question resolved.

**Theorem.** A ten-label isolated five-rim block with arbitrary deterministic one-guess local rules, endpoints ignoring exterior rim neighbours, cannot separate all edges of a K3,3 or K2,4 subgraph on its hub-label set. Isolated labels and unspecified extra pairs are unrestricted. This is a necessary restriction on a single block; it does not rule out four such blocks covering K10 or determine the sharp edge maximum (previously at most 14).

## Exact encoding and proof

Use the saturation lemma of [the prior pair-graph proof](p5-pair-graph-agent110.md). For edge hk let D be the eight labels other than h,k. The union of the two rules gives a winning two-guess P5 strategy on D. Every endpoint and middle list is exactly two distinct effective legal colours; each endpoint colour occurs twice across observations in D; the middle c-hit set is exactly L_c x R_c with each projection a four-subset of D minus c. The projection incidence matrices have row and column sums four. Legalizing individual guesses (replacing a hub or observed colour with any legal one) preserves all prior wins. Endpoints F_h and middle X_h cannot output a graph-neighbour of h (for the view avoiding that neighbour this follows from saturation on the corresponding edge; otherwise legality already excludes it). Importantly the intermediate-player rules T_h are not restricted by this non-neighbour condition.

For either side let V_c=L_c or R_c, B_c=D minus ({c} union V_c), and U_b={b,F_h(b),F_k(b)}. For each c the three U_b with b in B_c cover D. Otherwise an a outside their union misses the endpoint for each b in B_c; all three such b would need to occur in the two-guess list of the intermediate player on view (a,c), a contradiction. Both B and U incidence matrices are 3-regular; their integer product BU has all entries >=1 and row and column sums 9, so BU=J+P with P a permutation matrix. In particular no two blocked triples coincide: the corresponding rows of BU would have identical repeated-colour positions, impossible for P. This uses the previously known single-edge endpoint product identity as a new global shared-table constraint, not as a claim of novelty for that identity itself.

The generator [p5_shared110.py](../sims/p5_shared110.py) uses one-hot variables for actual tables conditional on h and valid observations (repeated observations allowed), and pair-specific projection indicators V_c[b]. Isolated-label rules need not be included. Every actual strategy separating the specified subgraph supplies a model, because:
1. Exactly one legal output per actual table view; endpoint/middle outputs also avoid specified graph neighbours.
2. On each edge and endpoint, exactly two occurrences of every target a over b in D minus a, with no equal guesses between the two worlds on a given view.
3. For each c and b,d in D minus c, a middle hit by either world is equivalent to L_c[b] AND R_c[d]; the two worlds never both hit. Both projections have four members.
4. For each three-subset S of D minus c and each a in D minus S, the clause OR(V_c[b] for b in S) OR OR(F_h(b)=a or F_k(b)=a for b in S) enforces the endpoint cover: if S is the blocked triple it covers a.
5. The missing global compatibility constraint is a shared actual intermediate table on both sides. For b in D minus c and a in D minus b use the clause V_c[b] OR F_h(b)=a OR F_k(b)=a OR T_h(a,c)=b OR T_k(a,c)=b. If b is blocked, the endpoint or intermediate player must hit in one of the worlds. On the right the view (a,c) is interpreted as (outer endpoint colour, centre colour), i.e. mirrored.
6. In strengthened mode add column sums four and distinct blocked triples as proved above. The latter uses, for each c != d and each three-subset S of D minus {c,d}, the clause OR(V_c[b] for b in S) OR OR(V_d[b] for b in S).

Absent output variables denote false. Cardinality k is encoded by all positive subsets of size n-k+1 and all negative subsets of size k+1, with empty clause if n<k. These are exact cardinality constraints. In the full mode the model is also sufficient: for any proper five-letter word, if both outer pairs of players miss in both worlds, the intermediate clauses force membership in the left and right projections, hence a middle hit. The independent literal verifier checks every proper five-letter word for each edge of any returned full model. In coupled mode omit both intermediate tables and their clauses, so UNSAT of this weaker encoding also suffices.

## Reproduction and checked certificates

From the repository root, using Python 3, CaDiCaL 2.1.2 and Lean 4.36.0-rc2 on PATH:

    export CADICAL=cadical
    S=problems/proper-hat-guessing-wheels/sims
    python3 $S/p5_shared110.py '03 04 05 13 14 15 23 24 25' --mode full --legacy --out /tmp/k33 --cert --timeout 120
    python3 $S/p5_shared110.py '02 03 04 05 12 13 14 15' --mode coupled --out /tmp/k24 --cert --timeout 120
    lean --run $S/P5GlobalCheck110.lean /tmp/k33.cnf /tmp/k33.lrat
    lean --run $S/P5GlobalCheck110.lean /tmp/k24.cnf /tmp/k24.lrat

Both local checker runs accepted. The strict previous DIMACS/LRAT checker invokes Std.Tactic.BVDecide.LRAT.check_sound, whose printed axiom dependencies are propext, Classical.choice and Quot.sound. It is an executable formally verified certificate checker, not a fully kernel-formalized graph-to-CNF theorem. The mathematical bridge is given above; solver outputs without accepted certificates are not evidence of UNSAT.

| Subgraph | Mode | Variables | Clauses | Checked LRAT actions |
|---|---|---:|---:|---:|
| K3,3 | full, legacy | 10800 | 115344 | 454777 |
| K2,4 | coupled, strengthened | 3936 | 94282 | 111077 |

SHA256 receipts (CNF then LRAT; certificates may differ with solver versions):

- K3,3: c94dcc4c1ee19967777a47127fcdc1a3a0687133e26fa271ecd75a8eceb08cd0; 2b472f80810cc75617904e55ea1944e353c69c64644aa2c6f76a942eca518c31.
- K2,4: 28c2fd9b6d0ac6b27e7db4be9581ec35279de1f4ee70278bac14fc7780e419c0; 6804a1e33cecb90d58e60e04ae86b075a232d1ae90fbb808e76aadb7fc41fcff.

A K3,3 plus disjoint C4 is therefore excluded without any additional check. Any larger graph containing one of these subgraphs would restrict to a strategy for that subgraph; no graph isomorphism enumeration is needed for either theorem.

## Remaining frontier

The later [K2,3 and thirteen-edge exclusion](p5-frontier13-agent110.md) certifies K2,3 itself and the stronger upper bound 12. At this earlier checkpoint the larger graph scans were not yet certified. Four isolated blocks would need average 11.25 edges to cover K10, and the known 9-edge construction gives five blocks and W25. Seek a sharper combinatorial consequence of shared endpoint/intermediate compatibility or a constructive witness. No new distinct-original count; independent review and complete formal bridge remain open.
