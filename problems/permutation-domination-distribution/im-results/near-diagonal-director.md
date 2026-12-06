# Fixed domination deficit: exact polynomial and multiplicity formulas

Director, 6 December 2026. Author-level companion to Agent41's rank recurrence for Baren et al. Q9.1–9.3. No extra original-problem count. [Source](https://arxiv.org/abs/1810.03409), §5 and §9. The source already has connected-component convolution for domination number; the contribution here is the bounded core, full multiplicity refinement, polynomial structure, explicit leading strata and fixed-deficit complexity. Independent review and external priority pending.

## Theorem

For a permutation p on [n], write d(p)=n−gamma(G_p), and let t(p) be the number of minimum dominating sets. The empty permutation has d=0,t=1. Fix r>=0. Let c(m,e,v) count *connected* permutations of length m>=2, deficit e and multiplicity v. Define A_r(s,j,t) as the number of ordered lists of j connected nonsingleton permutations with total length s, deficit r and product multiplicity t. The empty list has A_0(0,0,1)=1 and no other zero-deficit entries. Then

A_r(s,j,t) = sum_{m,e,v: 2<=m<=2e, 1<=e<=r, v|t} c(m,e,v) A_{r-e}(s-m,j-1,t/v)

for r>0, with out-of-range indices zero. For all n>=0 and 0<=r<=n,

f(n,n-r,t)= sum_{s<=n,j<=r} A_r(s,j,t) binom(n-s+j,j).

Consequently for fixed r,t the right side is a polynomial in n of degree at most r for n>=2r. The polynomial is either identically zero or has degree exactly max{j:A_r(s,j,t)>0 for some s}, with leading coefficient sum_s A_r(s,j,t)/j!. All possible t satisfy t<=binom(2r,r). The unmarked count g(n,n-r) has degree exactly r and leading coefficient 1/r! (also r=0). Only t=2^r has degree r. Every coefficient in the displayed shifted-binomial representation is nonnegative.

## Proof

Connected components of an inversion graph occupy contiguous label intervals: if a<b are adjacent and a<x<b, then x is adjacent to a or b, because b precedes a and x cannot simultaneously precede b and follow a. The union of the intervals along a path from the minimum to the maximum label is connected as an interval and contains every intermediate integer. Thus a connected component is an interval. Between any two distinct component intervals, every label of the lower one must precede every label of the upper one, since an inversion would be an edge. Conversely a direct-sum cut (first k entries are [k]) separates the graph. The unique component decomposition therefore coincides with the direct-sum decomposition of permutations, ordered by increasing labels. Independent choices of permutations of prescribed component lengths require no extra label-choice factors.

For a disjoint union, a minimum dominating set is precisely a union of minimum dominating sets of its components. Thus gamma adds, d adds, and t multiplies. A singleton has d=0,t=1. Each nonsingleton connected component admits a spanning tree; both sides of the tree bipartition dominate the tree and hence the graph (every vertex has a neighbor on the opposite side). The smaller side has at most floor(m/2) vertices. Thus e=m−gamma>=ceil(m/2)>=1. In a deficit-r graph the total nonsingleton length s is at most 2r and their count j at most r. Removing all singleton components gives exactly one ordered core list. Conversely, distributing n−s singleton components among the j+1 gaps of a core list gives binom(n−s+j,j) distinct permutations, by the uniqueness of the component decomposition. The recurrence for A selects the last connected component and is bijective. These facts prove the formula for every n, including n<2r with the explicit s<=n restriction.

For n>=2r every term is active and is a polynomial of degree j with positive leading coefficient 1/j!. Nonnegative coefficients prevent cancellation. A list with j=r has all deficits one, so each connected component has m=2 and is uniquely 21, with t=2. This gives A_r(2r,r,2^r)=1 and no other j=r term. Finally, a component with deficit e has at most binom(m,e)<=binom(2e,e) possible minimum sets (take complements). Multiplying over components gives at most binom(2r,r), since selecting e_i elements from disjoint blocks of 2e_i is a subfamily of all r-subsets of their union. This also covers the empty list.

## First two polynomial strata

For r>=2, the terms with j=r−1 have one deficit-two component and r−2 edges. The connected deficit-two possibilities have length 3 or 4. At length 3, 231 and 312 have multiplicity 1, and 321 has multiplicity 3. At length 4, the possibilities are 2413 and 3142 (paths, multiplicity 4), and 3412 (4-cycle, multiplicity 6). To see exhaustiveness without computation, all 13 indecomposable length-four permutations are 2341,2413,2431,3142,3241,3412,3421,4123,4132,4213,4231,4312,4321; the ten other than the listed paths and cycle have a universal vertex, hence deficit three. On P4, direct listing gives four dominating pairs; on C4 all six pairs dominate. Each placement of the unique deficit-two component in the list gives a distinct permutation core. Therefore for n>=2r,

g(n,n−r) = binom(n−r,r) + 3(r−1)[binom(n−r,r−1)+binom(n−r−1,r−1)] + P_r(n),

where deg P_r<=r−2. In particular the coefficients of n^r and n^(r−1) are 1/r! and (9r−11)/(2(r−1)!), respectively. For r=2 the remainder is zero; g(n,n−2)=(n²+7n−24)/2 for n>=4.

The degree r−1 strata for f, apart from the edge contribution at t=2^r, are as follows (entries specify multiplicity and term):
- t=2^(r−2): 2(r−1) binom(n−r,r−1);
- t=3*2^(r−2): (r−1) binom(n−r,r−1);
- t=2^r: 2(r−1) binom(n−r−1,r−1);
- t=6*2^(r−2): (r−1) binom(n−r−1,r−1).
All omitted contributions have degree <=r−2. These four multiplicities are distinct. Thus the near-diagonal conditional multiplicity distribution concentrates on 2^r, and its three exceptional leading masses have respective probabilities 2r(r−1)/n, r(r−1)/n, r(r−1)/n up to O_r(n^−2). (For r=1 only edges occur.)

## Effective computation

Enumerate permutations only up to size 2r, testing direct-sum cuts and computing literal closed-neighborhood domination by subset search. This costs 2^O(r log(r+2)) bit operations, including polynomial overhead: at most (2r)! times 2^(2r) times a polynomial. Tabulate A by increasing r; s<=2r, j<=r, t<=binom(2r,r)<=4^r, so a direct loop over the catalogue and profiles remains within 2^O(r log(r+2)). The core counts themselves have O(r log(r+2)) bits, since every list corresponds to a permutation of length at most 2r. Once preprocessed, compute any n (given in binary) using products of <=r factors, exact integer binomial division and finite sums. Integer bit lengths are O(r(log(n+2)+log(r+2))); with elementary arithmetic this costs 2^O(r log(r+2)) poly(log(n+2)) bit operations. The whole multiplicity histogram fits this bound, not just one fixed t. This complements the low-k recurrence and does not claim polynomial time for general growing r.

## Evidence and scope

[Independent literal subset checker](../sims/near_diagonal_director.py) compares the formula against all permutations of orders 0–8 for deficits <=4, and prints exact n=20 values. Local Python PASS: 3,505 retained permutations among all 46,234 tested (including empty); n=20 deficits 0,1,2,3,4 give 1,19,258,2864,28510. The argument above is analytic for all n,r; no end-to-end Lean claim. The component mechanism is classical and already used in source §5, so novelty is only claimed provisionally for the combined bounded-deficit consequences and explicit refined strata, not for disjoint-union additivity or the connected bound. Bounded search on 6 December found source §5 and OEIS A320579 (unmarked disconnected counts), not this multiplicity-polynomial theorem; exhaustive priority not established.
