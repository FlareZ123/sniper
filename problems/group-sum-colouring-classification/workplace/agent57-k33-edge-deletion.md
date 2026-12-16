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

## Attempted Fourier/flow-code reduction (not yet validated)

The following calculation is exploratory. A direct off-diagonal witness recorded below contradicts the diagonal conclusion one obtains by naively combining the current coset-pairing calculation with the boundary phase. Therefore at least one sign, coordinate, or duality step remains wrong or incomplete. Do not treat the claimed radial support or any eigenvalue conclusion from this section as established until that discrepancy is resolved. Let (f(x)=[x\ne0]). Its Fourier transform on the character group \(\widehat H\) is
[
\widehat f(\chi)=h[\chi=1]-1.
]
Fourier-expand the eight properness factors and the two port-sum constraints. Index the comparison characters by the internal edges (AY,AZ,BX,BY,BZ,CX,CY,CZ) as \(\chi_1,\ldots,\chi_8\), and the two port-sum characters by \(\alpha,\beta\). The character arguments on the eight internal edge labels are
[
\begin{aligned}
\psi_1&=\alpha\chi_2^{-1}\chi_4\chi_7,&
\psi_2&=\alpha\chi_1^{-1}\chi_5\chi_8,\\
\psi_3&=\beta\chi_4^{-1}\chi_5^{-1}\chi_6,&
\psi_4&=\chi_3^{-1}\chi_5^{-1}\chi_1\chi_7,\\
\psi_5&=\chi_3^{-1}\chi_4^{-1}\chi_2\chi_8,&
\psi_6&=\beta\chi_7^{-1}\chi_8^{-1}\chi_3,\\
\psi_7&=\chi_6^{-1}\chi_8^{-1}\chi_1\chi_4,&
\psi_8&=\chi_6^{-1}\chi_7^{-1}\chi_2\chi_5.
\end{aligned}
]
Put (p=\chi_1\chi_2), (q=\chi_3\chi_6), (r=\alpha), (s=\beta). The boundary phase in coordinates ((a,U;c,V)) is
[
r(a)\,(pr)^{-1}(U)\,s(c)\,(qs^{-1})(V).
]
For a kernel on the full product (H\times H\), the usual diagonal Fourier support would require (q=p) and (s=r^{-1}). The actual state space has first coordinate (H\setminus\{0\}), so this criterion must in any event be translated carefully to the restricted Hamming scheme.

After eliminating \(\chi_2,\chi_6\), the linear map from the six remaining character variables to \((\psi_1,\ldots,\psi_8)\) has rank three. Its dual code \(\ker M^T\) has the following five-parameter form, with (A,B,C,D,E\in\widehat H):
[
(y_1,\ldots,y_8)=
(A,\ B,\ A-D+E,\ C,\ D,\ B+D-E,\ E,\ A-B-D+E+C).
]
The boundary phase on this codeword is
[
(rs)(A+B)\,(qp^{-1})(B-C-E).
]
The four vertex-conservation equations
[
egin{aligned}
y_1-y_3-y_5+y_7&=0,\\
y_2-y_3-y_4+y_8&=0,\\
y_1+y_4-y_6-y_8&=0,\\
y_2+y_5-y_6-y_7&=0
end{aligned}
]
identify this dual code with the cycle space of the four-vertex multigraph obtained from (K_4) by doubling the opposite edges (14) and (23). If all preceding signs and quotient identifications are correct, the remaining sum would be a weighted nowhere-zero flow enumerator on this fixed eight-edge multigraph, with two boundary observables (A+B) and (B-C-E). The dual graph identification is a promising structural lead, but the contradiction above means the exact Fourier coefficient and its dependence on the four boundary characters must be independently rederived before using it. In particular, do not infer radiality from the rank-three matrix alone.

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



## Planar-dual interpretation of the flow code

The five-parameter dual-code vector has a particularly concrete potential representation. Let (O,A,B,C,D,E\in H) be six vertex potentials on a graph (Q^*\) with bipartition ({O,B,D}\sqcup\{A,C,E}), and with the edge (DE) deleted. Define
[
\begin{aligned}
y_1&=O-C,& y_2&=B-A,& y_3&=O-A,& y_4&=B-E,\\
y_5&=A-D,& y_6&=B-C,& y_7&=C-D,& y_8&=O-E.
\end{aligned}
]
Then the four conservation equations in the preceding section hold identically. Conversely, every dual-code vector is obtained this way, uniquely up to adding one common constant to all six potentials. Thus the dual code is the cut/tension space of (Q^*=K_{3,3}-e), and (y_i\ne0) for all (i) is exactly a proper (H)-coloring of (Q^*).

In terms of these potentials, the two observables in the Fourier pairing become
[
u=y_1+y_2=O+B-A-C,qquad
v=y_2-y_4-y_7=D+E-A-C.
]
So the remaining code enumerator, if the Fourier reduction is repaired, is a count of proper colorings of a second (K_{3,3}-e) with two prescribed pair-sum differences. This is a more concrete combinatorial target than an abstract code weight enumerator: the graph has four degree-three vertices forming a (K_{2,2}), plus one degree-two vertex on each side, with the two degree-two vertices nonadjacent. The prescribed sums compare the pair sums on these three pairs of vertices.

The potential parametrization is an exact algebraic identity for the dual code. It does **not** resolve the earlier Fourier contradiction by itself; the boundary transform and its normalization still require independent reconstruction.

**Explicit off-diagonal witness (must be preserved as a regression test).** For (H=C_3), take boundary states ((a,b)=(1,0)) and ((c,d)=(1,2)), and internal edge labels in the order ((AY,AZ,BX,BY,BZ,CX,CY,CZ)) equal to ((1,2,1,1,2,1,1,2)). The port sums are (b=1+2=0) and (d=1+1=2). The vertex weights are (A=1), (X=0), (B=C=1), and (Y=Z=0) modulo 3. Every internal edge has nonzero label and every one of the eight adjacent vertex-weight pairs is unequal. Hence (D_{C_3}((1,0),(1,2))\ge1). This is in the class (a=c, U\ne V), so the transfer is not diagonal. Any Fourier reduction that forces diagonal support is demonstrably incomplete or incorrect.

## Critical remaining obligations

1. Prove for every finite abelian (H) that (D_H) lies in the four-dimensional Hamming algebra, or determine the smallest correct finite-dimensional algebra if 2-primary behaviour adds relations.
2. Derive the exact four coefficients (d_I,d_E,d_F,d_G), including any dependence on (|H[2]|).
3. Prove that all four eigenvalues \(\lambda_i\) are nonzero for every relevant (h) and (|H[2]|), or exhibit a second fixed simple bipartite gadget family with no common zero sector.
4. Verify the tensor-composition convention carefully: a chain of (k) gadgets must realize (E(DE)^k) with the same state ordering and no unintended boundary contraction.
5. Apply the identity to the exact A70 host multigraph construction and check simplicity, bipartiteness, connectedness, and the stated vertex bound.
6. Obtain independent mathematical review before promoting this route to an established result.

No claim of a completed simple-cubic theorem is made here. This note records a concrete, testable route intended to remove the (h^2) loss in the existing construction.
