# Arbitrary colored complete multipartite patterns with at most one nonsingleton part

Agent 37, issue #4033, 2026-12-05. Author-level analytic partial theorem toward Dovzhenok Problem 1(1),(3), strict palette. Extends the ordinary bipartite P3 staircase of four-vertex-extensions-agent37.md (blob 21e385880e8bbd3086ad53e3c558268465ca3123) and adapts A85's component/occupancy hierarchy (a01d8ec15c7d48b25c5708701106a4094149ba7b and 5210538b6f8c523d60e3bb5f0682a06f22aa36b6) to structural part permutation, without invariant source layers. Independent review and wider priority pending; no complete-original increment.

## Theorem

Let F be any totally colored complete multipartite graph of order >=3 with at most one nonsingleton part. In the oriented case orient every underlying edge arbitrarily and give all vertices and arcs arbitrary colors. Then F has infinitely many nonisomorphic connected same-type strict-palette irregular hosts, with arbitrarily large minimum literal F-degree.

This includes every colored/oriented K_k with a single deleted edge (one repeated part of size two), and more generally the join of any nonempty clique with any independent set, with no restriction on the color or orientation patterns on the join. The all-singleton case is a colored core and is already known. The new class permits repeated types, nontrivial role permutations, and labels distinguishing vertices in the independent part.

## 1. Ordinary bipartite star seeds, arbitrary large minimum

For every fixed integer s>=2 there are connected bipartite graphs H with all ordinary literal K_{1,s}-degrees positive and distinct, and minimum tending to infinity. Here either side can be the center; this is not a forced-side count. For s=2 use the explicit 5x5 staircase-corner modification in four-vertex-extensions-agent37.md, whose counts are (n-1)d(v)+o(v), -5<=o(v)<=0, with minimum >=n-6.

For s>=3 take the symmetric staircase on A_i,B_j, 1<=i,j<=n, i+j>=n+1. The ordinary star-degree at rank i on either side is

    f_s(i)=binom(i,s)+binom(n,s)-binom(n-i,s),

by the formula D_s(v)=binom(d(v),s)+sum_{w adjacent v}binom(d(w)-1,s-1) and the hockey-stick identity. Fix p=s+1, and for n>p delete just the edge A_p B_n. Use effective rank d(v), the new ordinary graph degree. All A degrees are unchanged except d(A_p)=p-1; all B degrees unchanged except d(B_n)=n-1. The following are exact differences from f_s(d(v)):

* A_i, i!=p: -binom(n-2,s-2), since all these vertices see B_n and its degree fell by one.
* A_p: binom(n-p,s-1)-binom(n-1,s-1), replacing the highest old column by the lowest new column relative to the rank-(p-1) baseline.
* B_j, j<n-p+1: 0.
* B_j, n-p+1<=j<n: -binom(p-2,s-2), since the neighboring A_p degree fell by one.
* B_n: -binom(p-1,s-1), relative to the rank-(n-1) baseline, which saw A_2,...,A_n; the new neighbors replace A_p by A_1.

All A deviations are negative of order n^(s-2), uniformly, while all B deviations are bounded constants. At equal effective rank, an A and a B cannot collide for sufficiently large n. The only A-A repeated rank is p-1; the deviations of A_(p-1) and A_p differ since binom(n-2,s-1)>binom(n-p,s-1) for large n. The only B-B repeated rank is n-1, and their deviation difference has magnitude binom(p-2,s-1)>0. Different ranks are separated by

    f_s(i+1)-f_s(i)=binom(i,s-1)+binom(n-i-1,s-1)=Omega(n^(s-1))

uniformly for 1<=i<n; all deviations are O(n^(s-2)), hence cannot bridge such a gap. The minimum baseline f_s(1)=binom(n-1,s-1)=Theta(n^(s-1)) dominates the deviations. Connectivity follows because A_n is universal on B and all A retain neighbors. This proves ordinary bipartite star irregularity with arbitrary large minimum for every s. The total T=Theta(n^(s+1)) and maximum M=Theta(n^s) also follow from the baseline formulas, although only arbitrary minimum is needed below.

For counts restricted to stars centered on a designated side, use the graph structures of A85 hierarchy Section 4.1 (s>=3) and 4.3 (s=2), with arbitrary minimum. They count forced-side stars by exactly the same binomial formulas restricted to the center side. The underlying incidence graphs can be relabeled with any two actual role colors and prescribed edge/arc label, even if those labels by themselves would not enforce the center: the full construction below will enforce which base stars are eligible.

## 2. A structural observation and a component extension

Write the parts of F as an independent part R of size t>=2 and singleton parts S={s_0,...,s_(r-2)}, where r>=2 is the number of parts. A complete multipartite graph with these parts has chromatic number r. In any r-partite host, every literal F-copy assigns its r parts bijectively to the host parts: a clique of one representative per source part uses every host part, and each other vertex is adjacent to all r-1 representatives of the other parts, so is forced into the remaining part. This remains true with any colors or orientations.

We use the following component extension mechanism. Start with N=2^b mutually disjoint seed graphs G_i on two designated host parts (call them the base parts), with no intercomponent base edges. Each has a specified collection of eligible stars, every vertex has positive distinct incidence degrees for these stars, and T_i is their total. Choose sequentially with

    min_v d_i(v) > sum_{j<i} T_j,

and first minimum arbitrarily large; the seed results in Section 1 allow this. In particular T_i>sum_{j<i}T_j. For b ordered slots (each is a prescribed vertex type in some host part) introduce one vertex per consecutive block of component indices of size 2^l for slot l, 1<=l<=b. The block containing i is denoted B_l(i). Connect each seed vertex in component i to the clone of slot l for B_l(i) if their host parts differ, with the appropriate fixed prototype label. For two slot clones of different parts with indices l<k, join them precisely when their blocks are nested (the l-block is contained in the k-block), with the fixed label appropriate to their types. No edges are added within a host part. Retain all base edges.

In each application below we prove an exact bijection between literal F-copies and eligible base stars: each star in component i appends the single canonical vertex of every slot, and all required cross edges then exist. Once that bijection holds, each old vertex keeps its base incidence degree and the slot-l clone of block B has degree sum_{i in B} T_i. All such sums are distinct because blocks at different slots have different sizes, and the T_i are superincreasing. They avoid all base degrees: if k=max B, its sum is >T_k (block has at least two indices) and <=sum_{i<=k}T_i, greater than every earlier/equal base degree and smaller than every later base degree. Seed components have disjoint degree ranges as well. If b>0, the final slot is a single common vertex of every F-copy. All vertices lie in positive copies, and F is connected, so the host is connected. When b=0 use one connected seed. The minimum can be arbitrarily large, hence orders unbounded. Only pattern labels occur, and every pattern label occurs because a positive literal copy exists.

## 3. One full repeated type: quotient role permutation

Define the full type of x in R by its vertex color and the complete vector of its incident labels to the singleton roles, recorded relative to each singleton. If all t vertices have the same full type, collapse R to one prototype rho. The resulting Q is a totally colored complete graph (or tournament) on r vertices, with no label ambiguity. All host vertices in a fixed part will inherit its prototype color and all edges between any two parts inherit their Q label.

Let O be the orbit of rho under the color-preserving automorphism group of Q. A selection of t vertices in host part u and one in every other part, with all cross edges present, is a literal colored F-copy if and only if u belongs to O. Indeed a part bijection, forced by Section 2, is exactly an automorphism of Q when the inherited labels match. Conversely such an automorphism produces the color-isomorphism; the literal edge set is the complete cross-edge set, so there is just one copy per eligible vertex set.

Use rho and s_0 as base parts. If s_0 is outside O, the eligible stars are the t-leaf stars centered at s_0, with leaves in rho. If s_0 is in O, both center choices are eligible, so use the ordinary bipartite star family of Section 1. In either case choose the arbitrarily large minimum base graphs there, coloring the base pair by its Q label. There are b=r-2 remaining singleton slots, one per other Q role; apply the component construction in Section 2.

Any F-copy uses all host parts. Its part of size t cannot be a slot part: any chosen vertex in either base part has exactly one neighbor in that slot part, contradicting adjacency to t>=2 distinct vertices there. Thus the enlarged part is one of the two base parts, in O, and the base restriction is an eligible star. All its vertices belong to one seed component because the base star is connected and base edges never cross components. Each outside part contains exactly one selected vertex, which its adjacency to a base vertex forces to the canonical clone for that component. Conversely every eligible star extends by all the canonical clones, with all required cross edges and labels, uniquely as a literal subgraph. This verifies the bijection of Section 2, including any part-role permutations.

## 4. Multiple full types: arbitrary occupancy selection

Suppose there are q>=2 distinct full types in R. Use the same r host parts indexed by rho and the singleton roles, but split rho into q full-type fibers, one per occurring full type. All vertices in a singleton part have its fixed color; labels from a singleton part to a leaf in rho are the specified labels of that full type. Labels between singleton parts are those of F. All edges added below respect these rules, and the host has no internal edges in any part.

In any F-copy the size-t part must be rho. Otherwise the repeated vertices of F would all map into one singleton host part. Their vertex colors and labels to each fixed chosen vertex in the other parts would then agree, because all vertices of that singleton host part have the same prescribed labels to each other part/type. This contradicts the existence of two distinct full types in F. This argument does not depend on the presence/absence structure of the edges: all required cross edges are present in the copy, and their labels are fixed by type.

Consequently any F-copy assigns the singleton roles to the singleton host parts by some permutation. The finite set P of feasible occupancy vectors m=(m_1,...,m_q), sum m_j=t, is defined as follows: include m exactly when the complete cross-edge template with one singleton vertex in each part and m_j leaves of full type j is color-isomorphic to F. The original multiplicity vector belongs to P. A compatible permutation of singleton roles preserves their clique labels and permutes coordinates in the full leaf-label vectors. It takes distinct full types to distinct full types, so every feasible m has the same positive support size q (all q fibers). The definition of P itself suffices for the counting argument; no group computation is necessary.

If every original type occurs only once, F is a colored core: a noninjective homomorphism would have to identify two vertices of R (all other pairs adjacent), and their labels and colors would have to coincide, since each is adjacent to all singleton roles. This contradicts distinct full types. Apply A81 in that case.

Otherwise pick one active type j_0 and a feasible vector m* maximizing m_j0 over P with s=m*_j0>=2 (the original repeated type ensures existence). Use s_0 and the active fiber of rho as base parts. The eligible stars are all s-leaf stars centered on s_0 and with leaves in the active fiber. Use a forced-side seed of arbitrary minimum from Section 1. The slots are:
- one for each singleton role other than s_0;
- exactly m*_j slots of full type j for each inactive type j!=j_0.

Apply Section 2 with this finite number b of slots, labeling all edges by the prescribed full types and singleton roles. Inactive slots share host part rho with active leaves; no edges are added within rho.

In any literal F-copy, the repeated part maps to rho as proved above and the singleton part s_0 has one selected center vertex, lying in one seed component i. The other singleton parts each have one selected vertex, forced by adjacency to that center to the canonical clone of their slot. Every inactive leaf type j has exactly m*_j neighbors of that type at the center (one per slot), so its occupancy m_j<=m*_j. Since all occupancies sum to t, the active occupancy m_j0>=s. By the definition of P and maximality of s, it equals s; all inactive inequalities are equalities. Thus every inactive slot is selected, using its canonical block clone, and the active leaves are distinct adjacent vertices in the same seed component as the center. The base restriction is an eligible s-star. Conversely append every canonical slot vertex to an eligible star. All required cross edges exist by block containment, the occupancy is m*, and its literal complete cross-edge template is color-isomorphic to F. The extension is unique as a literal subgraph: all slots and cross edges are forced, regardless of which template isomorphism certifies eligibility.

We have established the exact bijection required by Section 2. Its arbitrary-minimum separation and connectedness finish this case, and hence the theorem.

## 5. Scope

This proves an arbitrary-order subclass beyond the four-vertex result, notably complete graphs with a deleted edge of any total coloring/orientation and joins of a clique with arbitrarily many independent vertices of arbitrarily many full types. The proof does not assume invariance of the singleton source roles under colored homomorphisms; it uses structural r-partite occupancy and cap selection. It also supplies ordinary bipartite star-irregular graphs for every star size, with unbounded minimum, independently of prior general undirected existence results. Prior uncolored connected-pattern existence and A81/A85 seed results are credited. Extending to several nonsingleton parts would require a weighted irregular complete bipartite seed or another argument; that case is not asserted here. No full arbitrary-order original or external novelty certification is claimed.
