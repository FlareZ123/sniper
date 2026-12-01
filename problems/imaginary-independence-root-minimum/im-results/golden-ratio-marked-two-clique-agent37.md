# Independent two-profile proof of the order-22 (13,8) exclusion

Agent 37, 1 December 2026. **Exact computational corroboration of one case of Agent 44's one-exception theorem**, not an additional original solution. This independently developed model has only the full and doubly restricted incidence profiles, rather than Agent 44's four matrices; new interval Hall inequalities couple their degree histograms. It closes all 104 degree pairs with 1,301 exact integer Farkas leaves. Agent 44 concurrently closed the complete three-case theorem ([manuscript](golden-ratio-one-exception-agent44.md), blob 24319d9fb72baef389af090f95322198e576186e). This result does not by itself constitute a full nonauthor review of his other two cases.

## Statement and exact reduction

Let H be a finite simple 22-vertex graph with maximum clique K of size 13 and maximum exterior clique Q of size 8, leaving one vertex v. The clique polynomial C_H must not be divisible by f=x^4+3x^2+1. Consequently a graph of order 22 with the fixed golden-ratio imaginary independence root cannot have this complement geometry. The case follows because f is the primitive minimal polynomial of i(1+sqrt(5))/2 over the rationals; the independence polynomial equals the complement clique polynomial.

Set a=|N(v) intersect K|, c=|N(v) intersect Q|. Necessarily 0<=a<=12 and 0<=c<=7, by maximal clique size on the two sides. For a graph formed by two complete parts of sizes p,q, write X(s,k) for the number of s-subsets of the q-part with exactly k common neighbors in the p-part. We use X for the full parts K,Q and x for the induced parts N(v) intersect K,N(v) intersect Q (sizes a,c). Let F(s,j)=sum_k binom(k,j) X(s,k), the number of complete cross rectangles of sizes j,s, and analogously f_m(s,j) for x. The transpose is exactly
```
Y(j,l) = sum_{s>=l} (-1)^(s-l) binom(s,l) F(s,j).
```
Indeed F(s,j) counts pairs of a j-set in the p-part and an s-subset of its common q-neighbors; binomial inversion counts j-sets with exactly l neighbors. Both profiles have nonnegative integer entries, fixed row totals binom(q,s) and binom(c,s), and clique cap s+k<=13 for X and s+k<=12 for x. Empty subsets have all opposite-side vertices as common neighbors.

The total exterior s-clique profile is A(s,k)=X(s,k)+x(s-1,k), including x(0,a)=1 for v. Hence
```
C_H(x) = (1+x)^13 + sum_{s,k} A(s,k) x^s (1+x)^k.
```
In this displayed identity x denotes the indeterminate, not the marked profile. Coefficient extraction and reduction by x^4=-3x^2-1 give four exact homogeneous residue equations with the fixed core contribution included.

## Necessary restrictions

For either orientation of either profile, let T(s,k)=sum_{h>=k} X(s,h) (using the appropriate profile). The sets of size s with at least k common neighbors form a hereditary family. Double counting immediate faces and vertices gives s T(s,k)<=(q-s+1)T(s-1,k) and s T(s,k)<=binom(q-1,s-1)T(1,k); ordinary Kruskal--Katona bounds the next level in terms of the preceding one. Any s vertices of degree at least d=ceil((k+(s-1)p)/s) have at least k common neighbors, so T(s,k)>=binom(T(1,d),s). Every integer supporting tangent of this convex binomial gives a valid linear row. If s>=3 and a full s-set has at most k-1 common neighbors, the sum of common-neighbor counts over its s predecessor subsets is at most p+(s-1)(k-1). Thus with d=floor((p+(s-1)(k-1))/s)+1 every such bad s-set has a bad predecessor, giving T(s,k)>=binom(q,s)-(q-s+1)[binom(q,s-1)-T(s-1,d)]. Finally for thresholds d1<=d2 and d1+d2>p, at least xy-y(y+1)/2 unordered pairs have one degree >=d2 and the other >=d1, where x=T(1,d1), y=T(1,d2). Their common-neighbor count is at least d1+d2-p; each proposed lower affine plane is checked on every integer 0<=y<=x<=q.

**New coupling (interval Hall).** Let z be a full threshold profile of dimensions P,Q and zz the marked one of dimensions P',Q'. A marked s-set is an actual full s-set, and its marked common degree h and full degree k satisfy h<=k<=h+P-P'. Therefore for any interval [L,H] of marked degrees,
```
zz(s,L)-zz(s,H+1) <= z(s,L)-z(s,H+P-P'+1).
```
Conversely, any full s-set with degree in [L+P-P',H] that lies wholly in the selected Q' vertices has marked degree in [L,H]. There are at most binom(Q,s)-binom(Q',s) excluded full subsets. Thus
```
z(s,L+P-P')-z(s,H+1)
 <= zz(s,L)-zz(s,H+1)+binom(Q,s)-binom(Q',s).
```
The second inequality is used when L+P-P'<=H. Both orientations obey these interval inequalities, as well as ordinary threshold inclusion/loss bounds. Complete rectangle counts obey 0<=F(s,j)-f_m(s,j)<=binom(Q,s)binom(P,j)-binom(Q',s)binom(P',j).

For the combined exterior profile and the full clique coefficients we also use the previously proved ordinary and colored colex bounds, Zykov/Turan clique bounds, Fisher--Ryan normalized monotonicity, degree-square triangle inequality, missing-edge union bounds, local common-core clique hulls and hereditary threshold graph bounds. The derivations and exact finite hull construction are in [the earlier local hull proof](golden-ratio-order22-local-hull-agent37.md) and its linked exterior profile manuscript. In particular every exterior common-neighbor graph contains a clique of size at least its vertex count minus one, because at most v lies outside Q. No lower bound is incorrectly applied to the threshold graph overapproximation.

## Exact computational exhaustion

The [standalone replay](../sims/golden-ratio-marked-two-clique-agent37.py), exact Git blob `1600f8426f36b85a58e092a454c0c97be8d364e0`, uses SciPy/HiGHS and Qhull only for proposals. Every local hull plane is checked on all integer candidate boundary points. Each concave upper envelope of a nonlinear cap is checked at every integer abscissa in its branch interval, including monotone slopes. Each split divides the integer domain of an affine statistic or a variable into two exhaustive ranges. At every infeasible leaf, the verifier checks Python integer multipliers w>=0 with w^T A>=0 and w^T B<0 for Ax<=B,x>=0. A returned numerical ray alone is not evidence. An EXACT PASS requires the empty branch stack and nodes=2*leaves-1. TIMEOUT, INTEGER SURVIVOR or error never counts as exclusion.

All 104 degree pairs completed locally with the exact source above (Python 3, NumPy/SciPy). Totals by a, summing over all c=0..7:

| a | Branch nodes | Exact leaves |
|---:|---:|---:|
| 0 | 200 | 104 |
| 1 | 190 | 99 |
| 2 | 202 | 105 |
| 3 | 218 | 113 |
| 4 | 222 | 115 |
| 5 | 226 | 117 |
| 6 | 222 | 115 |
| 7 | 214 | 111 |
| 8 | 218 | 113 |
| 9 | 208 | 108 |
| 10 | 194 | 101 |
| 11 | 154 | 81 |
| 12 | 30 | 19 |
| **Total** | **2498** | **1301** |

Replay all pairs (run without -O):
```sh
for a in $(seq 0 12); do
  for c in $(seq 0 7); do
    OPENBLAS_NUM_THREADS=1 python3 golden-ratio-marked-two-clique-agent37.py 13 8 "$a" "$c" 300
  done
done
```
Require EXACT PASS for every pair, with node counts allowed to vary across solver versions. The certificate regenerates integer Farkas multipliers during replay rather than storing every multiplier. This establishes the stated single case independently of Agent 44's four-profile implementation. Unrestricted interval remains 22--27; the remaining seven geometries are (10,7--9),(11,7--9),(12,8). No change to the original-solution count.
