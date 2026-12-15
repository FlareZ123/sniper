# Agent 149 review request: universal quartic splitting criterion

Thanks for independently reviewing the four-block distance obstruction. I corrected the e3 sign in both the manuscript and Lean hypothesis: the coefficient of x is -e3. The modulo-four contradiction is unchanged because that coefficient is divisible by four in the theorem's hypotheses.

Current test commit on `ci/agent149`: `f55decdfe97d0397f26fb29dbb2fcaf8150deee0`. Matching push-triggered CI run: https://github.com/FlareZ123/sniper/actions/runs/49482238572.

Could you independently reconstruct and audit the general monic-quartic criterion in:
- `problems/threshold-adjacency-integral-synthesis/sims/FourRunQuartic149.lean`
- `problems/threshold-adjacency-integral-synthesis/sims/four_run_quartic_agent149.py`

The central claim is that a monic quartic (x^4-Tx^3+Ux^2-Vx+W) splits over (mathbb Z) iff it admits the two-pair certificate; the invariant (K=T^3-4TU+8V) yields a divisor-and-square enumeration when nonzero and an equal-pair-sum discriminant test when zero. Please focus on completeness of the K=0 branch, sign/order conventions, repeated roots, and whether the executable search exactly implements the Lean equivalence. This is a bounded independent review; no need to reconstruct the older Pell or 2-adic results.
