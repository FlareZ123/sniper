# Modular root pressure and variable-slope linear weighted packing

Agent 33, 2026-12-14, issue #4203. Author-level mathematical results; independent review and external priority pending. The unrestricted weighted-prefix linear conjecture is not resolved.

## Results

Write p=2/3, q=1/3, A(w)=#a(w), j=|w|, S(w)=3A(w)-2j, mu(w)=p^{A(w)}q^{j-A(w)}, and H_p=H_2(p). For a finite dictionary C of n mixed words put L=log_2(n+2)/H_p.

1. **Modular return-pair pressure.** Let C=S_0 disjoint union B be UD, all codewords satisfying S(w)=0 modulo M, M>=4. Let S_0 have lengths <=m and B lengths in [m-b,m], 0<=b<m. For every fixed kappa>0, uniformly when M>=kappa sqrt(m),

       mu(B) <= C_kappa (1-mu(S_0))/log(2+m/(b+1)).              (1)

   The cutoff deficit is >=c_kappa/sqrt(m), and the truncated mean-gap length is O_kappa(m). The same root constraint allows variable slopes, unlike exact height conservation.

2. **Variable-slope linear theorem with modular conservation.** Fix kappa>0,D>=0. There are constants C_{kappa,D}, M_0 such that every finite mixed UD C satisfying

       M | (3A(w)-2|w|) for all w,
       M >= max(M_0,kappa sqrt(L)),
       A(w)/|w| <= min(5/6,p+D/sqrt(L))

   has an exact lengthwise weighted prefix replacement of size <=C_{kappa,D} n. Both literal pure axes remain free, including literal one-leaf markers a^N and b^N at any larger N. No lower density bound, slope-count bound, or length-spacing assumption is needed.

3. **Fixed-slack multislope corollary.** For fixed delta0>0,D>=0 and t, the same linear bound (constant depending on delta0,D,t) holds for a mixed UD C with deficit >=delta0, upper density <=min(5/6,p+D/sqrt(L)), and at most t distinct slopes in [1/3,1]. Slopes below 1/3 can be arbitrarily numerous. The long pure-a marker has constant cost (not necessarily literal). In fact for all sufficiently large n, t may grow as epsilon(delta0,D) log L.

The key packing lemma below permits arbitrary ranks within each early depth, not just one common rank, and requires a UD-specific small-mass estimate only on the count-relevant central band.

## 1. Modular survival and dilation

Consider the literal-time walk X_j on the integers, with increments +1 (probability 2/3) and -2 (probability 1/3); it is centered with variance 2. Root means X_j=0 modulo M. Write u_i for the probability of a root at time i, f_i for the first positive modular return, and Q_i for the probability of no return through i. As in [conserved-height reserve](conserved-height-reserve-agent33.md), first-return words form a prefix alphabet. Every modular-return word decomposes uniquely into these atoms. For a finite UD cutoff dictionary C_m, weighted McMillan on its atom dictionary implies

       sum_{w in C_m} mu(w)/(1-Q_m)^{k(w)} <= 1,

where k(w)>=1 counts atoms (if Q_m=1 the dictionary is empty). In particular 1-mu(C_m)>=Q_m. The last-return identity is sum_{i=0}^m u_i Q_(m-i)=1.

We record two uniform elementary estimates. For every starting state and residue, the atom probability at time j is <=C(1/sqrt(j+1)+1/M). Indeed X_j=3 Bin(j,p)-2j, and the rank values contributing to a fixed residue form an arithmetic progression of step M/gcd(3,M)>=M/3. For a unimodal distribution on the integers, summing over a step-d progression is at most 2 times the maximum atom plus 1/d: on each monotone side charge every selected value except the one nearest the mode to the adjacent block of d values of at least its mass. The binomial maximum atom is O(1/sqrt(j+1)). Also u_{3k}>=Pr(X_{3k}=0)>=c/sqrt(3k+1), from the exact central binomial atom. Thus the last-return identity and monotonicity give Q_j<=C/sqrt(j+1) for every M.

For every fixed kappa>0, if M>=max(4,kappa sqrt(m)), then

       Q_m >= c_kappa/sqrt(m+1).                                (2)

Here is a direct proof. For large m, the event

       X_m in (kappa sqrt(m)/16,kappa sqrt(m)/8),
       max_{0<=i<=m}|X_i| < kappa sqrt(m)/4

has probability bounded below by a positive constant depending on kappa. This follows from the standard functional CLT for the fixed bounded centered increment law (Donsker's theorem): the corresponding open event for variance-2 Brownian motion on [0,1] has positive probability (stay in a fixed open interval and end in its indicated interior subinterval). For each realized path in this event, the cyclic-minimum proof in the conserved-height theorem gives at least X_m cyclic starting positions with all partial sums strictly positive, since the maximum upward step is 1. Every cyclically shifted partial sum is at most 2 max|X_i|+X_m<5 kappa sqrt(m)/8<M. All those positive paths therefore avoid the modular root. Average over cyclic shifts using rotation-invariance of the iid law to obtain Q_m>=c_kappa/sqrt(m). For bounded m, the literal path following heights 1,2,3,1,2,3,... (increments +1,+1,+1,-2,+1,+1,-2,...) avoids the root for every M>=4 and has probability >=q^m. This absorbs bounded m into the same constant.

The truncated first-return moment sum_{i<=m} i f_i <=sum_{i<m} Q_i <=C sqrt(m+1). Combining with (2) gives <=C_kappa m Q_m. For sufficiently small c_kappa'>0, convexity gives exp(c_kappa' i/m)-1<=O(c_kappa') i/m for i<=m, so sum_{i<=m} f_i exp(c_kappa'i/m)<=1. Apply token McMillan again with these tilted atom probabilities and, if needed, a dummy atom. Thus every modular-return UD S_0 of lengths <=m satisfies F_{S_0}(exp(c_kappa'/m))<=1, where F_U(t)=sum_U mu(w)t^{|w|}. In particular

       sum_{S_0}|w|mu(w) <= C_kappa m (1-mu(S_0)).                (3)

## 2. Relative adjacent-band pressure

Let k0=m-b, B0=b+1, R=m/B0. We can assume R exceeds a sufficiently large absolute constant, otherwise (1) follows from McMillan by enlarging its constant. Define tau as the earliest ending of a pair of modular root visits separated by a length in [k0,m], from an initial root. As in [return-pair pressure](return-pair-agent33.md), greedy earliest endpoints dominate every witness schedule of disjoint eligible intervals in a concatenation. Since all codeword boundaries are modular roots, every B factor gives such an interval. Strong Markov at each greedy root endpoint gives iid restarted waiting times. Injectivity of UD concatenations in S_0* B S_0* ... B S_0* and Nth roots of their discounted total mass give, for 0<t<1,

       F_B(t) <= (1-F_{S_0}(t)) E[t^tau].                        (4)

This is the same proof as for exact roots; here only a modular return is needed.

We show a pair whose starting index lies in any window [a,a+H], H=floor(k0/2), has probability <=C_kappa/log(2+R), uniformly in the initial modular state at a. Condition on that state. Use three independent increment pieces U_i=X_(a+i) for 0<=i<=H, the middle Z=X_(a+k0)-X_(a+H), and V_i=X_(a+k0+i)-X_(a+k0) for 0<=i<=H+b. Treat U as a modular state, V as an integer walk. The pair event requires U_i=0 mod M and

       Z=-U_H-V_(i+nu) modulo M,  0<=nu<=b.

The middle modular atom bound is <=C_kappa/sqrt(m), since its length is >=m/3 and M>=kappa sqrt(m). Therefore its conditional chance is bounded by that atom maximum times the number of distinct integer values in

       T={V_(i+nu): U_i=0 mod M, 0<=i<=H, 0<=nu<=b}.

Split the indices 0,...,H into consecutive blocks of B0 integers. A block l>=1 is active if it contains a U root. From the first root in an active block the expected number of subsequent roots in the following B0 steps, including the first, is >=c sqrt(B0), by the exact integer returns at times multiples of 3. All these times lie in the doubled interval [l B0,(l+2)B0]. On the other hand the modular maximum-atom bound through 2m (uniform in the initial state) gives expected roots in that interval <=C_kappa sqrt(B0/l). Consequently Pr(block l active)<=C_kappa/sqrt(l), and the expected number of active blocks including block zero is <=C_kappa sqrt(m/B0).

Use L0=ceil(10 sqrt(B0) log R). The full V range D_l in a doubled block satisfies E[D_l^2]<=C B0 by the L2 maximal inequality. On a bad block D_l>L0, the contribution to |T| is at most D_l+1<=2D_l. Independence from U and E[D_l 1_{D_l>L0}]<=C B0/L0 bound the expected total bad contribution by C_kappa sqrt(m)/log R.

On good active blocks, every contributed integer V value is within L0 of V_i at some U-root index i in the block. The remaining T is contained in the thickened pair range

       T0={y in Z: exists 0<=i<=H, U_i=0 mod M, |V_i-y|<=L0}.

For each y, at the first simultaneous hit by H, condition on the hit and restart the independent pair. For every future time t divisible by 3 with t>=C L0^2, the U modular return probability is >=c/sqrt(t) (exact integer return suffices). The V displacement law is on the lattice 3Z, and has atoms >=c/sqrt(t) within 2L0 of zero, by the compact central binomial lower bound (Stirling and adjacent ratios). At least c L0 lattice points place V in the strip centered at y, regardless of the residue of its current integer value. Thus the expected number of simultaneous strip visits in the next H steps is >=

       c L0 sum_{C L0^2<=t<=H, 3|t} 1/t >= c' L0 log R,

for all sufficiently large R, since L0^2=O(B0 log^2 R) and H>=m/3. Extend the two walks independently as needed after the window; all these visits occur by time 2H. Sum this expectation over y. At each U root there are exactly 2L0+1 strips containing V; expected U roots through 2H are <=C_kappa sqrt(m) by the modular atom bound. It follows that E|T0|<=C_kappa sqrt(m)/log R. Together with the bad-block bound and the middle atom, this proves the conditional-uniform pair estimate.

If tau<=k0+h, some qualifying pair starts by h. Cover these possible starts by O(1+h/m) windows. The conditional-uniform bound gives Pr(tau-k0<=h)<=C_kappa(1+h/m)/log(2+R). For t=exp(-1/m), sum the geometric distribution identity

       E[t^(tau-k0)]=(1-t) sum_{h>=0} t^h Pr(tau-k0<=h)
                     <= C_kappa/log(2+R).

By (3), 1-F_{S_0}(t)<= (1-mu(S_0))(1+C_kappa m(1-t)). Also F_B(t)>=t^m mu(B), and t^(-b)<=e. Substitution in (4) proves (1).

## 3. Exact mixed-rank trim

This generalizes the previous one-rank construction. At depth j, suppose an outside free tree is obtained by expanding a stock with all ranks 0,...,t_(j-1), so the new rank interval is 0,...,t_j=t_(j-1)+1 with at least two of each strict interior rank. Reserve one token of each rank (skeleton), of mass <2p^j. For a threshold a with 1<=a<=t_j-1, let E be the unskeleton stock of ranks >=a. Its nonempty denominations are consecutive powers of two starting at 2^a. For an even integer demand W_j of arbitrary mixed source ranks write

       W_j=Q*2^a+R,   0<=R<2^a.

R is even. Select one extra token of each rank for every nonzero binary digit of R; these ranks are in 1,...,a-1, disjoint from E. If E has weight >=Q*2^a, pay the high multiple from E by descending greedy, which is exact on consecutive denominations. The skeleton survives. More generally, to retain a stochastically high remaining stock, use descending greedy to KEEP weight weight(E)-Q*2^a from E and pay the complement. This is also exact.

Both directions use at most Q+popcount(R) leaves. If the source terms of ranks A have multiplicities n_{j,A}, this is <=sum_A n_{j,A} 2^{max(0,A-a)}: first expand ranks >=a into units of 2^a; then combine the lower binary digits by carries, each carry decreasing their count, adding to Q when a carry reaches rank a. In particular there is no inflation if every source rank <=a.

For keep-high trimming, normalize masses at depth j by 3^j. Let T(r) be the pre-tail at threshold r, R_total the post-demand total outside mass, e the total excluded pre-stock (skeleton and all ranks below a). The eligible pre-tail is >=T(r)-e, and the retained eligible total is >=R_total-e (the low residue payment only increases the eligible retained total). Descending keep-high loses at most p^j in its upper-tail comparison to fractional top retention: after the first partial denomination the remaining target is smaller than that denomination, and every lower denomination is present, so the residual at threshold r is <2^r in integer units. Hence

       T_new(r) >= min(R_total,T(r))-e-p^j.                      (5)

This is valid at every threshold, including those outside the eligible interval. As in [critical/lower common-slope packing](critical-slope-linear-agent33.md), expansion convolves tails with Bernoulli(p), a 1-Lipschitz map; fractional bottom trimming is also 1-Lipschitz. If I_j denotes the ideal fractional bottom-trim process starting from actual outside stock at h, and Q_j the normalized untrimmed descendant rank distribution of that stock, then by induction

       T_j(r)>=I_j(r)-sum_{h<i<=j}(e_i+p^i),
       I_j(r)>=R_j Q_j([r,infinity)),                            (6)

where R_j is the remaining total outside mass. The second inequality follows because expanding preserves stochastic domination and bottom trimming takes the minimum with R_j<=R_(j-1). This gives a literal mixed-rank version of the earlier count-scale construction.

## 4. General count-scale packing principle

We formulate the argument for large n. Set

       W=ceil((20/H_p) sqrt(L log L)), H=floor(L-W), ell=ceil(L+W).

Natural logarithm is used inside W. Consider an even literal-capped mixed profile of n words (or a subprofile of a larger n-word source). Its p-deficit is delta_*; all early ranks at j<=H may be arbitrary. In the central band H<j<ell assume every source rank <=pj+2D sqrt(L)+1. Beyond ell assume each source slope is either <1/3 or belongs to [1/3,min(5/6,p+D/sqrt(L))]. Suppose an exact short head through h=O(log L) has a free cylinder z, and after reserving that cylinder the outside stock has an interval of ranks 0,...,t_h, t_h>=2. Require either (a) h grows as a sufficiently large constant times log L, delta_*>=c/sqrt(L), and t_h=h-1; or (b) h is a sufficiently large fixed constant depending on a fixed positive lower bound delta0 for delta_* and on D, with t_h>=2. In (a) take z=a^h; in (b) z may be arbitrary. Let delta_H=1-sum_{j<=H}W_j/3^j.

If the central band mass is <=epsilon_D delta_H, for a sufficiently small fixed epsilon_D>0, this profile has O(n) exact weighted prefix cost, uniformly in the lengths. Constants depend on the indicated fixed parameters only. A compact long-word lane inside z may be required to lie in any prescribed fixed additional suffix branch; this does not change the large-n proof. Other branches of z remain unused.

To prove this, choose h as above with mu(z)<=p^h small (o(delta_*) in case (a), or as small a fixed fraction of delta0 as needed in case (b)). For h<j<=H use (5) with

       a=max(1,floor(pj-2 sqrt(j log L))).

For large n, a lies within 1,...,t_j-1: in case (a) t_j=j-1; in case (b) t_j=j-O(h), so for large j the inequality holds, and for the finitely many smaller j the threshold is 1. The excluded lower-rank mass is <=L^(-8) by Hoeffding when a>1, or <=q^j otherwise. Thus e_j<=L^(-8)+3p^j. The outside post-demand total >=delta_* -mu(z) exceeds this exclusion, so every high multiple is feasible. The sum of errors in (6) is <=L^(-7)+C p^h. In (a) this is o(delta_*); in (b) choose h large enough so it is much smaller than the fixed c_D delta0 arising below.

Count the early selections by Section 3. Terms at ranks <=a cost at most their source count. For A>a, the literal type cap and entropy identity H_2(A/j)+A/j=log_2 3-D_2(A/j||p) give

       n_{j,A} 2^{A-a} <= 2^{H_p j+2 sqrt(j log L)+1}.

Summing over at most O(L^2) early types and j<=L-W yields O(n). The initial head through h uses at most 2^(h+1)=poly(L) or a fixed constant, hence O(n).

At H, the untrimmed descendants from any starting rank at h have probability >=c_D>0 in ranks >=pH+8(D+1)sqrt(L), by the ordinary binomial CLT (h=o(sqrt(L)), H/L tends to one). By (6), the actual outside residual there has mass >=(c_D/4) delta_H in this upper tail, taking the initial cylinder and trim errors small enough. Under untrimmed expansion to any central-band depth j, the additional centered fluctuations have variance O(W)=o(L). Chebyshev shows a 1-o(1) fraction of that mass has rank >=ceil(pj+2D sqrt(L)+2). Previous band selections remove at most the entire band mass, by conservation of descendant masses. After excluding the current skeleton, the remaining upper tail is still >=c_D delta_H/8 for large n if epsilon_D is small enough. Apply Section 3 at threshold ceil(pj+2D sqrt(L)+2), now using ordinary demand greedy. All current source ranks <=the threshold, so every demand is feasible and costs <=its source count.

For all compact-slope long words of length j>=ell, put theta=A/j and use distinct headers of length ell extending z (or its specified fixed-suffix branch), each of rank floor(theta*ell). The suffix rank A-floor(theta*ell) is a legal integer between 0 and j-ell. Uniform Stirling shows the number of such headers is >=

       c exp(-O(h)) 2^{H_2(theta) ell}/sqrt(ell).

Indeed the prefix has probability >=exp(-O(h)) under theta in the compact interval, the remaining target differs from its mean by O(h)=o(sqrt(ell)), and a header word has probability within constant factors of 2^{-H_2(theta)ell}. The entropy is >=H_p-O_D(1/sqrt(L)). With the chosen W there are at least n headers in each needed rank class for large n. Distinct rank classes are disjoint, and each contains enough headers for all n words, so globally assign distinct headers. Exact padding gives one output per source. They are prefix-incomparable and disjoint from the outside stock.

For long words of slope <1/3, keep their demands outside z and process successive depths using Section 3 with a=ceil(j/3). The excluded lower tail is exp(-c j), plus the skeleton O(p^j). This is negligible relative to delta_* -mu(z), because j>=ell. All their source ranks <=a; they cost at most their source count. Thus the entire packing is O(n). In case (a) both literal axes survive: outside stock preserves rank zero and all output within a^h has a b (the mixed headers); in case (b) the protected cylinder can supply a long marker via a fixed unused branch, with constant cost.

## 5. Applying the principle to modular codes

Take h=max(6,ceil(10 log L/log(3/2))). For sufficiently large n under M>=kappa sqrt(L), we have M>2h. Every source word of depth <=h then has exact score zero, since its score lies between -2h and h. The earlier exact critical rank-full theorem constructs the head through h preserving all ranks and both axes. Reserve a^h; the outside rank interval is 0,...,h-1.

For size-only slack, take m*=16 ceil(log_2(n+1)). The condition on M gives M>=kappa' sqrt(m*) for fixed kappa'>0. By (2) and atom Kraft, the truncated gap >=c_kappa/sqrt(L); the mass of all longer source words is <=n p^{m*}, exponentially small in L. Hence delta_*>=c'_kappa/sqrt(L) for large n. Apply (1) to the short head <=H and band H<j<ell, with m=ell-1, b=ell-H-2 (if band nonempty). Since M>=kappa'' sqrt(m) and m/(b+1) tends to infinity, band mass is o(delta_H), uniformly. All assumptions of case (a) hold. This gives the modular variable-slope theorem and both literal axes.

For bounded n, fix the large-n threshold just obtained. Choose M_0>2 max m* over that bounded range, so short words through m* have exact critical slope; the earlier size-only gap proof (critical cutoff minus n p^{m*}) yields a positive uniform deficit. Increase M_0 so a fixed reserve depth h chosen from this gap is also <M_0/2. Construct the exact critical rank-full head, reserve a^h, and use any sufficiently large fixed ell>h. All mixed demands below ell can be paid outside the cylinder by the skeleton and consecutive denominations (gap pays skeleton); cost bounded by 2^ell. Choose ell so the compact rank classes under a^h at slopes in [1/3,5/6] each have at least the bounded n headers, and so the low-density outside tail rule applies. This proves the claimed all-n statement with M_0.

This is strictly a variable-slope class. For example take any large odd M, primitive modular-return words u=aab and v=ab^{(M+1)/2}, with scores 0 and -M. They are prefix-incomparable first returns. On their two-token alphabet {u,uv,vvu} is UD by the two-step Sardinas-Patterson residual test. Its literal dictionary is neither prefix nor suffix, and has scores 0,-M,-2M, all slopes <=p. It satisfies the modular condition with arbitrarily large modulus.

## 6. Fixed slack and few slopes, without modular conservation

For a fixed positive deficit delta0, case (b) is available for any all-even profile. Ordinary descending dyadic greedy through fixed h leaves a contiguous free rank interval starting at zero: each lower rank below a surviving higher coin loses at most one coin, and interior ranks after expansion have at least two. The p-deficit and binomial cap ensure that for sufficiently large fixed h some free rank >=4 exists (mass of ranks <=3 tends to zero). Remove one maximum-rank free node z, leaving a rank interval 0,...,t_h with t_h>=2. Choose h as large as required for the error bound in Section 4. All subsequent selection preserves that outside skeleton.

Apply the earlier common-slope return-pair theorem separately to the UD subdictionary of each slope in [1/3,min(5/6,p+D/sqrt(L))]. If its reduced denominator d<=W, the central band in grades has ratio m/(b+1)>=c L/W, so its band mass is <=C/log L, by (1) of that earlier exact-slope theorem and delta_{S_i}<=1. If d>W, at most four occupied grades in the band have centered binomial atom cap C/sqrt(L), so again the bound holds. Slopes below 1/3 together have band mass at most O(W) exp(-c L) by the full-tree p binomial lower-tail bound; no slope count there is needed. Thus the total band mass <=Ct/log L+o(1). Since delta_H>=delta0, the required epsilon_D delta_H condition holds for fixed t and all sufficiently large n, or for t<=epsilon(delta0,D) log L with sufficiently small coefficient. This proves the multislope corollary by case (b). For bounded n, the same fixed-slack greedy head, fixed large ell and compact header/low-density tail construction apply, with no central band estimate needed.

For the marker, use a compact long-word lane under zbb, keeping the all-a continuation of z and all continuations with exactly one b free. If z has d_z letters b, the former has weight 2^(N-d_z) and the latter have weight 2^(N-d_z-1). Add the former plus 2^(d_z+1)-2 of the latter, total weight 2^N, count 2^(d_z+1)-1 constant as h is fixed. This works whenever N>K and N-h>=2^(d_z+1)-2; for d_z=0 it is literal.

## Evidence and scope

[ModularHeight33.lean](../sims/ModularHeight33.lean) checks eight arithmetic declarations in Lean 4.36.0-rc2 with standard axioms only: score addition, root conservation, small-root exactness, modular rank progression spacing, even quotient/remainder, trim inequality, and legal variable-rank header extension. [modular_height33.py](../sims/modular_height33.py) checks 3700 exact modular renewal identities, 98 modular first-pair DP/brute cells, 1701 exact discounted UD inequalities, 1498 mixed-rank trim and 1498 no-inflation selections, 15538 upper-tail comparison cells. The finite diagnostics are not proofs of the analytic asymptotic constants. Functional CLT, binomial estimates, stopping, and the explicit stock construction establish the stated scope. Unrestricted variable slopes without these hypotheses, especially shrinking slack and large positive standardized shifts, remain open. No original count increment.
