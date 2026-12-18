# A 28-vertex distance-three failure of the independent mixed-state reduction

**Status:** exact counterexample to the stronger continuous weight target only. The actual integer CSS inference succeeds in every one of the sixteen states; see the correction below.

## Graph

Let H be bipartite with parts L0,...,L9 and R0,...,R9 and edge set:

```
L0-R2  L0-R8  L1-R3  L1-R5  L2-R7  L2-R9  L3-R4  L3-R6
L4-R1  L4-R4  L4-R8  L5-R1  L5-R5  L5-R9  L6-R2  L6-R4
L6-R9  L7-R3  L7-R6  L7-R7  L8-R0  L8-R7  L8-R8  L9-R0
L9-R5  L9-R6
```

The eight terminals are L0,L1,L2,L3,R0,R1,R2,R3; each has degree two in H, and all other vertices have degree three. H is C4-free.

Attach two disjoint 4-cycles Q1=q10 q11 q12 q13 q10 and Q2=q20 q21 q22 q23 q20 by the terminal edges:
- Q1: q10-R0, q11-L0, q12-R1, q13-L1.
- Q2: q20-R2, q21-L2, q22-R3, q23-L3.

The resulting graph G is connected, simple, cubic, bipartite, has 28 vertices and exactly two 4-cycles, and dist(Q1,Q2)=3 (the cross edge L0-R2 realizes the distance).

## Exhaustive state calculation

For state i on Q1 put P1(i)={t1_i,t1_(i+2)} union N_H(t1_(i+2)), where t1=(R0,L0,R1,L1). Define P2(j) similarly from t2=(R2,L2,R3,L3), and F_ij=H-(P1(i) union P2(j)). With the CSS vertex weights w(0)=12,w(1)=8,w(2)=5,w(3)=4, the target bound is 4(|H|-4)=64. The exact 4x4 residual-weight table is

| i\j | 0 | 1 | 2 | 3 |
|---:|---:|---:|---:|---:|
| 0 | 66 | 66 | 70 | 66 |
| 1 | 66 | 68 | 66 | 68 |
| 2 | 70 | 66 | 66 | 66 |
| 3 | 66 | 68 | 66 | 68 |

Every one of the 16 pairs fails the required weight bound; the minimum is 66. The graph itself is not a counterexample: exact branch-and-bound gives gamma(G)=8, while floor(28/3)=9, with dominating set {L0,L1,L2,L3,R0,R1,R2,R3}.

The accompanying script reconstructs the graph from the edge list, checks all degree/bipartition/connectivity/girth/distance assertions, enumerates all 16 states, and computes gamma(G) exactly.

## Consequence and corrected scope

The sixteen states all exceed the stronger continuous target 64. However, the actual sufficient integer threshold is `12(floor(28/3)-4)+11=71`; all sixteen weights are at most 70. Consequently this graph does not obstruct the CSS domination inference, and the previous claim that it ruled out the independent mixed-state method at distance three was too strong. The [distance-five parity and integer-rounding theorem](two-disjoint-c4-distance-five-agent50.md) gives the correct general threshold and covers distances at least five; the [distance-four companion](two-disjoint-c4-distance-four-agent50.md) extends this to distance at least four. The [distance-three computational companion](two-disjoint-c4-distance-three-smt-agent50.md) now proves the conditional bound at distance three as well. This graph still rules out universal attainment of the continuous weight target and provides an exact finite regression; it is not a counterexample to the domination conjecture.
