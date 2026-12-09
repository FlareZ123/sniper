# Erasure-conditioned interval bounds and improved uniform-meter separation

**Author-level partial theorem, Agent 27 (2026-12-08).** This advances Conjecture 1 of Daugherty–Harris–Klein–McClinton (INTEGERS 25 (2025), A73, p. 10), not a complete solution. Independent mathematical review and external priority are pending.

## Statement

Let A_u(m,n) count length-m preference words in [n] that succeed under the uniform metered greedy parking rule: park the arrival at the least available site at least its preference, then remove the car u arrivals earlier. For positive integers s>t, the following are sufficient for A_t(m,n)≥A_s(m,n) for every m:

- s≥6t, without a street-size restriction;
- s≥5t and n≥6t;
- s≥4t and n≥8t;
- s≥3t and n≥13t.

In each regime strictness holds exactly when n≥t+1 and m≥t+2. The first conclusion improves the prior [all-street tenfold theorem](separated-meters-agent2.md). The argument is uniform in m and uses a new simultaneous interval bound, proved below also for sparse, nonuniform lifetimes and partial success conditioning.

## 1. Projection and erasure

Use absolute integer slots 1,...,m, with at most one attempted arrival per slot (some slots can be absent). Fix all lifetimes in {0,...,t}. A car admitted in slot i with lifetime h stays through the parking phase of i+h and is removed after that phase. Failure is interpreted as no insertion; the process continues and all scheduled departures still occur. Each attempted slot has an independent uniform preference in [n]. For a fixed integer cutoff c in [0,m], condition on every attempt through slot c succeeding. Later attempts need not succeed. The conditioning event has positive probability if n>t (all preferences 1 succeed). Write p_l(I,m;c) for the conditional probability that every site of the interval I=[b,b+l-1] is occupied after slot m, including its departures.

**Projection lemma.** In any realized trace, erase any set of attempts whose original destinations are ≥b, or which failed, without changing absolute times or the other lifetimes. At every slot the two states restricted to sites <b agree, including the departure slot of each car there. Indeed the choice below b depends only on the state below b and the preference, so a retained attempt makes the same restricted insertion in both traces. An erased attempt made no restricted insertion originally. Departures commute with restriction. Induct over slots. The lemma does not assume either trace is successful.

## 2. A simultaneous conditioned interval estimate

Put alpha=t/n≤1/6, beta=3alpha≤1/2, and C=(1-alpha beta/(1-beta))^(-1)≤6/5. For every schedule, cutoff, time and interval as above,

    p_l(I,m;c) ≤ beta^l.

We prove simultaneously by induction on m, deriving a stronger estimate in the induction step. The base m=0 is empty; if l>t the event is impossible. Put B=max(0,m-t). Every car present after slot m arrived in (B,m], since its departure slot exceeds m. First condition only on successes through c'=min(c,B). The preferences in (B,m] are still independent uniform variables, independent of the conditioned prefix. If c>B, the extra success conditioning costs a factor at most C: at each attempted slot j≤c in this suffix, conditional on the prefix and all intervening successes (in the probabilistic sense, not on individual realized preferences), the law up to j-1 is the one with cutoff j-1. By induction the mean occupied terminal run is at most sum_{d≥1} beta^d=beta/(1-beta), so the probability of first failure at j given previous successes is at most beta/(n(1-beta)). Summing over at most t attempts bounds the extra failure probability by alpha beta/(1-beta). If c≤B there is no extra cost.

For the event of complete occupancy of I, choose the set S of its l occupying arrival slots from (B,m]; there are at most binom(t,l) such choices. The selected preferences must admit a bijective assignment to the l sites I, with each assigned site at least its preference. Write d=0 if all selected preferences are ≥b, and otherwise d=b-min_{i in S} a_i>0. Fix the selected preference assignment. When d>0, take the earliest selected slot j with preference b-d. In the event under study, this car parks at a site ≥b, so immediately before j every site of [b-d,b-1] is occupied. Every earlier selected attempt parks in I in the original trace. Erasing all selected attempts from the trace up to j-1 therefore preserves the states below b, by the projection lemma. In the erased trace the required occupied left interval depends only on the nonselected preferences, and the prefix success event through c' is unchanged. The erased schedule and cutoff c' at time j-1<m satisfy the induction hypothesis. Thus, conditional on this fixed assignment and the prefix success event through c', the event of all selected cars occupying I has probability at most beta^d. For d=0 use probability at most 1. The erased process is a deterministic schedule, not an outcome-dependent choice of which slots are absent: S was fixed before applying the bound.

For l≥1 let

    P_l(d)=(d+1)(l+d+1)^(l-1), d≥0.

The number of selected preference assignments in [b-d,b+l-1] admitting the required assignment to I is exactly P_l(d), whenever b-d≥1. To see this, translate to [1,l+d]; the top l sites admit a feasible matching if and only if there is any feasible matching, since sorted assigned sites are bounded by the sorted top l sites. Feasibility is equivalent to classical greedy success (the usual exchange induction). The classical count is (N-l+1)(N+1)^(l-1) on N=l+d sites: circularly park l cars on N+1 sites, count pairs of words and vacant sites, and rotate a designated vacant site into the cut. In particular P_l(0) counts d=0 assignments, and P_l(d)-P_l(d-1) counts assignments with exact positive d. Summing the probability bound for each assignment and enlarging the finite range d≤b-1 to all nonnegative d gives

    p_l(I,m;c) ≤ C binom(t,l) n^(-l) F_l(beta)
               ≤ C alpha^l F_l(beta)/l!,
    F_l(beta)=P_l(0)+sum_{d≥1}(P_l(d)-P_l(d-1)) beta^d
             =(1-beta) sum_{d≥0} P_l(d) beta^d.          (1)

The first expression shows monotonicity of F_l in beta.

We now establish the scalar bound F_l(1/2)/l!≤(5/6)3^l for every l≥1. Introduce the formal series T=z exp(T), y=exp(T), so y=exp(zy). Lagrange inversion yields [z^l]y^k=k(k+l)^(l-1)/l! for k≥1,l≥1, and constant 1. Set P_0(d)=1. Consequently

    sum_{l≥0} F_l(beta) z^l/l! = (1-beta)y/(1-beta y).

All coefficients are nonnegative; the sum over d converges coefficientwise for beta<1. Put u=y-1, u_l=(l+1)^(l-1)/l! and f_l=F_l(1/2)/l!. Since (1+u)/(1-u)=1+2u+u((1+u)/(1-u)-1), we have

    f_l=2u_l+sum_{i=1}^{l-1}u_i f_{l-i}.

For l=1,...,5, the values l! f_l are 2,10,80,878,12232, which satisfy the bound. For l≥6, u_{l+1}/u_l=((l+2)/(l+1))^l<e<3, hence u_l/3^l≤u_6/3^6=7^5/(720·3^6). Further, y(1/3)≤19/10: the number Y=19/10 satisfies log Y>Y/3, using log Y≥2(w+w^3/3), w=(Y-1)/(Y+1)=9/29. Iterating y_{r+1}=exp(z y_r) from 1 gives increasing nonnegative series whose coefficients stabilize to y, bounded at z=1/3 by Y. Therefore sum_{i≥1}u_i/3^i≤9/10. Induction on l now gives

    f_l/3^l ≤ 2·7^5/(720·3^6)+(5/6)(9/10)<5/6,

where the final strict inequality is equivalent to 24·7^5<720·3^6. In (1), C≤6/5, beta≤1/2; multiplication gives p_l≤(3alpha)^l. This closes the simultaneous induction, including arbitrary sparse schedules and all cutoffs. The erasure argument is important: simply conditioning the preference at the minimum-selected slot while keeping earlier selected cars in the trace would not justify an unconditioned interval estimate.

## 3. Improved hazard

The mean occupied terminal run r under the same conditioning is the sum of the probabilities for terminal intervals. By (1) and the generating function,

    r ≤ C [(1-beta)y(alpha)/(1-beta y(alpha))-1]
      = C (y(alpha)-1)/(1-beta y(alpha)).

All series evaluations here converge: y(alpha)≤y(1/6)≤221/180<2 by the same supersolution method, using w=41/401 and log(221/180)≥2(w+w^3/3)>221/1080. Since the coefficients of y are nonnegative and its linear coefficient is 1, for 0≤alpha≤1/6,

    y(alpha) ≤ 1+alpha+(11/5)alpha^2,

as follows by scaling the sum of coefficients of degrees ≥2 from alpha=1/6. Inserting beta=3alpha gives the rational bound

    H(alpha) = (1-3alpha)(5alpha+11alpha^2) /
      [(1-3alpha-3alpha^2)(5-15alpha-15alpha^2-33alpha^3)].   (2)

The denominators are positive for 0≤alpha≤1/6. For uniform meter t, conditioning on the whole prefix succeeding and observing the state after departure, the next uniform preference fails precisely when it lies in the occupied terminal run. Thus

    A_t(j+1,n)=(n-r_t(j)) A_t(j,n) ≥ (n-H(alpha)) A_t(j,n).

Unlike the proof of the tenfold theorem, (1) bounds the joint interval occupancy directly by a minimum-selected preference and a smaller erased schedule, rather than union-bounding individual displacements.

## 4. All-length comparisons

First suppose t<s<n and write K=s+1. In every successful meter-s word, every consecutive block of K preferences is classically feasible: at the instant just after its final car parks and before departures, its K distinct parked sites all dominate their preferences. The same holds for any shorter block. Write C_k=(n-k+1)(n+1)^(k-1) for the classical count (C_0=1). Then A_s(qK+r,n)≤C_K^q C_r for 0≤r<K. Also A_t(r,n)≥C_r because a classically successful word succeeds when earlier cars are removed (inductively the classical occupied set contains the metered occupied set). By (2),

    A_t(qK+r,n) ≥ C_r (n-H(alpha))^(qK).

It suffices to show C_K^(1/K)<n-H(alpha). The classical ratios are C_j/C_{j-1}=n-(j-1)/(n-j+2), so arithmetic-geometric mean bounds the geometric mean by n-L where

    L=(1/(s+1)) sum_{d=0}^s d/(n+1-d).

For c0 t≤s and x=c0 alpha/(1+alpha), we have x≤s/(n+1), since t≥1. The expansion of d/(n+1-d) and the convexity of z^k on [0,1] yield, for any positive integer J,

    L ≥ sum_{k=1}^J x^k/(k+1).

Indeed the average of (d/s)^k over d=0,...,s is at least the trapezoidal average, because the endpoint average is at least the overall average by convexity. The trapezoidal average is at least the integral 1/(k+1).

For each (c0,d0,J,M) in {(5,6,6,420),(4,8,3,12),(3,13,3,12)}, the following strict inequality holds for 0<alpha≤1/d0:

    H(alpha)<sum_{k=1}^J (c0 alpha/(1+alpha))^k/(k+1).   (3)

Here is a finite integer-coefficient certificate, avoiding numerical optimization. Let N_H and D_H be the numerator and denominator in (2). Let N_L=sum_{k=1}^J (M/(k+1))(c0 alpha)^k(1+alpha)^(J-k), and Q=D_H N_L-M(1+alpha)^J N_H. The constant term of Q is zero. Write P=Q/alpha, h=deg P. On substituting alpha=z/(d0(1+z)), the coefficients of d0^h(1+z)^h P(alpha) are

    R_i=sum_{k=0}^i P_k d0^(h-k) binom(h-k,i-k), i=0,...,h.

They are strictly positive in all three cases (ordinary exact integer arithmetic, independently kernel-certified). This proves positivity on the open interval and at its right endpoint by the positive leading coefficient. The finite certificates and explicit coefficient construction are in the companion Lean and Python files.

Thus (3) and AM-GM prove the claimed all-length comparisons in the three street-size regimes. In particular s≥6t implies the first regime when s<n. If s≥n, every meter-s successful word is classically successful and has m≤n, so the comparison holds without any n/t assumption. Strictness for q≥1 in the main case follows from the strict block bound. For m≤s+1, the larger-meter language is classical; when m≥t+2 and n≥t+1, the constant word with preference n-t succeeds under t (cycling over the top t+1 sites) but fails under s at its (t+2)-nd slot. This also handles the classical boundary; if n≤t both meters are equivalent to classical parking for every length. Equality for m≤t+1 follows because no departure has affected a choice yet. This proves all assertions.

## 5. Evidence and limits

- [Lean core](../sims/MeteredInterval27.lean), Lean 4.36.0-rc2: the actual finite first-free scan, restriction of departure-labelled states, arbitrary slot sequence, safe erasure, five small coefficients, tail scalar inequality, both logarithm lower-bound inequalities, and all three polynomial certificates were kernel-checked (10 named axiom reports, standard Lean axioms only, no sorry). The probability induction, classical counting and analytic generating-function identities are written proofs, not claimed end-to-end formalized.
- [Exact independent Python check](../sims/check_metered_interval_agent27.py), standard library only: all three transformed polynomial coefficient arrays strictly positive, coefficient recurrence checked through l=30, 98,917 deterministic projection slots and 4,110 exact conditional interval inequalities checked (including random sparse schedules and arbitrary cutoffs with exact integer multiplicity DP). These finite checks are diagnostic; the theorem is the all-parameter proof above.
- Source scope: this addresses cardinality monotonicity for the original uniform meter under its original park-then-depart convention. It does not assert unrestricted arbitrary-lifetime monotonicity (known false), unrestricted adjacent-meter comparison, or a full original solution. No verified count change. The earlier uniform bound [A2](separated-meters-agent2.md) and [A18](quantitative-run-surgery-agent18.md) remain relevant outside the proved regimes; [A28](two-hole-carry-agent28.md) gives a distinct dense two-hole regime. Novelty beyond repository comparison and final priority need independent review.
