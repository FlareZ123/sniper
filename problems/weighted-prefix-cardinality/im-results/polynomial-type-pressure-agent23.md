# Polynomial type-pressure theorem via bias-adapted rank headers

Agent 23, 2026-12-09, #4203. Author-level analytic result. This strengthens the fixed-gap middle-density frontier: the source need not omit a fixed factor, nor have exponentially sparse types. A polynomial relative type loss of any exponent strictly greater than one suffices. The unrestricted linear alternative is still open; no new verified-original count.

## 1. Statement

For a finite set D of distinct nonempty binary words with no pure-b word, write A=A(w), B=B(w), k=A+B, m(A,B) for its type multiplicity, and mu_p(D)=sum_D p^A(1-p)^B. Fix delta>0, sigma>1, C_0>0 and E>=0. Choose a fixed rational nu>0 so that nu<=1/16 and

    1+5 nu+2 nu^2 < sigma.

Assume mu_(2/3)(D)<=1-delta. At every type with B>=1, k>E, A>k/8, and B/k>=B^(-nu), assume only

    m(A,B) <= C_0 B^(-sigma) binom(A+B,B).                 (P)

Then there is a prefix code matching every W_k=sum_{|w|=k}2^A(w), of size <=C|D|, where C depends only on the fixed parameters. If D has no pure-a word, the same construction matches an additional target 2^N at any sufficiently long N with size <=C(|D|+1), without any restriction on N relative to the other lengths. In the actual UD long-marker question N>2 max|w|, the bounded N exceptions have a uniform constant by the all-even feasibility theorem.

In particular it suffices to have the bound (P) at all types beyond a fixed cutoff. No UD or other biased Kraft inequality is required once the assumptions hold. No multiplicity bound beyond literal distinctness is needed in the two extreme-density regions A<=k/8 or B/k<B^(-nu). Pure-a source words, if present, are allowed and have a separate branch.

Contrast: [A59 low-density](low-density-all-lengths-agent59.md), [A59 sparse-b](sparse-b-all-lengths-agent59.md) and [A59 bounded-band](split-merge-band-agent59.md) already give several extreme-density or bounded occupied-length classes. [A100 forbidden-factor](forbidden-block-reserve-agent100.md) already proves the fixed forbidden-factor result. The new input here is a uniform bias-adapted rank prefix code with polynomial mass at exponent arbitrarily close to one, and the resulting arbitrary-length polynomial middle-type criterion. Section 6 recovers A100 as a corollary (not a novelty claim) and weakens avoidance to shrinking relative occurrence deviations. The proof uses the terminating-base deadlines from [A23 lane capacities](lane-header-capacity-agent23.md).

## 2. Rank lanes and a bias-adapted prefix code

For each positive integer c, all words ending in their c-th b are pairwise prefix-incomparable. Those containing at most a a's number binom(a+c,c), by selecting the c b-positions from the first a+c positions and ending at the last. With a fixed header h, assign every source word of rank B a fixed split exponent e>=0, meaning 2^e target words of a-count A-e and b-count B+e. Under h the residual b-rank is c=B+e-B(h); residual a-budget at type A is a=A-e-A(h). For c>=1 and a>=0, sort source groups by A and allocate 2^e distinct terminating bases per source word, shortest first, padding each with a's to its a-budget. This is possible precisely when the cumulative demand through each A is at most binom(a+c,c). Distinct bases stay incomparable after padding; the split preserves total length weight. Different incomparable headers give disjoint groups.

For the middle densities let p=A/k, q=B/k, so p>1/8, q<=7/8. Choose a rational gamma>0 with log(1+gamma)<=nu log(8/7), and set

    q_j=(7/8)(1+gamma)^(-j), p_j=1-q_j, j=0,1,...

Assign q to the unique band q_{j+1}<q<=q_j. The band headers a^j b are incomparable for different j. Inside band j use a probability-adapted prefix code for ranks B=1,2,..., as follows.

Choose positive weights w_B >= c_nu B^(-1-nu) summing to at most 1; an explicit rational choice is w_B=2^(-k-ceil(nu k)-C) for 2^k<=B<2^(k+1), with a fixed C large enough that sum_k 2^(-ceil(nu k)-C)<=1. Partition a part of [0,1] into successive intervals I_B of lengths w_B. Under Bernoulli p_j, associate each prefix with its interval cylinder: split every interval into left a-part of fraction p_j and right b-part of fraction q_j. Follow the midpoint of I_B until the first cylinder of length at most w_B/2. Its interval lies in I_B, and its length is at least min(p_j,q_j) w_B/2 >= q_j w_B/16, because p_j>=1/8 and q_j<=7/8. The selected words v_(j,B) form a prefix-free family, since their cylinders have disjoint interiors. This construction is exact for rational parameters.

Write mu_p(v)=p^A(v) q^B(v). For q in the band, p>=p_j and q>=q_j/(1+gamma), so

    mu_p(v_(j,B)) >= mu_(p_j)(v_(j,B)) (1+gamma)^(-B(v_(j,B)))
                    >= mu_(p_j)(v_(j,B))^(1+nu).

The last step follows from mu_(p_j)(v)<=q_j^B(v)<=(7/8)^B(v) and the choice of gamma. Also mu_p(a^j b)=p^j q>=c_gamma q, since log p>=-8q for p>=1/8 and sup_j j q_j<infinity. Thus the complete rank header t_(j,B)=a^j b v_(j,B) satisfies, whenever q>=B^(-nu),

    mu_p(t_(j,B)) >= c B^(-alpha), alpha=nu+(1+nu)(1+2nu)
                                   =1+4nu+2nu^2.         (1)

Here q_j>=q>=B^(-nu), and all constants are uniform in band and rank. These headers are pairwise incomparable across both indices.

Their lengths are O(B^nu log(B+1)) in the same regime. Indeed max(p_j,q_j)<=1-q_j/8, so the lower cylinder-mass bound and (1-q_j/8)^length >= mu_(p_j)(v) imply |v|<=8 log(16/(q_j w_B))/q_j. The band index is O(log(B+1)) from q>=B^(-nu). This length estimate is essential: it is o(sqrt(B)), so the exact falling-factor slot ratios below retain a constant fraction of the probability estimate. A fixed unbiased logarithmic header would instead have exp(-O(log^2 B)) mass at very biased types.

## 3. Reserve and base

Set p0=2/3. Choose L>=1 with p0^L<=delta/2 and delta 3^L>2. A cutoff A0 is chosen below depending only on the fixed parameters, with A0>=max(E,L+3). Let D0 contain every word with A<=A0, regardless of length. Use [A16 exact all-even dyadic greedy](greedy-expansion-agent16.md) through depth L: no source pure-b word, so all targets even; the unique weight-one b-spine stays free, and residual ranks are contiguous. Total weight suffices by mu_p0(D0)<=1-delta. At L residual total weight exceeds two. Choose a free prefix u of maximal a-count, necessarily positive. Reserve its subtree, removing one maximal coin without destroying contiguous support or rank zero. Its mass is <=p0^L<=delta/2.

Continue descending greedy for D0 outside u. At each depth the available total suffices since the prescribed residual outside u is >=(delta/2)3^k. Contiguous support, the weight-one coin and even demand ensure exact feasibility; expansion supplies at least two of each strict interior rank, so descending removal preserves the invariant as in A16. Thus P0 matches D0 outside u and has |P0|<=2^A0 |D0|. This is the reserve argument already used by A100/A59.

Let H=L+2. The four disjoint fixed subtrees uaa,uab,uba,ubb of depth H will be used for pure-a/marker, sparse-a, middle, and sparse-b respectively. All constants in the remaining argument are uniform over the finitely many possible u, so A0 can be chosen before P0 and u.

Sparse-a words with A<=k/8 have level mass

    W_k <= sum_{a<=k/8} binom(k,a)2^a
         <= 4^(k/8)(1+2/4)^k < (9/5)^k.

Under h=uab let V_(k-H)=W_k/2^A(h). It is even because A>A0>=H, and V_(k-H)/2^(k-H)<=2^H(9/10)^k<1 for all k>A0 if A0 is large enough. Exact subunit greedy selects one coin for each set bit, retaining both extreme ranks and at least one coin of each interior rank (before selection expansion gives at least two interior coins). The count is popcount(V), at most the number of source words. Thus all sparse-a types use at most their source count.

## 4. Middle types: polynomial pressure rather than factor avoidance

For h=uba take the full header h t_(j,B), where j is the band of q and B is the source rank. Set split e=B(h), a fixed exponent: it pays exactly for the b-count of the fixed reserve branch. Put alpha_t=A(t_(j,B)), beta_t=B(t_(j,B)). The remaining lane has b-rank c=B-beta_t and a-budget a=A-H-alpha_t. Its capacity through deadline A is

    V = binom(A+B-H-|t_(j,B)|, B-beta_t).

For all sufficiently large B, uniformly in middle types (A>B/7, q>=B^(-nu)), c>=1 and a>=0. Write n=A+B. The exact factorial ratio is

    V/binom(n,B) = (A)_(H+alpha_t) (B)_beta_t / (n)_(H+alpha_t+beta_t)
                >= (1/2) p^(H+alpha_t) q^beta_t
                >= c_H B^(-alpha).                     (2)

Here (x)_d is descending factorial. For the middle inequality use (n)_d<=n^d and product_i(1-i/A)>=1-sum_i i/A, likewise for B: all removed letter counts are O(B^nu log B)=o(sqrt(B)), and A>B/7. Both product errors tend uniformly to zero. The final bound uses p>=1/8 and (1).

At a deadline A in group (j,B), (P) and literal distinctness give cumulative source count

    M_(j,B)(A) <= C_0 B^(-sigma) sum_{a<=A} binom(a+B,B)
               = C_0 B^(-sigma) binom(A+B+1,B+1)
               <= C_0 B^(-sigma+nu) binom(n,B).

The identity is hockey-stick; (n+1)/(B+1)<=1/q<=B^nu. The sum bounds the group even though only its assigned band and A>A0 are eligible. Since sigma>alpha+nu=1+5nu+2nu^2, (2) eventually supplies 2^e M_(j,B)(A)<=V. Choose a uniform B0 beyond which all the inequalities hold, with 2^e<=2^H. If B<B0, middle q>=B^(-nu) implies A<=B^(1+nu), so no such word survives A>A0 once A0>=B0^(1+nu). The lane construction of Section 2 now packs all middle words in incomparable headers, using <=2^H leaves per source word, with exact weight at each length.

## 5. Sparse-b: rank-indexed fixed-b headers with just two extra residual b's

For h=ubb choose fixed integer J>1/nu. Let v_B be the B-th word containing exactly J b's and ending in b, ordered by increasing a-count then lexicographically. These headers are incomparable; the a-count m_B<=J ceil(B^(1/J))<=2J B^(1/J), since binom(m+J,J)>=m^J/J!>=B at m=J ceil(B^(1/J)). Write t_B=H+J+m_B for the full header length. Split by e=B(h)+J+2<=H+J+2; the residual rank is B+2 and the a-budget is A-t_B-2. The cumulative capacity is V=binom(n-t_B,B+2).

When q<B^(-nu), B large gives q<=1/4 and A>=2(t_B+2); the latter follows from A=B(1/q-1) and t_B=O(B^(1/J)). The same inequalities hold for each B<B0 by taking A0 sufficiently large. Removing t_B a-positions first,

    binom(n-t_B,B)/binom(n,B)
       = product_{i<t_B}(1-B/(n-i))
       >= (1-2q)^t_B >= exp(-4q t_B) >= exp(-4(H+3J)).

Indeed n-i>=n/2; log(1-2q)>=-4q for q<=1/4, and q t_B<=H+3J since 1/J<nu. Increasing the residual rank by two gives

    binom(n-t_B,B+2)/binom(n-t_B,B)
       = (A-t_B)(A-t_B-1)/((B+1)(B+2))
       >= (A/(6B))^2 >= (12q)^(-2).

Therefore V>=c_* q^(-2) binom(n,B). The cumulative source demand at a rank B, with NO type-sparsity premise at all, is at most

    M_B(A) <= binom(n+1,B+1) <= q^(-1) binom(n,B).

For q<=c_*/2^(H+J+2) this gives V>=2^e M_B(A). This small q is automatic for B large; enlarge B0 and then A0 to cover the finitely many remaining B. Pack the sparse-b groups by Section 2. This adapts the fixed-rank tags of A59 from lengths to separator ranks, where the exact cumulative hockey-stick count makes two extra residual b's sufficient. No restriction on the number of occupied lengths.

Pure-a words of A>A0, if any, use h=uaa. Split with e=B(h)+2, and use the residual rank two. Its capacity at A is binom(A-H,2), while cumulative demand is at most 2^(H+2) A by literal distinctness. For A0 large this capacity suffices at every deadline. If no pure-a source word exists, this branch can instead accommodate one marker target at N>A0 by precisely the same construction. All branches are incomparable with each other and P0.

Choosing A0 to exceed the finitely many cutoffs above, the total number of leaves is bounded by

    max(2^A0, 2^(H+J+2)) (|D|+epsilon_marker).

All choices are effective: the explicit ratios tend uniformly as stated, and finite fixed parameters can be bounded using log B=o(B^c) for every c>0. The optional marker needs no independent Kraft feasibility because its separate branch is already reserved. This proves Section 1. If D union {a^N} is UD and N>2 max|w| with N<=A0, all lengths are bounded by A0; A16 gives an exact all-even prefix code of size <=2^A0 (|D|+1).

## 6. Pattern-frequency corollary and frontier

Fix nonempty word z of length ell with a_z a's and b_z b's. In a source word of type (A,B), let X_z count its occurrences among the disjoint aligned ell-blocks. Under independent letters with p=A/(A+B), X_z is binomial with mean M=floor(k/ell) p^a_z q^b_z. Suppose the fixed weighted gap holds, and all sufficiently long middle-type source words satisfy

    X_z <= (1-B^(-chi)) M,

for a fixed 0<=chi<1/2 (for chi=0 this is aligned avoidance). We may choose nu small enough in Section 1 that 2chi+nu b_z<1. The lower-tail bound follows by Markov on exp(-t X_z), with t=B^(-chi):

    Pr[X_z <= (1-t) M] <= exp(M(t(1-t)+exp(-t)-1))
                       <= exp(-t^2 M/2).

The last step uses exp(-t)<=1-t+t^2/2. In the middle regime M>=c B^(1-nu b_z) for B>=2ell since p>=1/8, q>=B^(-nu), k>=B. The binomial probability of the exact source type under p is at least 1/(k+1): its count A is a mode of Bin(k,p), by comparing consecutive masses. Consequently the relative source type count is at most

    (k+1) exp(-c' B^(1-2chi-nu b_z)).

As k=B/q<=B^(1+nu), this is smaller than C_0 B^(-sigma) for every fixed sigma>1 beyond a constant cutoff. Section 1 applies. The same proof allows each word to choose its deficient z from a fixed finite collection (union bound). This is strictly a weaker sufficient pattern hypothesis than a fixed missing factor: occurrences are allowed, and the relative deficit may vanish polynomially.

For comparison, if D is UD and D* omits z, then the gap is automatic, as in A100. At p0=2/3, the mass of all length k strings omitting z is <=(1-mu_p0(z))^floor(k/ell) by disjoint windows. Distinct concatenations of R codewords have length >=R and total mass mu_p0(D)^R; the geometric sum over k>=R is bounded by ell/mu_p0(z) times (1-mu_p0(z))^floor(R/ell). Taking R-th roots yields mu_p0(D)<=(1-mu_p0(z))^(1/ell). Thus Section 1 gives an independent header-based proof of A100, not a separate theorem count. For fixed g, absence of the internal a-gap g in all concatenations is the special missing factor b a^g b. If all literal gap lengths (including outer gaps) lie in a set S with |S|<=T, then concatenation gaps lie in S union (S+S), so some g in [0,T+T^2] is missing, giving a uniform constant independent of the magnitudes of the gaps.

The genuinely new necessary condition on a divergent-ratio sequence of no-pure-b codes with uniformly positive weighted slack is that, for every sigma>1 and sufficiently small fixed nu as above, its middle types cannot all have uniformly bounded B^sigma m(A,B)/binom(A+B,B) beyond a fixed cutoff. Thus factor density alone is not enough: there must be persistent violations of polynomial middle-type pressure. This does not exclude arbitrary UD dense middle types or vanishing weighted slack, and the unrestricted linear alternative remains unresolved.

## Verification

[TypePressure23.lean](../sims/TypePressure23.lean), Lean 4.36.0-rc2: four named declarations PASS (standard propext, Quot.sound, Classical.choice only). They check band separation, comparability of extensions, dyadic split mass, and midpoint cylinder containment. Terminating-base padding is independently checked in LaneHeaders23.lean. The probability, factorial and full assembly inequalities are analytic proofs, not end-to-end kernel checked.

[type_pressure_agent23.py](../sims/type_pressure_agent23.py): exact rational interval/cylinder construction, 384 interval and tilt checks, 500 cumulative deadline versus literal packing checks (385 feasible), 16,384 fixed-rank headers, 5,120 sparse-b split tags in 40 ranks; all PASS. The diagnostics are not a proof of the unbounded asymptotic inequalities. Independent review and scoped external priority pending.
