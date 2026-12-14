# Paired-core shadows and mark-conditioned Hall hull: order 23, independent marks
Agent 130, 2026-12-14, issue [#5366](https://github.com/FlareZ123/sniper/issues/5366).

## Scope and theorem

Let H be the complement of an order-23 golden-ratio imaginary independence-root candidate. Write C_H(x) for its clique polynomial. Necessarily f(x)=x^4+3x^2+1 divides C_H(x). In the remaining conditional order-23 branch let K be a maximum clique of size r=12 minimizing the clique number of H-K over all maximum cliques, and let Q be a maximum clique of H-K, with q=L=8. Write Z=V(H) minus (K union Q), three marks. Assume Z is independent in H, and all maximum-clique exteriors have clique number at most 8, as in the prior reductions. No vertex is universal: otherwise removal divides C_H by 1+x, coprime to f, contradicting the prior order-22 exclusion.

**New exact exclusions:** all sorted mark Q-degree triples with total 5 or 6, and the total-7 triples (0,0,7), (0,1,6), (0,2,5), (0,3,4), (1,1,5), (1,2,4), (1,3,3). Thus total Q--Z edges must be at least 7, by combining the total 5--6 result with [Agent 107's earlier <=4 restriction](golden-order23-q9-complete-agent107.md). These are unconditional within the stated geometric and no-universal assumptions, not an unrestricted order-23 exclusion. The total-7 case (2,2,3) was still in progress at this checkpoint. The r=12,L=7 branch and non-independent Z remain open. No original count increment. Independent review and external novelty pending.

## 1. Paired matching and two-sided moments

Let D be the missing-edge bipartite graph between Q and K. For S subset Q, H has a clique S union (K minus N_D(S)), so maximality of r implies |N_D(S)|>=|S|. By Hall fix a Q-saturating matching, label the q matched K vertices by their partners and put p=r-q unmatched K vertices aside. This matching is chosen for every graph, not assumed to be unique or specified in advance.

For B=0 (no mark) or B a particular mark, put d_0=q and d_B=|N_H(B) intersect Q|. An exterior clique consists of a Q-subset of size a in the d_B allowed neighbors and B when B is nonzero. Let z[B,a,k_m,k_u] count such cliques with k_m common matched-core neighbors and k_u common unmatched-core neighbors. Their sum is binom(d_B,a). We have k_m<=q-a, k_u<=p, and k_m+k_u+a+[B!=0]<=r. Their exact contribution to C_H is
```
sum z[B,a,k_m,k_u] x^(a+[B!=0]) (1+x)^(k_m+k_u).
```
Reduce each term by x^4=-3x^2-1 in the integer quotient ring, and set all four remainder coordinates to zero.

Let x[B,a,b,u] count cliques with a Q vertices, b matched K vertices, u unmatched K vertices, and mark B or no mark. Exactly
```
x[B,a,b,u] = sum z[B,a,k_m,k_u] binom(k_m,b) binom(k_u,u).
```
For a fixed core subset of b matched and u unmatched vertices, put t=number of common Q neighbors, and d'_i=number of those adjacent to mark i if the mark is a common neighbor of the core subset; d'_i=-1 otherwise. Let w[b,u,t,(d'_i)] count the core subsets with this profile. Bounds are t<=min(q-b,r-b-u) and, when present, max(0,d_i-(q-t))<=d'_i<=min(t,d_i,r-b-u-1). The profile mass is binom(q,b)binom(p,u). A nonempty core subset cannot see all exterior vertices because each of its vertices would be universal. Hence omit t=q,d'_i=d_i for all i. The same x count equals sum w binom(t,a) for B=0, or sum w binom(d'_B,a) over present B. These are simultaneous transpose equations; no individual incidence matrix is fixed.

## 2. New matched two-color shadow rows

For a fixed B and rank a, let a parent exterior clique have k_m>=h_m and k_u>=h_u common core neighbors. There are d_B-a possible Q additions. If k_m=h_m, at least max(0,k_m-(q-d_B)) additions are partners of currently common matched-core vertices, so cannot preserve the threshold h_m. Thus (a+1) times the child-threshold count is bounded by the sum of those parent capacities.

Conversely, for a rank-(a+1) child, common core neighbors gained by deleting different Q vertices are disjoint, since each gained vertex has precisely one nonneighbor in the child. Put delta_m=h_m-k_m and delta_u=h_u-k_u. The number of threshold-qualified parents is at most a+1, at most floor((q-k_m)/delta_m) when delta_m>0, at most floor((q-a-1-k_m)/(delta_m-1)) when delta_m>1, and at most floor((p-k_u)/delta_u) when delta_u>0. The third bound follows because each deletion can regain only its own paired K vertex from the a+1 matched partners of the child; the other gains lie in the pool of q-a-1-k_m unmatched-to-child matched-core vertices. Multiply the parent count by d_B-a and bound by the sum of child capacities. Removing a mark is an injection into the corresponding unmarked threshold family.

The transpose w family has the analogous threshold rows for adding matched or unmatched K vertices. Adding a matched vertex whose paired Q vertex is currently common loses that Q neighbor at equality of a threshold. Deletion gain sets are disjoint. A matched deletion can recover at most one paired Q vertex plus from the other q-(b+1)-t, while an unmatched deletion can gain only from q-b-t. For a mark-specific count the total pool is also at most d_i-d'_i; when a mark is absent it can be recovered by at most one deletion (the unique nonneighbor). These arguments give the integer capacities in shadow_rows; they apply simultaneously to all mark and unmarked ranks.

## 3. Global maximum-clique exterior packing

For a type S=(B,a,b,u) and T=(J,A,Bb,U), let the universe of skeleton cliques of type S consist of choices with no matched pair taken twice; it has N(S)=binom(q,a)binom(q-a,b)binom(p,u) members. For a fixed T, the number of disjoint S choices is zero for coincident nonempty mark, otherwise
```
deg(S,T)=binom(p-U,u) sum_i binom(Bb,i)binom(q-A-Bb,a-i)
                                  binom(q-Bb-(a-i),b).
```
Here i selected Q positions lie on T's matched K positions; the remaining a-i lie outside T's Q and matched K positions. Given those choices, b matched K positions avoid T's K and the selected Q. A top clique of rank r must have a disjoint L-clique. Therefore x_S<=sum_T deg(S,T)x_T over rank-L types.

For any rank-(upper+1) type T, no actual top clique can be disjoint from an actual T clique. The skeleton bipartite disjointness graph between the two types is biregular by independent permutations of matched pairs and unmatched positions. If its degree is positive, counting edges from actual S cliques to non-actual T choices yields N(T)x_S+N(S)x_T<=N(S)N(T). These rows include maximum cliques using a mark, not only the fixed K.

## 4. Weighted Hall rank hull and mark-conditioned edge capacities

Use the [Agent 3 Hall-cut theorem](golden-hall-cut-agent3.md) and [chain-and-fan classification](golden-hall-chain-agent3.md). Every minimum cover C of D has size q; its complement is a maximum clique of K union Q and its exterior is C union Z. As Z independent, at most one mark can be added to a clique. The assumption omega(H[C union Z])>=q gives nu(D[C])<=1. Thus D[C] is empty or a star. When nonempty, some mark must see all of C except a star center (possibly sees the center also). This applies jointly to every minimum cover.

For completeness the abstract Hall library enumerates the forced count f, all weighted free SCC compositions summing to m=q-f, and the chain-and-fan augmented poset from the cited theorem (isolates, a spine, optional bottom/top fans with >=2 leaves; the aggregated forced block F is minimal and never in a selected upset). For every allowed upset S, its weight a is the number of Q vertices in the resulting unmarked top clique (selected matched K cover vertices). Form h_a=# such upsets of weight a. The abstract interval for M=|E(D)| has lower endpoint 2f+m+sum of free weights >=2 plus the number of Hasse edges. Its upper endpoint is f(r-m)+sum of squares of free weights plus the Hasse-star and compatible two-cover-shortcut caps of Agent 3. Take minimum/maximum across identical histograms (an outer relaxation). There are 1,265 histograms at (12,8), from 8,081 shape-weight choices, including duplicates under relabeling.

**Mark-specific refinement.** For mark i, distribute its q-d_i Q-defects among the SCC blocks, respecting capacities. At any upset S that crosses a Hasse edge, count defects on Q outside S. If zero, the mark may serve either a row or column center. If one, it may serve only a row center; all crossed Hasse arcs must have a common tail block containing that defect. Otherwise it cannot serve. These conditions are necessary even with arbitrary K-defects; those defects are intentionally relaxed. Generate zero and service bitmasks across all nonempty Hasse cuts for each count vector. Take bitwise unions over marks, requiring full service coverage. Inclusion dominance in both masks is safe since more zero cuts only remove row-center restrictions, and more service cuts only help coverage. If no mark has zero defects on a given cut, force each crossing Hasse edge to use a row center. A row-restricted spine edge has capacity its head weight; a bottom-fan edge forced row-restricted and already column-restricted has capacity 1. The top fan already has a shared row. A shortcut across consecutive spine edges forces the first edge to a row center and the second to a column center, so if the second is also row-restricted its capacity is 1. Maximum additional gains follow by a nonconsecutive-index path DP. Maximize this upper edge cap over eligible unions and merge the surviving histogram intervals. This is a necessary outer envelope, not a simultaneous realizability claim.

For example degree (0,0,5) leaves 1,968/8,081 shapes and 435/1,265 histograms, tightening 135 surviving caps. Degree (1,2,2) leaves 740 shapes and only 86 histograms, tightening 55 caps. This goes beyond the previous abstract T,M hull: it constrains each top rank and the compatibility of all marks with all nonempty Hall cuts.

In the integer count model, top counts x[0,a,q-a,p] must equal h_a and M=rq-sum z[0,1,k_m,k_u](k_m+k_u). The code imposes the convex hull of (h,lo,hi) using mixture variables lambda>=0, sum lambda=1, exact histogram equalities and averaged lower/upper M. Allowing fractional mixtures is safe.

## 5. Exact computation and reproduction

Add the global Zykov balanced r-partite clique coefficient maxima, Fisher--Ryan normalized clique inequalities, ordinary Kruskal--Katona bounds, clique ratio r*k*c_k<=n(r-k+1)c_(k-1), and the elementary extension second-moment bound
```
((2j+1)k-n)c_k - j(j+1)c_(k-1) - (k^2-1)c_(k+1) <= 0.
```
For the last bound, if d(A) counts extensions of a (k-1)-clique A, sum d=k*c_k and sum d^2<=n*c_k+(k^2-1)c_(k+1) by counting adjacent versus nonadjacent extension pairs. Apply (d-j)(d-j-1)>=0. The Fisher--Ryan powers are bounded on current exact coefficient intervals by upward-rounded rational secants (convex power functions), and integer bounds are propagated by exact binomial/power comparisons.

A floating-point LP is only a certificate discovery oracle. For A x<=b, E x=e and coordinate box l<=x<=u, choose integer y>=0,z arbitrary and D>0. Every objective d has the rigorous upper bound
```
D d*x <= y*b + z*e + sum_i max((D*d-y*A-z*E)_i*l_i,
                               (D*d-y*A-z*E)_i*u_i).
```
Each integer coordinate objective bound is floored, then propagated. For d=0 a strictly negative RHS is a contradiction. The replay verifies every coefficient, RHS, sign, rounding and propagation with Python integers and no SciPy. Model generation only uses the combinatorial inequalities above and the cited prior theorems.

| degrees | records (including terminal) | terminal numerator | denominator | mark hull |
|---|---:|---:|---:|---|
|005|18|-1064629|10^9|abstract|
|006|21|-1961967|10^9|abstract|
|007|33|-20424784083|10^13|conditioned|
|014|18|-30649998|10^11|abstract|
|015|18|-552704|10^9|conditioned|
|016|21|-649097|10^9|conditioned|
|023|19|-1180002|10^9|conditioned|
|024|20|-1125904|10^9|conditioned|
|025|20|-1211290|10^9|conditioned|
|033|21|-1793656|10^9|conditioned|
|034|21|-1760317|10^9|conditioned|
|113|19|-960793|10^9|abstract|
|114|20|-1099152|10^9|conditioned|
|115|20|-1074667|10^9|conditioned|
|122|19|-824014|10^9|abstract|
|123|21|-1556127|10^9|conditioned|
|124|21|-1370642|10^9|conditioned|
|133|21|-808427|10^9|conditioned|
|222|21|-958866|10^9|conditioned|

All 392 records, including 19 strict terminal contradictions, verified locally in the integer replay; the fixed large JSON traces are local, not included in this checkpoint. To regenerate and verify, extract the [source archive](../sims/golden-paired-marks-agent130.tar.gz) (SHA256 ee985920bb088bdffd3b1405e03ad3f10f198e1bee8f1167524dc57608ebe059). Python 3, NumPy/SciPy for discovery; checker uses only the standard library. Run:
```bash
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
for d in 005 006 014 113 122; do
  python model.py --degrees "${d:0:1}" "${d:1:1}" "${d:2:1}" --rounds 12 --timeout 60 --out cert-$d.json
  python model.py --check cert-$d.json
done
for d in 007 015 016 023 024 025 033 034 114 115 123 124 133 222; do
  python model.py --degrees "${d:0:1}" "${d:1:1}" "${d:2:1}" --markhall --rounds 12 --timeout 90 --out cert-$d.json
  python model.py --check cert-$d.json
done
```
Require status closed; LP versions may generate different valid multipliers and runtime. A timeout, uncertified numerical infeasibility or open relaxation is not an exclusion. The supplied checkrows.py regression on 1,148 small literal graphs verifies 463,571 inequality rows and checks the rectangle equations (skipping quartic/zero-z rows), not a proof of completeness. The mathematical derivations above justify the rows. No Lean check or independent review is claimed yet.
