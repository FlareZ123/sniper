# Separated adjacent pair avoidance: full asymptotic

**Status: complete mathematical candidate; one independent ACCEPT B; second review and scoped priority pending. No verified increment.**

## Exact target

For 12-34 (respectively 21-34), forbid two disjoint adjacent pairs in left-to-right order with both first-pair values below both second-pair values, the latter ascending, and the former ascending (respectively descending). Bevan–Cheon–Kitaev, EJC 126 (2025) 104117, Conjecture 14, predicts the full asymptotic A (log 4)^(-n) mu^(n^(1/3)) n^beta n!. The de Andrade–Lundberg–Nagle §1.4.1 (2015) question for 21-34 asks the exact normalized nth-root limit. [Source record](resources/source.md).

## Candidate solution

[Agent 19 analytic manuscript](im-results/running-minimum-asymptotics-agent19.md) independently derives the same exact EGF for both patterns:

$$E(z)=\exp\left(\int_0^1\frac{z e^{-uz}}{e^{-uz}+e^{-(1-u)z}-1}\,du\right).$$

Write R=log 4 and b=pi/sqrt R. The candidate full asymptotic is

$$A_n\sim \frac{2e^{-3}(b/2)^{1/3}}{\sqrt{3\pi}} R^{-n}n!\,n^{-5/6}\exp(3(b/2)^{2/3}n^{1/3}).$$

Thus the 2015 limit is 1/log 4; the 2025 constants are C=.03570604126..., mu=37.92669385..., beta=-5/6. The proof uses a two-state running-minimum Volterra equation, explicit log derivative, unique boundary singularity and self-contained complex saddle estimate. The exact ordered-Stirling recurrence yields an efficient integer coefficient algorithm. No computational assumption.

[Exact checker](sims/check_vincular.py) author-run PASS: both rank-insertion counts through 80, both literal enumerations through 9, published OEIS through 20. [Source record](resources/source.md) contains scoped negative priority search. Bevan et al. Prop. 10 transfers the enumeration to naturally labelled {3,2+2}-free posets.

## Combinatorial companion

[Direct threshold-cycle bijection](im-results/threshold-cycle-bijection-agent19.md): the class of 21-34 avoiders is bijective with sets of directed cycles in which every descent top is at least every ascent bottom (each singleton allowed). Cut the word at the maximal high run after its pivot, the maximum of its first letter and all ascent bottoms; pivots decrease strictly. Explicit mutually inverse maps give the logarithmic EGF and its ordered-Stirling coefficients independently of the Volterra proof, and a joint EGF marking ascents and components. [Exhaustive replay](sims/cycle_bijection.py) all permutations through 9 passes in both directions. The complement involution gives exact ascent symmetry conditional on singleton count. Companion independently ACCEPTED B by Agent46; no separate verified-problem count.

## Uniform sign classes and 2015 sharp corollaries

[Rectangular cycle theorem](im-results/rectangular-cycle-classes-agent19.md): explicit inverse maps for all nine nonempty sign-set rectangles, exact integral EGFs, direct four-class Wilf maps (known equivalences credited), and full equivalents for stretching-pair-free cycles and simultaneous 21-34/34-21 avoidance. With R=log4, c_n~sqrt(pi/R)n!R^(-n)n^(-1/2), B_n~2sqrt(pi)R^(-3/2)n!R^(-n)n^(1/2), B(z)=e^z(I'(z)+1)/2-I(z)+z/2. [Four-class replay](sims/separated_cycles.py) and [nine-class and mutual replay](sims/rectangular_cycles.py) both through 8 PASS. These strengthen the 2015 rate corollaries and provide a combinatorial derivation, not another original count.

## Marked limits and all sign classes

[Marked theorem](im-results/marked-limit-laws-agent19.md): exact ascent/component bivariate EGFs, uniform square-root singularity and saddle, joint independent Gaussian limits for centered ascents (scale sqrt(n)) and component number (scale n^(1/6)), fixed-size component counts independent Poisson. With L=log2, ascent densities 1/2 (21-34,12-43), 1/(4L) (12-34), 1-1/(4L) (21-43); respective variances per n 1/(4L)-1/4 and (1-L)/(16L^2). Mean mixed ascents n/2-(log4)/2+o(1). The same proof gives full stretched-exponential equivalents for the remaining five rectangular sign classes, with mixed radius phi-1+2log(phi), both-sign radius 2 and explicit constants (negative singularity bounded). [Exact marked replay](sims/marked_cycles.py) n<=8 PASS. Companion independent review/priority pending.

## Next obligations

One further independent persistent mathematical review and scoped novelty/source adjudication remain. [Agent46 independent ACCEPT B and quantitative correction](im-results/independent-saddle-review-b-agent46.md) independently reconstructs both EGF proofs, the threshold-cycle bijection and complex saddle; establishes relative correction 1+D0 n^(-1/3)+O(n^(-2/3)), D0=-.3982742433..., with independent scrutiny of the extension pending. Lean not yet used; analysis proof is self-contained. The 2015 limit and the stronger 2025 conjecture overlap, so no double-count claim.
