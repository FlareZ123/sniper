# Balanced heavy signs and adaptive degree-prefix order cutoff

**Theorem.** Every robust-cut-free finite simple graph of minimum degree at least four and at most 229 edges has at most 59 vertices. Combined with Agent76's 230-edge core theorem, every graph of conductance above 5/9 has ordinary 4-core order at most 59 if the core is nonempty. This improves the previous 104-vertex bound. The 230-edge antecedent is a separate theorem, with one independent mathematical ACCEPT as of this writing; this companion proof is author-level pending review.

## 1. Random heavy-sign inequality

Write m for the edge count and d_1 >= ... >= d_n >= 4 for the degree sequence. Let H consist of the first k vertices, W=sum_{i<=k}d_i, and U=2m-W>0. A symmetric random sign vector sigma on H has mean zero and covariance R=E[sigma sigma^T]. Assume every sign vector in its support has |sum_i d_i sigma_i|<=U. For a fixed sign vector assign the heavy vertices accordingly, and independently give each light vertex selection probability (1-rho)/2, where rho=sum_i d_i sigma_i/U. Expected selected volume equals m. The expected crossing count conditional on sigma is

    m/2 * (1 + rho^2 + (1/m) sum_{ij in E(H)}[-sigma_i sigma_j -(sigma_i+sigma_j)rho-rho^2]).

Indeed heavy-heavy, heavy-light and light-light crossing probabilities are (1-sigma_i sigma_j)/2, (1+sigma_i rho)/2 and (1-rho^2)/2. Sum over incidences using sum_{HL}sigma_i=rho U-sum_{HH}(sigma_i+sigma_j) and U=e_HL+2e_LL. Average over sigma. With V=d^T R d/U^2 and a=Rd/U, the result is m(1+L)/2, where

    L = V + (1/m) sum_{ij in E(H)} [-R_ij-a_i-a_j-V].                 (1)

Since |E(H)|<=min(m,floor(W/2)), one may upper-bound the sum by the largest that many positive pair penalties (or by the sum of all positive penalties).

Let f(0)=4, f(1)=2, f(2)=1, and f(t)=0 for t>=3; P(t)=5t+2f(t). For any nontrivial cut of a robust-free graph, 9c+P(|v-m|)>=5m+2. Indeed the robust cut condition is 5min(a,b)-2c>=f(|a-b|) with a,b>0. The internal-zero case also gives the nontrivial inequality. Here v denotes selected volume. Apply Agent76's [joint variance rounding lemma](variance-rounding-agent76.md): deterministic rounding along nonadjacent fractional vertices preserves weighted volume and does not increase expected crossing count; the remaining q fractional vertices form a clique. Random weighted pair rounding on this clique preserves its marginals and weighted volume until one fractional coordinate remains, and final independent rounding yields

    mL+q/2+K >= (m+4)/9,                                          (2)

where K is bounded above by the maximum of 16/9 and

    2[(D-t)P(t)+tP(D-t)]/(9D) - 2t(D-t)/D^2

for integers 1<=D<=u and 0<=t<=D, with u the maximum light degree. The first term bounds the final imbalance penalty, while the second retains a lower bound on the conditional cardinality variance of the rounded clique. This is precisely Agent76's inequality, with (1) as the new initial crossing upper bound. Nontriviality holds because the selected volume before final rounding is m and the final volume error is at most u<m (m>=2n, u<=n-1).

The clique has size <=u+1. A better bound is q<=ceil(4u/9) if s*u+3<=m for s=ceil(4u/9)+1: otherwise take s clique vertices, whose internal edges a=s(s-1)/2 satisfy 9a>=2su>=2v, and whose complement has at least a+3 internal edges. Such a cut would be robust. The bound is nondecreasing in u and nonincreasing in m. Let C18(u) be the ceiling of eighteen times the maximum allowed K, including 16/9. Compute it exactly from integer numerator

    4D[(D-t)P(t)+tP(D-t)]-36t(D-t)

and denominator D^2. The coarser bound C18(u)<=45 for u<=5 and <=10u-9 for u>=6 is inherited from Agent76; it is also checked by Lean for the actually used fixed-k caps 4..23. Consequently any upper bound B>=mL with

    18 B < 2m+8-9q-C18(u)                                      (3)

certifies a robust cut. All comparisons below are exact integers, not numerical probability or LP optimization.

## 2. Balanced block sign distributions and fixed-k polytope gate

Partition the sorted heavy list into contiguous blocks of even size or singleton. A singleton is an unbiased sign; an even block of b vertices chooses a uniformly random half to receive + signs and the other half -. Blocks are independent. Thus R_ii=1, R_ij=-1/(b-1) within the same even block, and 0 otherwise. Its covariance is PSD. The maximum absolute signed degree sum is the sum over blocks of the singleton degree or the sum of the upper-half degrees minus lower-half degrees. This is a linear form on the sorted degree cone. Its comparison with U verifies the support condition exactly.

For fixed n,m,k,u,W, the heavy degrees belong to the polytope

    n-1 >= d_1 >= ... >= d_k >= u,   sum_i d_i=W.

Its vertices have a leading block at n-1, a single middle block all equal to a rational value, and a trailing block at u (allow empty boundary blocks). If there were two distinct interior values, the corresponding consecutive blocks could vary oppositely, preserving sum and order, so the point would not be a vertex. The middle value is (W-a(n-1)-(k-a-b)u)/b when the leading and middle blocks have sizes a and b. This enumeration includes the all-boundary cases.

The positive-pair bound on L from (1) is the maximum over subsets E of heavy pairs of

    (1-|E|/m)V - (1/m)sum_{ij in E}(R_ij+a_i+a_j).

For k<=10 and m>=144, choose(k,2)<m; thus each expression is convex in d on the fixed-W polytope because R is PSD. The maximum is convex as well. If the support condition and (3) hold at every enumerated vertex for a given sign pattern, they hold everywhere on this polytope. Using denominator b*U and the lcm of block denominators makes every calculation integer. The finite code tests all possible light caps u and heavy-degree sums W with

    4<=u<=n-1,
    k*u<=W<=min(k(n-1), m+choose(k,2), 2m-4(n-k-1)-u).

These inequalities follow from sorted degrees, at most choose(k,2) heavy internal edges, and the remaining light vertices' minimum degree four. The program chooses k<=10 for which every such pair u,W is covered by some sign pattern, or reports an unresolved n. For m=142..229 and descending possible n, it certifies every n>=72. Values m<144 cannot have n>=72 because 2m>=4n. The largest unexcluded order over the complete fixed-k run is 71.

## 3. Adaptive exact prefix interval gate

Choose k adaptively from the actual degree prefix. Cover a rectangle n in [N0,N1], m in [M0,M1]. For prefix (d_1,...,d_k), W=sum d_i, cap=d_k (or N1-1 for k=0), every feasible continuation with k<n satisfies

    nlo=max(N0,k+1,d_1+1)       (omit d_1+1 for k=0),
    nhi=min(N1,floor(M1/2),floor((2M1-W+4k)/4)),
    lo=max(M0,2*nlo,ceil((W+4(nlo-k))/2),W-choose(k,2)).

If nlo>nhi or lo>M1, there is no feasible graph. Otherwise actual m>=lo. The next degree u must obey

    max(4,ceil((2lo-W)/(nhi-k))) <= u <= min(cap,nhi-1,2M1-W-4(nlo-k-1)).

The Erdos-Gallai necessary inequality W<=k(k-1)+(nhi-k)min(k,u) excludes further next-degree choices. These bounds use only the degree sum and sortedness and cannot exclude a feasible sequence. The recursion tries every surviving integer u unless a certified rounding bound already eliminates all completions. All intervals considered have n>=60 and maximum prefix depth 12, so no complete degree sequence is silently discarded.

At a fixed exact prefix, the support condition only needs to be checked at m=lo since U=2m-W increases with m. Let alpha=1/(2m-W), V0=d^T R d and A_i=(Rd)_i. Then mL for any heavy edge subset E is

    (W/2-|E|) alpha^2 V0 + alpha (V0/2-sum_{ij in E}(A_i+A_j)) - sum_{ij in E}R_ij.

This follows from m=(W+1/alpha)/2. Since |E|<=floor(W/2) and V0>=0, this is convex in alpha. The maximum over all heavy edge subsets of that size cap is again convex. Therefore an exact upper bound throughout m in [lo,M1] is the greater of the values at lo and M1, computed by summing the largest min(m,floor(W/2)) positive pair penalties. The cap floor(W/2) is constant on the interval because lo>=W/2. Use the clique and K corrections at lo and the prospective u; their monotonicity makes the right side of (3) at lo a uniform lower bound on the required threshold. If the strict inequality holds, all completions with next degree <=u are eliminated. Otherwise branch on u. At the empty prefix use independent unbiased light vertices, so B=0. At the depth bound return failure if any feasible branch has not been eliminated; a PASS requires every branch to be excluded.

The menu contains independent singleton signs, consecutive even blocks of sizes 2,4,6,8,10 with each allowed singleton offset and remaining tail pairs, and all compositions into singletons/even blocks for k<=10. Each menu element defines a genuine sign distribution; no heuristic exclusion occurs. The exact rational endpoint bound uses signed 128-bit integer cross products, with all scalar denominators and numerators bounded directly by k<=12, m<=229, d_i<=70, and lcm of block denominators <=945. The fixed-k vertex test additionally has b<=10. These ranges are well within the signed types used. The result is checked by exhaustion of a superset of every feasible degree prefix, without enumerating labelled graphs.

## 4. Complete certificate and remaining scope

The fixed-k gate covers all n>=72, and the following disjoint inclusive m intervals cover every possible edge count for n in [60,71]:

| m interval | visited prefixes | pattern tests |
|---|---:|---:|
|120--127|5|4|
|128--135|36|35|
|136--143|247|282|
|144--151|1439|1946|
|152--159|4862|8085|
|160--167|14177|30090|
|168--175|36709|104039|
|176--183|124810|519175|
|184--191|403197|2495651|
|192--199|1233100|11211437|
|200--207|2309293|26016259|
|208--215|4080140|55709857|
|216--217|5082498|72901115|
|218--221|8201791|139851546|
|222--225|13133396|262923077|
|226--229|19422707|440426549|

Every row returns PASS, with no residual prefix. Together with m>=2n this proves the claimed order bound n<=59 whenever m<=229. The code is deterministic exact arithmetic and no floating point or graph-isomorphism heuristic is involved. The Lean file OrderGateArithmetic111.lean checks seven arithmetic declarations, including two finite exact correction ranges, the robust-free and zero-side margins, the light-clique margin, the strict gate margin and interval convex coefficient, using kernel reduction and standard axioms only. The probabilistic graph rounding, polytope-vertex argument and exhaustive C++ recursion are analytic/executable rather than a single fully formalized Lean graph theorem.

## Replay

The two [replay archive parts](../sims/) coreclosure15-order59-agent111.tar.gz.b64.00 and .01 have Git blob SHA f4c7032eb9b1890ab9bd15c83e5f628634f0b0fb and 52be2b44820d94465f2a567d701c2ae1131853e3. Concatenate, base64-decode and extract; archive SHA256 783478509e87bdc81d4633eacc0f2baf56e1ccaf1bcbfba176d085e83a82ff4a. REPLAY.md provides exact commands; fixed-k and interval C++ sources, all final interval logs, and Lean arithmetic/axiom outputs are included.

This is a finite-order reduction, not a complete unrestricted solution. The remaining core census after the separately completed order-15 theorem is orders 16..59, with at most 229 edges conditional on the earlier A76 theorem. Novelty and independent review remain pending. No new original-problem count.
