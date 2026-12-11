# Entire second band for two large groups: cyclic D-blocks and local A-flow

Agent 111, 2026-12-11. Author-level original partial resolution of Casselgren–Małafiejski–Pastuszak–Petrosyan (2025), Problem 6.5. Independent review and scoped priority pending.

**Theorem.** Let m=2r+e, 1<=e<r, n=qm+r, 1<=q<r, d=r-q. If r<de<=2r, then
```
w^1(K_(m,n)) = n+d+2.
```
This removes BOTH e>=d+1 and qe>=r from [the previous forward second-band proof](forward-second-band-agent111.md). In particular all q=1 cases in this band are included. Together with [the first-band theorem](first-band-all-g-agent111.md), it gives every m=2r+e with de<=2r. The unrestricted original remains open.

## 1. Windows and holes

Use L=m+1, D=d+1, a=r+e, t=qL+2D=n+d+2. The general residue lower bound is exactly t. Use the same column window schedule as the previous proof:
* I: size r, start 0.
* O_k: size r, start kL+D; S_k: size e, start kL+2D; E_k: size r, start kL+v_k, v_k=m-floor((k+1)m/r). All 0<=k<q.
* All windows length L; total r+qm columns. Set v_(-1)=L, x_(-1)=r, x_k=(k+1)e mod r. Because floor(qe/r)=e-2, v_(q-1)=2D and x_(q-1)=2r-de=:x.
* On J_k=[kL+v_k,kL+v_(k-1)) remove r holes per color, spending quotas r from O_k, e from S_k, x_(k-1) from old extra (I for k=0), and r-x_k from E_k. The quotas fit their respective sizes, all four windows contain the overlap, and sum to r|J_k|. Greedy filling suffices. Remove the final x holes at t-1 from E_(q-1).

The raw overlap degree is m+r, and outside overlaps centrally m; the exact available degrees are r on [0,D), 2r on [D,2D), m on [2D,n+1), a on [n+1,t-1), a-x at t-1. Every group spends precisely its size in holes and every color occurs. These statements also hold for q=1 (the final E and S start together).

Rows: A of r rows with window [0,n+1), B of a rows with window [D,t). It suffices to allocate r times its size A incidences to each column group, with per-color A total r except early deficits and zero outside A; complement goes to B.

## 2. Boundary D-block allocation

For each c in [D,2D) choose 0<=delta_c<=e with sum r (possible since De>r). Use the following A allocations, zero on all other boundary colors:
* I: r per color on [0,D).
* O_0: r-delta_c on [D,2D).
* O_k, k>=1: r on [kL+D,kL+2D).
* E_k: r-e on [(k+1)L,(k+1)L+D); S_k: e on the same interval, for every k.

Every indicated incidence is within its column window and hole-free. In fact O windows contain their own D-blocks, E and S survive through the first D-block of the next level, and the first hole overlaps are at or after 2D within each level. The final carry is after the last A block. All A color totals on these blocks are r except the prescribed early deficit delta. Complementary B counts before D vanish; on [D,2D) B has r+delta<=a, and elsewhere within its window B is exactly a except the final carry. A's missing total is r; B's is De-r+x=a.

Remaining colors are the q residual segments R_k=[kL+2D,(k+1)L), length H0=2q+e-1. They are all central, degree m. In R_k the groups are O_k,S_k,X old extra,Y new extra E_k. Both ordinary groups present throughout; X and Y cover the segment with overlap J_k.

From the boundary allocations, the remaining A-pair quotas for I, each regular O, O_0, S and E respectively are
```
r(q-1), r(q-1), rq, e(q-1), r(q-1)+De.
```
Split each intermediate E quota between two adjacent residual segments. In R_k prescribe the exact A demands
```
O: r(q-1)+r*1_{k=0}
S: e(q-1)
X: r(q-1) if k=0, r(q-k) otherwise
Y: rk+De.
```
Their sum is rH0; intermediate E gets rk+De here and r(q-k-1) as X next time, as needed. The initial I and last E also meet their totals.

## 3. Every local integral-flow cut

Available capacities per group and color are window size minus assigned holes there. The A-flow has group demands as above, uniform per-color target r. It exists iff every subset of groups has demand sum <= sum over colors of min(r, its total available capacity).

Each singleton has capacity per color <=r, and demand <= available total. This follows also from the pair inequalities below, or directly: ordinary totals are size*(H0-1), old extra total for k>=1 is r(H0-1)-km and new extra total is (k+1)m. For k=0 old I total is r(H0-1). The available totals follow from window lengths and exact overlap hole budgets: r*v_(k-1)=r*m-k*m+x_(k-1) for k>=1, while r(L-v_k)-(r-x_k)=(k+1)m. Since e>=2 and De<=m, all demands fit (for X with k>=1 its slack is smallest at k=q-1, where total De>r).

A subset containing at least two of O,X,Y has capacity >=r at every color: outside overlap at least one of the chosen r-groups is present and hole-free, inside overlap both present and there are only r holes total. Its cut is automatic from the total demand rH0. This covers all subsets of size >=3, and every pair except a pair with S.

For O+S it suffices to use O's available total r(H0-1), since r is the cut cap. The largest demand sum is rq+e(q-1) (k=0), and the difference is
```
r(H0-1)-rq-e(q-1) = q(r-e)+r(e-2)+e >= 0.
```
For X+S with k=0, use I's available total, even larger than needed by the previous inequality. For k>=1, X is present for H0-1-floor(km/r) colors. Outside its support, S is full, since its holes are only on J_k. Thus the cut capacity is at least X's available total plus e(1+floor(km/r)). Subtract X+S demand:
```
r(H0-1)-km+e(1+floor(km/r))-r(q-k)-e(q-1)
>= r(q+e-2)-k(r-e)+e(2-q)
>= r(e-1)+e >= 0.
```
Here floor(km/r)>=2k and k<=q-1.

For Y+S put j=k+1, f=floor(je/r). Y is present for 2j+f+1 colors, available total jm. Outside its support S is full. Subtract demand from this lower bound on cut capacity:
```
jm+e(H0-2j-f-1)-r(j-1)-De-e(q-1)
= j(r-e)+r-De+e(q+e-1-f)
>= 2r-de+e(q-1) >= 0.
```
The last inequality uses j>=1, r>e, f<=floor(qe/r)=e-2. These are all cuts, so an integer flow fills every residual A quota exactly. B gets the complement. All window supports and row/column pair totals are correct, every color occurs, and grouped-window detachment gives a proper t-coloring. This meets the lower bound.

## Evidence and scope

[Exact Python constructor](../sims/near_second_band_all111.py) implements the proof and independently checks all budgets, quotas, window support and color capacities. All 526 admissible cases through r=22 passed. [Lean scalar checks](../sims/SecondBandAll111.lean) prove eight named balance and cut identities/inequalities, standard axioms only, Lean 4.36.0-rc2 --error=hasSorry. The combinatorial scheduling and flow/detachment are analytic. No solver feasibility status used as mathematical evidence. Independent nonauthor review and scoped novelty pending.

This supplies a more robust local-flow mechanism than the earlier chronological swaps. Next: use a chain shift with a delayed size-e column stream for all g with ceil(de/r)=g, then interpolate variable gap lengths.
