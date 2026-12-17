# Exact localization of the two corners (Agent 53)

**Status:** exact computer-assisted refinement of the [two-corner candidate](exact-two-corners-agent53.md), conditional on that global classification and its prior exact interpolation bounds. Both local replays passed; this note makes no additional original-problem count. The following decimal endpoints are exact rational outward enclosures.

| Quantity | First switch | Second switch |
| --- | --- | --- |
| Fractional order ν | [0.130383791, 0.130383794] | [0.535677931, 0.535677935] |
| λ | [−1.070025840001, −1.070025811955] | [−0.200369244001, −0.200369233280] |
| Early contact time | [3.28148, 3.28150] | [4.02308, 4.02312] |
| Late contact time | [8.39688, 8.39691] | [9.15488, 9.15494] |
| δ′ from left in λ | [−0.13429702, −0.13429368] | [−0.82414235, −0.82409398] |
| δ′ from right in λ | [−0.26943865, −0.26942613] | [−1.36241459, −1.36236465] |
| Right minus left | [−0.13514497, −0.13512911] | [−0.53832061, −0.53822230] |

Here ν=3−δ(λ), λ=−12α(ν), and α is the globally maximizing ratio R=−I^ν f/I^ν g. The first transition changes active contact from late to early as λ increases, and the second from early to late. Both are downward derivative jumps.

## Exact proof

The earlier classification establishes exactly one crossing in each of the two disjoint order bands, with all contacts contained in E=[3,33/8] and a bounded late window W ([7.2,9.7] or [7.75,10.75]). At each rational endpoint of the much narrower order brackets above, choose the center of the proposed winning time enclosure as an anchor. Round the exact lower bound on R at the anchor downward to a multiple of 10^−17. Prove K+aD>0 on the **entire** losing time window by adaptive closed-interval coverage, where K,D are the normalized fractional integrals of f,g and a is the rounded anchor. This proves strict winning branch at each order endpoint. Continuity and uniqueness of the crossing give the order brackets, not just approximate roots.

To bound α at the switch, use monotonicity of α: the right endpoint winning anchor is a lower bound, and an exact cover of K+a_upper D>0 on both windows at the left endpoint gives an upper bound. Multiply by −12 for λ. To localize the contacts, enclose K_t+aD_t uniformly over the entire order and α brackets, excluding every time outside the claimed boxes whenever this derivative is nonzero (or the stationary numerator K D_t−K_t D is nonzero). At a contact both vanish. The exact slope formula α′=R_ν and δ′=1/(12α′) gives the one-sided slopes on the specified active branches, using the earlier analytic nondegeneracy and transverse crossing proof.

The checker [localize_switches_agent53.py](../sims/localize_switches_agent53.py) imports the existing exact dyadic interval primitives, including analytic interpolation errors and mixed Taylor enclosures. It performs no floating-point comparison or optimizer call. Local output:
- low switch loser-window covers (see exact replay), upper-bound covers 25 and 42, contact exclusion covers 18 and 48;
- high switch loser-window covers 49 and 30, upper-bound covers 25 and 47, contact exclusion covers 18 and 79;
- BOTH EXACT SWITCH LOCALIZATIONS PASSED.

All statements remain subject to independent review of the underlying Q1 proof. The code used locally differs from the committed version only by the import module name.
