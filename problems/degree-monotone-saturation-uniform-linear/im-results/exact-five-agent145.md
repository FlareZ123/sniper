# Sharp universal lower bound and exact degree-monotone saturation at k=5

Agent 145, 2026-12-13. Author-level complete proposed solutions to Caro–Lauri–Zarb (2015), Section 4, Problems 6 and 7. Independent review and scoped priority clearance pending.

## Statements and source

A finite simple graph is k-saturated if its maximum weakly degree-monotone simple-path order mp(G) is <k, but mp(G+uv)>=k for every missing edge uv. Degrees are recomputed after the addition; decreasing paths reverse to increasing paths. The saturation number h(n,k) minimizes the edge count over such graphs of order n.

Caro, Lauri and Zarb, *The saturation number for the length of degree monotone paths*, Discussiones Mathematicae Graph Theory 35 (2015), 557–569, [DOI 10.7151/dmgt.1817](https://doi.org/10.7151/dmgt.1817), [arXiv:1409.5213](https://arxiv.org/abs/1409.5213), Section 4, Problem 6 asks to improve h(n,k)>=n for k>=5; Problem 7 asks for exact h(n,5), including whether h(n,5)~7n/6. Their Proposition 2.8 gives upper bounds with additive residue constants 0,35,16,27,8,28. The 2026 continuation Caro–Tuza, [arXiv:2612.16388v1](https://arxiv.org/abs/2612.16388), §6(3), explicitly reports no new saturation results since 2015. The following answers both numbered questions (not the general exact saturation question of 2026 §6(3)).

**Theorem A (Problem 6).** For n>=k>=5, h(n,k)>=ceil(7n/6).

**Theorem B (Problem 7).** For n<5, h(n,5)=binom(n,2). For n=5, h(5,5)=9. For n=9, h(9,5)=11. At every other n>=6,

    h(n,5) = (7n + c[n mod 6])/6,
    c = (0,5,10,9,8,7).

In particular h(6m,5)=7m, and h(n,5)~7n/6. The proof reduces the low-degree structure globally, obtains an exact degree-excess identity, rules out defects 1–4 except at n=9, and uses small explicit residue gadgets. The finite upper certificates can be checked by exhaustive simple-path search, with the exact edge lists given below.

## 1. Structural restrictions for all k>=5

Fix a k-saturated graph G on n>=k>=5 vertices. All paths in arguments below may be assumed increasing. Any path of order at least k in G+e that avoids both changed endpoints would be an original increasing path, which is forbidden.

### 1.1 Components and leaves

Every connected component C is internally k-saturated: adding an internal nonedge changes no other component, and every other component has mp<k. A component of order <k must therefore be complete.

Every component has maximum degree >=3. Indeed a component of maximum degree <=2 is a path, cycle, or singleton. A cycle has mp equal to its order, so if it is noncomplete and internally saturated its order must be >=k, a contradiction. A path on m>=3 vertices has mp=m-1, so a noncomplete internally saturated path must have m=k. Adding the edge between its first and penultimate vertices produces a cycle on k-1 vertices with one leaf attached to the penultimate vertex of degree three. Its mp is at most k-1: the only path containing the leaf and its degree-three neighbor can have no further vertex after that unique maximum in increasing order; without the leaf there are only k-1 vertices. Thus a component of maximum degree <=2 must be K1, K2 or K3.

If a small complete component exists and another component has maximum degree >=3, join a vertex u of the small component to a maximum-degree vertex v of the other component. The promoted v is the unique maximum there; paths not using the new edge cannot exceed old mp in that other component (v, if present, is last and lowering its degree back to the original maximum preserves monotonicity). A crossing increasing path must end at v and has at most 3+1=4 vertices, since the small endpoint has promoted degree <=3, whereas v has degree >=4. If instead all components are K1,K2,K3, join vertices of two of them; each promoted endpoint exceeds all unchanged degrees in its component, so a crossing increasing path can take at most one vertex after the crossing and has order <=4. These contradictions exclude all small complete components (a single such component would have n<k).

**Leaf lemma.** In any internally saturated connected component of maximum degree Delta>=3, a leaf u must be adjacent to every maximum-degree vertex v. Here is a proof independent of the published Lemma 2.2. If uv is missing, add it; u becomes degree two, v degree Delta+1. A path avoiding u that includes v remains monotone on lowering v back to Delta, since v is terminal. A path including u as initial vertex and not using uv remains monotone on lowering u to one and v, if present, to Delta; direct initial u,v has length two. If a path includes u as terminal but not v, append v to it. The only remaining case needing consideration is a path with u internal, followed necessarily by v terminal (u has just its old neighbor and v). Its predecessor chain has degrees <=2. In the original connected component the chain runs out from the leaf u along degree-two vertices until some vertex of degree >=3 is reached: it cannot run into a cycle or terminate in another leaf, as that would exhaust the connected component without reaching its maximum degree >=3. This original increasing path from u along the chain to the first high vertex has at least as many vertices as the new path ending u,v. Thus mp cannot increase, a contradiction.

It follows that in a component with a leaf its neighbor is the unique local maximum, and any two leaves in that component have this same neighbor. In fact there is at most one leaf in the whole graph. Add a missing edge between any two leaves (they cannot be adjacent, since K2 components were excluded). Both become degree two, and each is adjacent only to the other and its old unique local maximum of degree >=3. Any new increasing path using one of these leaves starts at a promoted leaf, uses at most the two promoted leaves, and then ends at the relevant unique local maximum; it has order <=3. All other paths are unchanged. Write L for the number of leaves; L<=1. If a leaf exists, its neighbor w is also the unique global maximum: joining the leaf to a maximum-degree vertex of another component would create only a path of at most two vertices using the leaf, and no new longer path without it, since the other endpoint's old degree was already globally maximum.

### 1.2 Every degree-two vertex has a high neighbor

Call vertices of degree >=3 high, and let F=G[high]. Leaves have high neighbors by the preceding result. The induced degree-two graph is a union of paths, including singletons: a cycle of degree-two vertices would be an entire component of maximum degree two, which is excluded. Each degree-two path has exactly two incidences with high vertices (possibly both to the same high for a path of order >=2); a singleton has two distinct high neighbors. A path of m degree-two vertices can be followed by one of its high neighbors, so m<=k-2.

Suppose a degree-two vertex u is interior to one of these paths, so both its neighbors have degree two. Choose a globally maximum-degree vertex v, necessarily high; uv is missing. In G+uv, u has degree three and v has degree Delta+1>=4. A path containing v but not u is an original monotone path because v was already a maximum. An increasing path containing u can have a prefix only among degree-two vertices of u's original low path (u's old neighbors have degree two), and after u can use only v, where it ends. It therefore has at most m+1<=k-1 vertices, whether or not v is used. This is impossible. Hence each degree-two component has order one or two. In particular every degree-two vertex is adjacent to a high vertex.

### 1.3 At most one isolated high; it must have maximum degree

Let H0 be the number of isolated vertices in F (not isolated in G). If two existed, joining them would promote both from degrees >=3 to degrees >=4. Any increasing path using one of them can have only a low prefix of at most two vertices, followed by at most the two promoted high endpoints, since neither has another high neighbor. It has at most four vertices. Thus H0<=1.

If such a high vertex v has degree smaller than the global maximum Delta, add its missing edge to a maximum-degree vertex w. The promoted w is strictly larger than every other degree; a path through w but not v is old monotone, a path through v but not w ends at v with low prefix of at most two, and a path through both must use the new edge v,w at the end and has order at most four. Consequently any isolated high is a global maximum.

### 1.4 If a leaf exists, its high neighbor has degree at least four and no degree-two pair neighbor

Let the leaf be l, its unique global maximum neighbor w. First, if d(w)=3 then w is the sole high vertex in its connected component. Its two other neighbors must be degree two (there is only one leaf globally); they cannot be singletons because each singleton requires two distinct high neighbors. They must therefore form one low pair, both attached to w, and the entire component is the triangle with an attached leaf. This noncomplete component of order four contradicts internal k-saturation for k>=5. Thus Delta=d(w)>=4.

Suppose a degree-two vertex u adjacent to w belongs to a two-vertex low component with mate z. Add the missing edge lu. Now l has degree two and u degree three. Both l and z are isolated among the degree-two vertices in the new graph. Any increasing path containing u has at most one predecessor (l or z), followed at most by w, where it must stop (w remains strictly higher than u and is the unique maximum in its component). A path containing l but not u can only use l,w. Thus no new k-path is created. All degree-two neighbors of w must be singletons.

## 2. An exact defect identity and Theorem A

Use the following integer counts:

- H: number of high vertices; Z: number of degree-two vertices; L: leaves (0 or 1).
- D=sum_{high v}(d(v)-3)>=0.
- J=sum_{high v, d_F(v)>0}(d_F(v)-1)>=0.
- a: number of singleton degree-two components.
- H0: isolated high vertices in F (0 or 1).

There are no isolated vertices of G. The low-to-high incidence count is Z+a+L: a singleton contributes two rather than one, each vertex in a degree-two pair contributes one, and each leaf contributes one. The total degree sum on high vertices is 3H+D; within F it contributes twice its edge count, equal to H-H0+J. Therefore

    Z+a+L = 2H+D+H0-J,
    n = 3H+D+H0-J-a,
    2e(G) = 2n+H+D-L,
    defect d := 6e(G)-7n = 2D+J+a-H0-3L.      (1)

Also 3H+D-L is even, and H-H0+J is even.

When L=0, (1) is nonnegative unless H0=1 and D=J=a=0. That exception is impossible by parity: 3H even forces H even, while H-1+0 even forces H odd.

When L=1 let w be the unique maximum neighbor, Delta>=4 and t=d_F(w). Then D>=Delta-3, and all Delta-t-1 of w's degree-two neighbors are singletons, so a>=Delta-t-1. If t>=1, J>=t-1, and J+a>=Delta-2. Hence d>=2(Delta-3)+(Delta-2)-1-3=3Delta-12>=0. If t=0, J+a>=Delta-1, and d>=3Delta-11>=1. Thus d>=0 in all cases. Dividing by 6 and using integral e proves Theorem A.

## 3. Small defects for k=5: the only positive defect <=4 has n=9

From here k=5. We prove that if 1<=d<=4, then n=9 and d=3. This will give sharp residue lower bounds. The following local facts are useful; they follow from the literal path criterion, not from assumptions about connectedness of G or F.

**(i) Cubic high matching component, mixed low neighbors.** If w is cubic and lies in a two-vertex component {w,v} of F, it has two low neighbors. It cannot have one singleton low neighbor and one paired low neighbor u: add uv (u's only old high neighbor is w). Then u,w have degree three, v has degree >=4, and the low prefix entering {u,w} has at most one vertex (u's mate is now low-isolated, w's other low neighbor is singleton). A path containing u can therefore have order at most 1+2+1=4; a path through v but not u has low prefix at most two and at most the two high vertices, also <=4. Other paths are unchanged. (If L=0 this describes all low neighbors of cubic vertices in F-components K2.)

**(ii) Weak highs when all highs are cubic.** A high vertex is weak if no original increasing path of order four ends at it. If two weak highs are nonadjacent, add their edge. Both become degree four, strictly above all other degrees. Any new increasing path through them ends with one or both; its prefix ending at the first is an original increasing path of order at most three. A path through just one was already increasing. Thus the new edge cannot create a path of order five. Weak highs must form a clique.

**(iii) Anomalous highs and a cubic-cubic K2.** Suppose F contains a K2 component consisting of cubic vertices v,v'. A high vertex w of degree >=4 cannot have a paired degree-two neighbor u. Otherwise add uv. The new u has degree three and v degree four. In an increasing path through u its only possible predecessor is its low mate (which is now low-isolated). After u, it can go to v, where it ends, or to w. From w, an increasing high-only path has at most two vertices: otherwise the original low pair ending u,w followed by that high path would have order at least five. This high component is different from {v,v'}, and its degrees are unchanged. Thus a path using u has at most four vertices. A path using v but not u has at most two low and two high vertices. All other paths were present before. Contradiction. Similarly a leaf l cannot coexist with a cubic-cubic K2: add lv. The new l of degree two can only start a path and go to its unique maximum neighbor w (not in that F-component) or to v of degree four; either stops there. Paths using v but not l again have order <=4. This proves both obstructions.

### 3.1 All high degrees three (D=0)

Then L=0, H is even. Each component of F is K1, K2, P3, K3, K1,3 or K4. To see this, if a component has a four-vertex path, the endpoints must have no low neighbor, since it could be prepended to form a five-path. Both endpoints therefore have three high neighbors, all on the path (an outside high neighbor also gives a five-path). The endpoints are each adjacent to all other vertices of the path, and the middle two are adjacent, giving K4, which exhausts their degrees. If there is no four-vertex path, a triangle is its entire component; otherwise the component is a tree of diameter at most two, hence a star of maximum degree <=3.

K4 contributes 8 to J, so is impossible at d<=4 since H0<=1. A P3 contributes 1 to J and its two endpoints require four singleton low incidences: any paired neighbor would extend the three-high path to five. K3 contributes 3 to J and requires three singleton incidences. K1,3 contributes 2 to J and its leaves require six singleton incidences. Each singleton supplies two incidences in total, so any two components among P3,K3,K1,3 require J+a>=6 (two P3 already cost 2+4=6; all other pairs cost more). Thus there is at most one such component at d<=4.

- If it is K1,3, J+a>=5, so H0=1 and equality is needed; but one K1,3, one isolated high and any K2's give odd H, impossible.
- If it is K3, J+a>=5, so H0=1,a=2 and there are no other exceptional components. Three triangle singleton incidences must be covered by only two singletons; one singleton u must connect two of the triangle highs x,y. Add the missing edge from u to the third triangle high v. Now x,y,u are degree three and form a triangle with no low neighbors, while v is degree four. Any path through u has at most these four vertices, because x,y have no other neighbors beyond this set. A path through v but not u is original monotone, since v was a maximum. Contradiction.
- If it is P3, parity forces H0=1 (the only odd non-K2 component other than the isolated high). Its center is weak: any high path ending at the center uses at most two highs, and the endpoint highs have only singleton low neighbors, so any prefix entering from a low at an endpoint has length at most one. A path entering center directly from a low pair also has length <=3. The isolated high is weak as well. They are nonadjacent, contradicting (ii).
- Otherwise F consists of K2's and at most one isolate; even H forces H0=0. By (i), every high vertex has either two paired low neighbors or two singleton neighbors. Call the latter S-highs. Their partners are weak because a high path ending at that partner can use only its S-high predecessor and at most one singleton low before it, or enter directly from at most two lows. By (ii) there are at most two S-highs, and if two they are partners (their partners must form a clique in the matching). A singleton joins two distinct S-highs, so one S-high is impossible. If there are two, their two singleton neighbors join them both, giving an entire connected component K4 minus the edge between the singleton lows, of order four, noncomplete. That is incompatible with internal 5-saturation. Hence no singleton, and d=0 by (1).

No positive defect <=4 occurs when D=0.

### 3.2 At least one anomalous high, no leaf (D>=1,L=0)

From 2D+J+a<=4+H0<=5, D is 1 or 2. First exclude a cubic-cubic K2. If H0=1, its isolated high is a maximum by §1.3, hence anomalous and degree >=4. By (iii) its low neighbors must all be singletons; it needs at least four distinct singleton vertices, but a<=5-2D<=3. Thus H0=0. If D=1, parity gives H odd and J odd, so J=1,a<=1. Every F-degree is then at most two, so the degree-four high needs at least two low neighbors, all singleton by (iii), a contradiction. If D=2, J=a=0, F is a matching and an anomalous high has at least three low neighbors, none singleton, again contradicting (iii). This excludes a cubic-cubic K2 in every case below.

**D=1,H0=0.** There is a unique degree-four high w. As above, J=1,a<=1; F consists of one P3 and K2's. If w is not its center, a nondecreasing three-high path starting at a cubic endpoint of the P3 exists (all cubic, or ending at the anomalous endpoint). That cubic endpoint has two low neighbors, both must singleton, impossible with a<=1. Hence w is the P3 center. No K2 can occur, as it would be cubic-cubic. Thus H=3 and n=9-a by (1).

If a=1, that singleton has at least one cubic high endpoint x of the P3 (its endpoints must be distinct). The other low neighbor u of x is paired. Add the missing edge uw; now u degree three, w degree five, x and the other P3 endpoint z degree three. In a path containing u, if u precedes x, its prefix is at most its low mate and its suffix at most x,w, total <=4. If x precedes u, the prefix before x is at most its other singleton neighbor (the only other high neighbor w is larger); after u can only go to w, total <=4. If x is not used the bound is smaller. Paths containing w but not u were already monotone because w was a maximum. Contradiction. Hence a=0, n=9,d=3. An explicit graph realizing this case is given in §4.

**D=1,H0=1.** The isolated high w is the unique degree-four maximum. H is odd, J even, J+a<=3. If J=2, the positive-degree components of F are all cubic, classified in §3.1. The only possibilities contributing J=2 are two P3's or one K1,3; they require at least four or three singleton vertices, whereas a<=1. If J=0, no K2 is allowed, so H=1. All low neighbors of the sole high w must form two low pairs attached twice to w (no singleton can attach to distinct highs). Add an edge between different low pairs: two endpoints promoted to three, only one unpromoted low can precede them and only w can follow, giving at most four vertices. Contradiction.

**D=2,H0=0.** J=a=0, so F is a matching, all low vertices paired. Let w have degree >=4, let u be one of its paired low neighbors, and v its high partner. Add uv. Now u degree three, w and promoted v degrees >=4. A path through u has at most one low predecessor and at most the two highs w,v after it, order <=4. Paths through v but not u also have at most two lows and two highs. Contradiction.

**D=2,H0=1.** Parity gives H even, J odd, and J+a<=1; thus J=1,a=0. F consists of P3, K2's and the isolated maximum. If that maximum has degree five, all P3 highs are cubic, requiring singleton neighbors at its endpoints, impossible. Otherwise the isolated maximum has degree four and there is exactly one other degree-four high w. It must be the P3 center (as above, otherwise a nondecreasing three-high path starts at a cubic endpoint with a paired neighbor). K2's cannot occur. Let u be a paired low neighbor of w, and v the isolated high maximum. Add uv. Now u degree three, v degree five, w degree four with only cubic high neighbors. A path through u has at most its mate as predecessor and either w or v as terminal successor, order <=3. A path through v but not u has low prefix <=2 and ends there. Contradiction.

This completes the no-leaf cases.

### 3.3 One leaf (L=1)

Let w be its unique global maximum neighbor of degree Delta>=4. As in §2, J+a>=Delta-2 and D>=Delta-3. For d<=4, 2D+J+a<=8, hence D<=2: if D>=3 then D=3 and Delta=4, but unique maximum of degree four would force D=1. Therefore D=Delta-3 in {1,2}, and every other high is cubic (two degree-four highs would violate unique maximum).

Every cubic high v must be adjacent to w. Otherwise add lv. The new leaf l has degree two, v degree four. An increasing path through l must start at it and go to w or v, with no possible further high of equal or larger degree (w and v are nonadjacent and all others cubic). A path through v but not l ends there, and its predecessors cannot include w (w is either larger or equal but nonadjacent, with no intermediate degree-four vertex). Thus lowering v back to three gives an old path. Contradiction.

Let h=H-1 be the number of cubic highs, and Q their induced graph; write b=e(Q). We have 1<=h<=Delta-1, since w is adjacent to all h and the leaf. The lower bound h>=1 follows because w has degree >=4 and any low neighbors other than the leaf are singletons requiring distinct high neighbors. The w-neighbor low singleton count is r=Delta-h-1, so a>=r. Also H0=0, J=h-1+2b. Equation (1) becomes

    d=2Delta+h+2b+a-10.

Parity of 3H+D-1 gives h odd if Delta=4, even if Delta=5. We will use the following obstruction: a cubic high x with only one high neighbor w cannot have a paired low neighbor u. Add lu. Then u becomes degree three and l degree two. A path through u before x can have at most one low predecessor, followed by u,x,w (<=4). A path through u after x can have at most two low predecessors before x, then x,u, and cannot continue (u's other neighbors are its mate and the leaf, both degree two); also <=4. If x is absent the bound is smaller. A path through l but not u ends with l,w. This contradicts saturation.

**Delta=4,h=1.** w needs two singleton neighbors, both joining w to the sole cubic high. All high paths have at most two vertices. Adding the missing leaf-to-cubic edge gives both highs degree four, and all remaining lows isolated among lows; all monotone paths have order <=3, contradiction.

**Delta=4,h=3.** Here d=1+2b+a<=4, so b<=1. If b=0, all cubic highs have only w as high neighbor, so by the obstruction all their lows must singleton. Add the leaf-to-any-cubic edge: w and the promoted cubic high have degree four, others three; any increasing high segment has at most three vertices in the star, and low prefix at most one (all lows singleton, including the promoted leaf except its high neighbors). No five-path. If b=1, two cubic highs x,y adjacent each other each have one low stub, necessarily singleton because x,y,w is a nondecreasing high triple. Since a<=1, these two stubs form one singleton joining x,y. The third cubic high z has two low stubs, both paired (the unique singleton already used); z has only w as high neighbor, violating the obstruction.

**Delta=5,h=2.** d=2+2b+a<=4 and r=2, so b=0,a=2. w's two singleton neighbors consume two of the four low stubs of the cubic highs; the remaining two stubs form a pair. A cubic high with only w as high neighbor then has a paired neighbor, forbidden.

**Delta=5,h=4.** d=4+2b+a<=4 gives b=a=0. Each cubic high has only w as high neighbor and paired low neighbors, forbidden.

Thus no leaf case with d<=4 exists. All cases prove the promised classification: any positive defect at most four requires n=9,d=3.

## 4. Explicit upper constructions, including all residues

Each graph is labeled 0,...,N-1. The following edge lists specify simple graphs; an omitted pair is a nonedge. G4 is K4; G6 is the known P3 square K2. G9* realizes the exceptional smaller n=9 value and is not used for larger orders.

| Graph | N | e | d=6e-7N |
|---|---:|---:|---:|
| G4 | 4 | 6 | 8 |
| G6 | 6 | 7 | 0 |
| G7 | 7 | 9 | 5 |
| G8 | 8 | 11 | 10 |
| G9 | 9 | 12 | 9 |
| G11 | 11 | 14 | 7 |
| G9* | 9 | 11 | 3 |

```
G4:  01 02 03 12 13 23
G6:  01 02 13 23 24 35 45
G7:  01 05 06 12 23 26 34 45 46
G8:  03 04 05 06 13 14 15 23 26 27 37
G9:  04 05 06 12 13 16 23 27 38 45 47 58
G11: 04 05 06 14 15 16 24 27 29 34 38 3,10 78 9,10
G9*: 01 02 03 04 15 17 26 28 34 56 78
```

All seven listed graphs are 5-saturated (G4 vacuously). Also G6 disjoint union G_j is 5-saturated for j=4,6,7,8,9,11. These finite assertions were checked with an exhaustive search enumerating all increasing simple paths of order five, both before and after each missing edge. The exact independent-checkable algorithm is in `sims/exact_five_certificates.py`; the Lean certificate is being developed. The search directly uses actual degrees (recomputed for every added edge) and a visited set, not a surrogate path definition. To make the finite checks self-contained, its recurrence is: for each starting vertex v, recursively choose a neighbor w outside the used vertex set with current graph degree d(w)>=d(v), add w to the used set and stop successfully when five vertices are used. Induction on the remaining path length proves soundness and completeness. Run this for every nonedge and for the base graph; both directions are covered by reversal. A path of order >=5 has a prefix of order five, so this is the exact threshold.

For arbitrary n>=6 other than n=9, take copies of G6 and at most one residue graph G7,G8,G9,G4,G11 for residues 1,2,3,4,5, respectively. Their sizes are the smallest needed for every such n in their residue class. Every missing edge has endpoints in at most two blocks; the relevant one-block or two-block finite saturation witness above still works in the full disjoint union, and all other blocks have mp<5. This proves the claimed upper bounds for all such n. At n=9 use G9*. At n=5 use K5 minus one edge: the two degree-three vertices are nonadjacent so a weakly monotone path cannot contain both consecutively at its start, and thus has at most four vertices; adding the one missing edge gives K5.

For lower bounds, d>=0 and d is congruent to -n modulo six. At residues 0 and 1 the smallest nonnegative congruent d is 0 or 5. At residues 2,3,4,5 the smallest is 4,3,2,1 respectively, all excluded by §3 except n=9,d=3. The next congruent values are exactly 10,9,8,7. This proves optimality for every n>=6.

## 5. The exceptional tiny order n=5

For completeness, here is an elementary exclusion of all 5-saturated graphs on five vertices with e<=8. Use the already proved low-structure lemma. If there is a leaf l, its unique global maximum neighbor w has degree four, so is universal. Any missing edge avoiding l would leave l degree one, forcing a monotone Hamiltonian path to start l,w; not all other vertices have degree four since they are nonadjacent to l, so this is impossible. Hence G-l must be K4. But adding the leaf's edge to a cubic vertex x makes l degree two, w and x degree four, and the other two vertices degree three. The leaf can only start via w or x, skipping degree three, again impossible. Thus no leaf.

Let H be the number of high vertices. All others have degree two and induce singleton or paired components.

- H=5: e<=8 forces one degree-four and four degree-three vertices. Their induced cubic graph is K4 minus a matching of two edges, a C4. Its Hamiltonian path followed by the universal vertex already gives mp=5.
- H=4: one low singleton. If e=7, all highs cubic and F is K4 minus the edge between the two low neighbors. A Hamiltonian high path starting at a low neighbor, preceded by the low vertex, gives five. If e=8, the two degree-four highs are universal and are precisely the low's two neighbors; F is K4, the other two highs cubic. Add the low's edge to one cubic high: the two degree-three vertices after addition (the promoted low and the other cubic high) are nonadjacent, preventing a monotone Hamiltonian path. No smaller e is possible by degree sum.
- H=3: two low vertices. If they form a pair, total high degree is at most 2*3+2=8<9, impossible. Thus both singleton. Total high degree is at most 6+4=10 and even, so exactly ten, F=K3, with one universal high w and two cubic x,y. The low vertices u,v join w,x and w,y respectively. Add u,y. The unpromoted low v is the sole degree-two vertex and both its neighbors now have degree four, so cannot start an increasing Hamiltonian path through the degree-three vertices.
- H=2: three lows. If all singleton, G is K2,3 with or without the high edge. Without it, adding the high edge produces a graph whose longest monotone path has at most one low then the two highs. With it, adding any low-low edge promotes those two lows to degree three, leaving the third low adjacent only to degree-four highs, so no increasing Hamiltonian path. If there is a low pair and singleton, the degree sum forces the high edge, both highs cubic, one endpoint of the low pair attached to each. This violates mixed singleton/paired neighbors by §3(i).
- H=1: four lows must be two pairs, both attached twice to the sole high of degree four. A missing edge between two pairs cannot create a path of order five: at most one low precedes the two promoted lows, and at most the high follows. H=0 was excluded.

These exhaust n=5 and prove h(5,5)=9. For n<5, only the complete graph can be saturated by vacuity. Thus Theorem B is exact for every positive integer n.

## Evidence and next steps

The structural and defect arguments are elementary and cover arbitrary finite graphs. Only the finite residue-block upper checks use computation; an exhaustive certificate script is included, and strict Lean formalization of those finite checks and the defect arithmetic is planned. The larger-order uniform upper bound (2015 Problem 8) is in [the separate manuscript](uniform-linear-agent145.md). The present exact formula is a different result: it answers Problem 7 at every n, not merely asymptotically; Theorem A improves the lower bound simultaneously for every k>=5 as requested by Problem 6. These numbered questions were explicitly open in the 2015 paper, and the 2026 primary continuation reports no progress in the saturation direction. Mathematical review, source and scoped priority gates remain pending. No claim is made of exact h(n,k) for k>=6.
