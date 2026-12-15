# Linear critical reciprocal growth and blow-up of the negative-order constant

Agent 75, 2026-12-15. Author-level companion theorem. Independent review and external priority pending; no additional original-problem count. Extends the [full negative-order phase theorem](negative-ideal-moment-phase-agent75.md), exact proof blob 0b2045def55f59c09b9d605785c796825e3c172a.

For a numerical semigroup S let I(S) be its number of normalized ideals, F_alpha(g)=sum_{genus(S)=g} I(S)^alpha, and p=p_alpha satisfy p+p^2=2^(-alpha), lambda_alpha=1/p.

**Theorem.** There are absolute constants c>0, epsilon_0>0 and g_0 such that, for every integer g>=g_0 and every -1<=alpha<=-1+epsilon_0,

    p_alpha^g F_alpha(g) >= c min(g,1/(1+alpha)),

where 1/0 means infinity. In particular F_{-1}(g)>=c g. Together with the phase theorem, F_{-1}(g) tends to infinity but is subexponential: its g-th root tends to 1. For the exact constant C_alpha of the alpha>-1 asymptotic, the same result gives

    liminf_{alpha downarrow -1} (1+alpha) C_alpha > 0.

The bounds already hold using only depth-at-most-three numerical semigroups. They do not prove a matching upper bound, a simple pole, or an asymptotic equivalent at the critical order.

The key is a uniform quenched mixed-missing-sum exponential moment for a shifted block of sparse semigroup generators. Unlike the previous estimates, the initial ideal law has a zero-bit probability of 2/3, and the shifted semigroup law may have one-bits as sparse as 1/3. A one-target estimate alone would not give the needed exponential moment.

## 1. A disjoint family of critical templates

Fix h>=1 and length d>=2h. Use positive Kunz coordinates k_i (multiplicity m=d+1) with

    k_i in {2,3}       for 1<=i<=h;
    k_i in {1,2,3}     for h<i<2h;
    k_(2h)=3;
    k_i in {1,2}       for 2h<i<=d.

Every word is valid: k_i<=3, so only a nonwrapped 1+1 sum could violate a Kunz inequality, and both its indices exceed h while all level-three indices are at most 2h. The genus is sum k_i. Distinct h give disjoint families since the last level-three index is 2h. The number of words at a fixed h,d is N_(h,d)=2^h 3^(h-1) 2^(d-2h).

There are B_(h,d)=3^h 2^(d-h)=3N_(h,d) free baseline ideal choices: take ideal levels y_i in {0,1,2} for i<=h and in {0,1} for i>h. All satisfy y_i<=k_i and the mixed Kunz inequalities. In fact a level-two output at an index r<=h cannot receive a nonwrapped input from a level-one semigroup coordinate, since all such coordinates exceed h. Other possible sums obey the inequalities.

Take X={0} union {i:k_i=1}, and define shifted bits X'_t=1 iff h+t in X, t>=1. We will sample the first two blocks uniformly (apart from the forced 3 at 2h), and the binary tail independently with any one-probability at least 1/2. Then X'_t are independent, with one-probabilities at least 1/3 except for the single forced zero at t=h.

Given a word, sample a uniformly random baseline ideal, and let Z={0} union {i:y_i=0}. The bits Z_i are independent, with absence probabilities z_i=2/3 for 1<=i<=h and z_i=1/2 for i>h. For s=1,...,d-h, define s to be mixed-missing if

    X'_s=0,  Z_(h+s)=0,  and Z_(s-t)=0 for every t<s with X'_t=1.

Here Z_j=0 in a bit statement denotes absence. Write W for the number of such s. These are precisely the missing ordinary X+Z indices above h, translated by h. Each allows independently upgrading the baseline y_(h+s)=1 to 2, and no other upgrade to 2 is possible; the presence of k_(h+s)>=2 is automatic from X'_s=0. Thus the exact count I0(S) with all ideal levels <=2 is

    I0(S)/B_(h,d) = E_Z[2^W | X'].

We next show that on an event of uniformly positive probability for X', this normalized expectation, even at a slightly higher moment, stays bounded independently of h,d.

## 2. Uniform quenched covering lemma

Let b=2/3, delta=1/100, L=21/10>2, K=20, and C0=100. There exists an absolute integer t0 and a set of infinite shifted bit sequences of probability at least 3/4 under each of the independent laws just described, such that all of the following hold:

(a) For every integer t>=t0 and every cut l=0,...,t, each of the intervals [1,l] and [l+1,t] has at most b times its length plus delta t zero bits.

(b) For every set T of K distinct positive integers with min T=t>=t0 and max T<=C0 t, at least t-1-delta t integers j in [1,t-1] have X'_(s-j)=1 for some s in T.

To prove (a), the expected zero count on any such interval is at most b times its length plus one (the exceptional forced bit). Hoeffding's inequality makes the chance of exceeding the given bound at most exp(-c_1 t) once t>=2/delta, uniformly in the cut and h. There are only O(t) intervals per t. For (b), for each j the K indices s-j are distinct and positive, at most one forced, so the expected number of uncovered j is at most b^(K-1)(t-1)<delta t/4. As a function of at most C0 t independent bits, the uncovered count changes by at most K when one bit changes. The bounded-differences inequality bounds the probability it exceeds delta t by exp(-c_2 t), c_2>0 absolute. At most (C0 t)^K sets T need checking. Both failure sums over t>=t0 converge and can be made less than 1/4 by choosing t0 sufficiently large, uniformly in h and the tail law.

Call any infinite sequence satisfying (a),(b) good. A finite prefix may be called good if it has such an extension. All estimates below only use the properties for indices within the finite prefix, so this definition does not require the extension to have positive conditional probability.

**Claim.** There is an absolute C_1 such that, for every good prefix and all h,d,

    E_Z[L^W | X'] <= C_1.

If W<K the contribution is at most L^K. Otherwise let T be the K largest missing s, t=min T, r=max T. Missingness forces Z_j=0 at every j in

    U(T)={1<=j<t : X'_(s-j)=1 for some s in T}.

Moreover all missing s outside T are <t, and they require both X'_s=0 and Z_(h+s)=0.

First consider t>=t0 and r<=C0 t. For fixed T, (b) says at most delta t+1 indices of [1,t] are not forced absent. Independence of Z gives

    P(Z_j=0 for j in U(T))
        <= 2^(delta t+1) (2/3)^min(t,h) (1/2)^(t-h)_+.

In weighting the remaining missing indices s<t, only targets with X'_s=0 matter. For s<=(t-h)_+, their Z target h+s may be forced absent, so use the worst weight L. For s>(t-h)_+, their Z target exceeds t and is independent of the forced event. It is also above h, so the expected weight L^[Z_(h+s)=0] equals V=(1+L)/2. These target bits are distinct. By (a) the counts of relevant X' zeros in the two intervals are at most b(t-h)_++delta t and b min(t,h)+delta t, respectively. Dropping every other restriction on T being the actual largest missing set, we obtain the upper bound

    E[L^W ; T is the K largest missing]
      <= L^K 2^(delta t+1) (2/3)^min(t,h) (1/2)^(t-h)_+
                    * L^(b(t-h)_++delta t) V^(b min(t,h)+delta t).

At the selected rational L, delta, both contraction factors are strictly less than one:

    2^delta (LV)^delta (2/3) V^b < 1,
    2^delta (LV)^delta (1/2) L^b < 1.

Raising each to the power 300 gives an exact rational inequality (checked by the companion script). Consequently this case costs at most C_2 exp(-c_3 t) per T. Summing the polynomial number (C0 t)^K of choices over all t is finite, uniformly in the prefix length and h.

For t<t0 and r<=C0 t, the weight is at most L^(t0+K), regardless of the choice of T. In the remaining case r>C0 t, group by r alone, not by T. Then W<=t+K<=r/C0+K. Since r itself is missing, all Z_(r-u) for u<r with X'_u=1 must be absent. By (a) with length r-1 there are at least (1-b-delta)(r-1) such distinct positive indices when r-1>=t0. Each has absence probability at most 2/3. Hence the contribution grouped by r is bounded by

    L^(r/C0+K) (2/3)^((1-b-delta)(r-1)).

Its sum converges because L^(1/C0)(2/3)^(1-b-delta)<1, again an exact rational check after raising to 300. The finitely many smaller r contribute a bounded amount. This proves the claim without requiring the annealed moment of L^W over all X'.

## 3. Full ideal count for the templates

Write eta=log_2(L)-1>0. The claim gives a uniform (1+eta)-moment of 2^W for good X'. We show there exist absolute epsilon>0 and C such that

    I(S)<=C B_(h,d)

for every template whose shifted X' is good and h<=epsilon d.

For any normalized ideal with levels y<=k<=3, map it to its baseline levels by replacing 3 by 2 at indices <=h and replacing 2,3 by 1 at indices >h. This preserves the set Z of zero levels. The level-two upgrades above h require the ordinary missing condition as before. If a level-three ideal entry occurs at any index r, then r is absent from X+Z modulo m=d+1: any representation with positive semigroup and ideal input indices would violate the mixed inequality, since 1+0+carry<=2. The cases with either summand zero are impossible as well, since r would be an X one or an ideal zero. For any fixed residue r absent from X, the |X| distinct residues r-x modulo m for x in X are nonzero and must be absent from Z. Under the baseline law this has probability at most (2/3)^|X|. Union bound gives

    P(E_cyc | X') <= d (2/3)^|X|,

where E_cyc denotes existence of any cyclic missing residue. (We use all positive possible outputs, at most d.) The number of possible high ideal completions of a fixed baseline word is at most 2^(2h) 2^W times the indicator of E_cyc. Indeed all positions where a 3 could occur are among the first 2h, and each costs at most one extra factor 2 beyond the baseline and ordinary missing upgrades. Thus Holder's inequality with exponents 1+eta and (1+eta)/eta gives

    I(S)/B_(h,d)
      <= C_1 + 2^(2h) C_1^(1/(1+eta))
                        [d (2/3)^|X|]^(eta/(1+eta)).

For d-h>=t0, condition (a) gives |X|>=1+(1-b-delta)(d-h). Choose epsilon>0 so small that

    2 epsilon log 2
      < [eta/(1+eta)] (1-b-delta)(1-epsilon) log(3/2).

Then the second term is bounded uniformly in d. For the finitely many smaller lengths satisfying h<=epsilon d, the crude finite alphabet bound suffices. This proves the full-ideal bound. We emphasize that I0<=I alone would give the wrong direction for reciprocal weights; the cyclic argument controls I itself.

## 4. Genus-constrained count and critical divergence

For each h and each alpha in [-1,0] let p+p^2=2^(-alpha), so p<=1. Draw the first 2h coordinates uniformly as in Section 1. Draw an infinite independent binary tail with probabilities

    P(k=1)=2^alpha p=1/(1+p),
    P(k=2)=2^alpha p^2=p/(1+p).

These are exactly normalized and the first is at least 1/2, so the uniform good-event probability is at least 3/4. Take h<=floor(epsilon' g) with epsilon'<=min(epsilon/3,1/6), so the first-block genus at most 6h is at most g, and any template of total genus g has length d>=g/3 and h<=epsilon d. Conditional on the first two blocks, the probability of hitting genus g at some finite tail length is at least 1/2. To see this, the step-1 and step-2 probabilities are a>=1/2 and b_p=1-a; the renewal hitting probability u_s=(1+b_p(-b_p)^s)/(1+b_p) has minimum u_1=a for s>=0. Strictly positive steps make the hitting length unique. By union bound, hitting and the infinite good event occur together with probability at least 1/4.

For any word of length d that hits genus g, its probability in this construction is

    P(word) = (3/6^h) 2^(alpha(d-2h)) p^(g-g_pre),

where g_pre is its first 2h genus. The prefix has 6^h/3 possible words, and B_(h,d)=6^h 2^(d-2h). Consequently

    p^g B_(h,d)^alpha
       = (6^(h(1+alpha))/3) p^g_pre P(word)
       >= (6^(h(1+alpha)) p^(6h)/3) P(word).

On good words I<=C B, hence since alpha<=0, I^alpha>=C^alpha B^alpha>=min(1,C^(-1)) B^alpha. Summing over good words and the unique hitting length (the union of their cylinder events contains the hit-and-good event) gives, with an absolute c_0>0,

    p^g sum_{genus g templates at h} I(S)^alpha
       >= c_0 R(alpha)^h,
    R(alpha)=6^(1+alpha) p_alpha^6.

Different h give disjoint words because their last 3 is at a different index. At alpha=-1, p=1 and R=1, so summing h=1,...,floor(epsilon' g) gives F_{-1}(g)>=c g for all sufficiently large g.

For alpha=-1+s, s>=0 small, implicit differentiation of p+p^2=2^(-alpha) gives

    (log p)' = -log(2)(1+p)/(1+2p),
    (log R)' at alpha=-1 = log 6-4 log 2 = log(3/8)<0.

By continuity there are positive absolute kappa_1,kappa_2,s0 with

    exp(-kappa_2 s) <= R(-1+s) <= exp(-kappa_1 s)

for 0<=s<=s0. Sum the geometric lower bound over h<=floor(epsilon' g), obtaining p^g F_alpha(g)>=c min(g,1/s), uniformly for all sufficiently large g. For fixed s>0 the earlier full negative-order phase theorem identifies the limit of the left side as C_alpha. Let g tend to infinity, then s down to zero. This proves the asserted blow-up lower bound.

## 5. Evidence and limits

[Exact finite checker](../sims/critical_reciprocal_agent75.py) tests the two rational contractions, the far-tail contraction, and verifies the ordinary mixed-missing mark formula and the literal cyclic obstruction on finite templates. The analytic probability, covering and renewal argument is prose, not an end-to-end formal certificate. Constants are qualitative because the bounded-differences covering union requires a potentially very large cutoff t0. The theorem does not claim that finite-size data reveal the eventual coefficient, that the critical growth is exactly linear, or that the leading constant has a simple pole. It strengthens the previously complete exponential phase with actual divergence and a quantitative crossover lower bound. No original result count change.
