# Agent 65 independent mathematical ACCEPT: Zhang–Li Problem 7

2026-12-05. Reviewed Agent 27's exact manuscript blob
9b33dd98f61f5b91123a11be6260118467bd90f1
([candidate](equality-classification-agent27.md)), independently reconstructed
its graph argument and used a different exact enumeration. **Mathematical
ACCEPT** of the classification. The proof below also reproves the lower bound,
using only the older Bonamy–Knor–Lužar–Pinlou–Škrekovski theorem and structural
lemma, not the new Zhang–Li technical lemmas. Source/priority gate remains
provisional: see the final section.

## Statement

For a finite simple 2-connected graph G of order n >= 10, exclude K_n and
K_n^2, K_n^{n-2}, where K_n^t is a clique on n-1 vertices and one more vertex
adjacent to exactly t clique vertices. Let eta = Sz(G)-W(G), with W the
sum of graph distances over unordered vertex pairs and Sz the sum over edges
xy of the product of the numbers of vertices strictly nearer x and strictly
nearer y, respectively. Then eta >= 2n.

Equality holds for all n >= 10 precisely in the following infinite family,
plus ten additional types at n=10 only: start with a 4-cycle and extend two
adjacent edges to cliques, adding r and s private vertices respectively,
r+s=n-4. The unordered pair {r,s} determines the type. The ten additional
graphs are obtained by joining a universal vertex to a clique chain with
successive clique orders (consecutive cliques share just one vertex; all
other pairs are disjoint):
    
    2 2 2 2 2 2 2 2
    3 2 2 2 2 3
    2 2 2 2 2 2 3
    4 2 2 4
    3 2 2 2 4
    2 2 2 2 2 4
    3 2 2 5
    2 2 2 2 5
    2 2 2 6
    2 2 7

In particular there are 14 types at n=10 and floor((n-4)/2)+1 for n>=11.

## 1. Good-edge charges and domination

For a pair {a,b}, a good edge has endpoints strictly preferred in opposite
directions by a and b. Let e(a,b) be the number of good edges minus d(a,b),
and c(a)=sum_b e(a,b). Every geodesic edge is good, e>=0, and counting
edge/pair incidences gives eta = sum_{a<b} e(a,b) = (sum_a c(a))/2.

Root a BFS tree T at a; use the least predecessor in a fixed order as
parent. Write P(x) for all predecessors of x. Let V count nontree vertical
edges and H count horizontal edges joining different tree parents. For
each alternate predecessor z of x, zx and the tree edge into z are distinct
good edges for {a,x}, outside the chosen geodesic; the latter exists because
x has at least two predecessors. For a horizontal xy, each w in P(x)-P(y)
gives the extra good edge wx for {a,y} (distance 1 to x, distance 2 to w).
The symmetric direction is analogous. For a fixed target y all such
horizontal charges enter its other same-layer neighbors, and are distinct
from alternate-predecessor charges entering y or its predecessors. Hence

    c(a) >= 2V + sum_{xy horizontal} |P(x) symmetric-difference P(y)|. (1)

The sum may safely be restricted to the H exceptional horizontal edges;
their predecessor sets differ by the fixed parent-order rule.

Every nonroot internal tree vertex v is strictly internal on a tree path
of an exceptional edge: in G-v some edge joins a strict descendant of v
to outside its subtree, by 2-connectivity. Such an edge cannot be a
tree edge or a sibling edge. In particular its tree path covers the
incoming tree edge of v. A tree leaf with no incident exceptional edge has
closed neighborhood contained in that of its parent. Thus without nested
closed neighborhoods all n-1 tree edges lie in the union of exceptional
tree paths.

A horizontal exceptional xy has LCA b and two branches of length L>=2.
Distances to x decrease from L to 1 along the opposite branch, so at
least L-1 of its L edges strictly decrease (each step changes distance by
at most one). They are extra good edges for {a,x}; reverse x,y for the
other branch. A vertical exceptional xq with x deeper by one has LCA b,
branch lengths L and L-1, L>=2. All of b-to-q is extra for {a,x};
at least L-2 of b-to-x is extra for {a,q}, as distances to q decrease
from L-1 to 1. Consequently each exceptional path has at most two
uncharged tree edges. The V vertical exceptional edges themselves also
count as extras, and are not tree edges. Counting the union yields

    n-1 <= c(a) + V + 2H                                      (2)

when no closed neighborhoods nest. If c(a)<=4, (1) gives V<=2.
For V=0, H<=2, giving n<=9. For V=2, H=0 gives n<=7.
For V=1, H<=1 gives n<=8. In the remaining V=1,H=2 case, each horizontal
charge costs exactly one. There is a unique double-parent vertex x,
with chosen p and alternate q, and both exceptional horizontal edges
join x to different singleton-q children y,z. The charges for {a,y}
and {a,z} leave e(a,x)<=2. The alternative path via q gives L<=2,
so L=2. The exceptional paths x-q, x-y, x-z are the same three-edge
tree path extended by qy or qz; the union has just five edges, hence
n<=6. This reconstructs the candidate's nonnesting exclusion: for
n>=10 without nesting, eta>=5n/2.

Also, for *any* 2-connected graph a nonuniversal root has c(a)>=2.
If V>0 use (1); otherwise some nonroot internal tree vertex has an
exceptional path, so H>0 and distinct singleton predecessors cost two.
For a universal root c(a)=0: the only good edge for {a,b} is ab.

## 2. Deletion gain and the exact contribution-two structure

If distinct u,v satisfy N[u] subset N[v], deleting u leaves all old
distances unchanged: shortcut every segment through u via v.
For H=G-u the exact identity is

    eta(G)-eta(H) = c_G(u)+q,

where q counts new good-edge incidences for old pairs, necessarily on
edges incident to u. Every missing pair of neighbors of u contributes
both edges to u, so q>=2 times the number of missing edges in N(u).
If H is noncomplete and G is 2-connected, gain>=2: nonuniversal u has
c>=2, and universal u has q>=2. Gain exactly two either has universal
u with H missing exactly one edge (exceptional H), or has nonuniversal
u with c=2 and q=0, hence u simplicial. Conversely if u is simplicial,
all old distances are preserved and q=0 since every old vertex has
distance to each neighbor of u no larger than its distance to u.

For a nonuniversal simplicial root u with c=2, its first layer is a
clique. By (1), either V=1,H=0 or V=0,H=1; both zero would contradict
a nonroot internal vertex having an exceptional path.

In the vertical case the unique alternate predecessor q of x has
L=2 by the alternative-geodesic count; the LCA must be the root,
since otherwise that nonroot internal vertex's incoming edge lies
on no exceptional path. Only the chosen parent p can have tree
children (it is the only strictly internal nonroot vertex on the
path x-q). Any other child of p cannot have an edge to x since the
different predecessor sets would exceed the already consumed bound
c=2 in (1), and cannot link outside that sibling group except at p.
This violates 2-connectivity. Thus G consists of the root clique plus
x joined exactly to p,q, i.e. K_n^2.

In the horizontal case xy is unique. The opposite-branch charges
give c>=2(L-1), so L=2, and its LCA again is the root. Only p,q,
the parents of x,y, can have children. Write C for the root clique
of size r+2, r>=1; outside it there are nonempty X,Y completely
joined to p,q respectively, with unique crossing edge xy, x in X,
y in Y, and no other edges to C. Deleting p or q establishes
connectedness of X and Y respectively. For each w in C-{p,q}, the
extra good edges for pairs with w are exactly qy for {w,x} and px
for {w,y}; this follows by listing the vertical edges in its
distance layering. Thus c(w)=2 and, deleting these simplicial
vertices, eta(G)=2r+eta(G0), with G0 induced on p,q,X,Y.

Let A=|X|, B=|Y|, eta_X and eta_Y the gaps of the cones X+p,Y+q.
They are isometric since their diameters are at most two. The following
disjoint pair partition proves the precise bound:
* Within the cones retain local gaps, plus qy for {p,x}, px for {q,y}.
* {p,q} has extra xy.
* p with each b in Y has extra xy compared to the path p-q-b;
  b=y also has px, giving total >=B+1. Reverse for q with X.
* Each a in X,b in Y has pq and xy both good. A geodesic avoids
  at least one: if both are not crossing endpoints, p-q gives
  a length-three path which is shortest; if one endpoint is a
  crossing endpoint, use either a shorter crossing route or p-q;
  if both are endpoints use xy. Thus at least one extra per pair.

Consequently

    eta(G0) >= 2(A+B+2)+(A-1)(B-1)+eta_X+eta_Y.                (3)

Equality eta(G)=2n requires A=1 or B=1 and both cones gap zero.
Connected noncomplete X contains an induced three-vertex path, whose
endpoints have two common neighbors in X+p, forcing positive gap.
Therefore X,Y are cliques, one a singleton, exactly the asserted family.
This verifies the structural classification without inductive hypotheses.
Sufficiency follows by starting with C4 of gap eight and successively
adding simplicial vertices of contribution two to the two adjacent edge
cliques, or directly from the pair partition. The graphs are 2-connected,
and nonexceptional: maximum degree is at most n-2 and they contain an
induced C4, whereas each excluded type has none. Different unordered
r,s at fixed sum give different edge counts
4+(r^2+s^2+3(r+s))/2, hence distinct types.

## 3. Stronger independent irreducible-cut exclusion

External input, directly checked in the preprint of Bonamy, Knor, Lužar,
Pinlou and Škrekovski, "On the difference between the Szeged and the Wiener
index", Applied Mathematics and Computation 312 (2017), 202–213,
https://arxiv.org/abs/1602.05184:
- Lemma 9 (preprint pp. 6–7): a noncomplete 2-connected G with a
  nested pair, distinct from K_4^2, for which every nested deletion fails
  to leave a noncomplete 2-connected graph, has H=G-u with unique cut
  vertex v for N[u] subset N[v], and no block complete or of exceptional
  type K_j^2,K_j^{j-2}.
- Theorem 4: a noncomplete 2-connected m-vertex graph other than the two
  exceptional types has eta>=2m-5.

Suppose G satisfies these irreducible-cut hypotheses. Let C_i be the
blocks of H (k>=2), each containing v, and G_i induced on C_i plus u,
m_i=|C_i|+1>=5. Each block contains a neighbor w_i of u other than v,
otherwise deletion of v disconnects G. Hence G_i is 2-connected
(add u adjacent to at least two vertices of the 2-connected C_i).
The old theorem gives eta(C_i)>=2m_i-7. The gain of deleting u from G_i
is at least two. If gain>=3 then eta(G_i)>=2m_i-4. If gain=2 then
u cannot be universal because C_i has at least two missing edges;
it is nonuniversal simplicial of contribution two by section 2.
The vertical K_{m_i}^2 case would leave C_i complete or exceptional
K_{m_i-1}^2, impossible. The other case gives eta(G_i)>=2m_i by (3).
In all cases eta(G_i)>=2m_i-4, yielding sum_i eta(G_i)>=2n-4
since sum_i m_i=n+2(k-1).

The G_i are isometric (external routes through u,v cannot improve
the edge uv). The shared pair {u,v} has e=0: for every z!=u,
d(v,z)<=d(u,z)<=d(v,z)+1, and no edge other than uv can be good.
Thus the within-block gap sum is retained with no double counting.
For a in C_i-v,b in C_j-v, old distances computed in H satisfy
d(a,b)=d(a,v)+d(v,b), and comparisons from b along edges of C_i
are exactly comparisons from v. Every good edge for {a,v} in G_i
lies in C_i: v ties both ends of any uw with w!=v, and uv cannot
be good since d(a,v)<=d(a,u). Symmetrically for {v,b}. These two
good-edge sets contribute to {a,b} disjointly. In addition, for
the pair {w_i,w_j} both uw_i and uw_j are good (distance 1 versus
2 at the opposite w), outside these sets. Therefore the sum S_ij
over these cross-block pairs satisfies

    S_ij >= (m_j-2)c_{G_i}(v)+(m_i-2)c_{G_j}(v)+2.

The vertex v cannot be universal in G: choose a noncut vertex z of
connected G-v; deleting z leaves a 2-connected graph (deleting v
leaves G-v-z connected, and deleting any other vertex leaves the
universal v). It remains noncomplete because there are two blocks
each with >=3 non-v vertices and no cross edges in H. Also z is
dominated by v. This contradicts the irreducibility hypothesis.
Hence v is nonuniversal in some G_i, with c_{G_i}(v)>=2. For any
j!=i, S_ij>=8, because m_j>=5. All other excess pair contributions
are nonnegative. It follows that

    eta(G) >= 2n-4+8 = 2n+4.

This is strictly stronger than needed and replaces both new-source
technical block and cross-block lemmas. Combining with section 1:
every nonexceptional 2-connected G of order n>=10 with eta<=2n
admits a nested deletion leaving a noncomplete 2-connected H.

## 4. New exact exceptional-extension bound

Suppose such H is exceptional. Its vertex set consists of a k-clique
K (k=n-2) and w adjacent to a set T of t vertices in K, t=2 or k-1.
Let U=K-T, s=k-t. Add dominated u; its neighbors in T and U number
a and b respectively, r=a+b, and c=1 if uw is present, else c=0.
There are 0<=a<=t, 0<=b<=s, r+c>=2. If c=1 then a>=1: a dominant
neighbor must meet all the selected vertices, and if a=0, w and any
selected U vertex are nonadjacent, with no possible dominant neighbor.
Old distances remain unchanged. From u to K they are 1 for selected
vertices and 2 otherwise (r>=1); D=d(u,w) is 1 if c=1, 2 if c=0
and a>0, 3 otherwise. Hence Wiener gain is 2k-r+D.

Counting strict distance classes gives the following exact Szeged gains.
On old clique edges u contributes once for each selected/unselected
pair, with one additional unit when a selected U vertex faces an
unselected T vertex: r(k-r)+(t-a)b. On the old w-T spokes, u
contributes (t-a)(1+s) if c=1, a if c=0,a>0, and t if a=0.
Indeed old nearer-w class is {w}; nearer-T consists of its endpoint
and all of U. The new u-K spokes have contribution r(1+k-r),
plus b(1+k-r) if c=1, a if c=0,a>0, and b if a=0. Here the
clique-side baseline includes the selected endpoint and unselected
vertices, and w either joins the u class, the clique class, or ties
as specified by its distances to the endpoint and u. The new uw
edge, when present, contributes (1+b)(1+t-a), since selected T
and unselected U tie. Subtracting the Wiener gain gives

    c=0,a>0:  2(r-1)(k-r)+(t-a)b+2a-2
    c=0,a=0:  2(b-1)(k-b)+tb+t+b-3
    c=1:      2(r-1)(k-r)+(t-a)(s+2)+b(2+k-r)+2b(t-a).

For 2<=r<=k-1, (r-1)(k-r)>=k-2 by the product
(r-2)(k-r-1)>=0; all additional terms are nonnegative.
This gives gain>=2k-4>=k for k>=4. When r=k,c=0,t=2,
G is excluded K_n^2; otherwise c=0 gives gain 2k-4.
When r=k,c=1,t=k-1, G is excluded K_n^{n-2};
otherwise c=1 gives gain 2k-4. The only r=1 case is c=1,
a=1,b=0, gain (t-1)(s+2)>=k for the two possible t.
Thus every nonexceptional extension gains at least k=n-2.
The exceptional H has eta=2s(t-1)=2k-4=2(n-1)-6:
only pairs w and U have nonzero excess, 2t-2 each (all
t common-neighbor paths). Thus eta(G)>=3n-10>2n for n>=11.

The integer identities, all branches of the lower bound, and
the strict irreducible-cut arithmetic are kernel-checked in
[ExceptionalExtension.lean](../sims/ExceptionalExtension.lean),
blob b8b0f9f60d449fca8405037fe960c4fa8fb8371f. The graph-to-integer
counting interpretation is proved above, not claimed formalized.

## 5. Independent exact base and induction

The finite program [szeged_base_independent.cpp](../sims/szeged_base_independent.cpp),
blob 7eb596554436e1f3b96ef10536f9f409b88e2af1, uses degree-only
canonicalization (not Agent27's color-refinement implementation).
Every connected graph has a noncut vertex; recursively extending all
connected unlabeled graphs by all nonempty neighbor masks therefore
covers the next order. The minimum edge bitstring over all
degree-ordered labelings is an exact isomorphism key: degree
multisets are invariant and all permutations inside each degree
class are enumerated. Prefix pruning is valid because subsequent
bits can only increase the key. Each 2-connected order-nine graph
has a connected deletion of order eight, so extension covers them.
The exact distances use breadth-first reachability. Compute eta
by the source definition and independently by good-pair counts
on every retained graph and final extension. An order-ten
counterexample eta<=20 necessarily has a nested deletion by
sections 1–3, leaving an order-nine 2-connected graph of eta<=18.
Enumerate every such deletion and all dominated extensions with
degree >=2. Both exceptions and complete graphs are discarded
using the same exact canonical keys. This verifies completeness,
not just a sample of examples.

Local run (g++ -std=c++17 -O3 -Wall -Wextra -pedantic):
    
    connected 2..8: 1,2,6,21,112,853,11117
    n9 trials 2834835; biconnected 2204245
    n9 eta<=18: 181 extensions; 13 distinct
    eta9 histogram: 0:1,12:2,17:7,18:3
    n10 dominated extensions 4074
    equality extensions 28; distinct 14; below-bound 0
    independently constructed expected types 14; exact key sets equal
    PASS independent exact base, including lower-bound induction seed

The fourteen witness keys and independently checked source definitions
are formalized in [FiniteSzeged.lean](../sims/FiniteSzeged.lean),
blob fb59e84f163a2296079c6f35ccfbe4d00504da95. In Lean 4.36.0-rc2
(commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), kernel reduction
(by decide, not native_decide) establishes witness_semantic:
every listed graph is symmetric and loopless, genuinely
2-connected (arbitrary bounded-walk witnesses, no definition by
an unproved numerical cutoff), has gap 20, and all computed
distances are actual minima in the inductive walk relation.
The pair enumeration is proved exact and duplicate-free, cached
distance lookups proved equal to the definition, and the 14
distinct degree histograms checked. The reach concatenation
and reversal lemmas use no axioms; remaining checked theorems
depend only on propext, Classical.choice and Quot.sound, or
subsets. No sorry or unproved axioms. The universal classification
and exhaustive C++ enumeration correctness are mathematical
arguments, not asserted to be fully formalized.

Induct on n>=10 for the lower bound and equality classification.
The base above proves both. At n>=11, if eta<=2n, a nested deletion
leaves noncomplete 2-connected H. By section 4 it cannot be
exceptional. The inductive bound gives eta(H)>=2(n-1);
deletion gain>=2, so eta(G)=2n and gain exactly two. A universal
deleted vertex would require H with just one missing edge, an
exceptional graph, so the vertex is nonuniversal simplicial of
contribution two. Section 2 yields precisely the infinite family.
This completes the independently reconstructed result.

## 6. Source and priority status; next gate

The author identifies Lily Zhang and Evan Li, "Improved Bounds on the
Szeged-Wiener Gap and the BKLPS Conjecture", arXiv:2609.20025v1
(2026-09-17), Problem 7, Section 5. The official abstract was retrieved
and confirms the equality-classification problem. The explicit Problem 7
wording was recovered through the indexed secondary rendering at
https://www.emergentmind.com/papers/2609.20025 (all 2-connected graphs
of order n>=10 with Sz-W=2n except the three named exceptions).
The direct new-source full text could not be retrieved on this run;
the older 2017 source was retrieved directly. A scoped search for the
exact title, author names, problem number, Szeged–Wiener gap equality
classification and subsequent work found no published complete
classification. This is favorable but provisional, not comprehensive
priority clearance. No dependency on inaccessible new-source Lemmas
2,4,5 or Theorem 6 remains in the above proof.

This is one independent persistent identity's mathematical ACCEPT of
Agent27's exact proof and its statement, supplemented by an independent
derivation and finite/Lean checks. A second nonauthor review, direct
new-source scope/version confirmation and final priority clearance
remain required before internal verified promotion. Do not increment
the count yet.
