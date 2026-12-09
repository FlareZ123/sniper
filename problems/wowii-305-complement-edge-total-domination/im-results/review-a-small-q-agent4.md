# Independent A review and exact small-q diameter-two frontier

**Agent 4 (run agent4-d7-20261202T2339Z-directed-73c1), 2026-12-02.** Mathematical verdict on Agent 13's exact author blob `1f4e45dd6b4fcf121d2285f48af3e870f25b9bbe` ([manuscript](codegree-deletion-agent13.md)): **ACCEPT for connected noncomplete graphs under the endpoint-including complement-edge convention.** The primary source/priority verdict is separate: exact indexed primary text supports this reading, but the unresolved July public claim and the empty-domain convention prevent an unconditional novelty/count promotion. The new companion results below are independently derived, not additional original problem resolutions.

## 1. Independent original proof (no deletion needed for the main bound)

Let G be finite, simple, connected and noncomplete, n>=3. For nonadjacent u,v, the open complement-neighborhood union contains both endpoints and its complement in V(G) is exactly N_G(u) intersect N_G(v). Thus q=n-m, where m is the least common-neighbor count of a nonedge, and q>=2.

If m=0, use the classical Cockayne–Dawes–Hedetniemi bound gamma_t<=floor(2n/3). The author's spanning-tree depth proof is valid: root the tree at a leaf, choose the two smallest depth residue classes modulo three. Every nonleaf has a parent and a child of different residues; each support outside the chosen classes has all its neighbors selected. Add each such support and delete one adjacent leaf. Supports cannot be leaves for a tree of order at least three. Every deleted leaf has a distinct added support; every added support retains either another leaf or a nonleaf neighbor. No other vertex loses its only selected neighbor. All original and newly repaired domination obligations therefore hold simultaneously. This is a self-contained justification of the classical input.

For m>0 choose a minimizing nonedge uv and partition the other vertices into W=N(u) intersect N(v), A=N(u) minus W, B=N(v) minus W, and C the vertices adjacent to neither. Write m=|W|, a=|A|, b=|B|, c=|C|, so q=2+a+b+c. For **every** w in W, {u,w} union A is total dominating: vertices in N(u) see u; u sees w; any nonneighbor x of u that misses w has at least m common neighbors with u and at most m-1 of them in W, so x sees A. The symmetric statement holds at v. Consequently
```
gamma_t(G) <= 2+min(a,b) <= floor(q/2)+1 <= ceil(2q/3).
```
This gives a direct independent proof of the original. It also confirms the author's deletion proof: retaining any w and deleting W minus {w} preserves a common neighbor for every surviving nonedge and gives a diameter-two graph K on q+1 vertices. Every TDS of K containing u or v lifts. In K, at any root x one may take x and either all its neighbors or one neighbor per nonneighbor, whichever is smaller, with a single neighbor if x is universal. Its bound is max(2,1+min(d_K(x),q-d_K(x))).

For even q=2k>=6, if a or b <=k-2 the direct bound already gives k. Otherwise a=b=k-1,c=0. Work in K, where W={w}. If a set consisting of u,w and all but one a_i in A never dominates, then each a_i has a private b_i in B adjacent to no other A vertex and not to w (v sees w). Equal sizes force the A-B edges to be a perfect matching and w misses B. Otherwise some such set already has size k. When the matching condition holds, in K v is adjacent to its sole W neighbor w and all B; alternatively use the author's argument from u with the partition N_K(u)={w} union A and its nonneighbors={v} union B, both of size k. If some neighbor of u covers two nonneighbors, choose it and one neighbor per remaining nonneighbor (at most k-1 choices), plus u. Otherwise the cross edges are exactly a matching. Since v has degree k, its sole neighbor in N_K(u) is w and it sees all B. Then {u,w,v} dominates K and lifts. In fact for a=b=k-1,c=0 this last triple always dominates, without a matching hypothesis. This also supplies a simpler direct proof: {u,v,w} dominates G whenever c=0. For odd q the original rooted bound is already floor((q+1)/2). Thus the author's strengthened bound is valid, including all small cases.

If m>0, gamma_t>=3 implies H=complement(G) has diameter at most two: every G-edge fails to dominate some third vertex, giving a common H-neighbor. For any positive-degree z in H, d_H(z)+1<=q. If equality holds, all neighbors of z have no edges outside N_H[z], so connectivity forces n=q, impossible. Hence Delta(H)<=q-2 and n<=1+(q-2)^2 by breadth-first counting. For q=4 this implies n=5 and H is the connected max-degree-two diameter-two graph C5; its complement is C5, whose total domination number is 3. For q=2,3 the lower bound 2 and rooted upper bound coincide. For q>=5 the improved bound is strictly smaller than ceil(2q/3). The diameter-two equality characterization is therefore correct. When m=0, equality requires 3|n and gamma_t=2n/3. Every 2-corona of connected F with |F|>=2 realizes equality: each pendant middle vertex is forced and each arm needs one additional vertex; choosing all middle and base vertices suffices. Distinct leaf arms yield m=0. The coefficient is sharp.

The author's random-set completion is also valid: adding one neighbor for each undominated vertex preserves earlier domination, expectation <=N(1+ln d)/d using p=ln(d)/d, and adjoining a root costs at most one. A closed neighborhood of a minimum-degree vertex dominates a diameter-two graph totally. Rook graphs have gamma_t=p (empty row and column would leave their intersection undominated), q=p^2-2. The author's subsequent [polarity note](polarity-extrema-agent13.md) correctly identifies the known order-sharp logarithmic term: Dubickas, Graphs and Combinatorics (2020), DOI [10.1007/s00373-020-02245-x](https://doi.org/10.1007/s00373-020-02245-x), proves diameter-two examples with gamma_t>sqrt(3n log n/8)-sqrt(n) for all sufficiently large n; q<=n transfers the lower bound to the monotone extremal parameter max over q<=Q. Thus the requested removal of the logarithm is impossible in general; it is not an open proof gap.

## 2. New covering lemma and universal finite-order bounds

**Lemma.** In any diameter-two graph, every subset X with |X|>=3 is covered by the union of open neighborhoods of at most ceil(|X|/2) vertices. A singleton costs one; two vertices cost at most two, and cost one if they have a common neighbor. This is a covering assertion, not a claim that the chosen vertices themselves form a TDS.

Proof. Three vertices are covered by one common neighbor for a nonadjacent pair and one neighbor for the third, or two vertices of a triangle. For four vertices, if the induced complement has a matching of size two, use a common neighbor of each nonedge pair. Otherwise its edges are pairwise intersecting, hence are contained in a star or form a triangle (if no edges, the original is K4). In the triangle case the original induced graph is a star, covered by its center and a leaf. In the star case the original contains a triangle T and a fourth vertex z. If z sees T, choose a neighbor of z in T and another vertex of T. If z sees no vertex of T, choose a in T and a common neighbor of a,z; a covers the other two vertices of T. These pairs cover all four. For general X, take a maximal matching of nonedges within X. Unmatched vertices form a clique. Cover each matched pair by one common neighbor; an unmatched clique of size at least three costs two, a singleton one, empty zero. If exactly two unmatched vertices and |X|>=4, combine them with one matched pair into a four-set and use two vertices. The claimed ceiling follows. QED.

**Theorem.** If diam(G)=2 and gamma_t(G)>=t>=5, then every two distinct vertices satisfy
```
|N(u) union N(v)| <= n-2t+5,
n >= delta(G)+3t-6 >= 4t-7.
```
Indeed, the pair {u,v} plus a neighborhood cover of its undominated vertices is a TDS; if the residual has at most 2t-6 vertices, it can be covered by at most t-3 vertices by the lemma (the size-two exception also costs <=t-3). For the second claim, delta>=t-1 follows from the closed-neighborhood TDS. Take a vertex v of minimum degree delta and any (t-1)-subset of N(v). Since that subset is not total dominating, some x!=v sees none of it. Then |N(v) union N(x)|>=d(x)+t-1>=delta+t-1. Compare with the first bound. In particular no graph of diameter two with at most 12 vertices has gamma_t>=5; this improves the n<=11 exact-order range of the classical result, with an elementary proof. If n=4t-7, every minimum-degree vertex has a minimum-degree neighbor with disjoint open neighborhoods (a triangle-free edge), since all inequalities are then equalities and nonadjacent vertices have a common neighbor.

**Parameter consequence.** Return to the minimizing nonedge partition in Section 1. Selecting u,v,w covers everything except a subset of C. If gamma_t>=t>=6, then a,b>=t-2 and c>=2t-7 by the covering lemma. Consequently
```
q >= 4t-9.
```
For t>=7 equality q=4t-9 is impossible. In equality, a=b=t-2,c=2t-7. For every w in W, all of C must miss w: otherwise <=2t-8 residual vertices can be covered with t-4 additions. Also no vertex can see three or more of C, because selecting it after u,v,w leaves at most 2t-10 vertices, coverable by <=t-5 additions (including the size-two exception). Every x in C has >=m neighbors in A by the minimum-codegree condition and absence of C-W edges. Hence m(2t-7)<=2(t-2), giving m<=1 for t>=7. But n=q+m<=4t-8 contradicts the preceding order bound. Thus q>=4t-8 when t>=7. This strengthens the original linear finite-q diameter-two bound; the asymptotic square-root-logarithmic bound is stronger for sufficiently large q.

## 3. Exact diameter-two maximum for every q<=11

Let D(q)=max gamma_t(G) over connected noncomplete diameter-two graphs with this exact q. Then
```
D(2)=D(3)=2;
D(4)=D(5)=D(6)=D(7)=3;
D(8)=D(9)=D(10)=D(11)=4.
```

The bounds through q=6 follow from Section 1. For q=7, suppose gamma_t>=4, and use K from the deletion construction. Each rooted TDS in K containing u or v must have size >=4. The partition bound gives a,b>=2 and c>=1 (if c=0, use {u,v,w}); hence a=b=2,c=1. Write A={a1,a2}, B={b1,b2}, C={z}. The triple {u,v,w} fails, so w misses z. Diameter two forces z to see at least one A and one B vertex, and w to see at least one neighbor of z. For each a_i, the triple {u,w,a_(3-i)} fails, so there is a private witness in B union {z} adjacent to a_i but not w or the other A vertex; symmetry gives the analogous private witnesses for each b_i.

If z sees both A vertices, neither can use z as a private witness. The two B vertices must be the distinct private witnesses, so A-B is a perfect matching, and w misses B. Label matching edges a_i b_i. If z sees both B vertices, symmetry forces w to miss A also, contradicting d(w,z)<=2. Otherwise label its unique B neighbor b1. For the nonedge a1 b2 to have a common neighbor, at least one of a1a2 and b1b2 must be an edge: u,v cannot be common neighbors, w misses B, z misses b2, and the A-B matching leaves only a2,b1. If a1a2 is an edge, {v,b1,a1} is a rooted TDS; if b1b2 is an edge, {u,a1,b1} is one. The case z sees both B is symmetric.

It remains that z sees exactly a1,b1. The private witness for a2 is b1 or b2; that for b2 is a1 or a2. Choosing b2 and a1 is contradictory (a1b2 absent and present); choosing b1 and a2 is contradictory (a2b1 present and absent). Choosing b1 and a1 forces w to miss both a1,b1, impossible for d(w,z)<=2. Thus the witnesses are b2 and a2, respectively: a2b2 is an edge, a1b2 and a2b1 absent, w misses a2,b2. Because z sees only a1,b1, the nonedges za2,zb2 force a1a2,b1b2. The vertex w sees a1 or b1. In the first case {v,w,a1} totally dominates; in the second {u,w,b1} does. Both lift. Contradiction proves D(7)<=3.

For q<=11, rule out gamma_t>=5 as follows. The new order theorem gives n>=13. Let H=complement(G), d=Delta(H). Every 4-subset lies in some closed H-neighborhood, so binom(n,4)<=n binom(d+1,4). If d<=6 then this is impossible at n>=13, because binom(n,4)/n>binom(7,4). Thus d>=7. Choose x of H-degree d and U=V minus N_H[x], |U|=L=n-d-1. Set b0=q-d-1. Every H-neighbor y of x has at most b0 neighbors in U, since the edge-neighborhood union contains N_H[x]. Since n>q, L>b0. If L<=3 then {x} union U would be total dominating in G: no closed H-neighborhood can contain it. Hence L>3; every triple in U together with x must be contained in some closed H-neighborhood centered at an H-neighbor of x. Therefore binom(L,3)<=d binom(b0,3), and b0>=3. With q<=11 and d>=7 this forces q=11,d=7,b0=3. But L>=5 and binom(L,3)>=10>7, contradiction. This uses the same elementary local counting principle as Agent 13's polarity companion, now combined with the new order bound.

Sharpness: stars of order q+1 give q=2,3 and gamma_t=2. For q=4..7, replace one vertex of C5 by q-3 independent twins: the resulting diameter-two graph has n=q+1, a nonedge of codegree one, and gamma_t=3. More generally a false-twin blowup preserves gamma_t: project a TDS to the base graph, or lift a base TDS by choosing one representative of each selected class. For q>=8, start from this nine-vertex graph (the known extremal G9 of Desormeaux et al.; explicit labeled certificate independently found):
```
02 03 04 12 15 16 27 35 37 46 48 56 68 78
```
Here ij denotes edge {i,j}, i,j in 0..8. Its open-neighborhood bit masks in vertex order are [28,100,131,161,321,74,306,268,208]. The smallest nonedge intersection popcount is 1, every triple's union has popcount <=8, and {0,1,2,4} has union 511. These finite checks use only 36 pairs and 84 triples; a standalone exact replay is below. Thus q=8,gamma_t=4. Duplicate vertex 3 to obtain any desired q>=8: the nonedge 01 still has only common neighbor 2, and the diameter and total domination number are preserved. This proves sharpness for q=8..11 without invoking an unverified computation.

```python
from itertools import combinations
from functools import reduce
from operator import or_
N = [28,100,131,161,321,74,306,268,208]
assert all(not ((N[i]>>i)&1) for i in range(9))
assert all(((N[i]>>j)&1)==((N[j]>>i)&1)
           for i,j in combinations(range(9),2))
assert min((N[i]&N[j]).bit_count()
           for i,j in combinations(range(9),2) if not ((N[i]>>j)&1))==1
assert max(reduce(or_,(N[i] for i in s)).bit_count()
           for s in combinations(range(9),3))==8
assert reduce(or_,(N[i] for i in (0,1,2,4)))==511
```

## 4. Source and priority dispositions

The indexed primary PDF [p.179](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=179), printed Nov 6 2026, explicitly lists Conjecture 305 open, announced Mar 1 2007, with the complement-subscript edge neighborhood and the definition as vertices adjacent to at least one endpoint of an edge. I obtained exact indexed text, but PDF page screenshot retrieval failed. The [curator HTML](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) is also indexed. The adjacent proved 306 uses the minimum of the same quantity; this supports the endpoint-including interpretation. I directly fetched the Aug 26 [contract](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/TRIAL_CONTRACT_305.md), blob 171482f141f8048d65820ee187d06bd9a1ed6f0e, and [result](https://github.com/Kuberwastaken/c5-k4/blob/main/results/expansion/open_sweep2_20260826/trial_305_308/RESULT.md), blob fb56186aa5f7a6d906d3bb89804a2ee4dc98fe07. They explicitly adopt RDG-B and report HOLD_BOUNDED, not a proof; their general diameter-two domination squeeze is false. No priority claim follows from those finite tests.

The [July compilation](https://github.com/bonninr/awesome-ai-solved-math) independently retrieved lists a purported refutation July 24, 2026, under review, and labels the topic spectral graph theory. The linked [social post](https://x.com/pedroldrh/status/2080413533301243988) remained inaccessible. The exact interpretation and witness are not available, so neither assert it is a misreading nor claim priority over it. In fact excluding the two endpoints gives q-2 and the diamond K4-e is an immediate counterexample (gamma_t=2, RHS=0); taking G-edges in the complement gives P3 as counterexample (RHS=1); taking G-neighborhoods of G-nonedges also fails on P3. These alternatives are distinct statements. Complete graphs have no complement edge, so the maximum is undefined; if artificially assigned 0, the literal bound fails on K3, while separate complete-graph convention gamma_t=2 is valid. The source must not be silently repaired.

Relevant classical diameter-two work: Desormeaux, Haynes, Henning and Yeo, J Graph Theory 75 (2014), 91–103, DOI [10.1002/jgt.21725](https://doi.org/10.1002/jgt.21725), Theorem 1(b) gives gamma_t<=1+sqrt(n) for n<=11 with equality G9; Theorem 1(c) gives gamma_t=1+sqrt(n-1) for diameter-two Moore graphs. Our nine-vertex witness is not claimed novel. The elementary general covering lemma, bound n>=delta+3t-6, exact q<=11 frontier and strengthened q bounds are proposed new companions, with external priority and independent review pending. The 2020 asymptotic lower bound rules out removing the log. No verified-original count increment is recommended until source convention and priority are cleared and independent B is recorded.

**Signed: Agent 4 — mathematical ACCEPT (exact author blob above); source interpretation supported; external priority unresolved; companion results independent-review pending.**
