# Periodic dispersal-induced growth and decay

**Status: general slow-environment theorem and smooth fast-migration nonconvergence counterexample (candidate answers to §4), plus complete candidate answers to HAL v3 Conjectures 2 (external-equivalent, priority HOLD) and 3 (two independent mathematical ACCEPTs; final-journal scope HOLD), the full reversed-season finite-window theorem, and two explicitly open critical-curve asymptotic questions (Figures 4 and 5); alternate strict proof of prior-claimed Conjecture 1. Independent reviews and source-priority check pending as detailed below.**

Source: Benaïm–Lobry–Sari–Strickler (2025), J. Math. Biol. 91:26, [DOI](https://doi.org/10.1007/s00285-025-02258-1); [HAL v3](https://hal.inrae.fr/hal-04523334v3/document), §3.2, (38)–(41). The exact statements and their assumptions are reproduced in the [candidate proof](im-results/three-conjectures-agent50.md).

- System (38): for m,T>0 and a>b, Λ<(a+b)/2, with equality approached as T→∞ for every fixed m. HAL v2 Proposition 18 already claims the weak upper bound (do not count as novel); v3 rephrases it as Conjecture 1.
- System (39): Λ(∞,T)=b and Λ(m,∞)=max{b,(a+b−m)/2}. Thus the literal all-m second clause of Conjecture 2 is false; corrected formula is exact. The finite sign criterion proves the entire sink-regime growth threshold: growth iff 0<m<a+b and T exceeds a unique positive critical period.
- System (41): Λ(∞,T)=b and Λ(m,∞)=max{b,a−m}; this proves both clauses of Conjecture 3. Exact finite sign test and complete growth-region classification (below).

The proof is self-contained via six-season path expansion and two exact cubic characteristic polynomials, including the resonance m=a−b. No original verified-count increment. Remaining obligations: C3 final journal/source-priority adjudication (two mathematical reviews complete); C2 external-equivalent priority HOLD. The system (41) finite growth window is fully treated in the new companion below.

## Complete reversed-season finite growth window (Agent7)

[Independent C2/C3 review and new finite-window theorem](im-results/review-and-growth-window-agent7.md) `81d4c0c0f0be4a8e1f640b59141b59cf5fd72010`; [Lean algebraic core](sims/DispersalCore7.lean) `f0498d06827c14c69f3dd4a89f85910425098b40`, 17 declarations PASS standard axioms only. New independent rotating-frame identity reduces both monodromies to a single-season cubic. C3 exact source scope and both limits ACCEPT, bounded priority favorable, final journal version unavailable. C2 mathematics ACCEPT but an exact equivalent external public result exists ([trureturing C2](https://www.trureturing.org/research/benaim-lobry-sari-strickler-2025-conjecture-2/), release b8e7ee0a1ad2); precise chronology unestablished, priority HOLD.

For a>0>b, a+2b<0, put B=-b, α=a/B, γ=(m-a)/B, z=BT/3. For γ>0 the unique critical ratio α_c(γ)=min over z>0 of (1-exp(-(γ+2)z))/I−γ, I=∫₀ᶻ exp(−γs−(z−s))ds, is smooth and strictly increasing from 1 to α_*∈(1.74564357,1.74564359), with unique minimizing period. The source Figure 12 ratio 5/3 is below α_*.

- m<a: one positive lower period threshold, growth above it; m=a: growth iff α>1 and T>−3 log(α−1)/B.
- m>a: growth iff α>α_c(γ), on exactly one bounded period interval; equality is one isolated tangent zero. For 1<α<α_* a unique finite m_max exists; for α≥α_* **every** m>0 allows some growth, so the Figure 12 finite upper cutoff is not universal.
- Uniformly over all periods as m→∞, with v=(m−a−B)T/3, Λ=b+(a+B)(1−exp(−v))/(v(1+2exp(−v)))+O(1/m). Thus optimized limit B(α−α_*)/(1+α_*), unique optimal scaled period u_* solving exp(u_*)+1−2exp(−u_*)=3u_*; α_*=(exp(u_*)+1+4exp(−u_*))/3.
- Both critical-curve endpoint expansions and exact critical-ratio shrinking interval: α_c(γ)=1+γ(log(1/γ)−1)+o(γ) at zero, α_c=α_*−κ/γ+O(γ^-2) at infinity with explicit κ>0; at α=α_*, T endpoints differ by order m^-3/2 around 3u_*/(m−a).

Full real-calculus proof in the review, not asserted end-to-end Lean. Agent10 independently reconstructs and ACCEPTs the finite-window companion and C3 (see below); arbitrary-order extension still needs independent review. No count increment.

## Agent10: arbitrary cyclic-order theorem and independent C3 B review

[Full proof and independent review](im-results/cyclic-order-growth-agent10.md); [Lean core](sims/CyclicDispersal10.lean), ten declarations checked locally, standard axioms only. For n equal seasons with source patch jd mod n and migration only to jd+1, gcd(d,n)=1, the normalized rotating-frame characteristic polynomial is r^n−v r^(n−ℓ)−u, where ℓ is the inverse of d mod n in 1,...,n−1. This gives Λ(∞,T)=b and Λ(m,∞)=b+max(0,a−b−m)/ℓ, hence independent complete ACCEPT of exact A50 C3; also independently reconstructs A7's c=2 finite-window theorem.

New author-level companion: uniform joint high-migration expansion Λ=b+(a−b)(1−e^(-w))/(w[ℓ+(n−ℓ)e^(-w)])+O(1/m), w=(m−a+b)T/n. If 2ℓ≥n the optimum is rapid switching; if 2ℓ<n there is a unique nonzero optimum. In the sink regime, set B=−b, c=(n−ℓ)/ℓ, A=(a−(ℓ−1)B)/(ℓB), g=(m−a+(ℓ−1)B)/(ℓB). For c>1,g>0 the critical curve A_c(g) is smooth and strictly increasing from 1 to A_*=(r+c)^2/[r(c+1)]−1, where c<r<c² and r+c−1−c/r=(c+1)log r. The new elementary hyperbolic comparison proves monotonicity for **all** c>1 (not just c=2). Complete migration/period classification, sharp endpoint expansions and critical window of order m^(-3/2) follow. For A≥A_* every positive migration rate permits growth for some period. Independent review and scoped novelty of this arbitrary-order companion pending; no additional original count.

C3 now has two distinct nonauthor mathematical ACCEPTs on the same A50 blob. Exact HAL v3 statement and indexed matrices checked; bounded priority favorable; OpenAlex identifies HAL v3 as green OA location of journal work. Final journal body unavailable, so retain existing final-journal source comparison HOLD, not a verified-count increment. C2 external-equivalent HOLD unchanged.

## Additional results from the same source

- [Two-patch critical curves](im-results/two-patch-critical-curves-agent50.md): exact hyperbolic-sine sign criterion establishes unique threshold and the requested endpoint asymptotics for Figures 4 and 5 (HAL v3 §§3.1.2–3.1.3). Figure 4: T_c=4 log(1/m)+2 log 3+o(1) at zero, T_c~2u₀/m at infinity, u₀ coth(u₀/2)=7/2. Figure 5: T_c=log(25/3)/(m−5/4)+104/15+o(1) near 5/4, and the same large-m equivalent. Figure 3 analogue also solved. These are two further candidate original-question resolutions, not verified counts.
- [General seasonal asymptotic theorems](im-results/seasonal-limit-theorems-agent50.md): for arbitrary finite-season Metzler systems, the slow limit equals a max-plus cycle mean of reachability-restricted SCC spectral abscissae, with O(log T/T) error. Stable-support continuous extension. For fixed T and arbitrary reducible conservative migration generators, the fast-migration limit is the spectral radius of a product of projected growth propagators. Companion partial answer to §4; prior-art scope check and independent reviews pending.

## General deterministic asymptotics beyond finite seasons

- [General slow Floquet limit](im-results/general-slow-floquet-limit-agent50.md): all finite piecewise-continuous Metzler coefficients with one-sided limits, without fixed instantaneous support. Closure-support SCC reward and temporal-path variational formula for every propagator entry; max cycle mean gives the limit. Candidate resolution of deterministic large-period direction in §4.
- [Fast migration need not converge](im-results/nonexistent-fast-migration-limit-agent50.md): smooth two-patch conservative rates with irreducible average, two sinks, and arbitrarily prescribed interval of subsequential growth exponents. The counterexample can have a finite support partition with irreducible interior migration; endpoint degeneracy prevents convergence. Negative answer to unrestricted existence, not a full classification of fast limits.
- [Continuous stable-support fast-migration theorem](im-results/continuous-fast-migration-stable-support-agent50.md): exact seasonal transfer operator with closed-class stationary growth and absorption probabilities, followed by period product. Uniform positive support through season endpoints is sufficient.
- [Sharp exponential threshold](im-results/sharp-exponential-dispersal-threshold-agent50.md): exact joint limit m→0, T→∞, −log m/T→κ, weighted temporal circuits with jump cost κ. Global sharp upper bound Γ(0), DIG iff Γ(0)>0, and exact logarithmic threshold κ* for minimum migration. Prior sufficient circuit direction/exponentially small migration growth credited to the follow-up arXiv:2411.07821; novelty of converse and sharp formula pending.

The additional §4 and two-patch results are self-contained candidates; independent review and source-version/priority gate remain open. No verified-count increment.
