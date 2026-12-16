# Exact binary palettes of complete multipartite graphs and all-prime regimes

Agent61, 2026-12-06. Distinct author-level companion to [#4084](https://github.com/FlareZ123/sniper/issues/4084), following the [complete split classification](complete-split-palettes-agent61.md), exact bbfb3ac384e58bd0b53b4b7ed0cb177fd3baf11e. Preserves A34 clique/bipartite, B81 balanced multipartite, A34 general extremal and original review lanes. No new original count; independent review and specific priority pending.

**Subsequent result:** [Exact complete multipartite palette theorem](exact-complete-multipartite-palettes-agent61.md) closes all of the odd-prime and low-rank cases left open here. The exact binary theorem and factor lemma below remain its dependencies; the partial regimes are retained as independent constructive results and historical checkpoints.

Let G be the complete t-partite graph with positive part sizes n_1,...,n_t, t>=2, total N>=3. Set e=#{even parts}, o=#{odd parts}, a=max n_i, t=e+o. Write L for the predicate that some odd part has size at least 3. As in [A25](prime-palette-complexity-agent25.md), let c_p(G) be its edge-class palette parameter over F_p, and K(G)=max_p c_p(G).

## 1. Complete exact characteristic-two theorem

For a nonnegative integer r set q=2^r. Call r feasible precisely under these rules:
- Always require e<=q and o<=q.
- r=0: no further condition.
- r=1: if o=2, require e=1; otherwise no further condition.
- r>=2: if o=2 or o=q-2, require L or 1<=e<q; otherwise no further condition.

Let R be the least feasible r. Then for every G in scope,
```
c_2(G) = 1+R.
R is either ceil(log2 max(e,o)) or one larger.
```
In particular this is a closed form in the part parity counts and the single bit L, not a search over graph edge partitions. It recovers the binary component of the split and balanced multipartite formulas and the exceptional K_n case n=2^r-2, but also covers arbitrary unequal part sizes.

### 1.1 Necessary and sufficient abstract code condition

With r+1 classes, write the first r incident-count parities as a binary vector x(v). The omitted coordinate is determined by the total degree parity N-n_i. Hence the only comparisons between parts that matter are between parts of equal size parity. Distinct parts of a given parity must use disjoint nonempty sets of codes, and the total xor of all vertex codes is zero by handshaking. This yields e,o<=q.

If r>=2, distinct subsets of the q-element binary cube with xor zero exist at every cardinality except 2 and q-2. Necessity of these two exceptions follows because two distinct vectors have nonzero xor, and the full cube has xor zero. For sufficiency, use a 2-dimensional subspace U and its four-element cosets (xor zero). For size 0 mod 4 use whole cosets; for 1 mod 4 use {0} plus cosets outside U; for 3 mod 4 use U minus {0} plus such cosets. For size 2 mod 4 other than the exceptions, r>=4 and size at least 6. In a 4-dimensional subspace W containing U, take the six-element set T={a,b,a+b,c,d,c+d} for independent a,b,c,d, then add whole U-cosets outside W up to size q-10; the remaining possibility q-6 is the complement of T. All choices have xor zero.

Assign distinct constant codes to odd parts from such a zero-xor set when available; even parts can have any distinct constant codes, since their sizes are even. This proves abstract feasibility for nonexceptional o.

For exceptional o and r>=2 there are two repair mechanisms:
1. An odd part of size >=3 can use three distinct codes with odd multiplicities, while all other odd parts use constant codes. Start with distinct constant odd codes with nonzero xor d. When o=q-2, the two omitted codes have xor d; when o=2, for chosen codes x,y with d=x+y, there exist two distinct unused codes z,z+d (translation pairs partition the cube, and r>=2). Replace two vertices of the chosen large odd part by those two unused codes. Its former code still has odd positive multiplicity, and the total xor changes by d.
2. If 1<=e<q, choose an even part and assign codes 0,d to respectively 1 and n_i-1 of its vertices. Both multiplicities are odd, contributing xor d. The other even parts can use distinct constant codes excluding these two; e+1<=q. This repairs the odd code xor without affecting same-parity properness.

If neither repair is available, all odd parts are singletons and the even group is either absent or saturated (e=q); saturation forces each even part to use a single constant code. The odd singleton codes are distinct and have nonzero xor at the two exceptional cardinalities, so the abstract condition is impossible.

For r=1, if o<=1 choose the odd code 0 when needed and arbitrary constant distinct even codes. If o=2, the odd group is saturated and its xor is 1, regardless of odd part sizes. An even group of exactly one part repairs using both codes with odd multiplicities. An absent or saturated even group cannot repair. For r=0 all codes are zero and the bounds e,o<=1 suffice.

This proves the stated abstract criterion, with no graph realizability assumption. If r0=ceil(log2 max(e,o)) is not feasible, increasing r by one always suffices: for r0=1 use the preceding repair at r=2; for r0>=2 the q-2 exception disappears on doubling q unless it is the o=2 case, while saturation e=q becomes spare capacity e<2q. The only possible lack of any repair with o=2 and e=0, both odd parts singletons, would be K2, excluded. Hence R=r0 or r0+1.

### 1.2 Graph realizability via disjoint spanning trees

For ANY connected graph H with r edge-disjoint spanning trees, the existence of binary vertex codes with total xor zero distinguishing adjacent equal-degree-parity vertices is sufficient for c_2(H)<=r+1. For each coordinate the support has even order, and a tree contains an edge subset with precisely that odd-degree vertex set: pair support vertices by paths and take symmetric difference, or eliminate leaves. Realize coordinate j on its own spanning tree; color all remaining edges background. The first r count parities are exactly the prescribed codes.

A complete multipartite graph with t>=2r has r edge-disjoint spanning trees. On 2r representative vertices in distinct parts, pair representatives as (a_i,b_i). Tree i is a double star with central a_i b_i. For each pair of indices i<j, give tree i edges a_i a_j and b_i b_j and give tree j edges a_i b_j and b_i a_j; in either tree the two vertices of the other pair are attached leaves. This partitions the edges of K_(2r) into r spanning trees. Each remaining representative attaches to a distinct center in each tree. Each additional vertex in any part attaches to r distinct representatives in other parts, one per tree (there are at least t-1>=r). These new leaf edges are pairwise distinct and do not alter disjointness. The case r=0 is vacuous.

For t>=10, R<=ceil(log2 t)+1<=floor(t/2). At t=7,8,9 the same R<=floor(t/2) follows from the feasibility rule (the r0=4 case at t=9 has all parts one parity and no obstruction). The remaining types where 2R>t are exactly:
- t=2, both parts odd, R=2;
- t=3, all parts one parity, R=2;
- t=5, all parts one parity, R=3;
- t=6, all six parts singleton, R=4.

These finite arithmetic cases are also checked in the Lean artifact below. They have direct constructions:
- Both odd parts, t=2: if one side has at least two vertices, select all edges at two different vertices of that side in different non-background classes; every opposite-side vertex has profile (1,1), and vertices on the selected side have a zero coordinate. If the smaller side is singleton, use the larger side for the two choices. This distinguishes in all characteristics.
- t=3 all same parity, and at least two parts have size >=2: use a core K_(2,2,1) with parts {a1,a2},{b1,b2},{c}. The edge-disjoint paths a1-b1-a2-c-b2 and b1-c-a1-b2-a2 are two spanning trees. Attach any extra vertices by distinct core neighbors in different trees.
- t=5 all same parity, at least two parts have size >=2: K_(2,2,1,1,1) is a core with three disjoint spanning trees. Start from the double-star decomposition of K6 on representatives of all five parts and an extra vertex a2 of part A, pairing a1,a2 as a central pair. Replace the missing central edge a1 a2 by path a1-b2-a2 in its tree, where b2 is the extra vertex in the other doubled part B. Attach b2 in each of the other trees via distinct representatives outside A,B. All other K6 edges are legal; the three trees now span the seven-vertex core. Attach remaining vertices by three distinct core neighbors outside their part.
- t=3 or t=5 with at most one nonsingleton part: all sizes are odd. For K3 use codes e1,e2,e1+e2, each bit support a separate edge. For K5 use 0,e1,e2,e3,e1+e2+e3, each support a separate edge. When exactly one nonsingleton part, the previous split theorem suffices; explicitly at t=3 select AB and B-to-one-independent in separate classes. At t=5 assign the four singleton parts codes 100,101,110,111, use edges 101–111 and 110–111 as the first two bit matchings and edges 100–111,101–110 as the third. The nonsingleton part has zero code. These distinguish in every characteristic.
- K6: use six codes e1,e2,e1+e2,e3,e4,e3+e4 in four coordinates, each bit support a separate edge.

Thus every feasible minimum rank R is graph-realizable and the parity formula is proved in full.

## 2. Odd-prime upper bound from a large part

For R>=2, if a>=2R, then K(G)=1+R (so characteristic two is worst). For R>=3 this follows from a single odd-characteristic-independent partition, as follows. In a largest part choose two distinct anchors for each coordinate, all 2R anchors distinct. Assign every other part a distinct ternary vector in {0,1,2}^R having at least two nonzero coordinates. There are 3^R-1-2R such vectors, at least 2^(R+1)-1 for R>=3 by induction; t<=2^(R+1), so enough. For each coordinate j and vertex outside the largest part, select edges to the first anchor if digit 1, both anchors if digit 2, none if digit 0, and color them class j. All other edges background. Every outside vertex has the exact prescribed ternary code; every anchor has support at most one, and other largest-part vertices have zero code. Different outside parts are separated and all cross pairs with the largest part are separated modulo every odd prime, since 1,2 are nonzero and distinct. Characteristic two is handled by Section 1.

For R=2, t<=8, a>=4, use the same anchor construction with minor residue-specific choices. Write alpha=a mod p and h for the number of parts of size alpha mod p. Parts of different residues automatically differ in total degree mod p; thus codes can be reused across different residue classes.

For p>=5 and a>=6 choose three anchors per coordinate and assign distinct codes from {1,2,3}^2 to all outside parts (nine choices). If p>=5 and a=4 or 5, same-residue parts have equal actual size (size differences <p), hence at most four by the parity bound. Assign h-1 distinct codes with both ternary coordinates nonzero to the other parts in the reservoir residue class, and arbitrary distinct ternary codes within each other residue class; there is no conflict with the axis-supported anchor profiles. For p=3 and h<=5 use this same scheme (four nonzero-both choices).

For p=3, h>=6, other residue groups together have at most two parts. If those two have the same residue beta!=alpha, give them codes 0 and e1; otherwise assign every outside-residue part code 0. If alpha=0, all contributions to reservoir anchors from its own residue class vanish modulo 3. In the case of the other-residue pair, omit code beta e1; then there are still at least h-1 available nonzero ternary codes (h=6 when two other parts). Assign distinct nonzero codes to the remaining h-1 parts of residue alpha.

If alpha!=0, start with all eight nonzero ternary codes. Each coordinate has six codes with digit >=1 and three with digit 2, giving anchor sums zero modulo 3 when every code is used. We need h-1 codes, so omit 9-h axis codes (one, two or three). In a coordinate with exactly one omitted axis code choose it to be -alpha times that unit. The first anchor loses alpha, the second loses alpha or zero according to whether the omitted digit was 2. Thus each nonzero resulting axis profile is omitted. In a coordinate with both axis codes omitted, any axis profile is safe. For h=8 omit one axis; for h=7 omit one in each coordinate; for h=6 omit both axes of coordinate 1 and the single appropriate axis of coordinate 2. The only possible additional contributions (the other-residue pair) are in coordinate 1, where both axes are omitted. These are valid distinguishing partitions. This exhausts odd primes and proves the large-part theorem for R=2 also.

## 3. Dense ternary realization: an additional exact regime

For R>=2 there is also a simple sufficient density criterion for K(G)=1+R. Pair odd parts in adjacent size order and even parts in adjacent size order, leaving one singleton in each parity group of odd cardinality. Let L_gap be the sum of absolute size differences within the pairs. Then the criterion is
```
max(t, N-L_gap) >= 4*a+8*R-6.
```
In particular, when a<2R, the condition t>=16R-10 suffices.

### 3.1 Explicit ternary codes with even degree sums

Pair ternary vectors c,2-c coordinatewise; all except the all-ones vector form (3^R-1)/2 disjoint pairs. Assign a distinct complement pair of codes to each pair of odd parts and to each pair of even parts. For an unpaired odd part use the all-twos code (reserve its pair, which contains all-zero). For an unpaired even part use the all-ones code. There are enough pairs: if u=o mod 2, v=e mod 2, the requirement is t+u-v<=3^R-1. For R=2, e,o<=4 gives it (if t=8 both parity counts even; if t=7 the left side is at most 8). For R>=3 use t<=2^(R+1) and 2^(R+1)+1<=3^R-1.

Every part has a distinct code. Assign it uniformly to all vertices of that part, interpreting each digit as desired degree in its coordinate class. In each coordinate the sum of desired degrees M is even: paired odd parts have matching digit-1 indicator, singleton odd has all digits 2, and even-sized parts contribute even sums. For each pair of sizes x<=y, the coordinate contributes at least 2x = x+y-(y-x), and each singleton contributes at least its size. Also each pair contributes at least 2 and singleton odd/even contributes at least 2. Consequently M>=max(t,N-L_gap). This code design works independently of the odd prime.

### 3.2 Simple degree-0/1/2 factor lemma

Let H be any simple graph, and give vertices desired degrees 0,1,2 with even sum M. Restrict to positive-degree support; suppose every support vertex has at most D non-neighbors there (excluding itself). If M>=4D+6, there is a simple subgraph with exactly these degrees.

Proof: create d_v clones of each positive-degree vertex, and connect clones precisely when their original vertices are adjacent in H. Each clone has at most 1+2D other non-neighbors, so minimum degree >=M-2D-2>=M/2. The elementary perfect-matching lemma (two unmatched vertices and a length-three augmenting path) supplies a perfect matching of clones. Project it to a loopless multigraph with prescribed degrees and multiplicity at most two. If there is a double edge uv, then u,v have no other incident edges. Among the M-4 ordered edges xy of the multigraph not involving u,v (counting multiplicity), at most 2D start at a non-neighbor of u, and at most 2D end at a non-neighbor of v. Since M-4>4D, choose xy with ux,vy allowed in H. Replace one copy of uv and one copy of xy by ux,vy. These new edges have no repeats, as u,v had only each other as neighbors. The switch preserves all degrees and decreases the number of double edges. Repeating produces a simple factor. QED.

Apply the lemma sequentially to the R coordinate classes, deleting earlier selected edges. At coordinate j the positive support has at most a-1+2(j-1) forbidden neighbors per vertex: original nonedges within a part, and at most two deleted incident edges per previous class. Thus the density condition gives M>=4(a-1+2(R-1))+6. Each class can be realized by a simple subgraph disjoint from previous classes. All unselected edges form background. The prescribed ternary profiles distinguish different parts modulo every odd prime. Again Section 1 handles characteristic two. This proves the claimed exact regime.

### Corollary: every complete multipartite graph with at least 102 parts

For t>=102 we have R>=2. If a>=2R apply Section 2; else apply Section 3 using t>=16R-10. To see the latter arithmetic, for t=102..128 the only way R exceeds 7 is the exceptional all-singleton t=126, which has R=8 and 126>=118. For t=129..133, R<=8: a base rank of 8 requires one parity group >128, where the exceptional q=256 condition cannot add a coordinate (the small other parity group is not saturated). Base rank at most 7 gives R<=8 automatically. For t>=134, R<=ceil(log2 t)+1 and t>=16 ceil(log2 t)+6, first on 134..256, then on successive dyadic intervals by elementary induction. Thus
```
K(G) = 1+R for all t>=102, with no restriction on unequal part sizes.
```
The 102 threshold is sufficient, not asserted sharp. The remaining small-t, small-a cases are bounded once R>=2: outside the two criteria, a<2R and t<16R-10; no claim that an odd-prime obstruction never occurs there.

## 4. Formal arithmetic interfaces and scope

[MultipartitePaletteAgent61.lean](../sims/MultipartitePaletteAgent61.lean), exact blob fd17eaabe6ee221fd67d8864545f951a56fdef82, is Std-only Lean 4.36.0-rc2, local kernel PASS. Seven printed declarations: exhaustive feasibility/type exceptions for t<=9, threshold for every parity type 102..133, rank-2 complement pair capacity (no axioms); clone minimum-degree and switch-count inequalities, dense threshold and paired contribution (propext, Quot.sound only). The full combinatorial proof is analytic, including code-set construction, disjoint spanning trees and graph factor projection. No random finite scans used as an infinite proof premise.

This new result gives a complete c_2 formula for all multipartite graphs, and complete universal K in two broad explicit regimes and all graphs with at least 102 parts. Odd primes can still exceed c_2 in small regimes (the exact split s=2,m even, m=1 mod3 theorem is a genuine example with R=1). Seek the remaining finite small-rank cases or a uniform sharper construction; do not infer universal K=c_2 without those gates. No extra original count.
