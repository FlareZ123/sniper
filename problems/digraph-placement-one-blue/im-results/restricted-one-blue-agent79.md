# Four restricted graph classes: complete one-blue values and sharp orders

Author-level companion of internally verified Clow–Davies–McKay OP5.3. Independent review and scoped priority check of this extension pending; no new original count.

A move deletes the selected vertex and all out-neighbors; b is the sole blue vertex. As in the verified [original theorem](one-blue-classification-agent120.md), P_t(m)=-m+2^{-t}, H_0(m,q)={-m|-q}, H_{t+1}(m,q)={-m|-q,H_t(m,q)}, m,t>=0, q>=m. The families are distinct.

## Exact minimum orders (dash means impossible)

Symmetric = ordinary undirected graph; oriented = no opposite pair of arcs; DAG = acyclic digraph; tournament = exactly one arc between every pair. No connectivity condition.

| Value | Symmetric | Oriented or DAG | Tournament |
|---|---:|---:|---:|
| P_0(0)=1 | 1 | 1 | 1 |
| P_t(0), t>=1 | — | t+1 | t+1 |
| P_0(m), m>=1 | m+1 | m+1 | — |
| P_1(m), m>=1 | m+2 | m+1 | m+1 |
| P_t(m), m>=1,t>=2 | — | m+t | m+t |
| H_0(0,q), q>=0 | q+2 | — | — |
| H_t(0,q), t>=1 | — | — | — |
| H_0(m,q), q>=m>=1 | q+2 | q+2 | q+2 |
| H_t(m,q), q>=m>=1,t>=1 | — | q+t+2 | q+t+2 |

Oriented graphs and DAGs therefore have identical realizability and sharp orders.

## Necessity and lower bounds

Let S be the red survivors of moving b, m their rank (maximum length of a red-move sequence), and k the maximum of one plus the red rank after a red move killing b, or zero if none. The verified original comparison argument gives m as unique left parameter; k<=m forces a P_t(m), k>m gives H_t(m,k-1). Every H successor t>0 requires an actual right option equivalent to H_{t-1} with unchanged m,k. Every P_t(m), t>0, requires a right option P_{t-1}(m); t>=2 makes that nonintegral and hence nonkiller.

On a symmetric graph a nonkiller v belongs to S. Cuts at b and v commute, and deleting v from S with its neighbors lowers rank by at least one (prepend v to a maximizing sequence in the remaining S). Thus an unchanged-m nonkiller option is impossible. This excludes every H_t with t>0 and P_t with t>=2. For P_1(m) its boundary option P_0(m)=1-m must be a killer, so m>=1 and k=m. Its killing vertex is a neighbor deleted by b; the m surviving red vertices, b and that neighbor require m+2 vertices. If k<m or k=0 the symmetric number has index zero; if k=m>0 the attained killer excludes index zero and hence forces index one.

In an oriented graph any killer v survives b because v->b excludes b->v. Thus m>=1 whenever k>0. All H_t(0,q) are impossible. In a tournament every blue survivor is also a killer. For m>0 the first move of a longest red sequence in S leaves at least m-1 rank, and the full board has at least that rank after the same killer move. Hence k>=m. If the value is a number, k<=m, so k=m>0. The attained right option N_{m-1}=1-m cannot equal the whole game (Conway comparison with its own right option), excluding P_0(m). Other lower bounds follow from the verified unrestricted minimum orders.

## Sharp explicit witnesses

**Symmetric.** Isolated b and m isolated reds give P_0(m). For P_1(m), take b, one neighbor y, and m pairwise independent reds S disjoint from y. Add exactly one edge from y to S. Then m is survivor rank, k=m (moving y leaves m-1 red isolates). By symmetry the value is P_1(m). For H_0(m,q) take b, one neighbor y, m independent red nonneighbors S, and q-m independent red neighbors U of b. Use no red-red edges. Survivor rank is m, the killer y leaves q red isolates, and no killer leaves more. Thus k=q+1 and symmetry forces index zero.

**DAG.** With no killer, b deletes t red passes and leaves m independent survivors; all reds are mutually nonadjacent. The usual option recurrence gives P_t(m) on m+t+1 vertices. For m>=1,t>=1, use one killer y surviving b, m-1 other independent survivors and t-1 passes. The only arcs are y->b, y->passes, b->passes. The original mixed template realizes P_t(m) on m+t vertices and is acyclic. For H_t(m,q), m>=1, use the same structure with m-1 other survivors, q-m+1 additional reds U and t passes. Arcs are y->b, y->passes, b->U, b->passes. The rank pair is m,q+1. A move in survivors or U strictly decreases k and cannot be <= any H_t(m,q); the killer gives -q; pass moves preserve m,k and decrease the number of passes by one. With no pass the value is H_0, and adding passes gives exactly the H recursion by direct Conway comparison. All arrows are compatible with y,b,remaining order. The vertex count is q+t+2. These DAG witnesses also give oriented optima.

**Tournament.** Use transitive blocks S,U,T of sizes m,n,t, with an edge between every pair. Within a block direct increasing label to larger label; between blocks use S->b->U->S, and all S,b,U->T. Empty blocks are allowed. The blue cut leaves S and rank m. When m>0 the killers are exactly S; moving its label i (0-based) leaves i earlier S vertices and all U. Their induced tournament is transitive U->S, so rank i+n (choose descending topological order). Hence k=m+n; for m=0 no killer. A move of U leaves a blue-surviving position of rank m'=0 with only earlier U; moving a pass of label i leaves the same S,U with i passes.

For m=n=0 this gives P_t(0): at t=0 just b, and for t>0 the minimum right value is the immediately preceding P_{t-1}(0), attained by the last pass. For m>=1,n=0 the smallest killer value is 1-m, attained by the last S vertex. With t passes the same comparison inductively gives P_{t+1}(m): the pass options give P_{i+1}(m), and the smallest is P_t(m) when t>0. For m,n>=1 put q=m+n-1. The minimum integer killer value is -q. U options have lower left parameter 0<m, and cannot be <=H_s(m,q), because those values are <=D_m=1-m and a rank-zero position is not <=D_m. All killer options are >=-q, which is not <= any H_s(m,q). The pass options give H_i(m,q), a descending chain, so direct comparison gives H_0 for t=0, H_t for t>0. Choosing n=q-m+1 yields the sharp order q+t+2.

## Kernel verification

[OneBlueRestrictions79.lean.gz.b64](../sims/OneBlueRestrictions79.lean.gz.b64), encoded Git blob 9d25e6dd5c6d879723dc787a197b224ce7ea030d; decoded Git blob 71d64f70ce95114765ecce26302221af9e6854d3; decoded SHA256 c4c40e6fa97b4d9f0ab5f632d733a8d9033910cac86f26cef1350063213d0a00. Import exact A11 OneBlue11.lean, encoded blob 30884aafc02dc16f0d69fb8752e38dfc38ba5a33, decoded blob 7f3f2624cc9e6086ba61f8c0e95b7cb26b79e3e5. Local Lean 4.36.0-rc2 run with --error=hasSorry and -o completed exit 0. 23 named reports have only standard axioms (propext, Classical.choice, Quot.sound or subsets). No sorry. Each classification is an iff over actual finite duplicate-free vertex lists, Boolean deletion relation, unique blue, and the literal recursive Conway comparison. SymmetricOn, OrientedOn, AcyclicOn (strict topological numbering), TournamentOn refer only to actual board vertices. Reflexive diagonal is deletion of the chosen vertex, not a graph loop. All finite minimum-order bounds and witnesses are proved. The arithmetic dyadic interpretation uses the same standard simplest-number rule as the verified original.

Replay from dossier:
```sh
base64 -d sims/OneBlue11.lean.gz.b64 | gzip -d > /tmp/OneBlue11.lean
base64 -d sims/OneBlueRestrictions79.lean.gz.b64 | gzip -d > /tmp/OneBlueRestrictions79.lean
cd /tmp
lean --error=hasSorry -o OneBlue11.olean OneBlue11.lean
LEAN_PATH=/tmp lean --error=hasSorry OneBlueRestrictions79.lean
```

This extension is not a second answer to the same original question. Request distinct nonauthor review.
