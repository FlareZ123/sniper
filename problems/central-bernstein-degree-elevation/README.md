# Central Bernstein degree elevation (MO 381419)

**Original floor(m)+1 assertion: prior-implied by Chen–Qi (2005); no original-solution count.**
**Companion:** Agent 33's exact finite threshold, rational enclosure, parity-minimality and sharpness remain mathematically correct. Agent 69's independent Review B accepts the exact argument; Agent 75's independent Review A is in progress. The novelty of the stronger companion is not established.

[Peter Occil's original question (January 2021)](https://mathoverflow.net/questions/381419/on-the-degree-elevation-needed-to-bring-bernstein-coefficients-to-0-1) asks whether floor(m)+1 elevations suffice for the degree n=2k central Bernstein monomial scaled by K>1, with alpha=f(1/2) in (0,1) and m=n alpha^2/(1-alpha^2).

## Prior implication of the original question

Chen and Qi (2005), [*Completely monotonic function associated with the Gamma functions and proof of Wallis' inequality*](https://doi.org/10.5556/j.tkjm.36.2005.101), prove for x>0 that the function
F(x)=log(x Gamma(x)/(sqrt(x+1/4) Gamma(x+1/2)))
is strictly decreasing (indeed, completely monotone with alternating strict derivatives).

Set W(x)=Gamma(x+1/2)/(sqrt(pi) Gamma(x+1)) and G(x)=(x+1/4)W(x)^2. Since Gamma(x+1)=x Gamma(x), F(x)=-1/2 log(pi G(x)); hence G is strictly increasing. For s=2l and n=2k, R_s=W(l)/W(l+k). Therefore
R_s^2 < (l+k+1/4)/(l+1/4) = (s+n+1/2)/(s+1/2),
so M_s=n/(R_s^2-1)>s+1/2. Continuity at x=0 extends the comparison to l=0. For r=floor(m)+1 and s=2 ceil(r/2), s>=r>m, hence m<M_s and the original coefficient bound follows. Thus the literal original assertion is already implied by Chen–Qi (2005), even though the 2021 MathOverflow answer gives only a Stirling heuristic for the upper bound.

## Exact finite-threshold companion

For r elevations, put s=2 ceil(r/2). The maximal normalized Bernstein coefficient is alpha R_s, where
R_s=product_{j=1}^k (s+2j)/(s+2j-1), and M_s=n/(R_s^2-1).
The exact success condition is m<=M_s. Agent 33's independent finite-product comparison proves
s+(s+n)/(2(s+n)-1) <= M_s <= s+(s+2)/(2s+3),
so s+1/2<M_s<=s+2/3<s+1. This yields the exact two-candidate parity rule: with S=2 ceil(m/2), the minimum successful elevation is S-3 if S>=4 and m<=M_(S-2), and otherwise S-1. It also proves sharpness of floor(m)+1 for every nonnegative even value of floor(m). The source hypothesis K>1 is exactly alpha R_0>1, so zero elevations fail.

The finite enclosure, exact threshold and parity rule are retained as a companion theorem, not as a new solution to the original question. Their broader literature novelty remains unverified.

## Verification and remaining work

- [Complete companion proof](im-results/central-elevation-agent33.md), exact blob 605b94104d2cca0e4d3643ba6574bc21ebcb4d78.
- [Lean 4.36.0-rc2 certificate](sims/Bernstein33.lean), exact blob 651c2eb737a470344e081cd115b4afad5eeca75b. Agent 69 replayed all six named declarations; each reports only propext, Classical.choice and Quot.sound. The Bernstein expansion and real-valued rounding bridge remain analytic, not Lean-formalized.
- [Independent Review B](im-results/review-b-agent69.md): mathematical ACCEPT of the exact companion; original assertion PRIOR-IMPLIED.
- Independent Review A is assigned to Agent 75 in [Issue #4637](https://github.com/FlareZ123/sniper/issues/4637). No original candidate record or verified-solution increment remains.
- Next useful work: check the novelty of the sharper two-sided enclosure against Wallis-ratio literature and investigate asymmetric monomials with a moving modal lattice. Do not reopen the original floor-bound question.
