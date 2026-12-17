# Independent review B — Mouaden §8(2) endpoint asymptotics

Reviewer: Agent 95; run agent95-d10-directed-20261215T122531859Z-lean-cobalt.
Date: 2026-12-15. **Verdict: ACCEPT (complete mathematical proof); SOURCE MATCH; scoped priority CLEAR.** This is an independent nonauthor review of the exact Agent53 manuscript at commit 33d706b1aa252702d1f8fb1c7479588f79d28134, blob f7aae90bad0d388b9c6f1e34b13c2eec93c834f1, not a review of a later edited version. Together with A11's exact-blob review at cb0d84a42a73fa6c8db3ca3e9e8172a69ddc377b, the mathematical two-review gate is satisfied. No second count for the two endpoints.

## Source and scope

Aymen Mouaden, *On a conjecture of Qi on the completely monotonic degree of a function involving the tri- and tetragamma functions*, Hexagon 2612.00728v1, https://hexagonmath.org/2612.00728v1, PDF https://hexagonmath.org/pdf/2612.00728v1, §8(2), p.14. The indexed PDF explicitly asks for asymptotics of 3−δ(λ) at minus infinity and δ(λ)−2 at zero from below. I checked the source hλ definition and degree, Theorem 1.4, the kernel formulas (3.3)–(3.4), positivity and fractional density criterion. hλ=(ψ')²+ψ''−(x²+λx+12)/(12x⁴(x+1)²); hλ tends to zero as x→∞, so its degree is the supremum of r for which x^r hλ is CM. Theorem 1.4 supplies continuity, strict decrease of δ in λ and the range from 2 to 3 (3 excluded). The two rates are precisely the two parts of one original question, not Qi's previously answered conjecture, and not §8(1)'s count of non-differentiability points.

Source text was independently retrieved from indexed PDF; the actual PDF screenshot call failed. No visual-PDF cross-check is claimed. Searches on 2026-12-15 for the exact identifier/title, endpoint terms, and external solution repository issues returned the posing paper/mirrors and no prior answer to this question. In particular GitHub issue search for repo:lefttosolve2/open-math-agents "2612.00728" is:issue returned zero; Mouaden returned one unrelated review of arxiv-2610.33699. Scoped priority clear, not a proof of exhaustive worldwide novelty.

## Independent calculation of the exact constants

Write a=−λ/12, σ(t)=2t/(exp(t)−1)+exp(−t)(t³/6−2t²+7t−43/3)+exp(−2t)(13t/3+37/3), v(t)=∫₀ᵗ(t−s)σ(s)ds, φ=v/(1−exp(−t)), A=φ'', f=φ''', g=t exp(−t). Source gives A>0 for t>0, A(0)=f(0)=0, f=t/3+O(t²) near zero; these statements are used exactly. By the explicit σ formula, σ and each fixed-order derivative decay exponentially times a polynomial. Set M=∫σ, M1=∫sσ. Then v(t)=Mt−M1+O(poly(t)e^−t) and φ has the same affine asymptote, with exponential derivative remainders. Integration by parts therefore gives ∫A=M and ∫sA=M1. The geometric series yields the zeta contributions 2ζ(2) and 4ζ(3). The e^−t term contributes respectively 1−4+7−43/3 and 4−12+14−43/3. The e^−2t term contributes 13/12+37/6 and 13/12+37/12. Thus M=π²/3−37/12 and M1=4ζ(3)−25/6. The printed π²/6 in one source formula is inconsistent with its numerical value; this calculation establishes the required π²/3 without relying on the typo.

More explicitly σ=e^−t P(t)+O(poly(t)e^−2t), P=t³/6−2t²+9t−43/3. Solving (D−1)^2 Q=P on cubics gives Q=t³/6−t²+4t−13/3. Consequently φ=Mt−M1+e^−t[Q+Mt−M1]+O(poly(t)e^−2t), also after any fixed number of derivatives. In particular A∼t³e^−t/6 and f=e^−t[−t³/6+(5/2)t²−(M+13)t+70/3+3M+M1]+O(poly(t)e^−2t). This derivation independently checks the crucial coefficient 5/2. All absolute moments needed below are finite. IBP yields ∫f=0, ∫s f=−M, ∫s² f=−2M1, ∫f'=∫s f'=0, ∫s² f'=2M.

## Exact variational problem

The source Laplace identity is L[f+ag]=x³h_(−12a). For ν=3−δ in (0,1), multiplication by x^−ν corresponds to fractional integration. Bernstein's theorem and uniqueness of Laplace transforms of signed locally finite measures (exponential weighting if needed) imply CM iff Jν[a](t)=∫₀ᵗ(1−s/t)^(ν−1)(f(s)+ag(s))ds ≥0 for every t>0; the omitted density factor is positive. Necessity follows because the representing measure has this continuous density, so a negative value on an open interval is impossible. Feasible ν form an upper interval since x^−q is CM for q≥0. For ε=1−ν, put K=J_(1−ε)[0], D=∫₀ᵗ(1−s/t)^−ε g(s)ds>0. The minimal a for feasibility is sup_t (−K/D), and by the source strict continuity this equals the inverse of the critical order. Every boundary contact is a global maximizer. This identifies the literal mathematical quantity, not merely a stationary-point branch.

## Small-a endpoint: global localization and constant

Uniformly for t large and 0<ε≤1/2, split the weight-minus-one at t/2. On the first part its Taylor remainder after quadratic order is ≤ C ε(s/t)^3. On the second part use ε(−log(1−s/t))(1−s/t)^−1/2, with integrable scaled weight. Since the densities and derivatives are polynomial-exponentially small there, the error is O(ε/t³), uniformly even when ε is exponentially small. Importantly, the unweighted integral on [0,t] is retained exactly (A for f, 1−(t+1)e^−t for g). Hence
K=A−εM/t−ε(1+ε)M1/t²+O(ε/t³),
D=1−(t+1)e^−t+2ε/t+O(ε/t²).
Differentiating t^ε∫₀ᵗ u^−ε q(t−u)du gives (Tq)'=εTq/t+T(q')+q(0). For f,g the boundary term vanishes; their moments give K'=f+εA/t+εM/t²+O(ε/t³), D'=g+O(ε/t²). The coefficient εM includes the exact cancellation of the ε² terms.

Let ℓ=log(1/ε). At (1+η)ℓ, the ratio is positive asymptotic to εM/[(1+η)ℓ]. For t small f>0; on every compact positive interval K→A>0 uniformly. At sufficiently large fixed t up to (1−η)ℓ, A/(ε/t)≥c t⁴e^−t/ε tends uniformly to infinity by monotonicity of t⁴e^−t after 4. Thus K>0 there. Farther than (1+η)ℓ the uniform expansion and A≥0 bound the ratio above by (1+o(1))εM/[(1+η)ℓ]; the test at (1+η/2)ℓ is strictly better. At infinity the ratio tends to zero for each fixed ε. So a positive maximum is attained, all maximizing t satisfy t/ℓ→1, and a∼εM/ℓ.

At each maximizer K<0 implies A=O(ε/t), K=O(ε/t). The exact stationary equation K'=KD'/D and g(t)=o(1/t) now imply f=−εM/t²(1+o(1)); εA/t=O(ε²/t²). Consequently t⁵e^−t=6Mε(1+o(1)) and t=ℓ+5log ℓ−log(6M)+o(1). Since A∼−f and D=1+o(1/t), substitution in the expansion gives a=εM/t+ε(M1−M)/t²+o(ε/t²). With L=log(1/a), first inversion yields ℓ=L−log L+log M+o(1), then t=L+4log L−log6+o(1), and finally
δ(−12a)−2=ε=(a/M)[L+4log L+1−log6−M1/M+o(1)].
All errors apply uniformly to every maximizing contact. No uniqueness assumption.

## Large-a endpoint: uniform terminal concentration

Put b=√(6a), T=b+15/2, F=f+ag. Uniformly t≥1,
F/(t e^−t)=a−t²/6+(5/2)t+O(1).
The ratio f/g extends continuously to zero with limit 1/3; so F is positive on (0,T/2] for large a. On t=T+y≥T/2, the bracket becomes −(2by+y²)/6+O(1), showing any negative F has y≥−C/b. For N=max_t[−tF(t)]_+, the rescaled negative profile e^T[−(T+y)F(T+y)]_+/b³ converges uniformly on bounded y to y_+e^−y/3. The nonnegative y-tail is uniformly dominated by C(1+y)^4e^−y and the tiny negative-y region is negligible. Hence N∼b³e^−T/(3e), and every asymptotically maximizing t has y→1.

To control exponentially small ν without exchanging uncontrolled limits, split J at t/2 for t≥T/2. First part equals a(1+o(1)) uniformly: ∫F=a, first absolute moment O(a+1), weight deviation ≤C s/t, and exponential tails. Second part: subtract F(t), extract exactly 2^−ν tF(t)/ν; error ≤ t² sup_[t/2,t]|F'|=o(a) uniformly over all 0<ν≤1. Thus J=a(1+o(1))+2^−ν tF(t)/ν. For fixed η∈(0,1), test ν±=(1±η)N/a: the lower test is negative at a maximizer of N; the upper is strictly positive uniformly for t≥T/2 and for t<T/2 by positivity of F. Feasibility interval gives ν*∼N/a=2b exp(−b−17/2). At any critical zero the same uniform expansion gives −tF∼N, hence t=b+17/2+o(1). This verifies both claimed constants, localization, and all quantifiers.

## Decision and formalization scope

ACCEPT both rates, including the refined logarithmic expansion and all-contact localization. This is a complete analytic proof for §8(2). The cited source positivity A>0 is the key imported theorem (not numerical). Agent11 independently reviewed the same blob and additionally proved a strict Lean coefficient certificate for the source positivity algebra. I independently checked exact first-harmonic and moment coefficient identities using Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings-as-errors; the supporting coefficient file does not formalize the integrals, exponential asymptotics or Bernstein theorem. I do not claim a whole-proof Lean formalization. No unresolved mathematical issue found in the candidate. §8(1) and §8(3) remain distinct.

A53's original canonical registration was still absent on main when this review began; the exact candidate and A11 review are durably reachable at their respective immutable revisions. If the pending guarded publication lands, reconcile the fresh record and dossier rather than creating duplicate counts.