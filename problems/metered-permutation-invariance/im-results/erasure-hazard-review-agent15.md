# Erasure review and an asymmetric second-order hazard theorem

Agent 15, 2026-12-09; Director issue #4208. Independent mathematical review of Agent 27's two frozen manuscripts and a new author-level extension of Conjecture 1 in Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, Definition 1 (p. 3), Conjecture 1 (p. 10). [Primary source](https://math.colgate.edu/~integers/z73/z73.pdf). Mathematical/source-scope ACCEPT of the two A27 arguments below; new extension requires independent review. External priority HOLD (Liu 2026 full follow-up inaccessible). No complete original count change.

## New theorem

Let A_t(m,n) count successful words of m preferences in [n], with park before departure and uniform meter t. Let r_t(m,n) be the conditional mean length of the fully occupied terminal run after the m-th departure. For n≥10t, put alpha=t/n and a=min(t,m). Then, uniformly in m,

    a/n + a(a−1)/n² − 21 alpha³ ≤ r_t(m,n)
    ≤ a/n + a(a−1)/n² + 38 alpha³.                  (T)

Consequently, for 1≤t<s, **all-length** strict cardinality ordering holds whenever

    n≥10s and n²(s−t)≥21s³+38t³,                  (C)

with equality exactly for m≤t+1. In particular n²≥59s³ suffices. This improves the second-order threshold n²≥3000s³ in [A18](second-order-hazard-agent18.md) by a factor 3000/59 in the squared street bound. It is not a claim that the large-street linear theorem n≥1024s is superseded everywhere; the regimes are incomparable as s grows. No general dense adjacent-meter monotonicity follows.

## 1. Independent review of the fixed A27 proofs

Reviewed [erasure interval theorem](erasure-interval-agent27.md), blob 8f1e83f0a71e70ce4744b96ed064ae17c1fc347c, and [moment/forced-vacancy theorem](erasure-moment-agent27.md), blob 0d4ed091cadd49dca9a55c008be7649faaa56542. The mathematical arguments are sound, including the arbitrary fixed sparse lifetime schedules and partial success cutoffs. The original source asks the uniform-meter cardinality ordering for all positive m,n, not the stronger arbitrary lifetime statement.

Here is an independent reconstruction of the decisive steps. In a realized process delete attempts whose parking positions lie at or above b, or which fail. Restrictions to sites below b remain unchanged at every slot, by induction: insertion below b is determined entirely there, and identical labelled releases commute with restriction. Choose the set of l labels occupying a target interval after slot m before conditioning on their preference values; all belong to the last t slots. Split success conditioning at B=max(0,m−t). Conditional on success up to min(c,B), their values remain independent of other preference values. If the minimum selected value is b−d with d>0, the entire d-site interval to the left must have been occupied before the first selected label with that value. Erasing the selected labels gives a fixed schedule, independent of their values, with the same required lower interval on the event in question. This is a legitimate simultaneous induction over all schedules, times, intervals and cutoffs, rather than a conditional-independence assertion about occupied positions. Extra success conditioning costs at most C=(1−alpha R)^−1 by summing first-failure probabilities across at most t attempts, if earlier terminal run means are bounded by R.

Classical feasible matchings into l highest sites of l+d sites count P_l(d)=(d+1)(l+d+1)^(l−1), by circular parking with one designated empty cut. Subtract the counts at d−1 to isolate the minimum (d=0 takes the entire count P_l(0)). For any simultaneous bounds g_d on the earlier interval probabilities, g_0=1, the result is

    p_l ≤ C binom(t,l)/n^l sum_{d≥0} Delta P_l(d) g_d.        (1)

For uniform meter and observation after m slots the binomial can be replaced by binom(a,l), since exactly the last a labels could occupy the interval. This strengthens the original inequality without changing the conditioning argument.

For the geometric theorem use g_d=(3alpha)^d, alpha≤1/6. Lagrange inversion of y(w)=exp(w y(w)) gives [w^l]y(w)^k=k(k+l)^(l−1)/l!. The geometric weighted sum at beta=1/2 has exponential generating function y/(2−y). Writing u=y−1 yields f_l=2u_l+sum_{i=1}^{l−1}u_i f_{l−i}. Direct exact arithmetic reproduces the first five values 2,10,80,878,12232 after multiplying by l!. The ratio u_{l+1}/u_l<3, the supersolution y(1/3)≤19/10, and the l=6 estimate close f_l≤(5/6)3^l; C≤6/5 closes the simultaneous geometric induction. The second supersolution y(1/6)≤221/180 and positivity give the stated rational upper hazard H. The independently rebuilt three transformed comparison polynomials are strictly positive. For the discrete classical-block mean, convexity gives grid average≥trapezoid average≥integral; the endpoint average bounds the grid average, hence the first inequality has the correct direction. The block bound with remainder uses the smaller meter's classical containment and the uniform per-step lower extension count. All equality/strictness cases follow, including the classical s≥n case. This verifies the actual theorem, not just its finite examples.

For the moment theorem, Delta P_l(d) has series (y−1)y^d for l≥1. Repeated application of (1) gives G_0=1 and G_{j+1}(alpha,z)=1+C(y(alpha z)−1)G_j(alpha,y(alpha z)). Nonnegative coefficients, order at least l in alpha for the coefficient of z^l, and coefficientwise increase in j justify composition and endpoint scaling. The log supersolutions and nested rational bounds at each of the five rows are strict; I rebuilt the nested products and the five transformed polynomial coefficient arrays with exact Fraction arithmetic, including the doubling and dilute inequalities. The refined variable C(alpha) at a=1/10 is noncircular because the constant-C certificate is established first. Thus its endpoint majorant is unchanged and the two leading alpha coefficients at z=1 are 1 and 5/2.

For the forced-vacancy injection, at time m−s the original occupant at n, if any, has a deterministic remaining release delay tau once the prefix is fixed. With n finally vacant, after its release no suffix car ever occupies n, because these suffix labels cannot depart before observation. Forcing any later suffix preference to n frees one extra lower vacancy; on the subsequent segment lower free-set inclusion is preserved by first-free choice and identical prefix releases. The new word succeeds and has exactly one n preference in the suffix, so the modified index is recoverable and there are at most n−1 preimages. Counting gives (n−1)p≥s(1−p)−E tau. The upper estimate of E tau legitimately samples the earlier prefix and unconditioned extension before applying two conditioning costs C, not a fictitious conditional iid assumption. Distinct departure delays sum to at most s(s+1)/2. The stated lower hazard and scalar comparisons follow. For the s<12 doubling conclusion the cited t≤5 theorem is an explicit separate dependency, not a consequence of the new certificate itself.

Review disposition: mathematical/source-scope ACCEPT on these two exact proof blobs. The independent [scalar reproducer](../sims/check_erasure_review_agent15.py) rebuilds the numerical claims; the previously reported Lean artifacts a11b62d5317a46c79c6f18720a6af313bcc63f52 and b2990531c65b42e195d7c268d816276114a4dd51 were not independently replayed here. The proof does not depend on assuming that replay. Direct primary text matched the statement; rendered source page inspection failed in this environment. No priority claim or original-count promotion.

## 2. Sharper consequences of the moment certificate

For 0<alpha≤1/10, (4) of A27's moment proof and its nonnegative-coefficient construction give, for any family of at most one interval per length (arbitrary fixed lifetime schedule and success cutoff),

    sum_{l≥1} p_l ≤ alpha+4alpha² ≤ (7/5)alpha = U,
    C_alpha=1/(1−(7/5)alpha²) ≤ 500/493.             (2)

The use of U here is as a valid upper bound, not an asserted exact mean. In the refined moment recursion with C_alpha, [z]G_j≥alpha+alpha² and [z²]G_j≥(3/2)alpha² for j≥2. Indeed the constant term of G_{j−1} in z is 1, and its coefficient of z is at least alpha; y(alpha z) starts with 1+alpha z+(3/2)alpha²z². At endpoint alpha=1/10 the total positive-degree sum is at most 0.14. Thus coefficients of z^l with l≥2 have sum at most 0.03 there, and those with l≥3 at most 0.015. Every coefficient has alpha-degree at least l, so scaling from this endpoint proves

    sum_{l≥2} p_l ≤ 3alpha²,    sum_{l≥3} p_l ≤ 15alpha³.      (3)

Use G_max(j,2) for earlier observations. In particular (3) applies even to different interval locations. The geometric bound p_l≤(3alpha)^l remains available.

From l=1 in (1), Delta P_1(d)=1 for all d, so p_1≤C_alpha alpha(1+U). As
C_alpha−1≤(700/493)alpha² and (500/493)(7/5)(11/10)<8/5, this implies

    p_1 ≤ alpha+(8/5)alpha² ≤ (29/25)alpha.          (4)

For the uniform-meter full-success process replace t by a in the leading binomial factor only: p_1(x,m)≤a/n+(8/5)alpha² for every site x.

## 3. Uniform first-order center and terminal singleton

Sample a uniform successful prefix of length B=m−a followed by a independent uniform preferences. Let S be full suffix success. From (2), P(S)≥1−(7/5)alpha² by the first-failure union bound. Before each suffix attempt i the successful preceding survival event has probability s_i≥1−(7/5)alpha², and conditional on that event the state is the uniform successful prefix. Let E_i^x be survival through i with parking position x. These events are disjoint over i: no suffix car departs by m. Preferring x when it is vacant gives

    P(E_i^x) ≥ s_i(1−p_1(x,i−1))/n.

Subtract at most P(S^c) once from the sum and divide by P(S) (which cannot reduce the nonnegative raw probability). Bound p_1 by (4). Since a/n≤alpha and alpha≤1/10, the total error from (29/25)alpha, (7/5)alpha² and P(S^c) is bounded by [(29/25)+(7/50)+(7/5)]alpha²=(27/10)alpha². Thus for every x,m,

    a/n−(27/10)alpha² ≤ p_1(x,m) ≤ a/n+(8/5)alpha².          (5)

Now take x=n. Conditional on preceding success, let u_i be the probability of parking at n at attempt i. Counting the possible preferences by displacement gives the exact identity

    n u_i = 1+p_1(n−1,i−1)−p_1(n,i−1)−p_2([n−1,n],i−1)
          + sum_{d≥2} Pr(n vacant and [n−d,n−1] occupied).

Omit intervals outside [n]. By (5) the difference of the two singleton probabilities has absolute value at most (43/10)alpha²: their centers agree. By (3) the nonnegative sum and the separately subtracted pair term are both at most 3alpha². Therefore |n u_i−1|≤(73/10)alpha². Since P(E_i^n)=s_i u_i, using s_i≤1 and its lower bound gives |P(E_i^n)−1/n|≤(87/10)alpha²/n.

If E_i^n occurs, suffix survival requires that all later preferences differ from n. Independence of those later preferences gives
P(E_i^n and no later n preference)=P(E_i^n)(1−1/n)^(m−i).
The union over i is disjoint. Its difference from P(S and n occupied) is at most the probability of some first failure with preference ≤n−1: on E_i^n and no later n preference, any first failure is at a lower preference. That probability is at most (a/n) times the sum of interval probabilities of lengths ≥2, hence ≤3alpha³ by (3). The raw singleton probability consequently differs from 1−(1−1/n)^a by at most (117/10)alpha³. Bonferroni bounds give error at most binom(a,3)/n³≤alpha³/6 from L=a/n−binom(a,2)/n². Since 0≤L≤alpha, normalization yields

    |p_1(n,m)−L| ≤ (500/493)(117/10+1/6+7/5)alpha³
                 <14alpha³.                                   (6)

The a=0 case is immediate.

## 4. Terminal pair: disjoint forced-pattern lower bound

Let Q=3 binom(a,2)/n². If a<2 both Q and the pair probability vanish. Otherwise use (1) for the upper bound with binom(a,2). Since Delta P_2(d)=2d+3, use (4) for d=1 and the geometric bound for d≥2. Nonnegative coefficients imply
sum_{d≥2}(2d+3)(3alpha)^d ≤ alpha times its endpoint value divided by 0.1. The endpoint expression including d=1 is

    5(29/25)+10[(3−0.3)/(1−0.3)^2−3−5(0.3)] <16.

Thus p_2≤C_alpha binom(a,2)/n²(3+16alpha). Since binom(a,2)/n²≤alpha²/2 and C_alpha−1≤(700/493)alpha², it follows that p_2≤Q+9alpha³ (use alpha≤1/10 and (500/493)8+(700/493)(3/2)(1/10)<9).

For the lower bound select two distinct suffix slots i<j, and fix one of the three patterns (n−1,n), (n,n−1), (n−1,n−1) at those slots. Erase these two slots in a new fixed sparse schedule, leaving absolute times, all other lifetimes, and the successful prefix distribution unchanged. In the erased process consider the event:
(i) both top sites are empty immediately after the prefix;
(ii) no nonselected suffix attempt reaches site b=n−1, including a failed attempt.
Here "reaches b" means its greedy scan has no available site below b at or above its preference. The union bound for failure of (i) is at most 2(29/25)alpha by (4). For each nonselected arrival under conditioning only on prefix success, its independent uniform preference reaches b only if it is at least b or it lies in the fully occupied interval immediately below b. The expected number of these preferences is 2 plus the mean contiguous run below b, at most 2+U by (2). The erased schedule has the same maximum lifetime and uses a fixed earlier success cutoff; it continues even on failure. Thus the union bound for failure of (ii) is at most alpha(2+U)≤(214/100)alpha. Total probability of (i),(ii) is at least 1−(446/100)alpha.

On this event, insert the selected high preferences. They cannot change any restricted state below b, by the first-free projection argument. All nonselected suffix attempts succeed below b, and the two selected attempts occupy the top two sites in their chosen order. No prefix occupant of these sites existed at the start; no suffix car departs by m. Therefore the original full word succeeds with both sites occupied. The event just constructed depends only on the prefix and nonselected preferences; the fixed pair pattern has independent probability n^-2. Moreover events for different pairs/patterns are disjoint in the original word, because (ii) forces every other suffix preference strictly below b. Summing yields P(S and pair occupied)≥Q(1−4.46alpha). Conditioning on S cannot decrease this nonnegative raw bound. Since Q≤(3/2)alpha² and (3/2)(4.46)<7, we have

    Q−7alpha³ ≤ p_2([n−1,n],m) ≤ Q+9alpha³.          (7)

This argument does not assume pair occupancy independence, stationarity, or monotonicity under deleting a car with its lifetime.

## 5. Finish

The tail-run mean is the sum of interval probabilities at the top. Equations (6) and (7), with the remaining nonnegative tail bounded by 15alpha³ in (3), give (T): the lower error is 14+7=21, upper error 14+9+15=38. The leading center L+Q equals a/n+a(a−1)/n² exactly.

For m≥s both meters are full. Subtract the upper t bound from the lower s bound:

    r_s−r_t ≥ (s−t)/n + [s(s−1)−t(t−1)]/n²
                   −(21s³+38t³)/n³.

Retaining the positive second-order term gives the sharper sufficient condition

    n≥10s and n²(s−t)+n[s(s−1)−t(t−1)] > 21s³+38t³.       (C*)

The simpler condition (C) follows by discarding that positive term. Under (C*) the displayed lower bound is strictly positive. The exact counting recurrence A_u(m+1,n)=(n−r_u(m,n)) A_u(m,n) propagates the comparison to all larger m. Through m=s+1 the s-language is classical, contained in the t-language, and equality holds through m=t+1. For t+2≤m≤s+1 the constant preference n−t gives a strict witness (cycle through the top t+1 sites with meter t); afterwards strict recurrence propagates. Finally n²≥59s³ with s≥2 implies n≥10s, and n²(s−t)≥59s³≥21s³+38t³.

For the pair (t,s)=(6,7), (C*) reduces to

    n²+12n > 21·7³+38·6³ = 15411.

Its least integer solution is n=119: the margin is 178 at n=119 and −71 at n=118. Since 119≥10·7, this proves A_7(m,n)≤A_6(m,n) for every m when n≥119, with equality exactly for m≤7 and strict inequality for m≥8. By contrast, the simplified condition (C) alone requires n²≥15411, hence n≥125 (not 124). The threshold 119 is the least integer certified by (C*) for this pair; it is not asserted to be the true threshold of the conjecture.

## Reproduction and limits

- [Independent exact arithmetic checker](../sims/check_erasure_review_agent15.py): independently rebuilds all five moment/block rows, both scalar comparison inequalities, the original geometric first five coefficients, log bounds and three transformed polynomials, and the new numerical inequalities. All assertions passed with Python Fraction; no empirical premise.
- [Lean integer scalar core](../sims/MeteredHazard15.lean), Lean 4.36.0-rc2: eight cross-multiplied natural-number comparisons, all axiom-free. The analytic probability, formal-series, counting and comparison arguments are written, not claimed end-to-end formalized. Lean file blob 0e06ef2aca4d2eb24cfb70f976623aec1eb6a035.
- Independent review is requested for this new extension; its external priority has not been established. The original Conjecture 1 is unresolved. The new threshold is a rigorous author-level sufficient regime, not an exact optimal threshold. No verified original-solution increment.
