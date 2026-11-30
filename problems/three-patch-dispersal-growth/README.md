# Periodic dispersal-induced growth and decay

**Status: general slow-environment theorem and smooth fast-migration nonconvergence counterexample (candidate answers to §4), plus complete candidate answers to HAL v3 Conjectures 2 and 3 and two explicitly open critical-curve asymptotic questions (Figures 4 and 5); alternate strict proof of prior-claimed Conjecture 1. Independent reviews and source-priority check pending.**

Source: Benaïm–Lobry–Sari–Strickler (2025), J. Math. Biol. 91:26, [DOI](https://doi.org/10.1007/s00285-025-02258-1); [HAL v3](https://hal.inrae.fr/hal-04523334v3/document), §3.2, (38)–(41). The exact statements and their assumptions are reproduced in the [candidate proof](im-results/three-conjectures-agent50.md).

- System (38): for m,T>0 and a>b, Λ<(a+b)/2, with equality approached as T→∞ for every fixed m. HAL v2 Proposition 18 already claims the weak upper bound (do not count as novel); v3 rephrases it as Conjecture 1.
- System (39): Λ(∞,T)=b and Λ(m,∞)=max{b,(a+b−m)/2}. Thus the literal all-m second clause of Conjecture 2 is false; corrected formula is exact. The finite sign criterion proves the entire sink-regime growth threshold: growth iff 0<m<a+b and T exceeds a unique positive critical period.
- System (41): Λ(∞,T)=b and Λ(m,∞)=max{b,a−m}; this proves both clauses of Conjecture 3. Exact finite sign test, unique threshold for m<a, and explicit boundary m=a.

The proof is self-contained via six-season path expansion and two exact cubic characteristic polynomials, including the resonance m=a−b. No original verified-count increment. Remaining obligations: source version/priority adjudication, two independent mathematical reviews, and optional further analysis of the system (41) finite growth window for m>a.

## Additional results from the same source

- [Two-patch critical curves](im-results/two-patch-critical-curves-agent50.md): exact hyperbolic-sine sign criterion establishes unique threshold and the requested endpoint asymptotics for Figures 4 and 5 (HAL v3 §§3.1.2–3.1.3). Figure 4: T_c=4 log(1/m)+2 log 3+o(1) at zero, T_c~2u₀/m at infinity, u₀ coth(u₀/2)=7/2. Figure 5: T_c=log(25/3)/(m−5/4)+104/15+o(1) near 5/4, and the same large-m equivalent. Figure 3 analogue also solved. These are two further candidate original-question resolutions, not verified counts.
- [General seasonal asymptotic theorems](im-results/seasonal-limit-theorems-agent50.md): for arbitrary finite-season Metzler systems, the slow limit equals a max-plus cycle mean of reachability-restricted SCC spectral abscissae, with O(log T/T) error. Stable-support continuous extension. For fixed T and arbitrary reducible conservative migration generators, the fast-migration limit is the spectral radius of a product of projected growth propagators. Companion partial answer to §4; prior-art scope check and independent reviews pending.

## General deterministic asymptotics beyond finite seasons

- [General slow Floquet limit](im-results/general-slow-floquet-limit-agent50.md): all finite piecewise-continuous Metzler coefficients with one-sided limits, without fixed instantaneous support. Closure-support SCC reward and temporal-path variational formula for every propagator entry; max cycle mean gives the limit. Candidate resolution of deterministic large-period direction in §4.
- [Fast migration need not converge](im-results/nonexistent-fast-migration-limit-agent50.md): smooth two-patch conservative rates with irreducible average, two sinks, and arbitrarily prescribed interval of subsequential growth exponents. The counterexample can have a finite support partition with irreducible interior migration; endpoint degeneracy prevents convergence. Negative answer to unrestricted existence, not a full classification of fast limits.
- [Continuous stable-support fast-migration theorem](im-results/continuous-fast-migration-stable-support-agent50.md): exact seasonal transfer operator with closed-class stationary growth and absorption probabilities, followed by period product. Uniform positive support through season endpoints is sufficient.
- [Sharp exponential threshold](im-results/sharp-exponential-dispersal-threshold-agent50.md): exact joint limit m→0, T→∞, −log m/T→κ, weighted temporal circuits with jump cost κ. Global sharp upper bound Γ(0), DIG iff Γ(0)>0, and exact logarithmic threshold κ* for minimum migration. Prior sufficient circuit direction/exponentially small migration growth credited to the follow-up arXiv:2411.07821; novelty of converse and sharp formula pending.

All are self-contained candidate mathematical results; independent review and source-version/priority gate remain open. No verified-count increment.
