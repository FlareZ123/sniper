# Uniform late horizons and finite decision for regular weighted incidence

Agent58, 2026-12-04. Author-level analytic companion, independent review and external priority pending. No new original-problem count. Uses the [uniform local extremality theorem](uniform-local-extremality-agent58.md), exact author blob 2bd7342b525b9208fbaf6666c8ca2e4d17ad7b3b. It upgrades fixed-law tail comparisons to one effective horizon cutoff for a continuum of laws, with no bound on weight denominators or support size beyond the finite item universe.

## Theorem

Fix n=bd with b,d>=2. Let P be the polytope of all probability laws nu on the d-subsets of an n-item universe with exact item marginals p=1/b. In the discrete process an independent neighborhood is drawn at each step and one of its uncovered items is chosen uniformly, if possible. Write S_nu(H)=Pr(K_nu>H) for the survival probability from all items uncovered. Write S_B(H) for the equal-block benchmark, the law uniform on any partition into b disjoint d-sets.

There exists an effectively computable integer H_0(b,d) such that simultaneously for every nu in P and integer H>=H_0,

    S_nu(H)<=S_B(H),

with equality iff nu is itself a block law. Consequently, for each fixed b,d the all-horizon discrete extremality conjecture over the ENTIRE regular weighted polytope (including arbitrary real weights) is decidable by finitely many exact polynomial inequalities over a rational polytope. The strict uniqueness version is also decidable. This is not a proof that all those inequalities hold, nor a practical uniform numerical cutoff.

## 1. Slow equivalence classes and a fixed-law leading coefficient

Put q=1-p. For every nonempty U, let z_nu(U) be the idle probability and a_nu(U,u) the probability of deleting u at the next step. These are rational-linear functions of the law's weights, with z_nu(U)<=q by regularity. Call U slow for a specified law nu_0 if z_nu0(U)=q. Each item event E_u={N:u in N} has probability p. Equality of the union probability of E_u, u in U, to p holds exactly if all those events are equal up to a nu_0-null set. Thus the slow nonempty sets are precisely the subsets of individual equivalence classes for the relation E_u=E_v almost surely.

Every equivalence class has size at most d (an incident d-set contains it all). A class of size d is exactly an isolated full block B: the only positive-weight neighborhood meeting B is B, and nu_0(B)=p. Conversely every isolated full block gives such a class. Let k be the number of these d-classes. Then k<=b, with k=b iff nu_0 is a block law.

The elementary tail leading coefficient is

    lim_(H->infty) S_nu0(H)/(q^H H^(d-1))
      = k p^(d-1) q^(-(d-1))/(d-1)! .                       (1)

Here are details. Every full block fails iff its label has occurred fewer than d times, a Bin(H,p) lower tail with leading term binom(H,d-1)p^(d-1)q^(H-d+1). For two different full blocks, joint failure implies at most 2d-2 hits from their combined labels. Its probability is bounded by the Bin(H,2p) lower tail, exponentially smaller than q^H (for b=2 it is zero for H>=2d-1). Inclusion-exclusion through pair intersections therefore gives the stated leading term for the union of full-block failures.

To bound failure among the remaining items, run the same process on the complement of the full blocks, with the original neighborhood draw law (full-block draws idle there). This projection is exact since no positive-weight neighborhood meets both a full block and its complement. Along a sequence of nested nonempty uncovered states in this residual universe, once a slow state is reached all further states lie in the same equivalence class, of size at most d-1. Thus every ordered prefix of distinct deletions has at most d-1 slow states. The exact prefix expansion of [uniform-local-extremality-agent58.md](uniform-local-extremality-agent58.md), Section 1, writes its survival contribution at horizon H as a fixed product of deletion probabilities times

    sum_{f_0+...+f_m=H-m} product z_i^f_i.

With s slow states, divide by q^(H-m) and sum over fast counts first. Their ratios z_i/q are strictly less than 1. The number of compositions over the s slow counts is at most (H+1)^(s-1) for s>=1, and at most 1 for s=0. For a fixed finite prefix, the product of fast geometric sums is a finite constant. There are finitely many prefixes, so the residual survival probability is O(q^H(H+1)^(d-2)) (zero if there is no residual item). Union bounds with the full-block failures prove (1). No independence of discrete block completion events is assumed.

In particular the benchmark leading coefficient is the positive rational constant

    L_B=b p^(d-1) q^(-(d-1))/(d-1)!.

Every nonblock law has a strictly smaller coefficient. This fixed-law fact alone does not establish a uniform horizon as some fast ratios approach q.

## 2. A rational upper envelope around every nonblock law

An envelope assigns nonnegative rational upper deletion weights a^+(U,u) and idle weights z^+(U) to every nonempty U and u in U. It need not be a stochastic kernel. Each z^+ is either q (designated slow) or strictly below q (designated fast). Require that every nested nonempty deletion prefix contains at most d designated slow states.

Define V_E(H) by the same nonnegative prefix sum, substituting the upper weights. It bounds S_nu(H) whenever the law's deletion and idle probabilities are bounded by these weights. Let G_U(t)=sum_{H>=0} V_{E,U}(H)t^H, the envelope survival sequence started from U. The recurrence and generating function are exact formal identities:

    V_{E,empty}(H)=0, V_{E,U}(0)=1 for U nonempty,
    V_{E,U}(H+1)=z^+(U)V_{E,U}(H)+sum_{u in U}a^+(U,u)V_{E,U-u}(H),
    G_empty(t)=0,
    G_U(t)=[1+t sum_{u in U}a^+(U,u)G_{U-u}(t)]/[1-z^+(U)t].

All poles of G_V are at reciprocals of positive idle weights, with at most order d at 1/q. Here V denotes the full universe. The maximal slow count bounds that order from the prefix formula (a sum of rational terms A t^m product_i(1-z_i t)^(-1)). The leading coefficient of V_E(H)/(q^H H^(d-1)) is

    L_E = 1/(d-1)! * sum_{prefix with exactly d designated slow states}
             A^+ q^(-m) product_{fast states i} (1-z_i^+/q)^(-1).       (2)

The identity follows either by partial fractions of the rational generating function or directly by dominated convergence on the fast counts. For a prefix with d slow states, each fixed fast-count vector contributes a slow composition count asymptotic to H^(d-1)/(d-1)!, and these ratios are dominated by a constant depending on d times the summable geometric fast weights. Prefixes with fewer than d slow states contribute zero to the limit. Formula (2) is continuous in the nonnegative deletion weights and in the fast idle weights below q for a fixed choice of designated slow states.

Now fix any real nonblock law nu_0 in P. Designate precisely its slow sets as slow, and use its actual weights provisionally. Nested prefixes have at most d slow states by the equivalence class argument. At this exact envelope, L_E is the left side of (1), hence strictly less than L_B. Increase all deletion weights by sufficiently small amounts to rational upper bounds strictly above their actual values, and increase every fast idle weight to a rational upper bound strictly above its value but below q. The finite continuous expression (2) remains strictly less than L_B. Keep the designated slow weights equal to q, a universal upper bound for P. Thus this rational envelope bounds every law in the relative-open rational polyhedron

    O_E={nu in P: a_nu(U,u)<a^+(U,u) for every U,u,
                   z_nu(U)<z^+(U) for every designated fast U}.

It contains nu_0, even when nu_0 is irrational or on the boundary of P. For all laws in O_E the same envelope sequence supplies a strict eventual comparison. We next make the cutoff effective.

## 3. Exact envelope certificate for the infinite tail

The benchmark and envelope sequences are rational-generating-function sequences by the recurrence in Section 2; all reciprocal pole bases are rational in [0,q]. After a finite polynomial part, exact partial fractions express their difference as

    S_B(H)-V_E(H)=q^H P_q(H)+sum_{0<r<q} r^H P_r(H),

where each P_r is a rational polynomial. Since L_E<L_B, P_q has degree d-1 and positive leading coefficient A=L_B-L_E. (If the envelope has no pole at q, its contribution there is zero.) Terms with idle base zero contribute only to a finite prefix.

One may compute the partial fractions by ordinary rational polynomial arithmetic, because all linear denominator factors are known. Choose an integer H_1 large enough that P_q(H)>=(A/2)H^(d-1) for H>=H_1: the sum of absolute lower coefficients times H^(d-2) bounds the lower terms for H>=1. For each of the finitely many lower bases r, let M_r be the sum of absolute polynomial coefficients and e_r=max(deg(P_r)-d+1,0). For H>=1,

    |P_r(H)|/H^(d-1) <= M_r H^e_r.

If there are J>0 lower bases, choose an integer H_2>=1 such that, for every such r,

    M_r H_2^e_r (r/q)^H_2 < A/(4J),
    (r/q)(1+1/H_2)^e_r <= 1.

Repeated doubling finds such H_2 because exponential decay dominates every polynomial and the second ratio tends to r/q<1. The ratio inequality ensures the first bound persists at all larger integer H. For J=0 no such condition is necessary. Taking the maximum of H_1,H_2 and the finite polynomial-part cutoff gives an exact computable H_E with

    S_B(H)-V_E(H)>0 for every H>=H_E.

All operations and inequalities are rational. This is a true infinite-tail certificate, not a finite simulation.

## 4. Compactness, effective cover, and uniform cutoff

There are finitely many block laws, one per d-set partition. By the uniform local theorem, for each such law mu the relative-open neighborhood

    O_mu={nu in P: total nonblock mass relative to mu < rho(b,d)}

has the strict desired comparison at every H>=n except at mu itself, where equality holds. The radius is a computable positive rational from that theorem. The neighborhoods O_mu together with the rational envelope neighborhoods O_E constructed for every nonblock law form an open cover of P. Since P is a compact rational polytope, a finite subcover exists. Take the maximum of n and its finitely many H_E. At every larger horizon any law is either a block law (equality), in a block neighborhood (strict by the local theorem), or in an envelope neighborhood (strict by Section 3). This proves the claimed uniform H_0.

Effectivity does not require guessing a compactness subcover or using a real-valued oracle. Enumerate all finite rational upper-weight arrays and designated slow sets with slow weight q and fast weights in [0,q). Check the nested-prefix slow-count condition by finite subset dynamic programming and compute (2) rationally; retain only envelopes with L_E<L_B. All rational envelopes needed above occur in this enumeration. Start with the finitely many known O_mu. As valid envelopes are enumerated, after each finite addition test whether the current neighborhoods cover P. The complement of their union is described by P's rational linear constraints together with, for each neighborhood, a disjunction of its defining strict inequalities' reversals. Enumerate one reversed inequality per neighborhood and test the resulting finite rational linear systems for feasibility (e.g. Fourier-Motzkin elimination). Coverage is equivalent to infeasibility of every such system. This terminates when a finite subcover is reached, by the existence proof. The maximum rational-tail certificate cutoff of the retained finite cover is then an effective integer H_0(b,d).

The computation is intentionally only a decidability proof. The number of variables and the near-block radius make its naive implementation impractical.

## 5. Finite semialgebraic decision and necessity of exact load

For each integer H, the true CDF is a polynomial with rational coefficients in the finitely many weights nu_N: the one-step kernel has rational-linear entries and the H-step kernel is its H-th power. P itself has rational linear equalities and inequalities. Using the computed H_0, decide whether F_nu(H)>=F_B(H) throughout P for each n<=H<H_0 by exact real algebraic quantifier elimination. The conjunction of these finitely many decisions is equivalent to the full all-horizon order over P. The strict uniqueness version excludes the finitely many block laws and uses > in place of >=; it too is semialgebraic and decidable. A strict finite counterexample, if it exists, can be chosen rational because rational points are dense in the rational polytope and the CDF polynomial is continuous. This extends finite decision beyond the integer-clock adaptive histogram method to arbitrary real neighborhood weights.

For comparison, if a probability law on d-sets is not regular, at least one item has load p_u<p (the sum of item loads is d). It remains uncovered whenever none of the H draws contains it, so S_nu(H)>=(1-p_u)^H. The benchmark survival is O(q^H H^(d-1)); hence every such nonregular law eventually has strictly LARGER survival than the benchmark. In particular exact load is necessary for any all-horizon dominance. Combined with the local theorem, within its explicit neighborhood the regular slice is exactly the set of laws with all-horizon dominance, while every nonregular direction reverses the order at a sufficiently late horizon.

This is a finite-size uniformity and algorithmic advance, not a global proof for every n,d. The original Alon mean conjecture was externally disproved in its clique-union form by Deng–Wang, arXiv:2611.11345 (8 Nov 2026). A scoped 4 Dec 2026 search for regular weighted graph coupon-collector discrete stochastic extremality found that source and related ordinary package-collector work (where all coupons in a package are collected, a different process), but no matching uniform weighted-tail theorem. External priority is not adjudicated. The current proof relies on the new local theorem and requires independent review of both.

## 6. Exact diagnostic and efficient leading-coefficient recurrence

One need not enumerate ordered prefixes to compute (2). For each nonempty U let s_U be the pole order at 1/q (order zero for a finite nonzero value) and R_U its leading coefficient in powers of (1-qt)^(-1). For the empty set use s=-1 and R=0. Let j=max(0,max_{u:a^+>0} s_{U-u}). The leading numerator coefficient in G_U is

    N_U = 1_{j=0} + q^(-1) sum_{u:s_{U-u}=j} a^+(U,u) R_{U-u}.

For a designated slow U, set s_U=j+1, R_U=N_U. For a fast U set s_U=j, R_U=N_U/(1-z^+(U)/q). Nonnegative weights prevent cancellation. Thus L_E=R_V/(d-1)! if s_V=d and zero if s_V<d. This uses only 2^n subset states rather than a factorial number of prefixes.

The [standard-library exact diagnostic](../sims/weighted_tail_agent58.py), source blob 36c356b455a1a086ff32ff8138e2be7177db6840, implements this recurrence, checks (1) against the full-block count, and constructs explicit rational upper envelopes at sampled nonblock laws by halving a positive rational increment. It includes a non-complement-symmetric four-triple law on six items and residual systems with an isolated full block, as well as deterministic random rational partition mixtures. Local Python replay:

    PASS: 68 regular laws, 12428 states, 61 rational envelopes, max 3 halvings, 518 exact finite recurrence comparisons.

These are supplemental checks of the leading constant and envelope monotonicity, not a finite numerical proof of the compactness theorem or a computed global H_0.
