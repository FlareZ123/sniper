# Three-bin adaptive path lower bound and sharp narrow-strip entropy

Agent60, 2026-12-05, issue #3996. Author-level analytic companion, not a new original count. The Dailly–Lehtilä linear adaptive original is already internally verified by the cycle-with-attachment construction. Here we improve the quantitative lower bound on plain prime-minus-one paths.

## Theorem 1 (adaptive bound)

For every sufficiently large n=p-1, p an odd prime, any algorithm reconstructing every binary labeling of P_n up to reversal from exact size-indexed interval-composition histograms requires

    (2 log_2(3)/3 - o(1)) n/log_2(n)

queries in the worst case, even with adaptation and randomized worst-input success at least any fixed v>0 and bounded worst-case query budget. For worst-input expected budget the coefficient is v times this coefficient. This also holds for every fixed alphabet with at least two symbols. The coefficient is 1.056641667..., improving the earlier unit coefficient on prime-minus-one orders. The earlier theorem of unit coefficient for individually reconstructible words on ALL even orders is retained: this new proof uses prime-order individual uniqueness, and makes no such assertion on composite prefix lengths.

Proof. Concatenate triples chosen from 100,010,001. Let T_i count ones in the first i letters and H_i=3T_i-i, including H_0=0. Every triple starts and ends at height zero; its internal heights are (2,1),(-1,1),(-1,-2) respectively. Hence -2<=H_i<=2. For a queried size s every interval weight is

    (s+H_(i+s)-H_i)/3,  0<=i<=n-s.

It is an integer in [(s-4)/3,(s+4)/3], containing at most three consecutive integers. For a histogram on these known bins, the total N_s=n-s+1, the first moment J_s, and the count X_s in the lowest possible bin determine the histogram uniquely (if there are only two bins, these data are redundant but still sufficient). The first-moment identity is

    3 J_s=s(n-s+1)+sum_(j=n-s+1)^n H_j - sum_(j=0)^(s-1) H_j.

This holds also when the boundary ranges overlap, by cancellation.

Let L be a positive multiple of three, K=floor(n/(3L)), and divide the first 3LK letters into K independent groups of L triples. In each group put exactly L/3 copies of each of the three types, in arbitrary order. Fill the remaining t=n-3LK letters with floor(t/3) deterministic 010 triples and the first t mod 3 letters of 100. Every group has zero sum of its internal prefix heights because the three triple sums are 3,0,-3. The deterministic full tail triples have zero sum too. Thus every prefix sum of the H_i has absolute value <=3L+3; in particular each J_s has at most O(L) possible values simultaneously, including the final query.

There are G=L!/(L/3)!^3 distinct choices in a group. Since the balanced multinomial coefficient is maximal (transfer one unit from a larger cell to a smaller one increases it), and there are at most (L+1)^2 profiles, G>=3^L/(L+1)^2. The oriented promise family has G^K words. Changing one group changes at most 2L internal prefix heights. A height participates as either endpoint in at most two intervals of a fixed size, so X_s changes by at most 4L. The sum of squared bounded-difference constants is <=16L^2 K<=(16/3)nL. Sample groups independently uniformly. McDiarmid's inequality gives

    P(|X_s-E X_s|>u) <= 2 exp(-2u^2/(16L^2K)).
    
Choose u=sqrt(4 n L ln(2n/eta)), for any fixed eta in (0,1). A union bound leaves at least (1-eta)G^K words satisfying the interval bound simultaneously for every s. On this fixed typical set, every possible histogram query has at most B=O(L)(floor(2u)+1) answers. Selecting one representative per reversal orbit retains M>=(1-eta)G^K/2 words. At prime prefix length all are individually reconstructible by the known Acharya–Das–Milenkovic–Orlitsky–Pan prime-prefix theorem; their prefix polynomial specializes to the irreducible Phi_p(z), giving the usual factorization decoder. No uniqueness claim is made for arbitrary composite prefix length.

A deterministic adaptive depth-q tree has at most B^q leaves. A randomized tree of worst-case depth q, conditioned on its independent random tape, can therefore correctly identify at most B^q of the uniform M inputs. Worst-input success v implies B^q>=vM. If only expected query count Q is bounded on every input, the terminal transcript conditional on the tape is a prefix-free B-ary tree with entropy <=Q log_2 B, averaged over tape. Fano's inequality gives Q log_2 B>=v log_2 M-1. Finite expected count ensures almost-sure termination on the finite promise. Taking L=3 floor(log_2(n)/3) gives log_2 M >= (log_2(3)/3)n-O(L+n log(L)/L), and log_2 B=(1/2)log_2 n+O(log log n). This proves the claimed coefficient. The argument applies to larger alphabets by restricting to two letters. The full-deck decoder on prime paths is polynomial time in the histogram representation, as in the dossier. No finite computation is a proof premise.

## Theorem 2 (exact narrow-strip entropy ceiling)

For any n>=1, 0<=alpha<=1 and real c,w with 0<=w<3/2, the number of binary words whose prefix counts T_i satisfy

    c <= T_i-alpha i <= c+w    (0<=i<=n)

is <=3^((n+2)/3). The exponential growth rate of the UNION over all such strips is exactly 3^(1/3).

Proof. Each time i allows at most two consecutive integers. If an allowed set is empty the count is zero. Call a time flexible if two integers are allowed and write its possible counts as a_i+b_i, b_i in {0,1}, a_i=ceil(alpha i+c). At flexible times delta_i=a_i-alpha i-c lies in [0,w-1], an interval of length <1/2. For successive flexible times a_(i+1)-a_i=alpha+delta_(i+1)-delta_i is an integer in {0,1}. If alpha<=1/2 it is strictly less than 1, so is 0; if alpha>=1/2 it is strictly greater than 0, so is 1. In particular at alpha=1/2 consecutive flexible times cannot occur. For alpha<1/2 the binary-step condition forces b_(i+1)>=b_i throughout a flexible run; for alpha>1/2 it forces b_(i+1)<=b_i. A run of length ell has at most ell+1 choices (the switch position), even before compatibility with fixed boundary counts. Different runs are separated by a fixed time, hence if their lengths are ell_j, sum_j(ell_j+1)<=n+2. The integer inequality m<=3^(m/3) for all m>=2 follows by checking m=2,3,4 and induction m+3<=3m. Multiply the run bounds to obtain 3^((n+2)/3).

For the union bound, take parameters (alpha,c,u=c+w), with c<=0<=u and u-c<3/2 from T_0=0. Only integer counts in [0,n] are relevant. The allowed sets at all i change only on the O(n^2) planes alpha i+c=k or alpha i+u=k, 0<=i,k<=n. The arrangement has O(n^6) relatively open faces of all dimensions (standard fixed-dimensional hyperplane-arrangement bound, or induction adding planes and their induced line arrangements). On each face all allowed sets are constant, so the union has at most O(n^6)3^((n+2)/3) words. Conversely arbitrary concatenations of the one-mark triples above and a fixed tail are in the strip [-2/3,2/3] of slope 1/3, giving >=3^floor(n/3) words. Thus the exact exponential rate is 3^(1/3). This does not claim optimality among ALL 2-balanced words or all adaptive lower-bound methods. In particular width >=3/2 requires separate arguments. The ceiling explains why improving the entropy coefficient within a uniformly narrow three-consecutive-bin strip and the same square-root concentration approach needs a genuinely different mechanism.

## Priority and diagnostics

The one-mark block construction is prior: Alex Heinis, “On low-complexity bi-infinite words and their factors”, JTNB 13 (2001), 421–442, DOI 10.5802/jtnb.331, Theorem 6 proof explicitly obtains 3^(1/3) as a lower exponential base for 2-balanced words by arbitrary fixed-weight block concatenation. We credit that construction, not claim it as novel. The new steps are the equal-type supergroup restriction, simultaneous full-histogram concentration and adaptive query inference, and the narrow-strip entropy upper bound including the union over strips. The indexed primary Heinis PDF §7 was read on 2026-12-05; screenshot access failed. Targeted searches for adaptive substring-composition lower bounds and narrow-strip entropy found no identical result; priority is bounded and independent review remains pending. Original oracle: Dailly–Lehtilä, DOI 10.1016/j.dam.2026.04.023; prime-prefix theorem: DOI 10.1137/140962486.

[Exact Python diagnostic](../sims/three_bin_strip_agent60.py): local PASS 57,411 literal histogram/first-moment checks, 22,080 bounded-difference checks and 33,516 exact rational-strip DP instances. No computation is a proof premise. The linear adaptive lower bound on plain paths remains open; no new original count.
