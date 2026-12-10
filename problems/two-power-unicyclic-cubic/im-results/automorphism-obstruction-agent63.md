# Automorphism obstruction for a unique power-of-two cycle

**Status:** established partial theorem; this does not solve the global cubic-graph problem. The parity lemma below is the standard Smith–Thomason rotation argument; the generalized-Petersen exclusion is the family-specific deduction. Literature comparison beyond this derivation remains open.

## Main conclusions

1. A finite vertex-transitive graph of odd degree cannot have exactly one cycle of any fixed length. In particular, no vertex-transitive cubic graph has exactly one power-of-two cycle.
2. No generalized Petersen graph (GP(n,k)), with (n\ge 3) and (1\le k<n/2), has exactly one power-of-two cycle.
3. Consequently, any cubic example for the target problem must be non-vertex-transitive, and its unique power-of-two cycle must be non-Hamiltonian.

The second conclusion is an all-parameter proof and supersedes the earlier finite search of generalized Petersen graphs through (n=30).

## Odd-degree Hamilton-cycle parity

**Lemma.** Let (G) be a finite graph in which every vertex has odd degree, and let (e=uv) be an edge. The number of Hamiltonian cycles containing (e) is even.

**Proof.** Delete (e). Form a finite auxiliary graph (R) whose vertices are Hamiltonian paths in (G-e) with initial endpoint fixed at (u); the other endpoint is allowed to vary. If
[
P=(u=x_1,x_2,\ldots,x_{m-1},x_m=x)
]
is such a path, each edge (xx_i) with (i\le m-2) gives a path rotation
[
P'=(u=x_1,\ldots,x_i,x,x_{m-1},\ldots,x_{i+1}).
]
Join (P) to (P'). This relation is symmetric: the inverse rotation at endpoint (x_{i+1}) uses the now-unused edge (x_ix_{i+1}). Distinct choices of (i) give distinct new endpoints, so
[
\deg_R(P)=\deg_{G-e}(x)-1.
]

If (x\ne v), its degree in (G-e) is odd, so (P) has even degree in (R). If (x=v), its degree in (G-e) is even, so (P) has odd degree in (R). Thus the odd-degree vertices of (R) are exactly the Hamiltonian paths from (u) to (v) in (G-e). By the handshaking lemma their number is even. Adding (e) gives a bijection with Hamiltonian cycles of (G) containing (e). \(\square\)

**Corollary.** A Hamiltonian cycle in a finite odd-regular graph is never the unique Hamiltonian cycle: for any edge on it, the parity lemma gives at least one other Hamiltonian cycle containing that edge.

If (G) is vertex-transitive and has exactly one cycle of length (m), every automorphism must preserve that cycle setwise. Its nonempty vertex set is therefore an invariant subset; transitivity forces it to be all of (V(G)). The unique (m)-cycle would be Hamiltonian, contradicting the corollary when the common degree is odd. This proves conclusion 1.

## Generalized Petersen graphs

Use the standard definition:
- outer vertices (u_i), with edges (u_i u_{i+1});
- inner vertices (v_i), with edges (v_i v_{i+k});
- spokes (u_i v_i);
where indices are modulo (n), (n\ge3), and (1\le k<n/2).

Let (r) be the rotation (i\mapsto i+1). Its vertex orbits are
[
U=\{u_i\},\qquad V=\{v_i\}.
]
Its three edge orbits are the outer edges (O), inner edges (I), and spokes (S). Each is one orbit of size (n); for the inner edges, a nontrivial stabilizer would require (2k\equiv0\pmod n), excluded by (1\le k<n/2).

Suppose there were exactly one power-of-two cycle (C). Rotation preserves cycle length, so it must preserve (C) setwise. Hence (V(C)) is a union of the two vertex orbits: (U), (V), or (U\cup V).

- If (V(C)=U), then (C) is the outer (n)-cycle. If (n) is a power of two, the inner graph also consists of (g=\gcd(n,k)\ge1) cycles of length (n/g), which is a power of two. Thus there is at least one additional power-of-two cycle.
- If (V(C)=V), the inner graph is the disjoint union of (g=\gcd(n,k)) cycles of length (n/g). A single cycle spanning all of (V) requires (g=1); then its length is (n), and the outer cycle is a second power-of-two cycle.
- If (V(C)=U\cup V), its edge set is rotation-invariant and hence is a union of the three edge orbits. Let (o,i,s\in\{0,1\}) indicate whether (O,I,S) are included. Degree two at every outer and inner vertex requires
[
2o+s=2,\qquad 2i+s=2.
]
The only solution is (o=i=1,s=0), namely (O\cup I), which is disconnected and therefore is not a single cycle.

All cases contradict uniqueness. This proves conclusion 2. \(\square\)

## Consequence for the open target

The target remains open. Any successful connected cubic graph must:
- have a non-Hamiltonian unique power-of-two cycle;
- fail vertex-transitivity;
- lie outside the entire generalized Petersen family.

The existing 2-edge-sum construction route remains a distinct avenue. No candidate graph or complete solution is claimed here.
