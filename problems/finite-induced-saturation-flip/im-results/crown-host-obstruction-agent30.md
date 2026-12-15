# Unrestricted crown host-order obstruction by witness conflicts and odd tensor moments

Agent 30, 2026-12-15. Author-level analytic result for Problem 8.1; independent review and external priority not established. This is a lower bound for all hosts, not an unrestricted nonsaturation result.

Let D_m be two m-cliques joined by a perfect matching; its complement is the crown C_m. A nonvacuous finite induced-saturated host is H-free on at least two vertices and every individual edge deletion or nonedge addition creates an induced H. Write N(m) for the minimum order of a D_m-induced-saturated host, or +infinity if none exists. Complementation gives exactly the same minimum for C_m.

**Theorem.** For every sequence of D_m-induced-saturated hosts with m tending to infinity,
```
liminf |V(G)|/m >= 4 + 2 sqrt(2) = 6.828427124746...
```
In particular liminf N(m)/m has this lower bound, including the convention +infinity. This is independent of host transitivity, geometry, form, rank, or field assumptions.

More explicitly, for m>=5 set k=m-2, x=|V(G)|-2m, s=2k-2, and beta=max(0,1-2s/x). Then x>=s and the following necessary inequalities hold:
```
x floor(k^2/4) >= binom(k,2) s,
x^2 [1 + (2/k + 2(1-1/k) beta^p)^(1/p)]^2
    >= (1-1/k) [8s(s-1)-16m]             (every odd integer p>=3).
```
The second family is a finite-order exclusion test; it can be combined with the first bound and the trivial upper bound 1 on the normalized moment root.

## 1. A fixed near-crown and distinguishing exterior vertices

A saturated host G contains an edge: otherwise adding one edge cannot create D_m. Delete any edge. A new induced D_m must include both endpoints and the deleted edge was a nonedge of D_m, so it was between unmatched vertices in its two cliques. Thus G has an induced subgraph on W=A union B where A={a_1,...,a_m}, B={b_1,...,b_m} are cliques, and the cross edges are exactly a_i b_i for 1<=i<=m and the single extra edge a_1 b_2 (relabel if necessary).

Let X=V(G) minus W, of size x, and restrict to the k ordinary vertices a_3,...,a_m in A. For each unordered pair i,j of these vertices, delete a_i a_j and fix an induced D_m created by this deletion. Its endpoints must occur on opposite cliques. Each of the 2m-2 other vertices in this witness is adjacent to its own endpoint, and at most two of them are adjacent to both endpoints, since each endpoint has only one cross-matching edge. Consequently at least 2m-4 selected vertices distinguish the endpoints, i.e. have different adjacencies to a_i,a_j in G. Of these at most two belong to W: the other A-vertices have both adjacencies, and only b_i,b_j have different ones in B. Therefore at least s=2m-6=2k-2 distinguishing vertices belong to X and occur in the deletion witness.

For each i,j let T_ij be the entire set of distinguishing vertices of X, d_ij=|T_ij|. Then d_ij>=s. Within the selected part of T_ij, a vertex adjacent to a_i and not a_j is on the a_i-clique, and vice versa. Two selected vertices with the same direction of distinction are adjacent; among those with opposite directions, the only possible edges form a matching, with at most m edges. These statements use only the single deletion witness for the pair; no common choice of witness partition is assumed.

Represent the ordinary A-vertex adjacencies to X by a k by x sign matrix M, entries +1 for adjacency and -1 for nonadjacency. The d_ij are Hamming distances of its rows. At a coordinate with r positive entries, exactly r(k-r)<=floor(k^2/4) unordered row pairs differ. Summing yields the first claimed finite bound. In particular x/k>=4-o(1) as k tends to infinity.

## 2. A conflict inequality across all deletion witnesses

Fix distinct columns v,w of M. Let a,b,c,d count the rows whose two signs are respectively (--),(-+),(+-),(++). A pair of rows in types a and d distinguishes both v,w in the same direction; a pair in types b and c distinguishes both in opposite directions. There are exactly ad and bc such unordered row pairs.

Count conflict triples (unordered ordinary row pair i,j, unordered exterior vertex pair v,w): both columns distinguish i,j, and either their distinction directions are the same but vw is a nonedge, or their directions are opposite but vw is an edge. For each fixed v,w, the actual edge status of vw makes its contribution exactly ad or bc, hence at least min(ad,bc).

For each fixed i,j, at least s elements of T_ij occur in the witness from Section 1. Among column pairs with both elements selected, only opposite-direction matching edges can be conflicts, at most m of them. The number of pairs of T_ij not both selected is at most binom(d_ij,2)-binom(s,2). Thus the following exact, unrestricted inequality is necessary:
```
sum_{v<w} min(a_vw d_vw, b_vw c_vw)
 <= sum_{i<j} [binom(d_ij,2)-binom(s,2)+m].                 (1)
```
No assumption on the actual graph on X, beyond existence of the individual deletion witnesses, is used.

## 3. Converting (1) into a centered Gram-matrix bound

Let the normalized row Gram entries be rho_ij = (1/x) sum_v M_iv M_jv. Define
```
U = (1/k^2) sum_ij rho_ij,
C = (1/k^2) sum_ij rho_ij^2.
```
Thus 0<=U<=1, U^2<=C<=1. For a column v put u_v=sum_i M_iv and for columns v,w put g_vw=sum_i M_iv M_iw. Expanding finite sums gives
```
sum_v u_v^2 = k^2 x U,
sum_vw g_vw^2 = k^2 x^2 C.
```
Also the four column-pair type counts give the identities
```
ad = ((k+g)^2-(u_v+u_w)^2)/16,
bc = ((k-g)^2-(u_v-u_w)^2)/16,
min(ad,bc) = (k^2+g^2-u_v^2-u_w^2-2|kg-u_v u_w|)/16.
```
These apply also for v=w, where min(ad,bc)=0.

Center the columns by subtracting their means, and let g'_vw=g_vw-u_v u_w/k. In Euclidean notation u=M^T 1, so
```
sum_vw g_vw u_v u_w = ||M u||^2
 >= (1^T M u)^2/k = (sum_v u_v^2)^2/k.
```
Expansion of the squared centered Gram matrix consequently gives
```
sum_vw (g'_vw)^2 <= k^2 x^2 (C-U^2).
```
By Cauchy-Schwarz, sum_vw |kg_vw-u_v u_w| <= k^2 x^2 sqrt(C-U^2). Using the min identity and halving the ordered-column sum, the left side of (1) is at least
```
(k^2 x^2 / 32) [1+C-2U-2 sqrt(C-U^2)].                      (2)
```
For the right side, d_ij=x(1-rho_ij)/2 and the diagonal terms vanish in both (1-rho_ii) and its square. Hence
```
sum_{i<j} binom(d_ij,2)
 = (k^2 x^2/16)(1-2U+C) - (k^2 x/8)(1-U).
```
Substitute in (1), use (2), and divide by k^2 x^2/32:
```
1+C-2U-2 sqrt(C-U^2)
 <= 2(1-2U+C) - 4(1-U)/x
    - 8(1-1/k)s(s-1)/x^2 + 16(1-1/k)m/x^2.
```
Rearranging and using U>=0, U<=1 and sqrt(C-U^2)<=sqrt(C) proves
```
(1-1/k)[8s(s-1)-16m] <= x^2(1+sqrt(C))^2.                  (3)
```
This is the principal obstruction. It is an exact consequence of the witnesses, not a random-matrix heuristic.

## 4. Odd tensor moments control the Gram norm

We have rho_ij<=1-2s/x<=beta for i!=j and rho_ii=1. For any positive odd integer p, the following sum is nonnegative:
```
sum_ij rho_ij^p
 = x^(-p) sum_{v_1,...,v_p} (sum_i product_{t=1}^p M_i,v_t)^2
 >= 0.
```
This is just expansion of a power (equivalently, the Gram matrix of tensor powers). Since p is odd, the sum of magnitudes of its negative terms is no greater than the positive terms. The latter are at most k+k(k-1)beta^p. The power-mean inequality with p>=3 now gives
```
sqrt(C) <= [(1/k^2) sum_ij |rho_ij|^p]^(1/p)
        <= [2/k+2(1-1/k)beta^p]^(1/p).                    (4)
```
Equations (3)-(4) are the second finite bound of the theorem.

For the asymptotic assertion, it suffices to consider any subsequence with x/k converging to a finite r (if all such ratios diverge the assertion is automatic). Section 1 gives r>=4. Here beta tends to 1-4/r. Taking limsup in (4) first at fixed odd p, then letting p increase without bound, gives
```
limsup sqrt(C) <= 1-4/r.
```
Divide (3) by k^2 and pass to the limit/limsup. Since s=2k-2 and m=k+2, its left side tends to 32. Therefore
```
32 <= r^2 [2-4/r]^2,
4 sqrt(2) <= 2r-4,
r >= 2+2 sqrt(2).
```
Finally |V(G)|/m=2+x/m, and k/m tends to one, proving the claimed constant 4+2 sqrt(2).

## Scope and next directions

This proves an all-host restriction for the crown residual, complementary to the positive affine and ring-product constructions. It does not show that N(m)=infinity for any particular m. It applies without restriction on parity of m and uses only deletion saturation plus H-freeness and nonvacuity to obtain the initial near-crown. Further improvement would need more than the current pairwise conflict counting, e.g. higher-order witness consistency or structural restrictions on the exterior graph. [Exact regression and finite-bound evaluator](../sims/crown-host-obstruction-agent30.py), blob `47252cb3d0ac8bf65353aaca395ed4466dc6ced3`, passed locally: 312 sign matrices, five explicit planted-witness graphs, exact rational Gram identities, moment and conflict bounds. The integer-interval evaluator gives necessary host orders 625 at m=100, 6681 at m=1000, and 6770333 at m=1000000. These finite exclusions are weaker than the asymptotic constant at moderate m. The planted graphs verify the witness conditions, not H-freeness or saturation. [Lean core](../sims/CrownConflict30.lean), blob `5e6237d0f4339f871f519cd10cc48aba2818513a`, strictly compiled locally under Lean 4.36.0-rc2 with six standard-axiom reports, including the full arbitrary integer-matrix tensor-square identity and moment nonnegativity for every natural power, and the three conflict-product identities. The graph transfer, centered real inequality, power mean and asymptotic limit remain analytic. The mathematical argument does not rely on enumeration. Push-triggered exact regression [run 49638786419](https://github.com/FlareZ123/sniper/actions/runs/49638786419) is queued at this checkpoint.
