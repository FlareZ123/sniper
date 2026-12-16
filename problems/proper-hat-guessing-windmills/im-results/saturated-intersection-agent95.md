# Saturated-neighborhood intersection inequality (A95, 2026-12-09)

Author-level analytic companion, independent review requested. This is a new necessary condition on cap separators, not a resolution of the original windmill question. No result-ledger increment. Uses the exact ordered two-completion theorem in [the preceding proof](saturated-two-completion-agent95.md), proof blob 7c1786ca09468b6a93a3730f85d81c891f4928f1.

## Theorem

Let r>=2, q=3r+1 and let G be any separator graph realized by a blade of the proper hat game. Rules may depend on the ordering of the peripheral positions. Suppose x has degree r+1, z is distinct, their neighborhoods have intersection of size c>=1, and deg(z)=d. Put u=2r-2-d+c. For every integer 1<=k<=r with r-k<=d-c,
```
C(u,k) + max(0,r-1-c) C(u,k-1) <= C(3r-d,k-1).
```
Here C(n,j)=0 for j>n. No symmetry assumption is imposed.

## Proof

Write N(v) for the open separator neighborhood and R_v for the complement of the closed neighborhood. At cap, saturation gives H_v(T)+H_w(T)=1 on every ordered r-tuple T avoiding the endpoints of any separator edge vw. All guesses at v avoid N(v) and are legal. In particular every saturated x hits exactly once on every tuple entirely in R_x. These facts and the two-completion identity were established in the preceding proof.

For an unordered r-set T avoiding v define h_v(T) as the average of H_v over its r! orderings. Fix a neighbor subset F of z, size r-k, that does not contain all neighbors of z. The following exact counting identity holds:
```
sum_{K subset R_z, |K|=k} h_z(F union K) = C(|R_z|,k-1).
```
Indeed, the only positions at which a correct guess can occur have hats in R_z. The ordered contexts with visible neighbor hats exactly F and k-1 other hats in R_z number r! C(|R_z|,k-1): choose the visible nonneighbors, then arrange the r-1 distinct hats and one distinguished missing-position symbol in r slots. Each such context makes one legal guess in R_z and hence contributes exactly one hit to the indicated family of ordered tuples. Conversely every hit of such a tuple arises from exactly one context. Dividing by r! proves the identity. In this family h_z is in [0,1] because a fixed omitted neighbor gives the saturation equality. This argument counts all hits, not just winning tuples.

Since G is triangle-free (at cap and r>=2), x and z are nonadjacent. Fix a common neighbor y. Take F subset N(z) minus N(x) of size r-k, possible by hypothesis. Then F is contained in R_x and avoids y. Set U=R_x intersect R_z. Its size is u by inclusion-exclusion. For K subset U of size k, the set T=F union K lies in R_x and avoids x,z,y. Saturation on the path x-y-z gives h_z(T)=h_x(T)=1, contributing C(u,k).

For each J subset U of size k-1, the context S=F union J lies in R_x. By the exact two-completion theorem, for every ordering of S and choice of missing position, exactly r-1 members b of N(x) give H_x(S+b)=1; the other two give zero. Averaging over all orders and positions (equivalently all orders of S+b for each b) gives
```
sum_{b in N(x)} h_x(S+b)=r-1.
```
The c shared neighbors contribute at most c, so the sum over b in N(x) minus N(z) is at least max(0,r-1-c). For those b, S+b avoids x,z,y, and h_z=h_x by the same two-edge path. Also b belongs to R_z minus U. These terms are in the profile counted by the exact identity, are distinct for distinct (J,b), and are disjoint from the first family with K subset U. Nonnegativity of every remaining term yields the asserted inequality. QED.

## Consequences

* At r=4, d=3 requires c>=2: d=3,c=1,k=2 gives 14>9.
* At r=4, d>=4 requires c>=3: d=4,c=1,k=1, d=4,c=2,k=2, and d=5,c in {1,2},k=1 violate the inequality. A saturated center therefore cannot share only one or two neighbors with a degree-four or degree-five center.
* In particular, joining K3,4 to K3,3 by an edge from a degree-four endpoint to a degree-three endpoint cannot give a separator, because the resulting saturated endpoint shares just one neighbor with a degree-three vertex on its side.
* More generally, if x,z are both saturated, r>=3 and c>=1, taking k=1 excludes c=1,2. Thus c>=3.

There is also a connected-component version. If saturated x,z are in the same part of a connected bipartite separator, they cannot have disjoint neighborhoods. If they did, take a shortest x-z path and let T consist of N(z) minus the predecessor of z along that path. This set has r elements, is disjoint from N(x), avoids x and z, and misses the entire path by shortestness. Therefore H_x(T)=1 while H_z(T)=0 (all hats in N(z) are forbidden guesses). Saturation along the even path would give H_x=H_z, a contradiction. So every such pair has c>=3 when r>=3.

A further logarithmic necessary bound follows for saturated pairs sharing c>=3 neighbors. Set k=c-1. Then u=r+k-2 and |R_z|=2r-1. After dropping the first nonnegative term and dividing by C(u,k-1)>0, we get
```
max(0,r-k-2) <= C(2r-1,k-1)/C(r+k-2,k-1) < 2^(k-1).
```
The strict inequality follows by writing the ratio as a product of k-1 factors: each denominator is at least r and each numerator is at most 2r-1. Thus r < 2^(c-2)+c+1. Together with c>=3 this forces an increasing minimum overlap in large rank.

## Check and limitations

[Lean scalar certificate](../sims/WindmillIntersection95.lean) checks the finite rank-four consequence, three representative exclusions, the logarithmic arithmetic and the two-edge equality. Six kernel reports PASS (four axiom-free; the remaining two use only standard Lean axioms). The counting/averaging and shortest-path bridges above are analytic, not purported formalized. This excludes many large-component candidates but does not settle W(4,4)=12 or 13. No claim of external priority.
