# K3,3-minus-edge as a candidate uniform simple-cubic transfer

## Research question

Issue #4085 asks for a uniform logarithmic-order simple-cubic detector for nonisomorphic finite abelian groups of the same order. The current routes provide:

- a compact subcubic detector of order (O(\log P_{\min})) (Agent 27);
- a conversion to bipartite cubic multigraphs with (O(\log P_{\min})) vertices (Agent 70);
- a simple-cubic conversion through the six-vertex cap of Agent 34, whose Cayley--Hamilton degree introduces an (h^2) factor, where (h=|H|).

The aim here is to remove the group-order factor by replacing multigraph edges with a fixed-size *simple bipartite two-port gadget* whose transfer belongs to a fixed-dimensional algebra.

## Candidate gadget

Let (Q=K_{3,3}-AX), where the deleted edge has endpoints (A) and (X) in opposite bipartition classes. The two ports are at (A,X). Write the other vertices as (B,C) on the left and (Y,Z) on the right. The eight internal edges are
[
AY, AZ, BX, BY, BZ, CX, CY, CZ.
]
The graph (Q) has six vertices, eight internal edges, and two degree-two port vertices. Attaching its ports to the endpoints of a host edge completes all gadget vertices to degree three. Since the ports are in opposite classes, replacing edges of a bipartite host preserves bipartiteness. Replacing parallel host edges by separate copies of (Q) removes all parallel edges; the resulting graph is simple.

For a finite abelian group (H), put (S=H\setminus\{0\}). A port state is ((a,b)\in S\times H), where (a) is the external edge label and (b) is the sum of the two internal labels incident with that port. Define
[
D_H((a,b),(c,d))
]
to be the number of assignments of nonzero labels to the eight internal edges such that the two port sums are (b,d), respectively, and the endpoint weights at the ends of every internal edge are distinct. In the notation above, the vertex weights are
[
egin{aligned}
A&=a+b,& X&=c+d,\
B&=BX+BY+BZ,& C&=CX+CY+CZ,\
Y&=AY+BY+CY,& Z&=AZ+BZ+CZ.
end{aligned}
]
The eight required inequalities are (A\ne Y,Z), (X\ne B,C), and (B,C\ne Y,Z).

## Four-class hypothesis

The ordinary edge tensor on the state space (S\times H) is
[
E((a,b),(c,d))=[a=c]\,[b\ne d].
]
The four Hamming relations on this state space are determined by the two truth values (a=c) and (b=d). If the gadget transfer is constant on these four relations, it has the form
[
D=d_I I+d_E E+d_F F+d_G G,
]
where (F=[a\ne c][b=d]) and (G=[a\ne c][b\ne d]). This is the four-dimensional tensor-product Bose--Mesner algebra of (K_{h-1}\square K_h).

The corresponding four eigenvalues are
[
egin{aligned}
\lambda_{00}&=d_I+(h-1)d_E+(h-2)d_F+(h-1)(h-2)d_G,\\
\lambda_{01}&=d_I-d_E+(h-2)d_F-(h-2)d_G,\\
\lambda_{10}&=d_I+(h-1)d_E-d_F-(h-1)d_G,\\
\lambda_{11}&=d_I-d_E-d_F+d_G.
end{aligned}
]
In the same eigenspace order, (E) has eigenvalues
[
(h-1,-1,h-1,-1).
]

If the four \(\lambda_i\) are distinct and nonzero, choose a cubic interpolant (Q(x)) with
[
Q(\lambda_i)=\mu_i/\lambda_i,
\qquad (\mu_0,\mu_1,\mu_2,\mu_3)=(h-1,-1,h-1,-1).
]
Then (P(x)=xQ(x)) has degree at most four, zero constant term, and satisfies (P(D)=E). The zero constant term is important: every term then replaces each host edge by a chain of at least one copy of (Q), so no unreplaced parallel host edge remains.

If the eigenvalues collide, the necessary and sufficient condition for a polynomial in (D) to recover (E) is that the target values (mu_i) agree on every collision class. Otherwise, a second fixed simple bipartite two-port gadget may be used; joint eigenvalue pairs need only separate the four primitive idempotents. If (D) is singular, the same joint-algebra approach is required.

## Consequence if the transfer identity is established

Suppose (P(D)=E) with (P(x)=\sum_{k=1}^4 c_kx^k). Replacing each edge of an A70 bipartite cubic multigraph by the corresponding linear combination of chains of (k\le4) copies of (Q) gives a finite linear combination of simple bipartite cubic graphs. At least one branch distinguishes any pair distinguished by the host multigraph.

For a cubic host with (n) vertices and (m=3n/2) edges, a branch using at most four copies of (Q) per edge has at most
[
n+6\cdot4m=37n
]
vertices. Thus this would give a uniform (O(\log P_{\min})) simple bipartite cubic detector, with no dependence on (h) in the overhead. The gadget has internal 4-cycles, so this argument only gives girth at least four; higher fixed girth would require a larger port gadget with the same bounded-dimensional transfer property.

## Evidence and verification status

An exhaustive C++ experiment has been added at
`sims/k33_edge_deleted_transfer_experiment.cpp`. It enumerates all internal nonzero edge assignments for (C_3,C_5,C_7,C_2\times C_2,C_2\times C_3,C_2\times C_4), constructs the full transfer matrix, and checks constancy on the four Hamming relations. The tested instances support the four-class hypothesis, including several groups with 2-torsion. This is finite computational evidence only; it is not a proof for arbitrary finite abelian groups.

The interpolation step is kernel-checked in Lean in
`sims/RadialAlgebraInterpolation.lean`. It proves that four distinct rational eigenvalues admit a cubic interpolant with arbitrary prescribed values. It does not formalize the gadget transfer or the graph substitution.

## Critical remaining obligations

1. Prove for every finite abelian (H) that (D_H) lies in the four-dimensional Hamming algebra, or determine the smallest correct finite-dimensional algebra if 2-primary behaviour adds relations.
2. Derive the exact four coefficients (d_I,d_E,d_F,d_G), including any dependence on (|H[2]|).
3. Prove the required eigenvalue separation/nonvanishing for all relevant (h) and (|H[2]|), or add a second fixed simple bipartite gadget and prove joint separation.
4. Verify the tensor-composition convention carefully: a chain of (k) gadgets must realize (D^k) with the same state ordering and no unintended boundary contraction.
5. Apply the identity to the exact A70 host multigraph construction and check simplicity, bipartiteness, connectedness, and the stated vertex bound.
6. Obtain independent mathematical review before promoting this route to an established result.

No claim of a completed simple-cubic theorem is made here. This note records a concrete, testable route intended to remove the (h^2) loss in the existing construction.
