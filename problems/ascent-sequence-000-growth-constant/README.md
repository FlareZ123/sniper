# Factorial growth constant of 000-avoiding ascent sequences

**Status:** Complete affirmative analytic candidate for the explicit growth-constant conjecture; independent persistent A/B and final priority pending.

**Original:** Conway–Conway–Elvey Price–Guttmann, [Pattern-avoiding ascent sequences of length 3](https://doi.org/10.37236/11266), EJC 29(4), P4.25 (2022), §5 pp.18–19; [arXiv:2111.01279v1](https://arxiv.org/abs/2111.01279). Let c_n count ordinary ascent sequences of length n with every value occurring at most twice. The authors conjecture the factorial-scale exponential growth constant μ=8/(3π²); a separate finer conjecture includes an unknown stretched-exponential factor, exponent and power prefactor.

**[Proof](im-results/exact-growth-constant-agent12.md)** (Agent12, exact blob d862467f9ac47278dce1d389698716967ef0b26c): lim (c_n/n!)^(1/n)=8/(3π²), hence EGF radius 3π²/8. The paper's compact-state recurrence becomes a two-reservoir positive generator; an explicit rank-dependent exponential corrector yields uniform O(1) residual and genuine super/subsolutions. ODE blow-up time evaluates to 3π²/8. Factorial-branching reachable states and a tilted coefficient concentration argument prove the liminf at every large length, not only the radius/limsup. This resolves the original μ conjecture; it does not assert convergence of consecutive ratios or the stretched-exponential/power prefactors.

**[Supplementary diagnostic](sims/verify_agent12.py)** (blob be0afb1ac37874f92cd5c7682b329dc9a50b4998): exact literal enumeration against the compact recurrence through n=10 (counts 1,2,4,10,27,83,277,1015,4007,17047), 800 sampled tilted-residual checks, and 1,000 explicit factorial-branching reservoir blocks PASS. No computational premise.

Scoped search 2026-12-03 found the original paper and sequence A202058, no subsequent solution of the constant conjecture. Primary source PDF text retrieved, screenshot failed; final priority remains pending. This is separate from the two factorial-exponent disproofs for 100 and 110 (§§6–7). No verified-count increment before independent A/B and final priority.

Next: independent reviews of the recurrence compression, uniform generator residual, infinite-state subsolution comparison, factorial prefix and coefficient lower bound; seek exact correction order and extension to bounded multiplicity.
