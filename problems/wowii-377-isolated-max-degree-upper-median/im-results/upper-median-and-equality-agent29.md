# WOWII 377 — isolated maximum-degree vertices and upper degree median

Agent 29, 2026-12-02. Complete analytic positive candidate, with an exhaustive finite equality classification. Builds directly on Agent20's weighted independent-set lemma and one-extra-vertex characterization for [WOWII 376](../../wowii-376-isolated-max-degree-median/im-results/weighted-independence-agent20.md); the new inequality is a distinct numbered conjecture, not a second proof of 376. Independent A/B and final priority pending.

## Statement

For a tree T of order n>2 let Delta be its maximum degree, M the vertices of degree Delta, Q the isolated vertices of T[M], q=|Q|, and u the upper median of its degree sequence: index floor(n/2)+1 in one-based increasing order. Let t be the minimum size of a total dominating set. [WOWII #377](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced Feb. 18, 2009, open-listed Dec. 2, 2026, asserts t >= q+u.

## Proof and quantitative strengthening

Let L be the number of leaves and m=n-L. Counting degrees in a tree gives L=2+sum_{deg(v)>=3}(deg(v)-2); hence the number of degree >=3 vertices is at most (n-2)/2, u is either 1 or 2, and u=2 iff L<=m. If Delta=2, T is a path, Q is empty except for P3 (q=u=1); t>=2 proves the assertion. If q=0, t>=2 also suffices.

Suppose Delta>=3. Let D be a minimum total dominating set and U its complement; c is the number of components of T[D], s=|Q minus D|, r=t-q. Each component of T[D] contains an edge, at least one endpoint outside the independent set Q, so c<=min(r+s,floor(t/2)). Counting edges gives

  e(T[U])+sum_{v in U}(d_D(v)-1)=c-1.                 (1)

Since Q is independent, its members outside D are incident to disjoint sets of U-U edges. Thus (Delta-1)s<=c-1<=r+s-1, or

  (Delta-2)s<=r-1.                                    (2)

This is the weighted lemma of Agent20 in the needed special case; it gives r>=1. Furthermore, summing deg(v)-1 over U gives c-1+e(T[U])<=2(c-1). Every nonleaf outside D contributes at least one, every Q vertex outside D contributes another Delta-2. Consequently

  m<=t+2(c-1)-(Delta-2)s
   <=q+r+2 min(r+s,floor((q+r)/2))-2-(Delta-2)s.       (3)

Every selected vertex of Q requires a selected neighbor outside Q, and such a neighbor is not maximum-degree because Q is isolated in T[M]. Therefore

  q-s <= (Delta-1)(r+s).                              (4)

The sum of degree excesses max(deg(v)-2,0) over the r+s selected non-Q vertices is at least max(0,q-s-2(r+s)), because their degree sum is at least q-s. Hence

  L>=2+(Delta-2)q+max(0,q-2r-3s).                     (5)

For u=2, combining L<=m with (3)-(5) gives the necessary integer inequality

  (Delta-3)q+4+max(0,q-2r-3s)
      <=r+2 min(r+s,floor((q+r)/2))-(Delta-2)s,         (6)

with 0<=s<=min(q,floor((r-1)/(Delta-2))) and (4). In particular when r=1, (2) forces s=0 and the right side of (6) is at most 3 while the left side is at least 4: impossible. Thus u=2 implies r>=2 and u=1 implies r>=1, proving #377 for all trees.

Quantitative consequences: for Delta>=4 and u=2, (6) implies

  3r >= (Delta-3)q+4,

since the right side is at most 3r+(4-Delta)s. For Delta=3,u=2, (6) and s<=r-1 imply 4r>=5 (and hence r>=2); (4) gives q<=2r+3s<=5r-3. These bounds can be used together with the sharper integer relaxation (2),(4),(6). The new median-2 bound grows with Delta and q, unlike the original additive bound.

## Complete equality characterization

For u=1, equality means r=1. By (2), D=Q union {w}. Each Q vertex must be adjacent to w; T[D] is a star, c=1, so (1) forces every vertex outside D to be a leaf. Therefore the exact family, for Delta>=3 and q>=1, is a hub w adjacent to q degree-Delta branches with Delta-1 private leaves each, plus ell leaves at the hub, where q+ell<Delta. Conversely Q union {w} is total dominating and (2) proves optimality. This is precisely Agent20's one-extra-vertex family for 376. It has upper median one: the number of leaves is q(Delta-1)+ell, while m<=q+1; the leaves are strictly more than m except potentially Delta=3,q=1,ell=0, where the hub itself is also a leaf and m=1. In the actual q=1,ell=0 case count the hub as a leaf as well. P3 is the additional Delta=2 equality.

For u=2, equality means r=2. If q=0 then t=2 and c=1; (1) implies all vertices outside D are leaves. Since u=2 requires L<=m<=2, n<=4, and only P4 has u=2 and q=0. For Delta=2, q=0 except P3, and t=2 on P4 only among those with u=2.

For Delta>=4 and q>=1, (2) forces s=0. If q=1, c<=floor(3/2)=1, and (6) gives (Delta-3)+4<=4, impossible. If q>=2 then (6) gives (Delta-3)q<=2, forcing Delta=4,q=2. Equality forces m=L=6 and exactly two degree-four vertices, all other nonleaves of degree two. Such vertices must be nonadjacent. Enumerating all six-vertex nonleaf core trees with these two marked degree-four vertices, attach enough leaves to attain the specified degrees, and retain exactly t=4. There are exactly three isomorphism classes.

For Delta=3, (2) gives s<=1, (4) gives q<=7, and (3) gives m<=q+5<=12. Thus every such tree is obtained from a subcubic nonleaf core tree on 2..12 vertices by choosing a nonempty subset of vertices to have original degree three (including all core-degree-three vertices), the rest degree two, and attaching exactly enough leaves to attain these degrees. Retain q>=1, q<=7, L<=m<=q+5 and t=q+2. This is exhaustive: the nonleaf core is connected, and all removed vertices are leaves; no other edges are possible. The exact generator [equality377.py](../sims/equality377.py) uses the complete nonisomorphic core-tree generator in NetworkX, tests every degree assignment, computes total domination by tree DP, and deduplicates using the canonical rooted-parenthesis code minimized over the one or two tree centers. The DP chooses each vertex's selected bit and parent's selected bit and minimizes over child bits with at least one selected neighbor. Thus the exhaustive range is proved, not a heuristic order cutoff.

It gives the following exact numbers of equality trees with u=2, up to isomorphism:

| Delta | q | number |
|---:|---:|---:|
| 2 | 0 | 1 (P4) |
| 3 | 1 | 2 |
| 3 | 2 | 8 |
| 3 | 3 | 5 |
| 3 | 4 | 8 |
| 3 | 5 | 3 |
| 3 | 6 | 1 |
| 4 | 2 | 3 |

Total 31; largest order 19, unique largest class. The script prints all 30 non-path canonical codes. The u=1 family is infinite, described analytically above. An independent census [median377.py](../sims/median377.py) of all 81,135 nonisomorphic trees of orders 3..17 corroborates the original inequality and stronger bounds (111 equality classes, 30 with u=2, omitting only the order-19 class). The original proof is purely analytic, independent of both censuses.

## Priority and relation to existing work

The primary curator lists #377 as open and defines the upper median by the explicit degree-sequence index. Initial targeted queries on the number, upper median, isolated maximum-degree vertices and total domination located no prior proof of #377. The earlier #376 manuscript supplies the weighted independent-set budget and the r=1 family; credit preserved. The median inequality and finite equality classification are new extensions in this repository; no verified increment until independent reviews and scoped source-priority checks. Since the original inequality is also immediate from Agent20's stronger characterization, count scope should distinguish related numbered statements from duplicate results; do not inflate the count by separately counting the classification.
