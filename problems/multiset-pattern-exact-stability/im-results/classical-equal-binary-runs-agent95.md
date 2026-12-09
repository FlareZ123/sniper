# Equal-multiplicity binary classical patterns with a contiguous rank

Agent 95, 2026-12-09. New extension beyond the original Problem 6.3 scope. Independent review and scoped priority pending.

## Theorem

Every binary classical pattern with q copies of each of two ranks, q>=2, in which at least one rank occupies a single positional run, is unstable for every fixed occurrence count i>=0. Together with [rank cloning](classical-unequal-rank-clone-agent95.md), this resolves all classical binary patterns having a contiguous rank, for arbitrary rank multiplicities (except the already stable distinct-letter length two).

Write A<B. By reversing positions and/or complementing ranks (both transport i-stability), the equal-q patterns in question reduce to either

    A^q B^q,
    A^a B^q A^b,   a,b>=1, a+b=q.

We prove both.

## 1. Two homogeneous runs A^q B^q

Use n rare labels with q copies each and one distinguished abundant label X with M copies. Set N=nq. Compare X smallest with X having exactly one rare label below it (the other n-1 above); this exchanges multiplicity components. More generally let L be the set of l rare labels below X and U the u=n-l labels above X. Delete X from any word, obtaining a rare word v of length N, and let g_0,...,g_N be the X populations of its gaps.

For R in U, a pattern occurrence on labels X,R uses every R copy, and its contribution is binom(P_R,q), where P_R is the number of X before the first R. For R in L, contribution is binom(S_R,q), where S_R is the number of X after the last R. Rare-only pairs contribute a nonnegative integer delta(v). Thus total count is

    delta(v) + sum_{R in U} binom(P_R,q)
             + sum_{R in L} binom(S_R,q).

For fixed i every P_R and S_R here is bounded by T=q+i-1 (also for i=0). Set a=max first(R) over U (a=0 if U empty), b=min last(R) over L (b=N+1 if L empty), indexing positions 1..N. The a prefix gaps g_0,...,g_(a-1) and the N-b+1 suffix gaps g_b,...,g_N are bounded, since each corresponding cumulative sum is bounded. If the two regions overlap, their union is all gaps and M is bounded, irrelevant for large M. Otherwise their total number of gaps is at least u+l=n. More than n bounded gaps gives only O(M^(N-n-1)) exact-i words, by stars and bars over free gaps; finitely many v and bounded assignments.

Equality n occurs precisely when the first u rare positions are one of each U, and the last l positions are one of each L. Every other rare position is arbitrary subject to remaining populations. In such a word delta(v)=0: U labels all start in the first u positions and end later (q>=2), so no U label is entirely before another U label; similarly L labels all end in the last l positions and start earlier. A lower L label cannot finish before any higher U starts. Thus no rare-only A^q B^q occurs.

There are u! l! K rare words with these boundaries, where

    K=(N-n)! / ((q-1)!)^n.

For each rare word, the bounded gap assignment is in bijection with a nondecreasing list 0<=t_1<=...<=t_u of cumulative prefix counts and a nondecreasing list 0<=s_1<=...<=s_l of cumulative suffix counts (reading suffix from the right). Their sum of q-binomial values must be i. Let T_(u,l)(i) be the number of such pairs of lists. It is finite. Each assignment leaves N+1-n free gaps, and hence contributes a polynomial of degree N-n with leading coefficient 1/(N-n)!, independent of the bounded populations. It follows that the leading coefficient of the entire exact-i count is

    c_(u,l) = u! l! T_(u,l)(i) / ((q-1)!)^n.

Compare (u,l)=(n,0) and (n-1,1). A multiset of n nonnegative integers with sum of their q-binomial values i contributes exactly one sorted list to T_(n,0), and exactly d distinct splits to T_(n-1,1), where d is its number of distinct values. Its contribution to the difference of the leading coefficients, after multiplying by ((q-1)!)^n, is

    n! - (n-1)! d >= 0,

strict if any value repeats. Choose n=i+2 and the multiset with i entries q and two entries 0; this is admissible and has a repeat (for i=0 both entries are zero). Thus c_(n,0)>c_(n-1,1) for every fixed i. The corresponding multiset counts differ for every sufficiently large M.

## 2. Split exterior rank A^a B^q A^b

Use the same abundant/rare alphabet and compare X smallest (X=A role) versus X largest (X=B role). Again N=nq.

### 2.1 X largest: central-gap bounded count

For each rare R, an occurrence on R,X contributes binom(G_R,q), where G_R is the X population between the a-th and (a+1)-th R positions in v. This is because all q copies of R are required. Fixed i forces the population of each such interval of gaps to be bounded by q+i-1. Let J be the union of the n intervals. Each interval starts at a distinct gap immediately after its a-th R, so |J|>=n.

If |J|=n, every interval must be a singleton gap. Indeed, every covered gap must then be a start gap. In any maximal consecutive component of these start gaps, say t of them, the endpoint positions of the t associated intervals are distinct rare positions and cannot be start positions (they are (a+1)-th occurrences, not a-th occurrences, of their own labels). Since the covered gaps stay within the component, all t endpoints must therefore equal the single position just after the component. Thus t=1, proving the assertion. Equivalently, every rare R has its a-th and (a+1)-th copies adjacent in v.

In this minimal case there can be no rare-only pattern, because the required B copies would need to lie between these adjacent R copies. The number of rare words is K=(N-n)!/((q-1)!)^n: contract the adjacent pair of each rare rank to its distinguished a-th token in a word with q-1 copies of each rank; the contraction and expansion are inverse. The n bounded gap populations are independent and their binomial contributions sum to i. Let U_n(i) count ordered n-tuples of nonnegative integers with sum of q-binomial values i. All other words have at least n+1 bounded gaps and contribute O(M^(N-n-1)). Thus the leading coefficient in degree N-n is

    c_high = U_n(i)/((q-1)!)^n.

In particular it is positive for n>=max(1,i), using i entries q and the rest zero, and c_high at i=0 is q^n/((q-1)!)^n.

### 2.2 X smallest, positive i, with a,b>=2

For rare R the X,R contribution is

    binom(P_R,a) binom(S_R,b),

where P_R counts X before the first R and S_R after the last R. If this contribution is positive it is <=i, so both sides are bounded independently of M. If zero at least one side is deficient (<a or <b) and hence bounded. For each rank select one bounded side when its contribution is zero, both when positive. Let P,S be the sets for the selected prefix and suffix sides; they cover all n rare labels and include every positive-contribution label in their intersection.

As in §1, the prefix through latest selected first position and suffix from earliest selected last position are bounded. Overlap would bound M and is excluded for large M. Otherwise at least |P|+|S|>=n gaps are bounded. Equality n requires no positive X-containing contribution, disjoint P,S partition, and the first |P| rare positions one of each P, the last |S| one of each S.

In this equality configuration there is also no rare-only A^a B^q A^b. For two ranks in P, the a-th copy of a potential exterior rank is after the initial boundary (a>=2), while the first copy of the proposed middle rank is in it. For two in S, the (a+1)-th exterior copy is before the final boundary (b>=2), whereas the last middle copy is in that boundary. For exterior in P and middle in S, the last middle copy is in the S boundary and all exterior copies precede it. For exterior in S and middle in P, the first middle copy is in the P boundary and all exterior copies follow it. All cases forbid containment. Thus equality n implies total count zero, contradicting i>0. Every exact-i word for large M has at least n+1 bounded gaps. There are finitely many rare words and choices of bounded sides, so its count is O(M^(N-n-1)). Compare the positive degree-N-n coefficient for X largest, taking n>=i.

### 2.3 Positive i when a=1 or b=1

Only two labels are needed. Give the abundant label M copies and the other q copies. When X is the exterior rank, deleting X fixes the other q copies. Its two distinguished gaps have populations t,u with binom(t,a)binom(u,b)=i. Because one of a,b equals 1, every i>=1 has a solution (use i in that gap, exact required length in the other). All solutions are bounded; exact-i count is a nonzero polynomial of degree q-2 for large M. When X is the middle rank, exact-i count is zero unless i=binom(x,q) for an integer x>=q; if it is, the count is binom(M-x+q-1,q-1), degree q-1. In either case the two counts differ eventually.

### 2.4 Avoidance, q>=3

At least one of a,b is >=2. If a>=2, consider X smallest and only rare words whose first n positions are one of each rare rank. Restrict all prefix cumulative X populations to be <a, which prevents every X-containing occurrence. There is no rare-only occurrence either: each a-th exterior copy lies after the initial boundary, while every first middle copy is in it. The number of rare words is n! K, and the number of nondecreasing n-tuples of prefix counts in 0..a-1 is binom(a+n-1,n). The remaining N+1-n gap populations are free, so this subfamily alone gives leading coefficient at least

    n! binom(a+n-1,n) / ((q-1)!)^n

in degree N-n. If b>=2 instead, use last n positions one of each rank and suffix counts <b, with the same conclusion using b in place of a. Choose n with n!>q^n (e.g. even n=4q^2; its last n/2 factors are all >q^2). This lower bound exceeds the entire X-largest leading coefficient q^n/((q-1)!)^n from §2.1. Thus the avoidance counts differ for large M.

### 2.5 Avoidance, q=2

Only a=b=1 remains (ABBA). The multisets (3,2,2) and (2,3,2) on three ordered labels have respectively 95 and 93 avoiders. There are exactly 210 words of each multiset. The accompanying literal enumeration enumerates each word and each 4-position subsequence once, checks whether it is of the form A B B A with A<B, and counts zero occurrence words. This finite witness is a complete proof of this one fixed pattern/case, not a cutoff extrapolation.

## Scope

All arguments outside §2.5 are all-order analytic. This resolves equal-multiplicity binary patterns with a contiguous rank, including 1122 and 1221 families, in addition to the general unequal-multiplicity theorem. Binary patterns in which both ranks have multiple positional runs, and equal-multiplicity patterns of >=3 ranks, remain open in this extension. No new original-problem verified count.
