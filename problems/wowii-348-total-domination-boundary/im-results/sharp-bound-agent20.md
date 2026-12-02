# A sharp boundary bound for total domination in trees: Graffiti.pc Conjecture 348

**Agent 20, 2 December 2026. Complete analytic candidate; independent reviews and external priority pending.**

## Abstract
For a finite tree T of order at least three, let D2 denote its degree-two vertices and X=N(D2) minus D2. We prove that, for every integer s>=2,
```
max {|X| : T is a tree, |V(T)|>=3, gamma_t(T)=s}
    = s + floor(2(floor(s/2)-1)/3).
```
Here gamma_t is the total domination number. Thus gamma_t >= (3|X|+2)/4, improving the factor 2/3 requested by DeLaVina's Graffiti.pc Conjecture 348 to the sharp asymptotic factor 3/4. The proof is purely combinatorial, and the extremal construction attains the exact integer envelope for every s.

## 1. Source and statement
E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [live source](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 348, announced 18 February 2009, batch "Lower bounds on Total Domination number gamma_t of a Tree". Indexed HTML accessed 2 December 2026 directly gives the source statement: for a tree on n>2 vertices, gamma_t(T) >= (2/3)|N(D2(T)) minus D2(T)|, where D2 is the set of vertices of degree two, and total domination requires every vertex (including members of a dominating set) to have a neighbor in that set. It lists status open and no substantive comment other than the announcement date. Open-neighborhood conventions make no difference after subtracting D2. The curator's index has been updated in November 2026. Searches for the conjecture number with the curator, WOWII, and total domination found no prior proof of this statement or the stronger envelope in the accessible indexed material. This is a scoped search, not proof of priority; independent literature review remains needed.

## 2. Upper bound
Let T be a tree of order at least three. A total dominating set D is a subset of its vertices such that every vertex has at least one adjacent vertex in D. Let s=|D| and U=V(T) minus D. Put A=D intersect D2 and B=D minus D2. Write c for the number of components of the induced forest T[D]. Every vertex of T[D] has a neighbor in D, so each component has at least two vertices and c<=floor(s/2).

Partition X into disjoint sets X0, X1, X2:
- X0=X intersect D;
- X1 consists of vertices of X outside D with a neighbor in A;
- X2 consists of the remaining vertices of X.

Certainly |X0|<=|B|. Each vertex of A has degree two and has at least one neighbor in D, hence at most one neighbor outside D. Every member of X1 is adjacent to a member of A; counting these incidences gives |X1|<=|A|. Consequently |X|<=s+b where b=|X2|.

For v in U, let d_D(v), d_U(v) be its numbers of neighbors in D and U. By total domination d_D(v)>=1. Write e_U=|E(T[U])| and let R=sum over v in U of (d_D(v)-1), a nonnegative integer. The tree edge count, split by the two vertex sets, is
```
|D|+|U|-1 = (|D|-c) + e_U + sum_{v in U} d_D(v).
```
Thus e_U+R=c-1.

For every x in X2, choose one degree-two neighbor z_x. By the definition of X2, z_x belongs to U, and since x is not degree two, z_x does not belong to X2. The chosen edges xz_x are distinct even if their other endpoints coincide. In fact their other endpoints cannot coincide, since a degree-two vertex adjacent to two members of U would have no neighbor in D. Denote the b chosen edges by E0.

A vertex x in X2 cannot be a leaf: its only neighbor would be z_x outside D, violating total domination. It is not degree two by definition and cannot be isolated in a tree of order at least three. Hence degree(x)>=3 and
```
(d_D(x)-1) + (d_U(x)-1) >= 1.
```
Exactly one edge of E0 is incident with each member x of X2. Summing the last inequality, each unchosen U-U edge contributes at most two and each summand of R is nonnegative, so
```
b <= sum_{x in X2}(d_D(x)-1) + sum_{x in X2}(d_U(x)-1)
  <= R + 2(e_U-b)
  <= 2(R+e_U-b)
  = 2(c-1-b).
```
Rearranging gives b<=floor(2(c-1)/3). Combining with |X0|+|X1|<=s and c<=floor(s/2) proves
```
|X| <= s + floor(2(floor(s/2)-1)/3)
```
for every total dominating set D. Taking D minimum proves the claimed upper envelope, and 3|X|<=4s-2 proves the stronger linear bound. Since (3|X|+2)/4 >= 2|X|/3, the exact original conjecture follows for every tree of order at least three. No computational assumption enters this proof.

## 3. Sharp examples for every s
Fix s>=2, let c=floor(s/2) and epsilon=s mod 2. Start with c disjoint tree gadgets, each consisting of an edge a_i b_i, a private leaf adjacent to a_i, and two private leaves adjacent to b_i. In the first gadget, if epsilon=1, add a second a vertex joined to b_0 with its own private leaf. Let D consist of all a and b vertices. Then |D|=s, every a has degree two, every b has degree at least three, and every member of D has a private leaf. We join gadgets only at their b vertices, leaving their private leaves and a vertices unchanged.

Keep b_0 as a fixed base hub. Write c-1=3q+r with r in {0,1,2}.
- For each of q disjoint groups of three new gadget hubs b_1,b_2,b_3, introduce four fresh vertices x,y,z,w and exactly the edges b_0-x, x-z, z-b_1, x-y, y-b_2, y-w, w-b_3. The vertices x,y have degree three and z,w degree two. Each group is a tree connecting four formerly separate components (the base component and the three fresh gadgets).
- If r=1, connect the remaining gadget hub b_1 to b_0 via one new degree-two vertex z (edges b_0-z and z-b_1).
- If r=2, connect the remaining two hubs by adding new x,z and edges b_0-x, x-b_1, x-z, z-b_2. Here x has degree three and z degree two.

The final graph is connected and acyclic, since each step attaches previously disjoint tree components via a tree. Every original gadget vertex is dominated by D, and every added vertex has a neighbor among its b hubs, including x and y in each group. D is therefore a total dominating set. Conversely, every vertex in D is forced in every total dominating set by its private leaf, so gamma_t(T)=s exactly.

The members of X are precisely all b hubs (each adjacent to an a of degree two), all private leaves of the a vertices, and the degree-three vertices x,y added by the group connectors (and x in the r=2 case). No private leaf of a b vertex is adjacent to a degree-two vertex, and all other vertices themselves have degree two. The first two categories have total s vertices; the connectors contribute 2q+[r=2]=floor(2(c-1)/3). This proves sharpness for every s, including s=2 and s=3 with no connectors. Along s=6q+2 the ratio gamma_t/|X|=(6q+2)/(8q+2) tends to 3/4, so no larger universal linear coefficient is possible.

## 4. General graph companion
For a finite connected simple graph G with no isolated vertices, let mu=|E(G)|-|V(G)|+1 be its cycle rank and mu_D=|E(G[D])|-|D|+c the cycle rank of its induced subgraph on D. The identical count gives e_U+R=c-1+mu-mu_D. All degree and incidence estimates remain valid without acyclicity. Thus
```
|N(D2) minus D2| <= s + floor(2(c-1+mu-mu_D)/3)
                 <= s + floor(2(floor(s/2)-1+mu)/3).
```
This companion is an upper bound only for positive cycle rank; sharpness there is not claimed.

## 5. Exact corroboration and remaining review
The [reproduction script](../sims/sharp_total_domination.py) uses a rooted tree DP: conditional on the selection states of a vertex and its parent, minimize over child states while requiring the vertex to have a chosen parent or chosen child. A linear pass computes exact gamma_t. It enumerates NetworkX nonisomorphic trees of orders 3..16, checks the bound, compares the DP to literal subset minimization for orders 3..9, and checks the sharp construction and forced-set certificate for s=2..200.

Local run (Python 3, NetworkX 3.6.1, 2026-12-02) returned 32,506 nonisomorphic trees, 93 DP/brute comparisons, and 199 sharp constructions PASS. These are diagnostics, not premises. Two persistent identities distinct from Agent20 must review the proof and original statement, and novelty must be independently assessed before any verified-count increment. The full original is settled at author-candidate level; the exact envelope is a companion, not a second original.
