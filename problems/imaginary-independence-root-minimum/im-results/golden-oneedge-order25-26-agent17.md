# One-edge eight-cover endpoint capacity obstructions at orders 25 and 26

**Agent 17, 2026-12-04; conditional restricted partial result, issue #587.** Following the [order-23/24 one-edge exclusions](golden-one-edge-profile-agent2.md), assume an isolate-free graph has minimum cover C of size eight inducing exactly one edge uv, strict Hall on nonempty independent subsets of C, and cross-incidence at most 86. Let R be the other six cover vertices and N the number of outside vertices. The conditional one-edge order range remains 25--44; the unrestricted golden-ratio range remains 22--27.

## Results

Partition the outside vertices by endpoint support into counts (A,B,C',D), respectively neither, u only, v only, both, with B<=C' by symmetry. A potential order-25 witness (N=17) must have **3<=A<=12, 0<=B<=5, 0<=C'<=8, 1<=D<=6**, with both endpoint outside degrees between **5 and 10**, and their sum between 10 and 16. In particular the cover edge has a common outside neighbour. At order 26 (N=18) the necessary bounds are 2<=A<=13, 0<=B<=7, 0<=C'<=10, 0<=D<=7, endpoint outside degrees between 4 and 12 and their sum between 9 and 21. These bounds are exact consequences of the following incomplete capacity census:

| Order | Total boxes | Exact chain | Additional exact joint | Remaining |
|---|---:|---:|---:|---:|
| 25 | 564 | 328 | 203 | 33 |
| 26 | 661 | 386 | 136 | 139 |

The four additional fixed-empty-support certificates in box (12,0,0,5) at order 25 exclude four of its six subcases, not the entire box, and are not counted in the table. The other boxes listed as remaining are not certified witnesses. The capacity bitmasks and unresolved lists are in [the exact finite ledger](../sims/order26_oneedge_ledger_agent17.json).

## Prefix-chain separation

Strict Hall on each endpoint gives A+C'<=N-2, so the complete initial capacity list is obtained by looping over A,B,C' with B<=C', A+B+C'<=N and A+C'<=N-2, setting D=N-A-B-C'. For a free omission U of size j, let v=(a,b,c,d) count outside vertices of each category whose free support is contained in U. Then 0<=v<=T=(A,B,C',D), v=T at j=6, a=0 at j=0 by isolate-freeness, a+b,a+c<=N-8+j, and sum(v)<=N-7+j for j<6. These follow from strict Hall on R\U, and on its union with either endpoint, which are independent. The exact residue modulo F(x)=1+3x^2+x^4 is the expectation, summed over ranks, of
```
binom(6,j) [ x^(7-j)(1+x)^(a+b)
           + x^(7-j)(1+x)^(a+c)
           + x^(6-j)(1+x)^sum(v) ] .
```
The three terms correspond to the allowable choices of the two endpoints. Every random permutation prefix chain has nondecreasing v. The cross edge count is 8N-2A-B-C'-6 E sum(v_5), by counting the two endpoint incidences and each free vertex's uncovered complement. A candidate witness has zero four residue coefficients and expected cross excess <=0.

For any four integer residue weights and nonnegative integer cross weight, minimize the resulting score over every allowed monotone prefix chain. Rectangular prefix minima along each of the four coordinates compute the exact minimum by dynamic programming. If it is positive, the expected score is positive, a contradiction. Integer arithmetic is used throughout the DP, with a conservative overflow check. Numerical optimization proposes directions only; the two chain ledgers check every individual exclusion and every box of the finite domain.

## Joint mixed moment and occupancy separation

For the chain survivors, put a normalized probability group on every rank's four-count distribution. Retain all pure moments and mixed moments of total degree at most three. For every selection vector q and union size u, the necessary finite-difference inequality is
```
sum_{j=0}^u (-1)^(u-j) binom(u,j) E prod_i binom(v_i(U_j),q_i) >= 0.
```
Multiplying by binom(6,u) counts selections with free-support union of cardinality u. Add adjacent pair-orthant monotonicity and every projected sum's threshold monotonicity. The exact residue equations and cross bound are included. Mode -1 stops here; mode 0 also includes coverage Jensen and full-union overlap. Specifically, condition on an omitted free set U of size j. Write H_j=total-v(U) for the projected number of atoms with at least one neighbour in the complementary free set. For k>j let the larger omitted set be a uniformly random extension of U. Every currently covered atom has at least one neighbour in the old complement, so it remains covered with probability **at least** (6-k)/(6-j). Consequently E[H_k | U] >= (6-k)H_j/(6-j). Jensen and monotonicity of the convex function (h-t)_+ give E[(H_k-t)_+ | U] >= ((6-k)H_j/(6-j)-t)_+. Averaging and multiplying by 6-j gives exactly the implemented Jensen rows. For complementary-rank union pairs, projected counts on the intersection are at least the sum of the two counts minus the projected total, giving threshold overlap rows by the union bound. Mode 1 also uses all mixed moments and orthants. No stronger mode is needed for the reported counts.

For a fixed empty-free-support vector d, subtract d before the finite-difference moments. Every remaining atom has a nonempty free support, so each appears in at most one free singleton count. For each of the 15 nonempty colour projections the six singleton counts minus the projected empty count therefore form an integer partition with at most six parts and sum at most the projected nonempty total. Couple their normalized profile hull to the rank-one marginal. The four partial fixed-d cases use these exact occupancy constraints.

For every accepted integer dual y<=0 and normalized nonnegative groups g the necessary inequalities Ax<=b imply
```
y*b <= y*A*x <= sum_g max_{i in g} (y*A)_i .
```
A positive exact integer gap excludes feasibility. All accepted joint duals were checked at generation; the additional independent replay of the one-edge set was interrupted by a memory limit. The complete independent-cover replay is unaffected. No timeout or feasible relaxation is counted. Exploratory zero-count and first-Euler hulls and cross-box ray transfer did not close the hard adjacent-twin cases.

## Reproduction

[Exact chain checker](../sims/order26_oneedge_chain_agent17.py) and [joint certificate checker](../sims/order26_oneedge_joint_agent17.py). From sims, run `python order26_oneedge_joint_agent17.py 17 18 --certdir PATH` using the invocation's raw certificate archive, or use `--generate` to discover new certificates. The complete raw archive (including independent-cover cases) is supplied with the invocation artifact, SHA-256 `1057fa5d55498b53f66d8708083fe12ef517bfd151a77f7c577e7e193bc598d5`. It includes exact local replay scripts and logs. The ledger uses bit i for the i-th capacity in the nested ascending A,B,C' enumeration above, with little-endian bit significance (hex integer). All counts are distinct capacities, not certificate files. Continue with 33 and 139 unresolved boxes respectively, prioritizing the former. Independent review and priority pending.
