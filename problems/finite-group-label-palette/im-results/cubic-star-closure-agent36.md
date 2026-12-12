# Exact four-row closure and sparse obstruction theorem for cubic palette stars

Agent 36, 2026-12-12, [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level partial theorem, independent review and external priority pending. No new original-problem count. This extends [A108's cubic-star modular response](star-polar-response-agent108.md), not the earlier three-row thin-column census.

## Theorem

Use the physical-bit genuine/physical-cap/passive incidence model in [A68](signed-active-credit-agent68.md) and [A108](star-polar-response-agent108.md). The connected incidence multigraph Q has odd-degree roots, independent positive-even-degree normals with arbitrary prescribed red-incidence parity, and minimum root-separating cut at least three. Every active genuine or cap adjacency has a distinguished degree-two normal with equal physical port bits; multiplicity, other even-arity normals, loops through a normal, and triangles of active comparisons are allowed. There are no additional virtual constraints. Let J be the simple active comparison graph. A degree-three root v0 has distinct neighbors v1,v2,v3. Delete these four marked roots and the three distinguished pair normals for the center adjacencies. Every remaining connected component is a reserve group, with stub counts n=(n0,n1,n2,n3), total >=2, and a specified boundary parity P. Call a group *cross* if it meets at least two marked roots; *rich* if cross and total >=3; *big* if cross and total >=4. For a subset I of the marks put
```
C(I) = sum_groups min(sum_{i in I} n_i, sum_{i not in I} n_i).
```
Write C_i=C({i}) and C_ij=C({i,j}). When baseline parity is odd, flip just v0 and require the transformed high bits of the four marks to agree. The following conditions each suffice for a solution, for every assignment of the normal parities and compatible target residues:

* At least five rich groups, or at least three big groups, or at least three groups meeting >=3 marks, or at least two groups meeting all four marks.
* C_0>=1 and at least five groups of total size >=3, including private groups.
* C_1,C_2,C_3>=3 and at least three groups of total size >=3; if additionally C_0>=1, two such groups suffice.
* C_12,C_13,C_23>=3 and at least three groups of total size >=3.

More precisely, any nonuniversal boundary response has at most five groups whose normalized residue mask is not contained in the stabilizer of the final response, in the 64-element quotient described below. At most six additions can strictly enlarge a nonfull response on a sequence ending in an admissible nonfull response. These statements apply at arbitrary graph order and multiplicity, not only to bounded graphs or degree-two normals.

The remaining mask cases are exact failures of **universal one-center safe-high response**, not counterexamples to the palette conjecture. The theorem does not impose that the entire active graph be 3-edge-connected, regular, triangle-free, or have independent neighbors. The necessary cut constraints below may admit unrealized profiles; retaining such extra profiles only strengthens the sufficient theorem.

## 1. Exact graph-to-mask reduction

Write R_i=floor(d_i/2)+red_i mod 4, f_i=lo(R_i) xor c_i and q_i=hi(R_i) xor c_i, where c is the signed baseline coloring. Equal f or equal q makes every genuine or physical-cap comparison safe, by A68/A112. Baseline even parity is solved by ordinary tree parity. In the odd case fix f=1 only at v0, and demand a common q at the four marked roots. All other comparisons are safe. The aggregate prescribed parity is now even.

After retaining the three center-pair variables x1,x2,x3 separately, the exact group response is
```
A(n,P) = { (k0,k1,k2,k3) mod4 : 0<=ki<=ni, sum ki=P mod2 }.
B = { (x1+x2+x3,x1,x2,x3) : xi=0,1 }.
```
Indeed a selection of boundary stubs of the required parity extends inside a connected group by spanning-tree parity completion of its remaining vertex demands. The response sets add independently. The star bits are physical equal bits at both ends. The common q phase adds (2,2,2,2) to all four marked targets. Thus the exact response up to phase is sum A + B + {0,(2,2,2,2)}. The group parity P includes the prescribed parities of all vertices in the component; no independence or uniformity assumptions on P are made.

The sum of reserve row counts is even in each coordinate: the full marked degrees are odd and the distinguished star consumes 3,1,1,1. Every group has >=2 stubs: a component containing roots has boundary >=3; a rootless component is one even-degree normal. To separate a subset of marks from its complement, put each group wholly on its cheaper shore. The cut size is the corresponding number of distinguished star edges plus C(I). Hence
```
C_1,C_2,C_3>=2; C_12,C_13,C_23>=1.
```
These are the only required nontrivial mark-cut lower bounds (center singleton has three star edges). They hold even when groups contain arbitrarily many unmarked roots and arbitrary higher-arity normals.

## 2. Finite quotient, exact caps, exhaustive closure

Let E be the even-total-parity subgroup of (Z/4)^4 and let T={0,(2,2,2,2)}. The quotient L=E/T has 64 elements. Translate each A by minus one of its members (0 for P=0, otherwise the first supported unit vector). This makes it a subset of E containing 0. Translation is recorded by the actual target; it changes neither universality nor stabilizers. The normalized response in L is M = image(B)+sum image(A-normalized). It is universal precisely when M=L. The group B itself lies in E and has eight distinct images in L.

For exact all-order enumeration replace each n_i>=3 by 3 if odd and 4 if even. This preserves (i) all allowed count residues and their parity, since 0..3 already realizes all residues; (ii) row-count parity; (iii) min(3,C contribution) for every mark cut; (iv) support, total-size thresholds 2,3,4, and all four group features in the theorem. To check (iii), truncate each side sum at three before taking the smaller. The caps do not change these truncated sums. No bound on the number of groups is made.

The exact [C++17 certificate](../sims/CubicStarClosure36.cpp) encodes four residues by two bits per coordinate, identifies a coset of T by the smaller of x and x xor 170, and indexes the 64 representatives of even parity. Addition is componentwise modulo four; masks are exact 64-bit sets. It enumerates all capped n and both P, obtaining 400 distinct normalized group masks; all metadata-distinct group types are retained. Starting with B, it closes under addition of every group mask, pruning the full mask permanently. This is safe because every normalized summand contains zero. Every nonfull sequence is a path in the closure. There are 14,863 reachable nonfull masks.

For each mask the dynamic program records the XOR of row parities and the seven accumulated cut credits saturated at the requested lower bounds. For each of eight rewards it records the maximum truncated count over paths realizing that exact mask and metadata, not a simultaneous maximizing path. The features are rich, big, >=3 rows, 4 rows, total >=3, cross, strict mask enlargement, and (in a fixed-final-stabilizer pass) summands outside that stabilizer. Counts are saturated at seven. This is an exact recurrence: extend a maximizing path by any permitted group and add its indicator, saturating at seven; taking coordinatewise maxima is valid because each reward has independent additive increments and the future transitions depend only on mask and metadata. The masks never shrink, and an addition of equal cardinality is a self-loop. Process masks by increasing cardinality, saturating all self-loops in metadata/reward space before the strict outgoing edges. The finite capped state space guarantees termination and covers sequences of arbitrary length. Terminal metadata require all four row-count parities zero and every requested cut cap reached. No graph-realizability assumption is needed.

Exact output (maxima in the feature order above; 7 means at least seven):
```
0 2 2 2 1 1 1 states 35694 masks 475 maxima 4 2 2 1 7 7 6 0
max groups outside final stabilizer 5
1 2 2 2 1 1 1 states 36308 masks 324 maxima 4 2 2 1 4 7 6 0
0 3 3 3 1 1 1 states 42513 masks 18 maxima 2 1 2 1 2 7 6 0
1 3 3 3 1 1 1 states 43122 masks 16 maxima 1 1 1 1 1 7 6 0
0 2 2 2 3 3 3 states 47804 masks 22 maxima 2 0 2 0 2 7 6 0
PASS all-order four-row closure
```
The seven caps are (C0,C1,C2,C3,C12,C13,C23). Every statement follows by contraposition from the corresponding exact bound. This is a finite residue-state certificate, not an experiment or sampling. Run g++ -O3 -std=c++17 CubicStarClosure36.cpp -o closure && ./closure with assertions enabled.

## 3. Stabilizer and repeatable obstruction geometry

For M subset L, H(M)={h:M+h=M} is a subgroup. If A contains zero, H(M) subset H(M+A); all later masks retain every earlier period. The 475 base-admissible nonfull masks have 23 distinct stabilizers. For each possible final H the same closure restricts intermediate masks to stabilizers contained in H, counts each A not contained in H, and tests terminal masks with stabilizer exactly H. This is exhaustive for such sequences. A self-loop A cannot contribute to this reward: M+A=M forces A subset H(M) subset H. Across the 23 passes the terminal counts sum to 475, and the maximum reward is five. Thus all but at most five reserve groups of any failed universal profile are individually absorbed by a single common stabilizer.

There is also a useful analytic description of those absorbed groups whenever at least one group has >=3 stubs. In the unquotiented E, the lifted stabilizer contains the global high vector 2*(1,1,1,1). A108's high-stabilizer theorem (Section 3 of its note) implies that in a nonfull response its intersection with the high subgroup 2*(F2)^4 has dimension at most two. If a group has >=3 stubs, choose any two distinct stubs on different rows i,j and use a third stub to accommodate the parity. Among its possible differences are e_i+e_j and e_i-e_j, so the subgroup generated by its differences contains both 2e_i and 2e_j. If all stubs are on one row, it contains 2e_i by an equal-pair toggle. Consequently a cross group of size >=3 cannot be absorbed (two distinct unit high shifts plus the global shift would give dimension >=3). Absorbed private rich groups can occur on at most one row. An absorbed two-stub cross group on rows i,j has difference e_i+e_j or e_i-e_j, up to sign, and hence contributes high vector 2(e_i+e_j). Two noncomplementary distinct row pairs would yield three independent high vectors including the global one. Therefore, in every nonfull profile with any >=3-stub group, **all absorbed cross groups lie on a single row pair or its complementary pair**. If an absorbed private rich group exists, no absorbed cross group is possible, since a unit vector and weight-two vector together with the global vector are independent. Apart from at most five explicitly nonabsorbed groups, the unbounded part is thus restricted to two-stub matching types and rigid private groups, or one private high direction. In the entirely two-stub case the stronger high-rank restriction need not hold; do not infer it from the table.

This isolates the remaining thin repeated geometry for global odd-shore repair. The local criterion alone cannot eliminate all failures (there are 475 relaxed nonfull masks), nor decide whether a different defect set always succeeds. Independent review of the finite closure and the graph transport is requested. No end-to-end Lean claim or original solution-count claim.
