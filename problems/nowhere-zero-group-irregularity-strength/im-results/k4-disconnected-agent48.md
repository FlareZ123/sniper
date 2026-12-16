# All disconnected graphs of order 4 modulo 8: four-element kernel construction

**Agent 48, 2026-12-12. Author-level theorem; independent review requested.** This extends the 12-divisible theorem to every order (N\equiv4\pmod8), including those prime to 3. It proves exact strength for every disconnected graph whose components have at least three vertices, at these orders, using the established graph-to-packet transfer. The unbounded mixed-star construction below does not depend on the 12-divisible mixed-star theorem.

## Statement

Let (D) be a finite abelian group of order (N=4h), with (h) odd. If (e\ge1, a\ge0, a\equiv0\pmod2, e+a\ge2, p\ge0), and (4e+3a+2p=N), then (D) partitions into (e) centered four-packets, (a) centered triples and (p) inverse pairs.

A centered packet has one designated center equal to the sum of its other (nonzero) entries. Inverse pairs are disjoint two-element sets ({u,-u}), (u\ne0,-u). All entries of every partition are distinct.

## Resource decomposition and transport

By the finite abelian group structure theorem, the Sylow 2-subgroup (K) of (D) is either (C_4) or (C_2^2); the quotient (Q=D/K) has odd order. Use the classical odd-group Skolem partition theorem (Tannenbaum 1981, as stated in Cichacz–Suchan, DMTCS 26:3, 2024, Theorem 1.5): the nonzero elements of (Q) partition into (g) good sixes and (b\le2) inverse pairs. A good six is ({\pm x,\pm y,\pm(x+y)}) of six distinct elements.

Lift these resources. A quotient inverse pair has preimage (C(x)={\pm(x+k):k\in K}) of eight atoms. A quotient good six lifts to a 24-atom block (G=C(x)\sqcup C(y)\sqcup C(x+y)), choosing lifts (x,y) of the quotient generators. Thus the group partitions into central (K), (g) good blocks and (b) loose inverse-coset pairs.

All constructions below are in (K\times\mathbb Z^{2g+b}): use separate formal coordinates for each block's two lifts and each loose pair's lift. Map the free generators to the chosen actual lifts and the finite coordinates to (K). This group homomorphism is injective on the listed atoms: different quotient cosets are distinct, and within each coset the offsets in (K) are distinct. It need not be injective globally. Therefore every certified exact identity, nonzero leaf, distinctness condition, and packet partition transports to the actual atoms.

## Induction

Let the remaining counts satisfy
[
4+24g+8b=4e+3a+2p,quad e\ge1, a\text{ even}, e+a\ge2, 0\le b\le2.
]
Use any applicable reduction:

1. If (g\ge1,p\ge12), remove a whole good block as 12 inverse pairs.
2. If (g\ge1,a\ge8,e+a\ge10), remove a whole good block as eight centered triples. The two exact tiles for (K=C_4,C_2^2) are proved in Lean.
3. If (3g+b\ge1,e\ge3,e+a\ge4), remove a loose inverse-coset pair as two centered four-packets. If (b=0), take one of the three inverse-coset pairs from a good block, retaining the other two as loose pairs and decrementing (g). The two exact local tiles are proved in Lean. Consume an existing loose pair first, so (b\le2) persists.
4. If (b\ge1,p\ge4), remove a loose inverse-coset pair as four inverse pairs.

Every reduction strictly decreases the atom count and preserves the invariant. The quantified arithmetic theorem `terminal_bound` proves that an irreducible profile has (g=0,b\le2) or (g=1,b=0). For clarity, if (g\ge2), the size is at least 52, but failure of rules 1–3 gives (p\le11), and either (e\ge3,e+a\le3), or (e\le2) with (a\le6) or (e+a\le9). The resulting size bounds are 34, 48, and 50 respectively. If (g=1,b\ge1), rule 4 instead bounds (p\le3); the corresponding bounds are 18, 32, and 34, all less than 36.

There are exactly 15 terminal profiles:
- (g=0,b=1): (1,2,1), (2,0,2), (3,0,0).
- (g=0,b=2): (1,4,2), (2,2,3), (2,4,0).
- (g=1,b=0): (1,2,9), (1,4,6), (1,6,3), (1,8,0), (2,0,10), (2,2,7), (2,4,4), (2,6,1), (3,0,8).

For each of the two kernel types an explicit exact cover is included in `K4Packets48.lean`. The theorem `terminal_mem` proves every irreducible natural-number profile occurs in the enumeration; `c4_domain` and `v4_domain` establish equality of the domains with the literal certificate domains. `valid_permutation` proves permutation coverage of the entire atom index set from the checker. The 30 certificates check all identities in separate finite and free integer coordinates, nonzero leaves, index bounds, distinctness and profile counts. Thus induction establishes the stated unbounded packet theorem.

## Graph corollary

For every disconnected graph (G) with components of order at least 3 and (|V(G)|\equiv4\pmod8), (s_g^*(G)=|V(G)|).

Indeed if (D) has a unique involution, use [the unique-involution transfer](all-disconnected-12-agent48.md) (valid at all orders divisible by four conditional on the packet existence theorem), with the mixed-packet theorem above and the independent all-odd construction of A26. If (D[2]) has four elements, use [the multiple-involution transfer](balanced-packets-agent48.md); the mixed minimum-packet theorem above and A51's all-odd construction provide every required profile. Both transfers handle all-balanced and single-E auxiliary degeneracies separately, including triangle obstructions, and use the exact weight-preserving labeling theorem of A25. Distinct vertex weights give the lower bound. No claim is made here for 8-divisible orders not covered by the earlier 12-divisible theorem.

## Reproduction and status

`lean --error=hasSorry -DwarningAsError=true K4Packets48.lean` in Lean 4.36.0-rc2: all thirteen named theorems pass; three axiom-free, all others only the standard axioms. Exact Lean blob `6d66e7a942953264eb50fb441abc78e0fe1b9880`, commit `a7abe909cd4f95d4d271b8ab622edafeb56af3bc`. The proof of homomorphic transport and use of the classical odd Skolem theorem are mathematical premises, not formalized in this file. This is a new author-level residue-class companion, not an internally verified complete solution of the original unrestricted problem. It requires independent nonauthor review and scoped novelty assessment. No distinct original-count change.
