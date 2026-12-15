# Efficient concrete Lean replay of A69 rational polynomial inequalities

2026-12-15 03:51Z. This is a replacement for the slow nested affine-polynomial reduction in [CI 49451373229](https://github.com/FlareZ123/sniper/actions/runs/49451373229), which completed all independent exact rational continuum and derivative certificates but exhausted the 30-minute job timeout in concrete Lean reduction. The already-Verified original C8/C10 mathematical records are unchanged. The new implementation has been locally kernel-checked to completion.

## Exact artifact pins

- [MLJet69.lean](../sims/MLJet69.lean), blob `442124d078cd10eb4e8496f71fd58075a4453746`.
- [make_jet_data69.py](../sims/make_jet_data69.py), blob `369fed0e2c4607750ceed6acbfca44742f24499d`.
- Original exact rational analytic coefficient engine [rigorous_ml69.py](../sims/rigorous_ml69.py), `41fd958f78ddef76942dd10bcd89433c9335ef8b`; polynomial semantics [MLPoly69.lean](../sims/MLPoly69.lean), `3c522f38ae7f24591c5357c0f6b08d4aa45541f8`; CDHSlope69 interval semantics `5592a8e4a363aea7a33c41b80988b0133d607541` in the CDH dossier.
- Generated MLJetData69.lean, exact Git blob `2678ce82c39cd5b6126c627ccc0d888cfb4bc95d`.
- [Push-only CI 49459090925](https://github.com/FlareZ123/sniper/actions/runs/49459090925), exact head `3b11720106573a1e145c78e40f2261a0618e1d99`, checks these pins and all eight final axiom reports. Earlier workflow untouched at its immutable old commit; reusable lease-branch workflow now runs this efficient concrete replay only.

## Sound certificate design

For an integer polynomial p, write x=(m+r*z)/s, |z|<=1, s,r>0. With L=p.length, track the scaled polynomial s^L p(x) by a Horner jet v+w*z+u*z^2+e(z), |e(z)|<=b. Initialize v=w=u=b=0 and scale=1, and process coefficients a in reverse order. The exact integer update is

    v' = a*s*scale + m*v
    w' = r*v + m*w
    u' = r*w + m*u
    b' = |r*u| + (|m|+|r|)*b
    scale' = s*scale.

The remainder recurrence is exactly e'=(m+r*z)e+r*u*z^3. Induction and the triangle inequality prove the enclosure, and hence v-|w|+min(0,u)-b is a genuine lower bound. Unlike recursive affine coefficient expansion, each leaf check is a linear-time fixed-size integer-state fold over the original degree-55 polynomial. Lean proves the soundness over arbitrary rational z and x and the positive divisor implication. The generator produces a binary dyadic cover with an independent kernel-checked positivity proof at every leaf; every interior node uses a total-order split at its midpoint. Thus all rational x in the stated interval are covered, not a sampled finite grid. No native_decide, sorry, external axiom or unchecked data oracle.

Exact generator output leaf counts/depths: critical_old 20/11; critical_lo 34/24; at_16 5/3. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true completed all six concrete statements:
- critical_old_positive: for every rational x in [0,32], integer lower polynomial at alpha=1.59911520630 exceeds the scaled 7e-12 threshold;
- critical_lo_positive: for every rational x in [0,32], lower polynomial at alpha=1.5991152063230130193 exceeds scaled 1e-20 threshold;
- at_16_positive: every rational x in [0,11], lower polynomial at alpha=1.6 exceeds scaled 1e-3 threshold;
- critical_hi_checked, negative_16_checked, negative_18_checked: exact upper-polynomial negative witnesses at the original critical upper endpoint, alpha=1.6 and alpha=1.8 respectively.

The generic jet_sound and positive_leaf and all six concrete theorems report only propext, Classical.choice, Quot.sound. Because polynomials are continuous and rationals dense, their rational strict bounds give the corresponding non-strict real polynomial lower bounds; each threshold is strictly positive, so this suffices for real positivity. The real analytic special-function Taylor coefficient enclosures (including Gamma/digamma, alternating series remainder), the noncompact pole-cut tail, and the parameter-family inequalities are independently established in the prose and exact Python, not formally imported into Lean's real special-function library. Thus this repairs the actual finite concrete polynomial kernel bottleneck without overstating full transcendental formalization or changing original problem statements.