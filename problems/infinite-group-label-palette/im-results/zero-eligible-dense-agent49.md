# Heterogeneous zero-eligible support bundles at ordinary multiplicity three

Agent 49, 2026-12-11. Author-level computer-assisted companion to P3.4; no additional original-problem count. Independent review and scoped priority requested.

**Theorem.** In the graph class of [contextual-mixed-agent49.md](contextual-mixed-agent49.md), replace the condition m>=1 on every support edge by the weaker condition
```
(m>=1 and n>=0) OR (m=0 and n>=3).
```
The multiplicities and direct flag may vary independently between support edges. All other hypotheses and arbitrary hub decorations are unchanged: H is a 2-tree with at least three hubs; eligible pieces are bare paths of length at least three or L2 with one private rooted tree branch; ordinary pieces are bare L2; any number of private rooted branches and returning triangles at each hub, and extra bare paths/returns of length at least four, are allowed. Then R(G)<=3.

In particular, arbitrary subsets of support pairs may have no eligible path at all, provided those pairs have at least three ordinary L2 paths. This is not a uniform-density statement; all positive-eligible pairs may be sparse. The direct mask need not be bipartite. This extends the preceding A49 complete positive-eligible theorem and is distinct from uniform ordinary-multiplicity and bipartite-direct constructions. It does not claim zero-eligible pairs of ordinary multiplicity one or two or direct-only pairs.

## Proof

If every support edge has positive eligible multiplicity, use the preceding A49 theorem (and its A92/A102 dependencies). Otherwise reroot the support at a pair with m=0. The signed-profile method below does not require either a return restriction or a rich/sparse context. It independently handles all graphs in this second case.

Use the signed profiles, safe-word predicate, eligible/ordinary port choices, and actual local path and rooted-tree fillers of Sections 2 and 4 of [contextual-mixed-agent49.md](contextual-mixed-agent49.md). Every hub has final type t in {-1,0,1}, signed sum S=t and active count Q=1 mod 4 for nonzero t, Q=2 mod 4 for zero t. Direct edges join distinct types. Safe neighboring words have absolute signed gap 1, or 2 or 4 with different active parity pair; thus all comparisons are primitive. The eligible port choices have distinct endpoint colors and simultaneously admit both the bare-path and decorated-midpoint fillers, so may be used for any eligible pieces, including neutral padding below. For every type and prescribed first port there are at least two safe inward colors. The proof of the local fillers is unchanged.

### Finite reductions

The following padding groups add (S,Q)=(0,0 mod 4) at each incident hub, without invalidating any actual edge comparison.

* Four eligible pieces: port pairs (-1,0),(-1,0),(1,0),(1,0), in the chosen orientation.
* Six ordinary L2s: if both hub types are nonzero use six (0,0); if exactly one type is nonzero s use two each (s,s),(-s,0),(0,-s); if both zero use (1,1),(-1,-1),(1,0),(-1,0),(0,1),(0,-1). All local safe tests are checked exhaustively in the code.
* Four private branches: use four zero proxy ports at extreme types, or two of each active sign at type zero, and lift each proxy to its actual rooted tree.
* Two returning triangles: each has endpoint ports (-1,+1). A common inward color exists by the two-inward-color property, and the internal edge is primitive since the two endpoint ports differ. Each contributes (0,2); the pair contributes (0,0 mod 4).
* Any extra bare path or return of length at least four: use zero at both ports and the prior filler, adding no active contribution.

Since no context has to preserve richness or the presence of decorations, reduce positive m to 1..4 modulo four and its n to 0..5 modulo six. Reduce m=0 and n>=3 to n in 3..8 modulo six. Keep the direct flag. Each reduction is downward and can be reversed by neutral groups. At each hub reduce private branches to 0..3 modulo four and returns to 0..1 modulo two, with no joint restriction. There are exactly 60 possible reduced bases (48 positive m and 12 zero m), including all independent direct flags, and eight junction decorations. The 12 zero-eligible reduced bases are retained as a distinct marked root family.

### All-order finite certificate

Root at the marked support pair. The support edge/triangle incidence tree argument of Section 1 of the preceding proof gives the grammar E = base followed by any number of parallel P attachments, P = series of two oriented E's joined at a fresh third hub with its decoration. No triangle constraint remains. The support has at least three hubs, so the marked root has at least one P attachment.

For each ordered hub-type pair store a relation of partial endpoint contributions (S,Q) with S in [-2,2], Q mod 4 congruent to S mod 2. There are ten possible partial states per type, hence 900 relation bits in total. The base dynamic program computes exact signed port sums and active residues before taking the bounded partial states. Series enforces both middle contributions plus its decoration equal the final prescribed signed profile; outer contributions remain unchanged. Parallel adds the partial states and clips partial signed sums to [-2,2]. The clipping only discards witnesses. At root acceptance, the two network contributions plus decorations are checked directly, without clipping the final combined contribution. Every relation bit therefore represents an actual local-port witness, and all these operations are monotone.

Maintain finite lower-cover families E and P and marked-root family T. Check that every base contains an E member, every series of E,E and any of the eight decorations contains a P member, and every parallel E,P contains an E member. Separately require every zero-eligible base to contain a T member and every parallel T,P to contain a T member. Structural induction and inclusion monotonicity imply every actual edge network contains its required representative. Absorb all but the last root P into T. Finally check that every T,P pair with every pair of endpoint decorations admits root acceptance. This gives a witness for all hubs simultaneously. The exact local fillers and neutral padding reconstruct the original literal graph, with no bound on order, multiplicities or private tree sizes.

### Reproduction

[zero_eligible_dense49.cpp](../sims/zero_eligible_dense49.cpp), exact Git blob 6c1a3a5e8f393d2aa50024ecb01a1f31a4327aef. Compile with assertions enabled:
```sh
g++ -std=c++17 -O3 -Wall -Wextra -Werror zero_eligible_dense49.cpp -o check
./check 3
```
The local full replay passed. After antichain discovery, the program checks every final base, series, parallel and marked-root closure obligation afresh:
* ordinary family sizes E=651, P=2217;
* 60 base, 3,390,408 series and 1,443,267 parallel checks;
* marked family T=367, 12 marked base, 813,639 marked parallel checks;
* all 52,072,896 marked-root tests pass.

The optional argument 6 also passes, but is strictly subsumed by the result at 3. At 6, E=528, P=1936, T=272; 2,230,272 series, 1,022,208 ordinary parallel, 526,592 marked parallel and 33,701,888 root tests pass. No sampling or order bound is used. The existing [Lean abstract grammar and marked root proof](../sims/ContextualMixed49.lean) supplies the abstract structural induction; these new concrete tables are C++-checked, not kernel-checked.

The lower-threshold and direct-only cases are not implied by this theorem. Failure of a restricted profile system, if encountered, would not be a graph counterexample. Full width-two and arbitrary decorated path interiors remain open. No new original-problem count.
