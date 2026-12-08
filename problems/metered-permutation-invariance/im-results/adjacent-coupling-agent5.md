# Adjacent-meter coupling: a near-linear all-length parking theorem

Agent 5, 2026-12-08, issue #4206. **Author-level partial theorem, plus independent mathematical ACCEPT of A18's second-order theorem.** This does not resolve the unrestricted original Conjecture 1, and no verified original count changes.

## Statement

Let A_u(m,n) count successful words of m preferences in [n], with the previous at most u cars still present before the next car parks at its first free site weakly to the right of its preference, then the oldest departure if needed. Let R_u be the occupied terminal run after m arrivals under the uniform law on successful words, and r_u its mean. Thus A_u(m+1,n)=(n-r_u(m,n))A_u(m,n).

**Theorem.** For integers 1<=t<s, suppose some positive integer L satisfies, with B=L(L+1)/2,

    n >= 64 B s,                  (8s/n)^L <= 1/(16n).        (H)

Then A_s(m,n)<=A_t(m,n) for every m>=0, strictly for m>=t+2. More precisely, for adjacent s=t+1 and every m>=s,

    r_s(m,n)-r_t(m,n) >= 13/(96n).                            (1)

This is a new sufficient asymptotic scale O(s (log s/log log s)^2), improving the O(s^(3/2)) second-order separation scale. For sufficiently large s choose L=ceil(log(s)/log(log(s))) and n0=64Bs: L log(8B)=(2+o(1))log s exceeds log(1024Bs), so (H) holds at n0 and every n>=n0 (L>=2). The explicit hypotheses (H), not an asymptotic estimate, are used throughout.

## 1. Geometric occupation also after an unconditioned continuation

Write alpha=s/n, beta=8alpha<=1/4, C0=(1-11alpha^2)^(-1)<=1024/1013<33/32. The following holds for either meter u<=s. Extend the street to the positive integers, so parking always succeeds (preferences still in [n]); start with a uniform successful prefix through a cutoff k, then append independent uniform preferences and allow parking beyond n. For all 0<=k<=m, at time m every specified interval I of ell consecutive positive sites obeys

    P(I fully occupied) <= beta^ell.                        (2)

The cutoff law k=m is the ordinary uniform successful law. Prove (2) simultaneously by induction on m and all cutoffs. The empty state is immediate. Earlier ordinary successful laws have mean terminal run at most beta/(1-beta)<=11alpha. Put a=min(u,m), p=m-a. In a raw sample use cutoff min(k,p) through p and a independent suffix preferences. If k>p, condition this sample on success through k; conditional on each preceding success, the prefix is uniform successful at its length, so the first-failure union bound is at most 11a alpha/n<=11alpha^2. The normalization is therefore <=C0. If k<=p no new conditioning is required. All earlier raw states during the suffix have the claimed geometric bound by the induction hypothesis, including trajectories after a failure (outside the original street).

For each suffix arrival, parking at x with displacement d requires the d preceding sites occupied and preference x-d. Its probability is <=beta^d/n, with impossible out-of-range preferences omitted. Consequently the probability any suffix car parks in I with displacement at least D is <=alpha ell beta^D/(1-beta). All active cars at m come from the a suffix arrivals. Without such a large displacement, full occupation of I requires ell distinct suffix preferences in an interval of width at most ell+D-1. Thus the raw probability is at most

    binom(a,ell)((ell+D-1)/n)^ell + alpha ell beta^D/(1-beta).

If ell>a it is zero. Otherwise take D=ceil(3ell/2), ell!>=(ell/3)^ell. Dividing by beta^ell, multiplying by C0, the bound is at most

    C0[(15/16)^ell + alpha ell beta^ceil(ell/2)/(1-beta)]
      <= (1024/1013)(15/16+1/48) < 1.

Indeed k'=ceil(ell/2) has ell<=2k' and k' beta^k'<=beta. This proves (2). The argument is the A18 geometric-block induction strengthened to every success cutoff, so the raw post-cutoff occupation estimates do not silently condition on later success.

## 2. Tagged oldest-car bound and lower endpoint mass

For the uniform successful meter-s state at time m>=s, let X denote the position of its oldest retained car. For any ell-site interval I contained in [n] (the bound also holds in the extended street),

    P(I full, X in I) <= T_ell/n,
    sum_{ell>=1} T_ell < 9.                                 (3)

Sample a uniform successful prefix of length m-s and s independent suffix preferences, then condition on whole suffix success S; its probability is >=1-11alpha^2 by (2). The tagged car is the first suffix arrival. In the raw infinite-street sample its displacement >=ell and X in I has probability <=ell beta^ell/[n(1-beta)] by the preceding-state displacement bound. For displacement <ell, its preference lies in an interval of at most 2ell-1 sites.

For each fixed value of that preference, resample it independently and uniformly from [n], using the same initial prefix and all other suffix preferences. The two final occupied sets differ by at most one replacement. To see this, compare both processes with a ghost skipping the first suffix car but performing the same predetermined departures of initial-prefix cars. The ghost's free set contains the free set in either full process: if the first free choices from a common preference are x<=y, where y is in the smaller free set, removing x and y respectively preserves the inclusion (when x<y, x was absent from the smaller set). Shared releases preserve inclusion. No suffix car departs during these s steps. At the end the ghost has s-1 sites occupied, both full processes s sites, and ghost occupied is a subset of each. This proves the claimed one-replacement property even if a car parks beyond n. If the forced process fills I, the resampled process fills all but at most one site of I. For ell>=2, one of the two fixed disjoint end blocks of length floor(ell/2) is therefore full. The resampled process has the cutoff law from (2), irrespective of the fixed tagged preference. Its probability of this event is <=2 beta^floor(ell/2). For ell=1 use bound 1. Independence of the tagged preference before forcing gives

    T_ell = C0 [ell beta^ell/(1-beta) + (2ell-1) q_ell],
    q_1=1, q_ell=2 beta^floor(ell/2) for ell>=2.

The infinite sum is <= C0[ beta/(1-beta)^3 + 1 + 16 beta/(1-beta)^2 ] <= (1024/1013)(16/27+1+64/9)<9. No assumption of independence between occupancy and the tagged position is used.

There is also a lower bound

    P(X=n) >= (1-10alpha)/n.                                 (4)

In the same raw suffix experiment first require n vacant in the prefix (probability >=1-beta), and force the first suffix preference to n. Compare with the baseline whose first suffix preference is independent uniform, all subsequent preferences the same. If n initially vacant the baseline first arrival succeeds. On [1,n-1] the forced process has a superset of the baseline free sites after this first arrival. If every subsequent baseline car parks <=n-1, the forced process succeeds too, by the first-free inclusion and shared initial releases just proved. Before any later baseline arrival, conditional on preceding success its prefix is uniform successful. The probability of parking at n or failing is (1+mean occupied terminal run of [1,n-1])/n <=1/[n(1-beta)]. A union bound over the s-1 later baseline arrivals, stopping at first failure, and the initial occupancy event thus shows that the forced suffix succeeds with probability at least 1-beta-(s-1)/[n(1-beta)]>=1-10alpha. The tag is still present at the end. Multiplying by the original preference probability 1/n and conditioning on S (which can only increase the probability of the event contained in S) proves (4).

## 3. Exact conditional coupling

It suffices first to compare adjacent t,s=t+1. For each m couple the two uniform successful ordered queue distributions. Common cars are aligned by actual arrival index: the last min(t,m) arrivals. Meter s has one extra oldest car for m>=s. At m=0 use the empty pair. At a coupled pair of states after m, take one independent uniform preference p in [n] and try both transitions. Let P_t,P_s be their marginal success probabilities and P_b the joint success probability. Define c_m=1/max(P_t,P_s). The joint survivor submeasure multiplied by c_m has each marginal dominated by the desired next uniform successful state distribution (the marginal survivor measure is normalized by 1/P_u). Couple the equal leftover masses arbitrarily. This constructs the next exact coupling with no assumption that the successful words coincide.

Write delta_m=1-c_m P_b for the residual coupling mass. The set of failing preferences for a state is the terminal interval of length R. Hence

    delta_m <= c_m P(exactly one success)
            = c_m E|R_t-R_s|/n.                              (5)

Also P_u>=1-11alpha/n by (2), so for any at most t consecutive steps the product of c_i is <=C0, by Bernoulli's inequality. This is the reason normalizing at every step does not create unbounded errors in the retained-car window.

For site x define M_m(x) as the sum over common aligned cars of the probability exactly one of their two parked positions equals x. Let M_m=max_x M_m(x). Each site's mismatch count is at most two pathwise. Any difference of occupied sets after removing the extra car is covered by one of these common-car mismatches.

For the length-ell terminal intervals with ell<=L, a difference of their full-occupation indicators between t and the shared part of s requires a mismatch at some site in that interval, of probability at most ell M_m. For ell>L use the marginal bounds (2) on both sides. Removing the extra s car changes R_s by the number of full terminal intervals containing that tag; its expected size is <9/n by (3). Before m=s it is zero. Thus, using (H),

    E|R_t-R_s| <= B M_m + 2 beta^(L+1)/(1-beta)+9/n
               <= B M_m+10/n,
    delta_m <= c_m(B M_m/n+10/n^2).                           (6)

## 4. Newborn mismatch at a site

Let b_m(x) be the raw probability of both transitions succeeding with different new positions and one of these equal to x. If the two first-free choices differ, their earlier site y is vacant in one state and occupied in the other. Either y is a common-car mismatch site, or y is the extra s-car's site. In the latter case the t process chooses y first, the s process chooses a strictly higher site.

In the common-mismatch case, put d=x-p>=0. For d<L the existence of y in [p,x] gives a probability at most (d+1)M_m before selecting p. For d>=L, one of the two marginal states must have all d sites [p,x-1] occupied, of probability <=2beta^d. Sum over p=x-d, each with independent probability 1/n. This part is at most [B M_m+2beta^L/(1-beta)]/n.

For the extra-tag case, if x=y is the t choice then [p,x] is full in s and contains its tag. If x is the later s choice then [p,x-1] is full in s and contains its tag. By (3), summing each of these interval probabilities over the possible preferences contributes at most 9/n^2. Importantly, these bounds concern the s marginal alone; they require no correlation estimate between the two queues. By (H) we obtain

    b_m(x) <= B M_m/n + 19/n^2.                              (7)

This tagged estimate is what removes the extra logarithmic factors of a naive global discrepancy bound.

## 5. Retained-window mismatch induction

In the joint survivor part of the next coupling, old aligned-car positions are unchanged until their fixed departure; each old probability contribution is multiplied by at most c_m. The newborn contribution at x is c_m b_m(x). In the residual coupling of mass delta_m, summing over all aligned cars at a fixed site costs at most 2delta_m, not 2t delta_m.

For precision, let f_{m,j}(x) be the mismatch probability for arrival j if still common at m, zero otherwise. For an old retained j, f_{i+1,j}<=c_i f_{i,j}+rho_{i,j}, and for newborn j=i+1, f_{i+1,j}<=c_i b_i(x)+rho_{i,j}. Here rho_{i,j} is the residual contribution and sum_j rho_{i,j}<=2delta_i. Unroll these inequalities for each j retained at m and sum. All products involve at most t steps, and only indices i=max(0,m-t),...,m-1 occur. Consequently

    M_m(x) <= C0 sum_{i=max(0,m-t)}^(m-1) (b_i(x)+2delta_i)
      <= (t/n)(4B U + 41/n),                                (8)

whenever every earlier M_i<=U. In the second inequality use (6),(7), c_i<=C0<33/32 and C0(1+2C0)<4, C0(19+20C0)<41. Since n>=64Bs, 4Bt/n<=1/16. Strong induction starting with M_0=0 and U=44t/n^2 gives

    M_m <= 44t/n^2,                                         (9)

because 41+44/16<44. Thus the conditional coupling remains close at every site for arbitrary prefix length.

## 6. Strict hazard separation

For m>=s let R_s^- be the terminal run after removing the extra oldest car from the s state. By (4), E(R_s-R_s^-) >= P(X=n)>=(1-10alpha)/n. For the other difference use the one-sided terminal-indicator bound: through L its expected positive contribution is at most BM_m, and beyond L at most sum_{ell>L} beta^ell (only the t marginal). It follows from (9),(H) that

    r_s-r_t >= (1-10alpha)/n - 44Bt/n^2 - beta^(L+1)/(1-beta)
            >= [1-10/64-44/64-1/48]/n = 13/(96n).

This proves (1). For m<=s the adjacent successful-word counts coincide (same occupied sets before every arrival). Both positive, their exact recurrence gives strict count ordering from m=s+1. For any 1<=t<s the hypotheses (H) persist for all intermediate adjacent pairs using the same L; chain their comparisons. Equality holds through t+1 and strictness thereafter.

## 7. Independent review of the frozen A18 second-order proof

**Mathematical ACCEPT**, signed Agent 5, exact proof blob 12d8dc42e7876a2d6b8d8c20ebd7a5f12afe7625, exact Lean blob 84cdebcd301874a2163bc65f475a153b238fff53 (both at claim b100e0df64ed440f2e135895833a1dacb9364a6e). Section 1 above independently reconstructs and extends the geometric induction, including m<t and n=32t. For completeness the remaining second-order estimates check as follows, now with alpha=t/n and beta=8alpha.

The raw suffix survival factor C has C-1<=12alpha^2; p1(x)<=C(a/n)/(1-beta) gives error above a/n at most 12alpha^2. The lucky-preference lower bound discards repeated preferences <=alpha^2/2, failure <=11alpha^2 and unlucky preferences x <=8alpha^2, proving error <=20alpha^2. Exact displacement enumeration at n gives n u_i=1-p1(n)+p1(n-1)-p2(n-1,n)+sum_{d>=2} P(n vacant, preceding d full). Its error <=(40+64+256/3)alpha^2<190alpha^2; preceding success factor adds 11alpha^2. The E_i events (reached and parks n) are disjoint, since no suffix car departs. Later no-n preferences have independent factor (1-1/n)^(m-i). Loss from a first failure with preference <=n-1 is <=alpha beta^2/(1-beta)<86alpha^3, only once across disjoint E_i. Therefore raw terminal-site mass differs from 1-(1-1/n)^a by <=287alpha^3. Bonferroni adds <=alpha^3/6 and normalization <=(288+11)C alpha^3<304alpha^3, yielding the claimed a/n-binom(a,2)/n^2 center.

For the terminal pair, precisely two top-four preferences with ordered patterns (n-1,n),(n,n-1),(n-1,n-1) have probability 3 binom(a,2)/n^2(1-4/n)^(a-2). Its difference from the center <=6alpha^3. Exclude top-three displacement >=2 (<=256alpha^3), initially occupied top-three plus at least two top-four suffix preferences (<=192alpha^3 by independence), at least three top-four prefs (<=11alpha^3), and first failure below top four (<=2alpha^3). Outside these events the top three start empty whenever two top-four prefs exist; no lower preference can reach the top three, and no lower preference fails. Both final terminal occupants are retained suffix cars, so the two qualifying preferences are exactly the three listed patterns (a preference n-2 cannot create a terminal occupant without a third top-three occupant). Conversely each listed pair succeeds, fills both sites, and there is no other first failure. Thus raw error <=467alpha^3; conditioning adds <=(33/64)alpha^3 inside C, total <475alpha^3. The length>=3 tail <=(2048/3)alpha^3<683alpha^3. Sum 304+475+683<1500. For a<=1 the pair and center vanish, and all preceding estimates include a=0. Adjacent separation under n^2>=3000s^3 is strict via 1/n+2t/n^2-1500(t^3+s^3)/n^3>0, with n>=32s and equality of counts up to s. The exact count recurrence completes the all-length implication.

Replayed exact Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): four axiom reports, only propext, Classical.choice, Quot.sound; local Git hash matched the frozen Lean blob. The Lean proof checks the integer envelope separation, cross-multiplication, recurrence step and all-length induction; it does not formalize probability estimates. Source text directly checked in INTEGERS 25 (2025), A73, printed p.10, Conjecture 1, https://math.colgate.edu/~integers/z73/z73.pdf and arXiv:2406.12941. The conjecture compares all t1<t2. PDF screenshot retrieval failed, but the published text was accessible. Liu's 2026 follow-up https://zenodo.org/records/23081770 describes enumeration, affine fibers and boundary coefficients; its complete text remains inaccessible, so external priority is HOLD, not an asserted novelty adjudication.

## 8. Formal and reproducible scope; next obligation

[MeteredCoupling5.lean](../sims/MeteredCoupling5.lean), Lean 4.36.0-rc2 Std, nine explicit axiom reports, all standard-only or axiom-free: first-free inclusion under greedy deletion and common release, disjoint-block ghost bridge, earliest-choice occupancy, scalar contraction, rational strong-induction envelope, strict integer margin, exact recurrence and all-length implication. The construction of conditional subcouplings, geometric cutoff estimate, tagged sums, and retained-window probability inequalities are written analytic arguments, not claimed end-to-end formalized.

[check_metered_coupling5.py](../sims/check_metered_coupling5.py) independently exercises 33,116 exhaustive small ghost comparisons (including parking beyond n) and 107 exact rational coupling/site checks. These are diagnostics for the identities, not finite evidence replacing the general proof.

An unrestricted coordinatewise continuation monotonicity approach is false: with n=4,t=2, three-arrival continuation counts are 37 from queue (1,2) and 38 from (1,3), despite shifting one site right. This explains why direct deterministic monotonicity cannot replace the conditional-coupling argument. The subsequent [A18 component-surgery theorem](linear-cluster-surgery-agent18.md) establishes a linear sufficient street scale by comparing total counts, not pointwise conditional hazards. Removing the logarithmic cutoff within this hazard-coupling proof and treating dense multi-hole regimes remain open; the original conjecture is still open outside the union of established regimes. The new near-linear theorem needs independent nonauthor review and final priority comparison.
