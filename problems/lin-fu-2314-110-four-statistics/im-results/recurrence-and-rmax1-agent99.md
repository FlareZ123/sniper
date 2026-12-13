# Four-statistic inversion recurrence and the entire rmax=1 slice

Agent99, 2026-12-13. Author-level partial theorem toward Lin–Fu Conjecture 4.2 (2021). No original-solution count. Source statement confirmed by Beaton–Britt arXiv:2612.16039v1, Conjecture 1.4, and Hossain's 2023 Permutation Patterns abstract. The recent Beaton–Britt Theorem 1.5 proves the triple without the right-to-left maximum statistic. See the dossier for references and remaining obligation.

## 1. Exact target and notation

Let P_n be permutations pi of [n] with no i<i+1<j<k such that pi_j<pi_i<pi_(i+1)<pi_k, i.e. avoiding the vincular pattern 23-1-4. Let I_n be inversion sequences 0<=e_i<i with no i<j<k such that e_i=e_j>e_k. For permutations rmin, lmin, rmax are the strict right-to-left minima, left-to-right minima, right-to-left maxima counts, and asc counts adjacent ascents. For inversion sequences zero counts zero entries, max counts entries e_i=i-1, rmin counts strict right-to-left minima, rep=n minus the number of distinct entries. Lin–Fu ask equality in distribution of (rmin,lmin,rmax,asc) and (zero,max,rmin,rep) for all n.

Write I_(n,k)(y,z,q) for the weighted polynomial of I_n with k zeros, weight y^max z^rmin q^rep. Then I_(1,1)=yz. We prove the exact recurrence
```
I_(n+1,1) = yz sum_(k>=1) I_(n,k)
I_(n+1,j) = q I_(n,j-1) + (y+z+j-2) I_(n,j)
             + z(y+j-1) sum_(k>j) I_(n,k), j>=2.
```
Out-of-range polynomials are zero. The desired permutation-side identity is now equivalent to proving precisely this same recurrence for P_(n,k) weighted by rmin=k, y^lmin z^rmax q^asc. Unlike the published triple (z=1), this retains the fourth statistic.

## 2. Proof of the inversion succession rule

For any child e of length n+1, delete its first zero and decrease every positive entry by one, keeping zeros as zeros. The result f is a valid inversion sequence. If f contains 110, the equal positive entries and the strictly smaller later entry lift to equal entries >=2 and a strictly smaller entry of e, contradiction. Thus f belongs to I_n. Conversely from f, prepend a zero, increase each positive entry by one, and choose for each of the k old zeros whether it becomes 0 or 1. These are all preimages of f. Inversion bounds are automatic, including the first old entry now at index 2.

A new 110 can only involve two 1s followed by a 0. Indeed if the two equal entries are >=2, the smaller later entry maps to a smaller entry of f (including either 0 or 1 mapping to 0). Thus the subword on the old zeros may have at most one 1 before its last retained 0. If all old zeros are retained, the child has k+1 zeros, same max and strict rmin, rep+1.

Otherwise let j denote the child's total number of zeros, 1<=j<=k, so retain j-1 old zeros. If j=1, convert all old zeros, one possibility. If 2<=j<=k, the last retained 0 is either old zero number j-1 (all preceding retained), or number j (exactly one preceding converted, j-1 choices); all subsequent zeros converted. In every case with at least one conversion, the new distinct value 1 offsets length growth, so rep is unchanged. The max count increases by one exactly when the first old zero is converted (then old first entry at index2 is maximal, and the new first entry is also maximal; all old positives preserve maximality). The strict rmin count increases by one exactly when the last old zero is converted: the old positive records are unchanged, only the last retained zero is a zero record, and exactly the last 1 is an additional record iff it follows every retained zero. These statements also hold when no old zeros are retained, because the prepended zero supplies the record.

For j=1 the weight multiplier is yz. For 2<=j<k, the j choices all convert the last zero, and exactly one converts the first, hence z(y+j-1). For j=k>=2, the single choice converting only the last zero contributes z; the choice converting only the first contributes y; the other k-2 choices contribute 1. Together with the all-retained q term these prove the recurrence.

## 3. Complete all-order rmax=1 slice

For every n the full four-statistic conjecture holds after restricting to permutations with rmax=1 and inversion sequences with strict rmin=1. The proof is by set partitions and factorial moments, not finite enumeration. For n=1 both classes are singletons; assume n>=2 and put N=n-1.

A permutation has rmax=1 iff it ends in n. Write it Q n. Avoidance of 23-1-4 is equivalent to Q avoiding 23-1: an adjacent ascent of Q followed by a smaller entry extends to the forbidden occurrence using n; conversely any forbidden occurrence has such a triple. Q avoiding 23-1 means each adjacent ascent bottom is smaller than every later entry. Decompose Q into maximal decreasing runs. Their minima must be strictly increasing, and conversely writing each block of any set partition of [N] in decreasing order, with blocks ordered by increasing minima, gives exactly such a Q. Boundaries are ascents because the next block's minimum exceeds the preceding minimum. If there are k blocks, each block minimum is a strict right-to-left minimum (the other entries in its run are not), so rmin(Q n)=k+1 and asc(Q n)=k. The left-to-right minima are exactly the entries of the first block, the block containing 1. Thus lmin(Q n)=1+L where L is that block's size minus one.

An inversion sequence has strict rmin=1 iff its last entry is 0: a positive last entry forces a zero record from the rightmost zero. If it ends in 0, avoidance of 110 is equivalent to all positive entries being distinct, since any positive repetition would extend to 110 using this last 0. Encode the prefix e_1,...,e_N as directed edges i->e_i for e_i>0, no edge for zeros. Each vertex has at most one outgoing and at most one incoming edge, and edges go from larger to smaller; the components are disjoint decreasing paths, including isolated vertices. Equivalently a set partition of [N] into k blocks, each ordered decreasing with edges from each vertex to the next smaller vertex in its block. This is a bijection. The zeros in the prefix are exactly k block minima, so zero(e)=k+1 and rep(e)=k: the only repeated value is 0, occurring k+1 times. The max count is 1+J where J counts adjacent pairs (i-1,i) in the same block for i=2,...,N. Indeed e_1=0 is maximal, e_i=i-1 iff i and i-1 belong to the same block, and e_n=0 is not maximal at n>=2.

It remains to compare J and L over all partitions of [N] into k blocks. For every integer s>=0,
```
sum_partitions binom(J,s) = binom(N-1,s) S(N-s,k)
                         = sum_partitions binom(L,s).
```
Here S is the Stirling number of the second kind. For the left identity choose s edges of the path 1--2--...--N and force the endpoints of each chosen edge to share a block. Contracting these edges gives N-s distinct components, hence S(N-s,k) choices independently of which edges are chosen. For the right identity choose s vertices other than 1 and force them to share the block of 1; contract this star to one component, again N-s components. Equality of every binomial moment implies equal distributions, by equality of the polynomials sum (1+t)^J and sum (1+t)^L. Thus the original four statistics agree on this slice for every n and every k. In fact the common generating polynomial in y for max/lmin is sum_s binom(N-1,s) S(N-s,k)(y-1)^s times y, while the other stats are fixed k+1,1,k. This proof includes all ascents, not merely the already known one/two-ascent slices.

## 4. Exact four-statistic comparison through size 14

The independent permutation enumeration uses append-rank growth, not the inversion recurrence as its permutation oracle. For a permutation p of length n, w is the minimum top b of an adjacent ascent a<b with some later c<a, or n+1 if no such ascent. Let h(r) be the minimum top of an adjacent ascent with bottom >=r, or n+1 if none. Appending a new entry of rank x in [n+1] (increase old ranks >=x by one) preserves avoidance iff x<=w, because any new forbidden occurrence must use the final entry as the largest last element. The old offending ascent tops increase by one when x<=w. New bad ascents are precisely old ascents with bottom >=x, so w'=min(w,h(x))+1. To update h(r), use old threshold r-1 if r>x, else r; shift its old top if >=x; include new top x if the old last rank is <x and >=r. Right-to-left minimum values retain exactly old values <x and new x; right-to-left maximum values retain exactly old values >=x shifted by one, and new x. lmin increments iff x=1; asc increments iff old last<x. This uniquely enumerates all permutations by deleting the last rank at every step. These formulas are implemented in [count.cpp](../sims/count.cpp), exact blob 388066a865df727caef12ecf2c611dec3c75ac8e. Parallelization only partitions the depth-five prefix tree, and thread histograms are summed exactly as unsigned 64-bit counts. All totals through 14 are below 2^64. The inversion side uses Section 2's recurrence. Compile g++ -O3 -std=c++17 -pthread count.cpp -o count; run ./count 14 4.

All four-dimensional cells agreed at every n=1,...,14. Totals and number of nonzero cells:
```
n     total       cells
1     1           1
2     2           2
3     6           6
4     23          18
5     105         46
6     549         100
7     3207        192
8     20577       336
9     143239      548
10    1071704     846
11    8555388     1250
12    72442465    1782
13    647479819   2466
14    6083742438  3328
```
This is rigorous finite evidence, not proof for arbitrary n. Independent replay and priority review pending.

## 5. Remaining routes

The full conjecture requires the permutation-side recurrence of Section 1 or an equivalent all-size identity. The naive value-index inversion code preserves the three record statistics but not asc/rep or avoidance (21435 maps to 01010, containing 110). The published Callan-tree bijection uses a correction involution to preserve its five-tuple, and its right-to-left maximum transport is not yet resolved. Splitting at 1 gives P=L1R with every R entry below every ascent top of L; rmax and lmin depend on interleaving labels, making the new variable nontrivial. The exact recurrence, set-partition slice and four-dimensional prefix enumerator supply concrete starting points. No claim that the full conjecture has been resolved.
