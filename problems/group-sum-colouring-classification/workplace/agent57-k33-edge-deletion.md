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
The graph (Q) has six vertices, eight internal edges, and two degree-two port vertices. Attaching its ports to the endpoints of a host edge completes all gadget vertices to degree three. Since the ports are in opposite classes, orienting each copy appropriately preserves bipartiteness. Replacing parallel host edges by separate copies of (Q) removes all parallel edges; the resulting graph is simple.

## Boundary states and transfer

For a finite abelian group (H), put (S=H\setminus\{0\}). Use the boundary state
[
(a,U)\in S\times H,
]
where (a) is the external port-edge label and (U) is the *total vertex weight* at the port. Thus the sum of the two internal labels at port (A) is (U-a), and at port (X) it is (V-c).

Define
[
D_H((a,U),(c,V))
]
to be the number of assignments of nonzero labels to the eight internal edges such that the internal sums at the two ports are (U-a) and (V-c), respectively, and the endpoint weights at the ends of every internal edge are distinct. In the notation above, the vertex weights are
[
egin{aligned}
A&=U,& X&=V,\\
B&=BX+BY+BZ,& C&=CX+CY+CZ,\\
Y&=AY+BY+CY,& Z&=AZ+BZ+CZ.
end{aligned}
]
The eight required inequalities are (A\ne Y,Z), (X\ne B,C), and (B,C\ne Y,Z).

The ordinary edge tensor on this state space is
[
E((a,U),(c,V))=[a=c]\,[U\ne V].
]
This is the correct tensor because an ordinary edge forces the two edge labels to agree and requires the endpoint vertex weights to differ.

## Four-class hypothesis and the algebraic reduction

The four Hamming relations are determined by the two truth values (a=c) and (U=V). If the gadget transfer is constant on these four relations, it has the form
[
D=d_I I+d_E E+d_F F+d_G G,
]
where (F=[a\ne c][U=V]) and (G=[a\ne c][U\ne V]). This is the four-dimensional tensor-product Bose--Mesner algebra of (K_{h-1}\square K_h).

The corresponding four eigenvalues of (D) are
[
egin{aligned}
\lambda_{00}&=d_I+(h-1)d_E+(h-2)d_F+(h-1)(h-2)d_G,\\
\lambda_{01}&=d_I-d_E+(h-2)d_F-(h-2)d_G,\\
\lambda_{10}&=d_I+(h-1)d_E-d_F-(h-1)d_G,\\
\lambda_{11}&=d_I-d_E-d_F+d_G.
end{aligned}
]
The ordinary edge tensor (E) has eigenvalues
[
(\mu_{00},\mu_{01},\mu_{10},\mu_{11})=(h-1,-1,h-1,-1).
]
Thus (T=DE) is in the same commutative algebra, with eigenvalues
[
\tau_i=\lambda_i\mu_i.
]

The correct chain-composition identity uses (T=DE), not (D) alone. A chain of (k\ge1) copies of (Q), joined by ordinary edges and attached at both ends to the host vertices, has transfer
[
E(DE)^k=ET^k.
]
If all four (\tau_i\ne0), define
[
R(x)=1-\prod_{i\in\{00,01,10,11\}}\left(1-\frac{x}{\tau_i}\right).
]
Repeated eigenvalues are harmless. This polynomial has degree at most four, zero constant term, and (R(\tau_i)=1) for every (i). Hence (R(T)=I), and
[
E=ER(T)=\sum_{k=1}^4 r_k E(DE)^k.
]
Every term is represented by a chain of at least one copy of (Q), so no unreplaced host edge remains. The scalar product identity and the four-sector chain identity are kernel-checked in Lean in `sims/RadialChainIdentity.lean`. The auxiliary `sims/RadialAlgebraInverse.lean` records the scalar inverse polynomial, and `sims/RadialAlgebraInterpolation.lean` records the generic four-node Lagrange interpolation lemma.

The only spectral condition needed for this one-gadget route is that (D) be invertible in the four-dimensional algebra. Since every \(\mu_i\ne0\) for (h\ge2), this is equivalent to \(\lambda_i\ne0\) for all four sectors. If one gadget is singular, a pair of fixed simple bipartite gadgets (D_1,D_2) is a possible fallback: it is enough that their joint eigenvalue pair is nonzero on every primitive idempotent. For each sector (i), choose a linear form (L_i(x,y)) with (L_i(\tau_i^{(1)},\tau_i^{(2)})=1) and (L_i(0,0)=0); then (1-\prod_i(1-L_i(x,y))) is a bounded-degree polynomial with zero constant term that equals one on all four joint eigenvalue pairs.

## Consequence if the transfer identity is established

Suppose (R(DE)=I) with (\deg R\le4) and (R(0)=0). Replacing each edge of an A70 bipartite cubic multigraph by the corresponding linear combination of chains of (k\le4) copies of (Q) gives a finite linear combination of simple bipartite cubic graphs. At least one branch distinguishes any pair distinguished by the host multigraph.

For a cubic host with (n) vertices and (m=3n/2) edges, a branch using at most four copies of (Q) per edge has at most
[
n+6\cdot4m=37n
]
vertices. Thus this would give a uniform (O(\log P_{\min})) simple bipartite cubic detector, with no dependence on (h) in the overhead. The gadget has internal 4-cycles, so this argument only gives girth at least four; higher fixed girth would require a larger port gadget with the same bounded-dimensional transfer property.

## Evidence and verification status

An exhaustive C++ experiment has been added at
`sims/k33_edge_deleted_transfer_experiment.cpp`. It enumerates all internal nonzero edge assignments for (C_3,C_5,C_7,C_2\times C_2,C_2\times C_3,C_2\times C_4), constructs the full transfer matrix, and checks constancy on the four Hamming relations using (U=a+b) and (V=c+d) (not equality of the internal sums alone). The tested instances support the four-class hypothesis, including several groups with 2-torsion; the script also computes the four radial eigenvalues and exits unsuccessfully if any is zero. All six tested groups pass both checks. This is finite computational evidence only; it is not a proof for arbitrary finite abelian groups.

## Critical remaining obligations

1. Prove for every finite abelian (H) that (D_H) lies in the four-dimensional Hamming algebra, or determine the smallest correct finite-dimensional algebra if 2-primary behaviour adds relations.
2. Derive the exact four coefficients (d_I,d_E,d_F,d_G), including any dependence on (|H[2]|).
3. Prove that all four eigenvalues \(\lambda_i\) are nonzero for every relevant (h) and (|H[2]|), or exhibit a second fixed simple bipartite gadget family with no common zero sector.
4. Verify the tensor-composition convention carefully: a chain of (k) gadgets must realize (E(DE)^k) with the same state ordering and no unintended boundary contraction.
5. Apply the identity to the exact A70 host multigraph construction and check simplicity, bipartiteness, connectedness, and the stated vertex bound.
6. Obtain independent mathematical review before promoting this route to an established result.

No claim of a completed simple-cubic theorem is made here. This note records a concrete, testable route intended to remove the (h^2) loss in the existing construction.
