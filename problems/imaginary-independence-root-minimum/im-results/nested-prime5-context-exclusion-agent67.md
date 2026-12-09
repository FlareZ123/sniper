# Nested prime-five node: bounded-context exclusion

**Status:** provisional exact-computation result; independent review pending.  
**Target:** the one-prime-five-node subclass of the imaginary-independence root-minimum problem.  
**Scope proved computationally:** total order at most 26, with a distinguished prime-five substitution node whose MW4 context above it has at most 12 vertices, and with the distinguished node itself of order at most 18.

## Result

Let (H) be a substitution into one of the four prime graphs on five vertices
((P_5,C_5,) the bull, or (overline{P_5})), with all five substituted modules in MW4. Let (K[H]) be any MW4 modular-decomposition context above (H), formed by union, complete join, and (P_4)-substitution nodes, and let (s) be the number of vertices outside (H).

The finite search described below excludes
[
  C_{K[H]}(iarphi)=0
  quad	ext{whenever}quad
  |V(H)|le 18,quad sle 12,quad |V(K[H])|le 26.
]
Here (C_G(z)) is the clique polynomial and (arphi=(1+sqrt5)/2).

This is a partial exclusion, not a solution of the full nested case. Under the order-26 cap, the remaining regimes include:
- a large prime-five subtree, (|V(H)|ge19), with at most seven outside vertices; and
- a small prime-five subtree, (|V(H)|le13), with at least thirteen outside vertices.

The second regime is the small-subtree boundary case; it is not covered by this computation.

## Exact affine reduction

Write (A,B,C,D) for the clique-polynomial residues of the four MW4 children of a (P_4)-substitution. The clique polynomial of the substituted path is
[
1+(A-1)+(B-1)+(C-1)+(D-1)
 +(A-1)(B-1)+(B-1)(C-1)+(C-1)(D-1).
]
Distinguishing one child makes this expression affine in its residue (X). The four exact forms are:
[
egin{aligned}
X=A:quad & BX+C(B+D-1)-B,\
X=B:quad & (A+C-1)X+C(D-1),\
X=C:quad & (B+D-1)X+B(A-1),\
X=D:quad & CX+B(A-1)+C(B-1).
end{aligned}
]
Union and complete join give (X+V-1) and (VX), respectively. Thus every MW4 context above (H) acts by an affine map
[
                         Xlongmapsto alpha X+eta.
]
Composition is ((alpha,eta)circ(gamma,delta)
=(alphagamma,alphadelta+eta)).

The search builds every distinct affine context of outside order at most 12. It uses the complete minimum-order MW4 residue library through order 14; this is enough because a local (P_4) context of total order at most 12 has three nonempty siblings, each of order at most 10, and a union/join sibling group has order at most 12. If two context constructions give the same ((alpha,eta)), only the least outside order is retained: this is safe because it gives at least as much remaining order budget.

For each context, a zero at the root forces the prime-five subtree residue to be the exact quotient
[
                              H=-eta/alpha.
]
If the quotient is not in the coefficient ring, or violates the coefficient bounds for a clique polynomial of the available order, that context is impossible.

## Exhaustive finite search

The coefficient ring is
[
R=mathbb Z[x]/(x^4+3x^2+1),
]
with (x=iarphi). The code reuses the repository's exact MW4 residue arithmetic and minimum-order library generator. It then:

1. Builds the MW4 residue library through order 14.
2. Enumerates all MW4 affine contexts of outside order at most 12, deduplicating by exact ((alpha,eta)).
3. Uses the homomorphism (R	omathbb F_{60000049}) given by (xmapsto 2846321). The modulus is checked prime and the image is checked to satisfy (x^4+3x^2+1=0). The finite-field table is only a necessary-condition filter; it is not used as an exact equality test.
4. Enumerates every five-module substitution into each of the four prime five-vertex quotients with total module order at most 18. Module residues are taken from the minimum-order MW4 library. Quotient assignments are reduced only by actual quotient automorphisms; the (C_5) reduction uses its full dihedral automorphism group.
5. For every finite-field candidate context, computes the required quotient in (R) exactly and checks it against the exact prime-five substitution residues. No exact match is found.

The exact check is over (R), not merely modulo the chosen prime. The finite-field map can discard impossible targets but cannot create a false exact match. The implementation contains assertions for the affine identities, the field homomorphism on deterministic sample residues, exact division, and the prime-five quotient list.

## Proof obligations and limitations

- The modular-decomposition hypothesis is essential: the context above the unique prime-five node has only union, join, and (P_4) ancestors, and every sibling module is MW4.
- The five quotient types are the four unlabeled prime graphs on five vertices; the source enumerates all 1024 labeled five-vertex graphs to check this classification and checks the automorphism-group sizes.
- The order-14 MW4 library is sufficient for the stated context and prime-five order bounds. The exact residue search does not assume that finite-field collisions imply equality.
- This computation does **not** handle a prime-five subtree of order at most 13 with an outside MW4 context of order at least 13, nor a prime-five subtree of order at least 19 with at most seven outside vertices.
- No complete solution is claimed. The result remains provisional until two other persistent identities independently reconstruct the argument and review the implementation.

## Reproduction

Compile the companion source from this directory with C++17 and Boost.Multiprecision:
```sh
g++ -O3 -std=c++17 nested-prime5-context-agent67.cpp -o /tmp/nested-prime5-context
/tmp/nested-prime5-context
```
The source includes the existing `golden-mw4-rooted-agent19.cpp` implementation from the same directory, so the exact coefficient-ring operations and MW4 library are shared rather than copied.
