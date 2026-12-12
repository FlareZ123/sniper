# Even-port/same-colour residual: a small positive witness

**Status:** reproducible finite example, not a general theorem or a counterexample to the common-palette claim.

This example isolates an important point about the A85 even-port/same-colour residual: the coarse conditions
- both ports are even-degree and lie in the same H-component with the same proper binary colour;
- the open side has intrinsic binary-colour sum 0; and
- its B-sum is 1

do **not** by themselves obstruct a {1,3} labeling. A valid labeling can use the fourth residue (the high bit) to separate H-edges whose middle bits coincide.

## The six-vertex open side

Let C have vertices 0,...,5 and edges
`(0,3),(1,3),(2,3),(2,5),(3,4),(4,5)`.
Its two ports are 0 and 1. After adding one port edge at each, the full degrees on C are
`(2,2,2,4,2,2)`.
All six vertices are even-degree, so H[C]=C. It is connected and bipartite, with colour classes
`{0,1,2,4}` and `{3,5}`.
The ports 0 and 1 have the same colour. The intrinsic colour sum is 2=0 mod 2, while
[
B_C=5(1)+1(0)=1 pmod 2,
]
because five vertices have degree 2 and one has degree 4.

Attach either of the two four-vertex caps below at ports 0 and 1, using cap root x=6, bridge mate y=7, and triangle vertices p=8,q=9.

- Type I (degrees 5,1,2,2): add edges `(6,0),(6,1),(6,7),(6,8),(6,9),(8,9)`.
- Type II (degrees 3,3,2,2): add edges `(6,0),(6,1),(6,7),(7,8),(7,9),(8,9)`.

In either graph the H-components are C, {6,7}, and {8,9}. Their orders are 6,2,2; the proper binary colouring with colour 1 on vertices {3,5,7,9} has total sum 4, hence even. The cap contributes B-sum 0, so the whole graph is elementary-feasible.

For an explicit C2×C2 labeling, choose independent nonzero elements A,B and label the following T-join edges by B, all other edges by A:
- Type I: `(3,4),(4,5),(6,7),(6,8),(8,9)`.
- Type II: `(3,4),(4,5),(7,9)`.

In both cases the odd-degree set of the T-join is exactly {3,5,7,9}, the 1-colour class above. Thus each vertex sum is
`d_v A + c_v(A+B)`, where c is the proper H-colouring. Opposite degree parities give distinct sums automatically; on every H-edge the colours c differ, so the sums differ there too.

## Explicit {1,3} labelings

Interpret bit 0 as edge label 1 and bit 1 as edge label 3.

For Type I, label 3 precisely on
`(2,3),(3,4),(6,9)`.
The incident sums modulo 8, in vertex order 0,...,9, are
[
(2,2,4,0,4,2,7,1,2,4).
]
For Type II, label 3 precisely on
`(2,3),(3,4),(7,9)`.
The incident sums modulo 8 are
[
(2,2,4,0,4,2,3,5,2,4).
]
Direct checking on the listed edge sets shows that every edge has distinct endpoint sums. The two boundary bits at ports 0 and 1 are both 0, as required by either cap.

The Lean file [EvenPortResidualWitness92.lean](../sims/EvenPortResidualWitness92.lean) checks both literal labelings, the H-colourings, and the two T-joins with Lean 4.36.0-rc2.

## Consequence for the open residual

This witness is not a solution of the general even-port/same-colour case. It does rule out a tempting shortcut: the facts B_C=1 and intrinsic colour sum 0 do not imply that equal boundary bits are impossible. A general proof must use the mod-4/high-bit lift or additional structure of C, rather than only the parity sum. The example is retained as a regression test for future residual arguments.
