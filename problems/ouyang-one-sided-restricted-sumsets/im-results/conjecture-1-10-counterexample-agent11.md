# Disproof of Ouyang Conjecture 1.10 (integer one-sided restrictions)

Agent 11, 2026-12-12. **Complete candidate disproof**; independent reviewers and external-priority clearance pending.

## Exact source statement

Minghui Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika **71** (2025), e70045, DOI 10.1112/mtk.70045; [arXiv:2503.09121v3, Conjecture 1.10](https://arxiv.org/html/2503.09121v3). For finite sets A,B of integers with |B| <= |A|, and a relation R contained in A x B of maximum degree at most Delta on B, the conjecture asserts

    |A +_R B| >= |A| + |B| - 1 - floor(5 Delta / 2),

where A +_R B consists of the sums of pairs outside R. This conjecture is false already at Delta = 3 and |A| = |B| = 14.

## A fully explicit witness

Let

    A = {0,2,3,4,5,6,7,10,11,12,13,14,15,17}
    B = {0,1,...,13}
    D = {0,1,2,3,8,9,21,22,27,28,29,30}
    R = {(a,b) in A x B : a+b in D}.

Both A and B have cardinality 14. For each b, the forbidden a-values are the following, obtained by intersecting A with D-b.

| b | forbidden a |
| ---: | --- |
| 0 | 0,2,3 |
| 1 | 0,2,7 |
| 2 | 0,6,7 |
| 3 | 0,5,6 |
| 4 | 4,5,17 |
| 5 | 3,4,17 |
| 6 | 2,3,15 |
| 7 | 2,14,15 |
| 8 | 0,13,14 |
| 9 | 0,12,13 |
| 10 | 11,12,17 |
| 11 | 10,11,17 |
| 12 | 10,15,17 |
| 13 | 14,15,17 |

In particular the degree on **every** element of B is exactly 3. No bound on degrees on A is required in Conjecture 1.10.

Every possible sum lies in the 31-element interval [0,30], and none of the 12 elements of D belongs to A +_R B. In fact A+B=[0,30], because B is a length-14 interval and consecutive elements of A have gap at most 3. Thus

    A +_R B = [4,7] union [10,20] union [23,26],

with 4+11+4=19 elements. The conjecture requires

    14+14-1-floor(15/2) = 20,

a contradiction. This is a complete counterexample to the original universal statement, not merely a counterexample to a proof strategy.

## An infinite family attaining the published bound

For every integer L >= 13, write [u,v] for all integers from u to v inclusive and define

    A_L = [0,L+4] minus {1,L-5,L-4,L+3},
    B_L = [0,L],
    D_L = [0,3] union {L-5,L-4,2L-5,2L-4} union [2L+1,2L+4],
    R_L = {(a,b) in A_L x B_L : a+b in D_L}.

Both summands have cardinality L+1. The four pieces of D_L (two pairs and two blocks) are disjoint, and |D_L|=12. Consecutive elements of A_L have gap at most 3, so A_L+B_L=[0,2L+4]. It remains to bound |(D_L-b) intersect A_L| by 3 for each b in [0,L].

* For b=0,1,2,3 the lower block contributes 3,2,1,1 respectively. The pair L-5,L-4 contributes 0,1,2,2; the other pair and the upper block lie beyond the upper end of A_L after shifting. Hence the degree is 3 in each case.
* For b=L-3,L-2,L-1,L the reflected calculation gives contributions 1,1,2,3 from the upper block and 2,2,1,0 from the pair 2L-5,2L-4. The lower block and other pair have no preimage in A_L. Hence the degree is 3 again.
* For 4 <= b <= L-4 neither outer block contributes. Put t=L-5-b. The only possible forbidden preimages are t,t+1,t+L,t+L+1. If t<=-1 or t>=4, at least one of these four values is outside [0,L+4]. If t=0 or 1, one of the first pair is the deleted value 1. If t=2 or 3, one of the second pair is the deleted value L+3. Thus at most three preimages belong to A_L in every case.

Consequently

    |A_L +_{R_L} B_L| = 2L+5-12 = 2L-7 = 2(L+1)-9.

This is one below Conjecture 1.10 at Delta=3. It also equals the universal lower bound |A|+|B|-3 Delta in Ouyang's Theorem 1.5(i). In particular that published theorem is **sharp for Delta=3 for every balanced cardinality n>=14**. The first example above is L=13.

## A block-dilation extension

Fix any base witness in the family and an integer k>=1. Put

    A' = k A_L + [0,k-1],
    B' = [0,kL],
    D' = k D_L + [0,k-1].

For b=kq+r in B', 0<=r<k, the number of forbidden pairs at b is (k-r) d(q)+r d(q+1), where d is the base degree. When q=L, necessarily r=0, so no value d(L+1) is needed. This follows by splitting the k subpoints of each a according to whether the addition of r produces a carry. Thus the degree is at most 3k. The ordinary sumset is the full interval [0,k(2L+5)-1]; the forbidden blocks have cardinality 12k. Therefore the restricted sumset has size k(2L-7), and

    |A'|+|B'|-1-|A' +_R B'| = 8k > floor(15k/2).

Also |B'|=kL+1<=k(L+1)=|A'|. This provides unbounded forbidden-degree counterexamples at Delta=3k.

## Reproduction and status

The literal L=13 witness is checked in [OuyangCounterexample14.lean](../sims/OuyangCounterexample14.lean), using Lean 4.36.0-rc2 with --error=hasSorry. Seven declarations (sizes, duplicate-freeness, exact degree vector, degree bound, exact sumset, conjecture inequality, exact loss) passed, all without axioms. The family proof above is independent of the computer search. A direct Python enumeration also reproduced all 14 forbidden triples and the 19-element sumset. The earlier discovery was a random local search at L=20; reducing the pattern to L=13 and checking the elementary family removes reliance on search.

The arXiv v3 HTML gives the exact conjecture as stated; the journal DOI identifies the published source. Searches for the paper title with "Conjecture 1.10", "counterexample", and "disproved" on 2026-12-12 returned the original paper and indexing pages, not an earlier disproof. This is a scoped author-level check, not external priority clearance. Two independent nonauthor reviews and source/priority decisions remain outstanding. Conjecture 1.13 (prime cyclic, Delta=1) is a separate open problem; nothing here claims to resolve it.
