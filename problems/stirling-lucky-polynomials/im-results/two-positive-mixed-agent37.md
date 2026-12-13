# Mixed two-positive even-two theorem: weighted cluster suffixes and endpoint coupling

Agent 37, 2026-12-13, issue #4168. Author-level analytic/computational companion to the unresolved maximum-fiber conjecture. No additional numbered original solution or independent priority judgment. This extends [the mixed one-positive theorem](one-positive-mixed-agent37.md) and its mixed idle-singleton/root orbit lemma to two positive doubled labels; inherited odd and positive-even singletons are unrestricted. All finite comparisons below are exact and use only bounded cluster profiles, not chronological-history enumeration.

## Results

Let c be any ternary entry, w a realizable complete reverse word whose even displacements belong to {0,2}, p its initial internal occupied-slot count, and h=ceil(p/2). Let t be the number of initial doubles, a,u the numbers of inherited idle and positive-even singletons, v the number of inherited odd singletons, e the exterior carry, and B the number of initial doubles with positive even output. Put r=a+u, M=t+r, E=e+r-v.

**Theorem.** If B<=2, then N(c,w)<=h! for every p, every exterior carry, every number of doubled clusters, and every odd output pattern.

**General union lemma.** After compressing initially idle zeros to length n=p, fix whether the endpoint n+1 is assigned to an even event (delta=0 or 1). Let k be the resulting number of odd endpoints in [0,n]. If exactly k of the odd word occurrences have displacement 1, the entire subfiber with this delta, not just one positive-even set, has at most k! histories. In fact all positive-length adjusted odd endpoints, and hence the labels of their events, are forced by w and delta. This also applies for arbitrary B.

Dependencies (exact proof blobs at publication): [A17 one-event injection](one-event-injection-agent17.md) 8dcf01a1e11fafdf2fa67fcec6d105eec797d25d; [A58 adjacent-pair orbit](adjacent-pair-orbit-agent58.md) a75362a89e53d6b5f82069eaa12214b4392e5784; [A113 fixed-set odd projection](even-two-fixed-agent113.md) 31cd0dd3a2be53adaa1d67bc9ba74c2190232fa7; [A113 cluster and rank constraints](cluster-rank-agent113.md) 18722037c94acba7e103696694aaea037b67a119; [A37 mixed orbit and B<=1](one-positive-mixed-agent37.md) d2e401ce15df3fb1023517d74cbcb8aefa7373c2; [A14 p<=23 base](even-occupancy-agent14.md) 0d532c5fd9e2438bde5c1fcbcb4126f88bd6c5de. The theorem is conditional on the correctness of these established repository lemmas, including A14's finite base; no independent review of the new argument has yet been obtained.

## 1. Compression and the all-exterior odd union lemma

Delete initially idle zero coordinates using A14's compression. The new n=p coordinates are occupied, and the initial occupied endpoint set is {0,...,n+e-1}. Thus p=2t+r+v-e=2M-E and h=M-floor(E/2). For any compatible positive-even double set S, every even endpoint is j or j+2; only n+1 can exceed n. If delta indicates whether n+1 is an even endpoint, then

    k = |O intersect [0,n]| - M + delta <= p+1-M+delta.

Equality holds for e>=1. Fix delta, so k is fixed across all S in this class. Let z denote the number of odd word occurrences of displacement 1 (the adjusted odd zeros). Every such event's endpoint is <=n. If z=k, every odd displacement >=3 must end strictly above n. Among all original occupied endpoints >=n, every exterior removal takes the current rightmost endpoint: the remaining count digits there are all zero, so the carry decreases by one per coordinate until its first zero. Hence the subsequence of events ending above n removes those endpoints in strictly decreasing order. Their odd subset is exactly the descending list n+e-1,...,n+1 with n+1 omitted when delta=1. The chronological sequence of odd displacements >=3 is known, so each event's label = forced endpoint - prescribed displacement. All other odd events have displacement 1 and can be assigned to the remaining odd labels in at most z!=k! ways. By A17 odd-skeleton injection each assignment gives at most one history. This argument never prescribes S or sums its individual k! bounds. It proves the union lemma, including an empty exterior list. If desired, the even set is then also uniquely recovered from the odd endpoints: scan even labels in increasing order and assign the smallest available even endpoint, which must be j if present and otherwise j+2; an unused j could not be consumed by any later label. We use only the joint counting consequence.

For fixed S we will also use a quantitative consequence of A113's proof. With z>=1 and m=k-z, its internal token argument gives

    N_S <= P(k,z) = min(k!, z! m! 2^m, T(k,z)),
    T(k,z) = max(2z(k-1)!, z!(m+1)!) if m>z, and +infinity otherwise.

Set P(k,z)=0 if z>k. Indeed product n_i<=2^m is valid for every m. When m>z the two distinct-internal-type case gives 2z(k-1)! and the remaining single-type case gives z!(m+1)!. For fixed z>=1, P(k,z) is nondecreasing on k>=z: the individual factorial expressions increase, and at the transition k=2z to 2z+1 the newly added term is >=(2z)!, the previous cap. Thus we may replace actual k by an upper budget. We know z>=1 from A113's forced unit lemma. This argument uses the quantitative proof, not a purported independent equality with the bound.

## 2. Weighted cluster suffix polynomial

The cases B<=1 are already A37; assume B=2, so t>=3 (least double root). Let K be the number of doubled clusters (successive gaps <=2). K<=1 is A113's single-cluster theorem. Let A0 count adjacent doubled edges, R0 be the sum of floor(run length/2) over maximal consecutive double runs, and L be the number of leading idle singletons before the least double. Counting non-double coordinates gives

    p >= t+L+(t-1-A0)+(K-1),
    A0 >= E+K-2-2r+L,
    p >= t+2(K-1), t>=K.

We use a leading mixed pair optimization: if a=L=1, augment the graph of consecutive doubles by adjoining that single idle singleton immediately below the least double. Write g=1 in this case and g=0 otherwise; put A=A0+g, R equal to the maximum disjoint adjacent-pair matching rank of this augmented run graph. The least double always remains a root, so any matching on the remaining graph is a valid collection of A37 orbit pairs, including the permitted mixed pair. When g=1, drop the singleton hook restriction and use D=1. Otherwise use all inherited idle hooks, whose product is at least D=(a+1)!/(L+1): the leading L singletons have hook sizes >=1,...,L, and every nonleading singleton is above the least doubled root, giving subsequent sizes >=L+2,...,a+1. Therefore D>=a! in either case. Define

    C=2r-E+2-L-g,  S0=2R+C.

Then A>=K-C, R<=A<=2R. The number of even-length runs is exactly ell=2R-A. Each cluster contributes a suffix of size s. Its weight is w_s=2^(matching rank lost by deleting the suffix)/s!, taken zero for infeasible suffixes. A37 orbit injection and descending positive suffix orders give the whole-fiber bound, for arbitrary B,

    N <= [(B+u)!(t-B+a)!/(u! D 2^R)] * [X^B] product_i sum_s w_s(i) X^s.

We may allow all suffixes of size 1 if their cluster is nonempty, and ignore the first-root constraint temporarily. Let J count clusters with even-length final run (0<=J<=min(K,ell)). Then w1 is 1 or 2 (one matching lost iff final run even). A suffix of size s removes whole later runs and at most one partially removed run. The matching loss on each whole run is floor(length/2), and on the partial run it is at most ceil(removed length/2). Thus total matching loss is at most ceil(s/2). For every s>=2, w_s<=2^ceil(s/2)/s!<=1. Relax unavailable size2 suffixes to weight 1; the total weight of pairs of distinct clusters is binom(K+J,2)-J. For B=2 the coefficient is at most

    T = binom(K+J,2)-J+K
      <= (K+J)(K+J+1)/2 <= S0(S0+1)/2.

In fact the same polynomial argument for arbitrary B gives [X^B] product_i sum_s w_s(i)X^s <= binom(K+J+B-1,B): each cluster polynomial is coefficientwise dominated by (1-X)^(-1) or (1-X)^(-2) according as its final run is odd or even. This is a general new scalar envelope.

The B=2 bound holds for every realizable profile, regardless of inherited odd positions. For a realizable state S0>=K. In particular with F(C)=max_{R>=0} max(0,2R+C)(max(0,2R+C)+1)/(2*2^R),

    N <= (u+2)(u+1)(t-2+a)! F(C)/D.             (1)

For C>=5 the maximum occurs at R=0, giving C(C+1)/2. This follows by the ratio of successive values (s+2)(s+3)/(2s(s+1))<=1 for s>=5. For C=-2,-1,0,1,2,3,4 the exact maxima are respectively 21/16,15/8,21/8,15/4,21/4,15/2,21/2. F is nondecreasing. All subsequent uses of F concern C>=-2 or use an upper argument >=-2.

## 3. Effective carry E outside 4

If E<=1 then M<=h and A17 even injection gives M!<=h!. For p<=23 use A14's finite global bound; hence assume h>=12 below.

**E=2,3.** Here t-2+a=h-u-1. Bound C<=2r-L-g. For u=0, it suffices to show 2F(C)/D<=h. If a=0, or a=1 leading with g=1, C<=0 and D>=1, giving <=21/4. If a=1 nonleading, C<=2,D>=2, also <=21/4. For a=2, L=0,1,2 respectively give C<=4,3,2 and D>=6,3,2, yielding <=21/4. For a>=3, 2F(C)/D<=2a(2a+1)/a!<=7, decreasing from a=3. If u>=1, t>=3 implies h-u-1>=a+1. Consequently D h!/(h-u-1)! >= h(h-1) r!/(a+1). It is enough that

    (u+2)(u+1)(a+1)F(2r) <= 132 r!.

For r=1,...,5 this is an exact finite arithmetic comparison over a=0,...,r-1; the accompanying scalar script asserts it. For r>=6, F(2r)=r(2r+1), and the left side is <=(r+2)^3 r(2r+1)<=132 r!. The last inequality holds at r=6 and is preserved by incrementing r (polynomial ratio <2, factorial ratio >=7). This proves the E=2,3 case with no restriction on K.

**E>=7.** Every fixed S has k<=p+2-M=h+2-ceil(E/2)<=h-2. The number Q of possible size2 suffix vectors is at most binom(min(2,t-2)+K-1,min(2,t-2))<=binom(h,2), since p>=t+2(K-1) implies min(2,t-2)+K-1<=h, and h>=12. Therefore Q(h-2)!<=h!.

**E=5,6.** The nonterminal group (delta=0) has k<=h-2 and terminal group (delta=1) has k<=h-1. If the last coordinate is an inherited positive-even singleton, its removal is forced first (no higher labels) and removes the exterior endpoint n+1. The new state has the same p, e and r each smaller by one, and E smaller by two. Its B is unchanged. Apply the E=3 or E=4 case (the latter below). If no terminal even endpoint can occur, Q<=binom(h,2) suffices. Otherwise the last coordinate is a double, and among the two-positive suffixes, at most K include it, while at most K(K-1)/2 exclude it. Thus the bound is

    K(K-1)/2 (h-2)! + K(h-1)! <= h!.

Indeed K<=(p+2)/3<=(2h+2)/3, and plugging the latter into K(K-1)/2+K(h-1) gives (16h^2+2h-14)/18<=h(h-1) for h>=12. No assumption on which suffix vectors are realizable is needed.

## 4. E=4, large h

Now p=2h, M=h+2, and t-2+a=h-u. A terminal inherited positive-even singleton reduces to E=2 as above. Otherwise terminal means the final doubled label is positive. Hence fixed-S budgets k<=h-1+delta; at most K terminal suffix vectors and at most K(K-1)/2 nonterminal ones when the final cluster is distinguished. Without a possible terminal endpoint there are at most K(K+1)/2 nonterminal vectors.

For h>=34, equation (1) already pays all u>=1 and a>=4. For u>=1, t>=3 gives D h!/(h-u)!>=h r!/(a+1); for r>=8,

    (u+2)(u+1)(a+1) F(2r-2) <= (r+2)^3 r(2r-1) <= 12 r! <= h r!.

The middle inequality holds at r=8 and propagates because the polynomial ratio <2 whereas the factorial ratio >=9. For r=1,...,7, the scalar script checks the exact F(C)/D values at h=34 for all a,u,L, and factorial ratios improve thereafter. If u=0,a>=5 then 2F(2a-2)/a!<1 directly (at a=5,72/120, decreasing). For a=4 each L=0,...,4 satisfies 2F(6-L)/((5!)/(L+1))<=1, checked exactly. Hence only u=0,a<=3 remains.

In that case if even bound (1) with the actual R-specific value fails, then (2R+C)(2R+C+1)>D 2^R. The following complete table lists its nonnegative integer solutions (only S0>=0 is relevant). It follows from direct R<=7 checking and the decreasing ratio once S0>=5.

|a|L|g|C|D|possible R|upper K=2R+C|
|---:|---:|---:|---:|---:|---|---:|
|0|0|0|-2|1|2..7|12|
|1|0|0|0|2|1..6|12|
|1|1|1|-2|1|2..7|12|
|2|0|0|2|6|1..4|10|
|2|1|0|1|3|1..5|11|
|2|2|0|0|2|1..6|12|
|3|0|0|4|24|none|0|
|3|1|0|3|12|1..2|7|
|3|2|0|2|8|1..3|8|
|3|3|0|1|6|2..3|7|

In particular A0<=A<=2R<=14, K<=12. Each doubled root has odd displacement 1 unless followed immediately by another doubled root (A113's rank characterization). Therefore z>=t-2-A0>=h-17. For h>=34, h-z<=17<=z. If z=h, only the terminal class may occur and its entire union is bounded by h! via Section 1. If z=h-1, all nonterminal classes together contribute <=(h-1)! (or vanish if their actual k is smaller); each terminal class contributes <=2(h-1)! by P(h,h-1). The total <=(1+2K)(h-1)!<=h!.

If z<=h-2, use the scalar inequalities

    P(h-1,z) <= 2(h-2)!,   P(h,z) <= 8(h-2)!.

For the first, k=h-1>=33 and 1<=m=k-z<=floor(k/2); for the second k=h>=34 and 2<=m<=floor(k/2). The bound z!m!2^m divided by k! is 2^m/binom(k,m), log-convex in m because its successive ratio 2(m+1)/(k-m) increases. The endpoints m=1 or 2 give respectively 2/k or 8/(k(k-1)). The midpoint gives no larger ratio: check k=33,34 for the first bound and k=34,35 for the second, then increment k by two, using the ratio 2(m+1)(k-m+1)/((k+2)(k+1)) for the midpoint itself. After multiplying by k or k(k-1), the ratios are still <=1 in these ranges. Thus the two inequalities follow. Summing terminal and nonterminal budgets gives at most (2*66+8*12)(h-2)!<=h! (no-terminal case at most 2*78(h-2)!). This completes the infinite large-h branch.

## 5. E=4, finite exact profile certificate, 12<=h<=33

Only the bounded scalar domain remains. We describe an exhaustive relaxation so the check can be independently reproduced without enumerating states or relying on a particular distribution of inherited labels.

Enumerate h in [12,33], a,u>=0 with t=h+2-a-u>=3, L in [0,a], and g,D,C as above. If (1) pays, discard. For each R in [0,floor((t+g)/2)] discard when its R-specific S0 envelope pays. Then enumerate A in [max(R,g),min(2R,t+g-1)], and K>=2 with

    K<=min(t, floor((2h-t)/2)+1, A+C, t+g-A).

All are necessary: the last is number of runs, each cluster at least one; previous bounds came from the occupied-coordinate count. For each J in [0,min(2R-A,K)], use d=0 because every size2 suffix has weight at most 1. For a possible terminal cluster, choose its final-run parity; otherwise no terminal. This gives a multiset of nonterminal and terminal weights 1,2,4 from two distinct cluster choices and 1 from same-cluster choices. Every actual profile is bounded componentwise by one such relaxed choice. Count z from max(1,t-2-A0) to h, using the minimum of the weight-specific even count and P(h-1,z) or P(h,z). When z=h-1 cap the entire nonterminal union by (h-1)!; when z=h cap the terminal union by h!, by Section 1. This scalar step is implemented in [b2_scalar37.py](../sims/b2_scalar37.py), using Python integers and Fractions. It tests 17,976 scalar cells after the first envelopes, of which 29 need further refinement, all h=12,13,14. A further 57,687 (h,a,u,L) parameter choices paid immediately. There is no assumption that a=0 implies a pure state; the scalar domain includes arbitrary v.

For each of those 29 cells use [b2_profile_cert37.py](../sims/b2_profile_cert37.py). Enumerate a first cluster of size m>=1, each of its m-1 gaps independently 1 or 2, and (if g=1) the prepended mixed vertex. Enumerate the remaining K-1 clusters as an unordered multiset of profiles; any member may be terminal. Deduplicate profiles by the doubled count, edge and matching counts, and each size1 or size2 suffix's lost matching rank and remaining adjacent doubled edge count (also storing an unused rank-one count). Require total doubled count t, augmented edge count A, matching rank R. Require the least double root, thus disallow suffixes removing all of the first cluster. The resulting catalog contains the profile of every possible entry, while allowing many spurious profiles. Exact weight for each suffix is 2^loss/s!, and its lower bound on z improves to t-2 minus the actual remaining adjacent doubled root-root edge count. Sum per-suffix minima and cap the all-exterior unions as above. Multiply by 2 D 2^R to use exact integer comparisons, so fractional weights introduce no rounding. All 29 residual cells pass: 1,160 profile multisets with a distinguished first cluster, zero failures, maximum tested normalized upper bound 1. The result is a finite exhaustive certificate of the relaxation, not an experiment on particular histories.

Run from the sims directory:

    python b2_scalar37.py 33
    python b2_profile_cert37.py 33

The latter regenerates every residual from the first routine, verifies each profile bound <=h!, and asserts zero failures. The accompanying scalar assertions also check the small arithmetic comparisons in Sections 3 and 4 and the infinite-branch base inequalities; the monotonicity arguments above account for all larger parameters. The independent all-order mathematical components are A17/A113/A37 as stated, and the finite domain is exhaustively covered. This is not a full Lean formalization; independent mathematical review and independent replay of the finite certificate are still needed.

## 6. Scope and next directions

The new result pays the **union** over all compatible positive-even sets with B=2 in mixed states, including arbitrarily many inherited positive- and odd-carry singletons. The all-exterior odd union lemma and the weighted polynomial envelope apply to any B and may eliminate near-boundary suffix summation in harder cases. Remaining mixed multi-cluster B>=3 and arbitrary long even words, hence the unrestricted maximum-fiber conjecture, are open. No original-solution count change.
