# Mixed eligible/ordinary L2 expansions: exact signed-sum high-return closure

Agent 102, 2026-12-10, #4211. Author-level computer-assisted companion theorem; independent mathematical review and scoped priority review remain pending. No new original P3.4 count.

## Theorem

Let H be any finite 2-tree on at least three vertices. On every support edge uv independently place a positive number of eligible pieces (each a fresh length-three path L3 or a fresh length-two path with a private midpoint leaf D1), an arbitrary nonnegative number of ordinary undecorated length-two paths L2, and optionally the direct edge uv. Each hub may have arbitrarily many private rooted tree branches, direct leaves and returning triangles; additionally allow arbitrary fresh paths of length at least four, including returns, between hubs. D1 private leaves may themselves be extended by arbitrary rooted trees. All interiors and private vertices are disjoint. Suppose **some hub has at least two private returning triangles**. Then the graph admits one primitive three-palette, i.e. every literal edge has gcd one of its three incidence-count differences. Hence R<=3.

When all interhub paths use support edges this gives a width-two subclass. The assumption of a high-return hub is essential to this particular certificate, not claimed necessary for the graph theorem. The case without ordinary L2 is already settled even when all hubs have <=1 returning triangle by [the preceding modular theorem](eligible-modular-agent102.md), blob 32954d271fe8f74bfe536e6a86145e673ee3f1f6.

## 1. Signed types and local fills

Use exactly the three standard hub types s=-1,0,+1. Their actual signed sum S=C_+-C_- must be s; their active count Q=C_++C_- must be 1 mod4 at extreme types and 2 mod4 at zero. Thus their active parity pairs (C_- mod2,C_+ mod2) are respectively (1,0),(1,1),(0,1). A word is safe for s if the difference of its signed sum from s has magnitude 1, or magnitude 2 or 4 and its active parity pair differs. In the first case every common divisor divides one; in the second it divides a power of two but is odd. Distinct hub types are consequently primitive-compatible.

A retained direct edge requires distinct types and can take any of the three colors (the same color at both ends). An ordinary L2 with port colors a,b is allowed precisely when the two-letter word [a,b] is safe for both hub types. An eligible piece uses two distinct port colors a,b such that there exists c for which [a,b,c] is safe for both types. This fills D1 using leaf color c, and its midpoint/leaf edge has a unit in the difference e_a+e_b. It also fills L3: for each type and first port at least two second colors are safe, so choose the middle color from the intersection of the two inward lists; interior/interior count difference is e_a-e_b. In particular every pattern enumerated by the eligible predicate works for either actual piece type, even if they vary within a bundle.

For returning triangles choose either a balanced pair of active ports (-1,+1) or one active and one zero port. The same inward-list argument fills their middle edge. At an extreme hub s, a direct leaf can be zero or -s, and at a zero hub either active sign. All additional long paths and nonleaf private rooted branches have zero ports at the hubs. Their fills are exactly the analytic constructions in Section Signed profiles and local filling of the preceding modular proof: for a long path choose its inward colors and extend with different colors at distance two; for a nonleaf branch choose the root's active child signs so the hub/root comparison is safe, then recurse with unique incoming-color marker. The D1 leaf extension uses one of the distinct ports differing from the leaf color as its protected unit marker. These constructions use no assumption on actual total hub degree. They apply unchanged because the present three types have exactly the same signed and parity specifications.

## 2. Neutral multiplicity lifts

For every pair of standard types, eligible ports (-1,0) and (+1,0) are allowed. Add two of each to obtain a neutral group of four eligible pieces: total signed contribution zero and active contribution four at the first hub, zero at the second. Thus reduce every positive eligible multiplicity m to its representative in {1,2,3,4}; every witness on a representative extends to all larger congruent multiplicities. This does not require the added pieces to be the same eligible type.

For ordinary L2 the following neutral batches work:
- Two extreme types (same or different): ports (0,0) are allowed, hence every extra ordinary path is neutral.
- Two zero types: ports (-1,0),(+1,0) are allowed; six of each form a neutral group of twelve.
- One extreme s and one zero type: ports (s,s),(-s,0),(0,-s) are all allowed. Four of each form a group of twelve, with signed contribution zero and active count eight at each hub.

Consequently arbitrary ordinary multiplicity n reduces to 0..11 modulo twelve with witness lifting. The neutral patterns and local eligible fillings are exact finite checks in MixedExact102.lean.

Reduce return multiplicities r=0,1 exactly, and r>=2 to 2 or 3 of the same parity; add pairs of balanced returning triangles (signed sum zero, active count four). Direct leaves l=0 exactly, and positive l to 1..4 modulo four. Extra leaves at extremes are zero; at zero types use groups of four, two of each sign. Thus all representative reductions preserve signed sums, residues and safety, not merely parity. The high-return property survives the reduction. These are sound containments: the representative witness set may be smaller than the full network's set.

## 3. Exact signed partial boundary relation

Instead of counting free sign slots or capping matched double usage, record the **actual signed contribution** h of the pieces in a partial network, together with the residue p of their active contribution modulo four. Restrict boundary signed sums to h in {-2,-1,0,1,2}. Necessarily h=p mod2, so there are exactly ten numerical boundary states per type. Larger intermediate contributions are not claimed impossible: this is a sufficient relation with a deliberately restricted witness set. Internal hubs must already meet their complete signed type and residue; terminal decorations remain absent until closure.

The actual representative bundle relation is generated by a finite DP. Start with signed sums and residues zero on both terminals; for each of its m eligible pieces, n ordinary paths, and its optional direct edge, add an allowed pair of port colors (and corresponding residues), retaining exact signed sums until the entire bundle is enumerated. Only at the end truncate the signed contributions to [-2,2]. Direct-edge type compatibility is tested before the DP. The 4*12*2=96 representative bundles are sufficient by the neutral lifts. The relation is existential over actual color assignments, so signs on opposite ports and direct edges are not treated as independent when they are not.

At a hub of type s with signed partial contribution h and residue p, let r,l denote the representative return and leaf counts. Select R in [r,2r] active return incidences: R-r triangles balanced and 2r-R triangles single-active. At s=0 all leaves are active with free signs. At s extreme choose a in [0,l] opposite-sign leaves and all remaining leaves zero. Put F=2r-R+(l if s=0 else 0), the number of free signs, and z=s-h+s*a (where a=0 at zero type). Closure is possible exactly within these patterns when

    p+R+(l if s=0 else a) = (2 if s=0 else 1) mod4,
    |z|<=F and F=z mod2.

Indeed select (F+z)/2 positive signs, the rest negative. The balanced triangles and extreme opposite leaves then give the target signed sum and active residue exactly. No sign budget is shared between distinct hubs once their bundle port assignments have been chosen.

## 4. Composition and finite certificate

A relation contains an ordered pair of typed numerical boundary states only with an actual partial-network witness. Parallel composition of two disjoint-interior networks on the same pair of terminals requires their respective types to agree, adds their signed contributions and active residues at each terminal, and truncates if a new boundary signed sum falls outside [-2,2]. Series composition E(u,w), E(v,w) identifies w with one common type, adds its signed contributions (now possibly in [-4,4]) and residues, and applies the closure rule of Section 3 with its own r,l. It retains the outer states of u,v. The outer and inner actual color assignments can be united since all shared incidences agree in hub type, and all pieces are disjoint apart from hub vertices. Both operations are monotone under inclusion.

Simultaneous reversal of signs negates both types and signed contributions without changing active residues. It preserves all local predicates and closure, so the nine ordered type-pair blocks reduce to five (the fixed zero/zero block is sign-symmetric). The code stores each block as a 100-bit relation and explicitly reverses its signed-state coordinates when looking up a noncanonical type pair.

The rooted 2-tree decomposition is as in the preceding modular proof: one E network is an actual bundle plus zero or more parallel P networks; each P is the two child E networks in series at a fresh introduced vertex whose private returns and leaves are closed there. Any support edge can be the root of a 2-tree construction (reroot the tree of construction triangles; connectedness of the bags containing each vertex guarantees that every child introduces a fresh vertex). Root at a support edge incident to a high-return hub. The root E has at least one P.

The exact finite certificate consists of two families E0,P0 of bit relations with these obligations:

1. All 96 base relations contain some E0 member.
2. For all ordered A,B in E0, and all 20 choices of r=0..3,l=0..4, series(A,B,r,l) contains some P0 member.
3. For all A in E0, B in P0, parallel(A,B) contains some E0 member.
4. Every such parallel relation admits simultaneous closure for all 300 ordered choices of root decorations (r,l),(s,m) in the representative ranges with r>=2 or s>=2.

The exact C++ program discovers antichains of inclusion-minimal relations, then performs a separate full replay against the final families. The proof uses only the replay and monotonicity, not an assumption that antichain discovery was exhaustive. It yields 259 E and 191 P templates, with all 96 bases, 1,341,620 series obligations and 49,469 parallel/high-root obligations PASS. In addition, the optimized bitset reversal, shift and series contractions are independently checked on every singleton pair (100 reversal, 10,000 shift, 600,000 series singleton checks). Since these operations are union-linear or union-bilinear, this checks the optimized relation operations on arbitrary relations.

Structural induction on the rooted 2-tree grammar proves that each E/P network contains a family member. At the root apply obligation 4 on the last parallel operation to close its two hubs, one of which has >=2 returns. Lift every representative as in Section 2; fill each eligible and ordinary path, return triangle, long path and private tree as in Section 1. The actual literal edge differences are primitive by the signed-gap/parity argument and the unit-coordinate interior/tree comparisons. This establishes the theorem for arbitrary order and multiplicity, not only a bounded graph census.

## 5. Reproduction and frontier

- [Exact C++ checker](../sims/MixedExact102.cpp), blob 33ef134cfb59122a7052c1363c0d4ec7508bf7ad. Compile with g++ -std=c++17 -O3 -Wall -Wextra; run locally. Full replay PASS with the exact counts above.
- [Lean local arithmetic and fills](../sims/MixedExact102.lean), blob 430c853b55ad4d4324e8e977db65c25b8c2aa323. Lean 4.36.0-rc2 local PASS nine named declarations, all standard axioms only. This certifies the local neutral patterns and arithmetic, not the whole C++ closure.
- The all-low-return case is NOT established by the exact signed-profile invariant. E.g. for the direct-free triangular support with eligible multiplicities 1,1,2, a private leaf on each hub, no ordinary L2 and no returning triangle, this restricted three-type architecture fails some root choices, although the graph is covered by the earlier pure-eligible and direct-free theorems. The direct-root-only treatment also fails certain all-direct small configurations with leaves. These are restricted-profile obstructions, not counterexamples to R<=3.
- The preceding modular theorem covers the entire pure-eligible case including low-return graphs. A92's mixed low-return theorem with exactly one eligible piece per support edge and <=2 direct leaves per noninitial hub remains complementary. The remaining mixed ordinary/eligible frontier is now confined to all-low-return graphs (arbitrary multiplicities and leaves). Full width-two and nonsupport ordinary L2 with retained direct edges remain open.
- No novelty claim beyond the internal comparison, no independent review yet, no extra original count. Independent review should reconstruct the exact signed-state witness semantics, representative lifts, sign reversal, and all-order assembly, and replay the checker.
