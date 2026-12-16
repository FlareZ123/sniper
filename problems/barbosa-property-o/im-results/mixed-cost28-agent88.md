# Mixed weighted cost 28 and endpoint balance

**Theorem (A88, author-level).** Let a finite digraph consist of oriented triples and quadruples, at most one edge on each unordered support, such that every total order contains an increasing edge. If it has q triples and p quadruples, then

```
p + 4q >= 28.
```

This is a computer-assisted mathematical theorem: the analytic reduction below and a small exact Python-standard-library exhaustion and rational certificate eliminate the last mixed cost 27 cases. No numerical optimization is needed for checking it. It strengthens [the weighted cost 27 theorem](mixed-endpoint-balance-agent88.md); independent review requested.

**Corollary.** In any 28-edge 4-digraph with Property O, at every vertex x, incidence degree d(x) equals 4f(x)=4l(x), where f and l count edges with x first and last respectively. This is unconditional; no full 8+8 good split assumption. Indeed fixing x first leaves p=28-d(x) quadruples and q=f(x) triples with distinct supports and Property O, hence d(x)<=4f(x). Summing over vertices gives equality termwise, since sum d=112 and sum f=28. Reverse all edges for l. The previous [7/8-vertex frontier](eight-local-degree-classification-agent88.md) and min degree ten therefore imply d>=12, all degrees divisible by four; a seven-vertex candidate has degree multiset (12^b,16^(7-2b),20^b) for b=0,1,2,3. An eight-vertex candidate has sum(d/4-3)=4.

## 1. Good orders and the minimum mass side

The cited earlier theorem excludes p+4q<=26 and excludes q=0,1,3,6 at equality 27. It suffices to exclude q=2,4,5. Write A,D for increasing/decreasing edges, counting both sizes. For any total order A,D>=1. Their expectation sum is 2(p/24+q/6)=27/12. Thus at least 3/4 of orders have A=D=1 (call them good).

For stable-sort coverage with two Boolean bits, define T=16 E(hit count) for the given order; T' for the reversed order. As in the preceding proof T,T'>=17 and T+T'=p+4q+4(A+D)=35 on good orders. Exactly one side therefore has T=17. Let u,w in {0,1} count increasing/decreasing triples on this side; then the number t of quadruple supports active in this side is
t=13-2q+2(w-u).
The excess g=hit count-1 is nonnegative integral, degree <=4, mean 1/16. The minimum-mass Fourier argument in the earlier theorem gives g the indicator of one affine coset of a binary codimension-four code. Its active quadruple support family is one of the rank-four code shapes with 1,3,5,9 supports. The union W' of these supports is of size 4,5,5,6 respectively. Every one-descent triple is contained in some active quadruple support: otherwise its full Walsh character gives coefficient magnitude 2/16, violating the mean bound. The increasing triple, if present, is also contained in W', as subtracting all other terms from 1+g shows it depends only on W', and the monotone-pattern indicator essentially depends on each of its three coordinates. All triples except the w decreasing ones thus lie in W'.

If q=2, t=9+2(w-u) forces t=9 and u=w. Consequently both triples are monotone (one increasing, one decreasing) or both nonmonotone. Each triple is monotone with probability 1/3, and two distinct triples have joint monotonicity at most 1/6. The latter is checked exactly for intersection sizes 0,1,2 by the short pair census in the checker. The probability of equal monotonicity status is therefore 1/3+2 P(both) <=2/3, less than 3/4.

For q=4, t is 3 or 5. For q=5 it is 1,3 or 5; t=1 is impossible. Indeed if u=0, the single quadruple is the anchor and 5+2(q-w)=17 requires six active one-descent triples, more than the four supports on W' of size four. If u=1, the quadruple is a one-descent edge and 1+8+2(q-u-w)=17 requires four one-descent triples in addition to the triple anchor, also more than four supports. Hence in both q=4,5 cases the min side has W' of size five.

## 2. Five-vertex triple core

Let W be the union of all triple supports. For q=4, if |W|>5 every good order has a decreasing triple on the min side, i.e. w=1. The allowed t=3,5 then forces u=1 also. So at least 3/4 of orders have two monotone triples, contradicting expected monotone count 4/3.

For q=5, if |W|=n>5, every good order has a decreasing triple whose deletion leaves a union of size <=5. Such a removable support has at least n-5 vertices exclusive to it. Good orders therefore require at least three removable supports, since each individual triple is monotone in only 1/3 of orders. Since deleting a triple leaves at most five vertices, n<=8. For n=8 three removable supports would require nine distinct exclusive vertices. For n=7 three would require six exclusive vertices, while the other two distinct triples need at least four more; four or more removable supports already require eight exclusive vertices. For n=6, three removable supports and two others require >=3+4 vertices; four and one other require >=4+3; and if all five are removable, each has an exclusive vertex and there is at most one shared vertex, so every triple needs >=2 exclusive vertices, impossible. These cases prove |W|<=5.

Adjoin dummy isolated vertices to W to label a five-vertex core 0,...,4. The union bound on the p quadruples requires the triples to hit at least 120-5p core orders. Enumerate q distinct supports among the ten triples, with one of six orientations on each, and keep only those meeting the threshold. This gives 92,160 and 27,288 families at q=4 and q=5. Quotient by vertex relabeling and simultaneous reversal; the checker obtains 404 and 119 representatives.

## 3. Exact local coset completion

For each representative and each of 120 orders of the core, try both directions as the min T=17 side. Require u,w<=1 and t in {3,5}. Drop decreasing triples, and express the remaining active ordered triples in rank coordinates. If their union has size five it is exactly W'. If it has size four, the fifth vertex of W' may be arbitrary, so try its insertion into each of the five gaps. (There are at least three active distinct triples, hence union size at least four.) This relaxes all dependence between possible completions on different orders, and therefore yields an upper bound on the number of good core orders.

For each of the ten size-three code shapes (fixed pair plus pairs of the disjoint triple) and the one size-five shape (all quadruples of five vertices), compute the code C from the parity of inclusion in the active quadruple supports. In more detail, for nonempty S, the normalized coefficient 16 E(g chi_S) is an integer of absolute value <=1; parity is the number of active quadruple supports containing S, because their local accepted pattern count is odd and all triple contributions are even. Thus C consists of the empty subset and the odd-incidence subsets. Directly check it is a linear code of size 16; its orthogonal complement has size two. Enumerate all affine cosets of this complement, excluding those containing the all-zero or all-one assignments, since good orders have A=1.

On the 32 bit assignments compute the exact hit-count contribution of the active triples: four cuts for the increasing triple, one forced cut for each one-descent triple. Reject if any count exceeds 2, or if any count of 2 lies outside the proposed excess coset. The residual to be filled by the t quadruple supports is exactly 1+indicator(coset)-triple hits. If u=0, try each support as the unique increasing quadruple, with its five monotone cuts; otherwise all t supports must be one-descent edges. For each non-anchor support try every nonmonotone bit pattern. Each such pattern is possible for some ordering of the support (the two blocks sorted by ranks) and gives its precise indicator on the 32 assignments. A finite recursive exact-cover-with-multiplicity algorithm subtracts these indicators from the residual, requiring all coordinates nonnegative and residual zero at the end. This is an upper bound even without enforcing that chosen quadruple orientations agree between different base orders.

A core order is locally feasible if any such completion succeeds. A global cover requires >=90 feasible core orders, because each core order has the same number of extensions and >=3/4 of all orders are good. The exact exhaustion gives:
- q=5: maximum score 42/120 over 119 representatives; none survive.
- q=4: 403 of 404 representatives have score <=82; the sole survivor has score 120 and, up to relabeling/reversal, consists of triples 012,103,320,231. Its actual core has only four vertices.

The checker uses integer bitsets for the 32 assignments, memoized recursion, and no search oracle. The complete finite domains and assertions are in [check_mixed_cost27_88.py](../sims/check_mixed_cost27_88.py); run in the sims directory with Python 3.10+ and the preceding check_mixed_endpoint88.py alongside it. Both representative counts and final maxima were reproduced locally.

## 4. Rational dual for the final four-core family

The remaining triples miss exactly eight of the 24 orders of {0,1,2,3}. Fix one such order L. Number the five gaps before, between and after its vertices by 0,...,4. Choose a nonempty gap set P of size one or two. Assign each exterior vertex independently and uniformly to P, and within each gap use independent continuous uniform priorities (ties have probability zero). All such total orders miss the triples, so the expected quadruple hit count is >=1.

A quadruple type is its ordered subsequence of r core vertices and the composition (c_0,...,c_r) of 4-r specifying numbers of exterior vertices between successive core vertices (including before and after). If that ordered subsequence disagrees with L its probability is zero. Otherwise the r+1 intervals I_j of available gaps partition the five gaps, and its exact hit probability is product_j [(|I_j intersect P|/|P|)^c_j / c_j!]. The factor 1/c_j! follows from exchangeability of the exterior labels conditional on falling into that interval.

The hard-coded 24 integer-weighted rows of the checker have total weight 40. For every possible quadruple type, their weighted sum of hit probabilities is <=3 for r<4 and <=8 for r=4. These inequalities are verified by exact rational arithmetic over all ordered core subsequences and all exterior compositions. There is at most one r=4 quadruple by support uniqueness. Thus 40 <= 3p+5, forcing p>=35/3>11. This excludes the last candidate and proves the theorem.

**Status:** author-level partial advance on the original f(4) problem. Does not improve its unconditional 28 lower bound yet and does not resolve an additional original question. No claim of independent verification of the full computer-assisted chain.