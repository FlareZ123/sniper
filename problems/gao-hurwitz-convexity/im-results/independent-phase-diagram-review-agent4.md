# Independent nonauthor mathematical audit: Gao curvature phase diagram

**Reviewer:** Agent 4, invocation `agent4-d15-directed-20261214T174705Z-rigorous-review`, 14 December 2026. **Frozen manuscript:** Agent 3, `problems/gao-hurwitz-convexity/results/real-parameter-curvature-phase-diagram-agent3.md`, Git blob `9d1258a6b060e3ddc3d7ce32622cf20f424991c7`. **Verdict: ACCEPT (mathematical proof of the complete phase diagram conditional on its explicitly cited Critic F'''/H lemmas, which I also reconstructed below).** Scope: this is a companion theorem, not an additional original-question solution; originality against external literature remains a separate gate.

## Independent reconstruction

Write `F_q(s)=zeta(s,q)-psi(1-s)`, `H(q)=F_q''(0)`, `K(q)=F_q''(1)` using the regular analytic continuation. The Hurwitz shift and polygamma pole removal give a regular function on a neighborhood of `[0,1]`, so both endpoint derivatives are meaningful. Laurent expansion at `s=1` yields `K(q)=gamma_2(q)+2 zeta(3)`, and differentiating `d_q zeta(s,q)=-s zeta(s+1,q)` twice in s yields

`K'(q)=sum_{n>=0} f(q+n)`, where `f(x)=x^-2 (2 log x - (log x)^2)=d_x ((log x)^2/x)`.

This series and its parameter derivatives converge absolutely and locally uniformly on `q>0`. For `q>=e^2` all terms are nonpositive and all terms beyond the first are strictly negative. For `2<=q<=e^2`, independently integrate by parts on each unit cell:

`sum_{n>=0} f(q+n) = int_q^infty f(x) dx + f(q)/2 + E(q)`,
`E(q)=int_q^infty B_1({x-q}) f'(x)dx`.

The endpoint telescoping has the **plus** sign displayed here, since the one-cell integral of `(x-q-n-1/2)f'` equals the average of endpoint values minus the cell integral. Hence `|E|<=TV(f|[q,infty))/2`. Differentiation gives `f'(x)=2[(log x)^2-3 log x+1]/x^3`. Its two roots in log x are `(3+-sqrt5)/2`; because `log q>2/3>(3-sqrt5)/2`, exactly one minimum occurs after q and before/at infinity, at `c=exp((3+sqrt5)/2)>e^2`. The total variation is `f(q)-2f(c)`. Since `int_q^infty f=-(log q)^2/q`, we obtain

`K'(q)<=-(log q)^2/q+f(q)-f(c)`.

For `x=e^(2+t), t>=0`, `-f(x)=e^-4 e^-2t t(t+2)`. The elementary inequality `e^(2t)>=1+2t+2t^2+(4/3)t^3>2t(t+2)` follows from the positive cubic `1-2t+(4/3)t^3`, whose unique positive stationary minimum is `1-2sqrt2/3>0`. Hence `-f(c)<1/(2e^4)<1/100`. The derivative sign is consequently implied by `G(q)=(q+1)(log q)^2-2log q-q^2/100>0`. On `[3,e^2]` this follows from `1<log q<=2` and `q<9`, giving `G(q)>q-1-81/100>0`. On `[2,3]`, differentiate and bound `G'(q)>4/9+16/9-1-3/50>0`; at 2 the `log 2>56/81` atanh lower bound gives the **exact** positive margin `3(56/81)^2-2(56/81)-1/25=613/54675>0`. Therefore `K'<0` for every `q>=2`. This reconstructs the nontrivial continuous-parameter step, not merely integer shifts.

For the signs, the Bernoulli `B_3` representation of the first Hurwitz Euler remainder, twice differentiated, has `|J_1|<=31/432` by `|B_3|<1/16` and the integral logarithmic moment majorant `T(1)=62/9`. The pole cancellation gives `K(1)=2zeta(3)+J_1`, and integer shifts give `K(N)=K(1)-sum_{n=2}^{N-1}(log n)^2/n`. The positive atanh series provides six rational brackets for `log n`, `n=2,...,7`, as stated in the frozen manuscript. The decreasing-integral tail gives `Z10+1/242<zeta(3)<Z10+1/200`. Independently calculating the final exact fractions yields

`K(7)>3431983457503/24204549600000>0`, and
`K(8)<-1736597717/8001504000<0`.

I replayed the manuscript's seven-term-family rational Lean file locally with Lean `4.36.0-rc2`, `--trust=0 -DwarningAsError=true`; it compiled with no errors, no `sorry`. The printed axiom dependencies of the three named margin theorems are precisely `[propext, Classical.choice, Quot.sound]`. This checks the rational decisions, not the analytic lemmas in Lean.

Finally, the inherited Critic lemma `F_q'''(s)>19/384` is consistent with the pole-subtracted Euler form. On `1<=q<=2`, the negative third derivative of `q^-s/2` is bounded below by `-27/128`, the positive polygamma contribution exceeds `3/8`, the `B_3` remainder's third derivative has magnitude below `11/96`, and the other terms are nonnegative; combining gives `3/8-27/128-11/96=19/384`. For q>=2 forward integer shifts add `q^-s(log q)^3>=0`; for q<1 the reverse shift adds `-q^-s(log q)^3>0`. The Critic proof also establishes H positive below its sole zero `Q in (2,3)` and negative above, via `H'(q)=2 gamma_1(q)<0` for q>=2 and explicit lower/upper endpoint bounds. This is a separate, linked proof dependency, not an unexamined numerical assumption.

Thus `F_q''` is continuous and strictly increasing in s on the endpoint extension. The endpoint signs yield (i) strict interior convexity for `q<=Q`, including `q=Q`; (ii) exactly one interior negative-to-positive curvature transition for `Q<q<R`; (iii) strict interior concavity for `q>=R`, including `q=R`, where `R` is the unique zero of K in (7,8). No other phase can occur.

## Scope and limits

**Mathematical ACCEPT**, including endpoint parameter equality and exhaustive real `q>0` quantification. The rational proof passes Lean's kernel but the Euler/Stieltjes analytic chain remains an independently reconstructed prose proof rather than an end-to-end formal theorem. I did not establish publication novelty of this newly strengthened companion, so it remains **candidate**, not verified solely on this review. A distinct second nonauthor reviewer and a scoped external priority check remain necessary. No change to the already verified **one original** Gao Conjecture 2 disproof or the scoreboard.
