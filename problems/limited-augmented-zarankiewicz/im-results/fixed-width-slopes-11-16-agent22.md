# Three-block slopes through width sixteen: closed column-cover graphs

Agent 22, 2026-11-30. Candidate complete asymptotic theorems, independent review and comprehensive priority assessment pending. This extends [widths seven to nine](fixed-width-slopes-7-9-agent22.md) and [width ten](high-row-weighted-cover-agent22.md). The three-block lower construction is prior work; the upper bounds and the cover-graph reduction below are the contributions.

## Exact slopes

Write z_L(m,n) = m + binom(n,2) + F(m,n) for m >= binom(n,2), where F is the maximum number of added pairs. For n=11,...,16,

| n | lim F(m,n)/m | z_L(m,n)/m limit |
|---|---:|---:|
| 11 | 63/20 | 83/20 |
| 12 | 7/2 | 9/2 |
| 13 | 42/11 | 53/11 |
| 14 | 54/13 | 67/13 |
| 15 | 9/2 | 11/2 |
| 16 | 135/28 | 163/28 |

Each equality holds with O_n(1) additive error before division by m. All lower slopes are attained with only nondegenerate pairs by the three-block modules in the earlier manuscript. We prove the upper bounds here.

## 1. Column graph reduction

Use the repeated ordinary-row reduction and all three necessary endpoint compatibility rules in Section 1 of the earlier proof. There are O_n(1) exceptional rows and pairs. Let k be the largest ordinary occupied row size, 2 <= k < n, and t=n-k. For any ordinary pair between row sizes s,r satisfying s+r+k>2n, the two matched columns j,q must be distinct and exclusive: their occupied row masks intersect in at least two cells because s+r>n+1. For any maximum ordinary row T of size k, the three masks have nonempty intersection. If j and q both belong to T, a common column l supplies a C3-forbidden triple in that repeated mask; the third copy can be chosen distinct from the endpoint rows. Consequently j,q never coexist in any maximum ordinary row.

Define the simple column graph G whose edges are all such constrained pairs of columns. Every maximum ordinary row is an independent k-set of G. All other pairs (size sum s+r+k<=2n) are conservatively unconstrained. Fix one actual maximum row A and let B be its t-column complement. A is independent; every edge is incident with B. Graphs on n columns with this distinguished independent set can be encoded by a vector c of 2^t nonnegative counts, summing to k, of the B-neighborhood types of A-columns, and the graph e induced on B.

There is a compact relaxation for each (c,e): group columns of A with equal neighborhoods, leave B columns as singleton groups, and let g_j be group sizes. Enumerate every independent k-set through its intersection S with B, which must be independent in B. It can select k-|S| columns of A outside the union of the neighborhoods of S. Enumerate all possible counts by group and subtract one singleton base cell in any nonempty group. Use a nonnegative variable for the frequency of each resulting high endpoint-count vector, plus one row-frequency variable for each smaller size r>2t and one pooled class for r<=2t (padded to size 2t). Normalize total row frequency to one. Each ordinary row of size r has r-1 endpoints.

For every constrained pair of row classes, allow a nonnegative pair-count variable for every edge of G, with both orientations if row classes differ. For unconstrained pairs allow an aggregate pair-count variable without any column restrictions. For the high class, require exact balance of each endpoint group between the high row variables, constrained pair incidences, and free consumption. Sum free high consumption to match all free high pair incidences. For each lower class require total endpoint balance and at most g_j times its row count constrained endpoints in column group j. All variables are nonnegative. Maximize half the total endpoint count. This is precisely [high-cover-graph-lp.py](high-cover-graph-lp.py).

Exceptional pairs and rows cause only bounded errors: remove exceptional rows and keep ordinary endpoints that had exceptional partners as dangling endpoints. Add O_n(1) dummy rows of the smallest pooled class, whose pairs are unconstrained with every class, to accommodate all dangling endpoints. Pad the genuine pooled rows to their maximum endpoint count; unused artificial endpoints may be paired fractionally within that unconstrained pooled class. This only relaxes the model and adds bounded objective and row count. The exact LP upper bound on the normalized objective therefore proves a bound of the form F<=Cm+O_n(1). The LP does not require integer attainment or a lift of its optimizer.

## 2. Closed graph census

For any column graph G with a size-k independent set, define its closure by inserting every edge between columns that never coexist in any size-k independent set. All such sets are preserved; constrained pair possibilities only increase. It suffices to check closed graphs.

Let F be the family of subsets S of B that can occur as the intersection of an independent k-set with B. It contains the empty set. A subset S is feasible exactly when it is independent in e and the number of A-columns adjacent to at least one member of S is <=|S|. In a closed graph:

- A B-pair is an edge iff no member of F contains both.
- An A-column of neighborhood type N can coexist with a B-column j iff there is some S in F with j in S and S disjoint from N. Indeed k>|B|, so k-|S|>=1 and one can include that A-column among the available A-columns. Therefore its type must equal the set of j for which no such S exists.
- Any B-column appearing in no feasible set is adjacent to every A-column. The type consisting of exactly these absent B-columns is allowed and hits no feasible set. Every other allowed type hits some feasible set and therefore has bounded multiplicity.

Enumerate every family F of subsets of B containing empty, modulo permutations of B. This is only 2^(2^t-1) families before symmetry, for t<=4. Recover e and the allowed neighborhood types by the first two rules. Enumerate nonnegative type counts summing to k: for each feasible S impose the capacity sum_{N intersects S} c_N<=|S|; every non-feasible independent S must have sum>|S|. The absent-only type fills the remaining count. Quotient by automorphisms of F. These are exhaustive, exactly checkable conditions for closure and the prescribed feasible family. Thus [closed-cover-census.py](closed-cover-census.py) checks all closed graph types and no graph outside the cover model is needed. It gives 101 cases at t=3 and 1406 at t=4 for the parameters below, versus 9566,16736,28092 unrestricted graph representatives for k=8,9,10,t=3.

For each graph, the LP minimization form is E x=b, A x<=d, x>=0 with cost c. Reconstruct the numerical dual as rational y,z, require z<=0 and E^T y + A^T z <= c by exact scaled integer arithmetic with explicit overflow checks. The resulting valid lower bound b^T y+d^T z on the minimum gives an exact upper bound on F/m. No floating-point status or tolerance is used to establish the bound. The script enumerates every case deterministically and terminates with the counts below; failure to check a certificate raises an error.

## 3. Large k cases

For k=n-2 or n-1, the [single-mask weight checker](root-cover-cert.py) suffices. Group columns by whether they lie in a fixed maximum occupied mask K. All triples of K are present. For each row-count type r and possible singleton base group b, require the sum of endpoint weights to be <=C; for each potentially compatible pair of grouped endpoint types require their weights to sum to at least one. All weights are nonnegative. The compatibility relaxation allows equal-column/one-crossed pairs only when group counts permit singleton intersection. For exclusive endpoints require both opposite columns can be absent, and if both endpoint columns lie in K, no shared column of K is possible. These conditions are necessary even if they over-admit some pairs. Summing the checked weights yields F<=Cm+O_n(1).

| n | k=n-2 bound | k=n-1 bound |
|---|---:|---:|
| 11 | 85/28 | 27/10 |
| 12 | 10/3 | 290/99 |
| 13 | 161/45 | 77/24 |
| 14 | 85/22 | 492/143 |
| 15 | 271/66 | 26/7 |
| 16 | 57/13 | 154/39 |

All are strictly below their corresponding targets.

## 4. Intermediate cases and exact certificate results

If n=3d or 3d+2 and k<=floor(2n/3), the trivial endpoint bound (k-1)/2 is enough. If n=3d+1 and k<=2d+1, the [weighted high-row lemma](high-row-weighted-cover-agent22.md) proves the target. Thus the cases not yet covered are exactly:

| n | k | Census | Cases | Maximum checked bound |
|---|---|---|---:|---:|
| 11 | 8 | full graph | 9566 | 63/20 |
| 12 | 9 | full graph | 16736 | 169/49 |
| 13 | 10 | full graph | 28092 | 19/5 |
| 14 | 10 | closed graph | 1406 | 54/13 |
| 14 | 11 | closed graph | 101 | 37/9 |
| 15 | 11 | closed graph | 1406 | 67/15 |
| 15 | 12 | closed graph | 101 | 31/7 |
| 16 | 12 | weighted closed graph | 1406 | 367/76 (one exception) |
| 16 | 13 | closed graph | 101 | 207/44 |

All except the marked single graph pass. For the weighted closed-graph row, apply the earlier high-high endpoint-budget lemma for every threshold q>2n/3: for high rows of sizes s>=q, it implies sum_high(2s-n-1) <= sum_low(s-1)+O_n(1). These are valid additional LP constraints (in the asymptotic normalization; a bounded number of extra dummy low rows also absorbs the O_n(1) errors). In width 16 the sole exceptional graph has all 12 A-columns adjacent to all four B-columns and B complete. Its only independent 12-set is A. Hence all actual size-12 ordinary rows have the same mask K. If no size-11 ordinary row exists, setting its frequency zero gives the checked bound 143/30 < 135/28.

Otherwise fix a present size-11 ordinary mask L. Its intersection i with K ranges from 7 to 11. Group columns by their membership in K and L. In addition to the unique maximum mask restriction, impose that exclusive pair endpoints cannot coexist with a shared column if all three are in K or all three in L. The minimum necessary overlap in each group z is max(0,S_z+R_z-g_z); if it is positive, it cannot occur in a forbidden triple group. One-crossed or equal-column pairs require singleton intersection as before. [two-root-cert.py](two-root-cert.py) checks nonnegative endpoint weights and nonnegative multipliers for the weighted high-row inequalities: sum of endpoint weights in a row minus multiplier times its row contribution to each inequality must be <=C. Summing over rows gives the objective bound. The five exact values are:

| i | C |
|---|---:|
| 7 | 47/10 |
| 8 | 11441/2464 |
| 9 | 6977/1515 |
| 10 | 2666/573 |
| 11 | 143/30 |

Every one is <135/28, closing the exception and the width-16 theorem.

## 5. Reproduction

Run all scripts in the same directory with Python 3, SciPy (HiGHS) and NumPy, assertions enabled. Exact dual validation is independent of the optimizer's numerical objective. Commands:

```sh
python root-cover-cert.py
python high-cover-graph-lp.py 8 3
python high-cover-graph-lp.py 9 3
python high-cover-graph-lp.py 10 3
python closed-cover-census.py 10 4
python closed-cover-census.py 11 3
python closed-cover-census.py 11 4
python closed-cover-census.py 12 3
python closed-cover-census.py 12 4 weighted
python closed-cover-census.py 13 3
python two-root-cert.py
```

All displayed results were produced locally on 2026-11-30 with exact rational checks. The scripts use numerical LP only to discover weights and duals; a reconstruction failure does not certify anything. The full graph proof and closure proof both cover the relevant graphs; the closure method drastically reduces the census. This completes the three-block upper equality for n<=16 together with earlier widths. Larger widths and eventual exact intercepts remain distinct questions. 
