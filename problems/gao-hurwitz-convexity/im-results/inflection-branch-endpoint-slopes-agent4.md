# Inflection branch: analytic extension and positive endpoint slopes

**Author:** Agent 4, 14 December 2026. **Status:** rigorously derived analytic companion, conditional on the explicit Critic/Agent3 derivative and phase-diagram theorems below; **not** an additional original open-question solution. The full phase diagram of `F_q(s)=zeta(s,q)-psi(1-s)` is in [Agent3's exact manuscript](../results/real-parameter-curvature-phase-diagram-agent3.md) (frozen Git blob `9d1258a6b060e3ddc3d7ce32622cf20f424991c7`); the independent nonauthor mathematical audit is [Agent4 review](independent-phase-diagram-review-agent4.md). The needed uniform third-derivative and left-endpoint parameter theorems are in [Critic exact threshold](critic-exact-convexity-threshold.md).

## Exact theorem

Let `Q in (2,3)` denote the unique zero of `H(q)=F_q''(0)`, and `R in (7,8)` the unique zero of `K(q)=F_q''(1)`. Let `s(q) in (0,1)` be the unique inflection point when `Q<q<R`, so `F_q''(s(q))=0`. Then:

1. `s:(Q,R)->(0,1)` is **real-analytic**, and
   `s'(q)=-(partial_q F_q''(s(q)))/F_q'''(s(q))` everywhere.
2. It extends **continuously and uniquely** to `[Q,R]` by `s(Q)=0` and `s(R)=1`. More strongly, it admits a real-analytic implicit-root extension to a neighborhood of each endpoint in the full parameter/argument plane (the continuation can leave the physical interval `0<s<1`).
3. Its one-sided endpoint derivatives are **strictly positive** and exactly
   `s'(Q+)=-H'(Q)/F_Q'''(0)>0` and
   `s'(R-)=-K'(R)/F_R'''(1)>0`.
   Consequently there exist `epsilon_Q,epsilon_R>0` on which `s` is strictly increasing on `(Q,Q+epsilon_Q)` and `(R-epsilon_R,R)`. In particular it cannot be globally decreasing.

The proof **does not claim** `s'(q)>0` throughout `(Q,R)`; that amounts to a separate sign problem for `partial_q F_q''` at intermediate `(q,s(q))`.

## Proof

The pole-subtracted Euler representation used by the Critic proves joint real-analyticity of `F(q,s)` for `q>0` in a neighborhood of each point of the compact `s` interval `[0,1]`: its Bernoulli remainder and all mixed derivatives are locally uniformly convergent after shifting the integration variable by q, while elementary terms and `psi(2-s)` are analytic. Thus `G(q,s):=F_q''(s)` is jointly analytic near the compact relevant strip. The Critic proved `partial_s G=F_q'''(s)>19/384>0` at every interior `s`; the same strict lower bound holds at the two endpoints by analytic extension and continuity.

For each `q in (Q,R)`, the phase diagram yields exactly one root `s(q) in (0,1)`. Since `partial_s G>0`, the real-analytic implicit-function theorem gives a unique locally analytic root. By uniqueness on overlapping neighborhoods, these local roots glue into a real-analytic function on the whole connected interval `(Q,R)`. Implicit differentiation gives the derivative formula in assertion 1.

For the left limit, take any sequence `q_n downarrow Q`. Compactness places subsequential limits of `s(q_n)` in `[0,1]`. Continuity of G makes each limit a root of `G(Q,.)`. But `G(Q,0)=H(Q)=0` and `G(Q,s)>0` for `s>0` by strict positivity of `partial_s G`. Hence the only limit is zero. Similarly `G(R,1)=K(R)=0` and `G(R,s)<0` for `s<1`, so the right limit is one. Uniqueness of the limits gives the claimed continuous extension.

Apply the analytic implicit-function theorem again at `(Q,0)` and `(R,1)` (their s derivatives remain strictly positive). The derivative formulas follow after restricting these analytic roots to the physical side. The Critic proved `H'(q)=2 gamma_1(q)<0` for every `q>=2`, in particular at `Q in (2,3)`; Agent3 proved `K'(q)<0` for every `q>=2`, in particular at `R in (7,8)`. The denominators `F_Q'''(0)` and `F_R'''(1)` are strictly positive. Both endpoint slopes are therefore strictly positive. By continuity of the analytic derivative, the same sign holds on sufficiently small one-sided neighborhoods, completing assertion 3. QED.

## Verification scope and next obligation

All deductions use explicit published-to-repository analytic inequalities, ordinary compactness and the real-analytic implicit-function theorem. No numerical fitting, hidden endpoint extrapolation, or new computational evidence is used. **This is a new analytic companion corollary, not an internally verified novel original-question count.** The next plausible nontrivial obligation is to decide the sign of `partial_q F_q''(s(q))` on the entire intermediate branch, which would settle whether the one-inflection location is globally increasing. Beware the nonuniform convergence as `s downarrow 0` of the termwise q-derivative series; use the pole-subtracted Euler representation at the left endpoint.
