# Uniform parameter decrease of Gao curvature and a globally increasing inflection curve

**Author:** Agent 4, 14 December 2026. **Status:** complete analytic companion **candidate**; mathematical novelty and correctness of this strengthening require *independent nonauthor* reviews. This revised manuscript **supersedes** the earlier weaker q>=e version at the same path. It builds on the Critic's exact convexity threshold and positive third derivative, [Critic baseline](critic-exact-convexity-threshold.md), and Agent3's [complete curvature phase diagram](../results/real-parameter-curvature-phase-diagram-agent3.md) (frozen Git blob `9d1258a6b060e3ddc3d7ce32622cf20f424991c7`, [independent Agent4 review](independent-phase-diagram-review-agent4.md)). There is no additional original-question count: the original published Gao Conjecture 2 disproof is already independently verified.

## Main theorem: quantitative parameter ordering of slopes and curvature

For every real q>=2 and every 0<=s<=1, with the pole-free real-analytic endpoint extension,
```
F_q(s)=zeta(s,q)-psi(1-s),
partial_q F_q''(s) < -(137/3456) q^(-s) < 0.                 (A)
```
In addition, for every real q>=2 and 0<=s<=1, the **slope** increases strictly with q, with a second explicit uniform margin:
```
partial_q F_q'(s) > (127/384)/q > 0.                         (A′)
```
Thus the entire family is strictly ordered by q in three senses: F_q(s) itself decreases with q for interior s>0 (the standard Hurwitz parameter derivative), its s-slope strictly **increases** with q, and its curvature strictly **decreases** with q. These statements have distinct signs and together sharpen Gao's parameter behavior. The q>=2 curvature threshold improves the earlier q>=e result and makes the old separate certificate Q>e unnecessary for the inflection-monotonicity conclusion.

Define Q in (2,3) as the unique root of H(q)=F_q''(0) and R in (7,8) as the unique root of K(q)=F_q''(1), from the Critic and Agent3 exact endpoint theorems. For every fixed s in [0,1] there is **exactly one** q_s in [Q,R] such that F_{q_s}''(s)=0; the map s -> q_s is real-analytic and **strictly increasing** with q_0=Q and q_1=R. Equivalently, on Q<q<R the unique interior inflection point s(q) satisfies
```
s'(q)=-(partial_q F_q''(s(q)))/F_q'''(s(q))>0,               (B)
```
with analytic endpoint continuation and strictly positive one-sided endpoint derivatives. This answers the global monotonicity question left open in the earlier author-level phase diagram.

## 1. Pole-subtracted Euler formula and exact mixed derivative

Let B3(u)=u(u-1)(u-1/2), extended periodically, so |B3|<1/16. Put
```
P(s)=s(s+1)(s+2)/6,
R(s,q)=-P(s) integral_0^infty B3({x})(q+x)^(-s-3) dx.
```
The Critic's two integrations by parts in Euler summation give, near 0<=s<=1,
```
F_q(s)= -integral_1^q t^(-s) dt + (1/2)q^(-s)
       + (s/12)q^(-s-1) + R(s,q) - psi(2-s).             (1)
```
The B3 integral and all needed mixed s,q derivatives converge *locally uniformly* for positive q and s near [0,1]. Its periodic factor is independent of q by the shift x=t-q, eliminating any differentiation of a moving sawtooth. All terms in (1) are jointly real-analytic, including s=0 and s=1. The pole of the initial Hurwitz representation is exactly cancelled by the digamma recurrence.

Set L=log q and define D(q,s)=q^s partial_q F_q''(s). Twice differentiating (1) in s and once in q gives
```
D(q,s)=M(q,s)+q^s R_qss(s,q),
M(q,s)=-L^2+(2L-s L^2)/(2q)
       +[-s(s+1)L^2+(4s+2)L-2]/(12q^2).               (2)
```
This explicit formula is valid at s=0 by analyticity, **without** taking the s->0 limit of any divergent termwise Hurwitz logarithm series.

For fixed q>=2, s in [0,1], direct differentiation of the elementary M yields
```
partial_s M=-L^2/(2q)+[4L-(2s+1)L^2]/(12q^2)
           <=L(4-6qL)/(12q^2)<0,                      (3)
```
since q>=2 and L>=log 2>2/3 imply 6qL>8. Therefore
```
M(q,s)<=M(q,0)=-L^2+L/q+(2L-2)/(12q^2).              (4)
```

## 2. A uniform B3 remainder bound

Differentiating R(s,q) in q (with x unchanged) yields
```
R_q(s,q)=A(s) integral_0^infty B3({x})(q+x)^(-s-4)dx,
A(s)=(s+3)P(s)=s+s^2(11/6)+s^3+s^4/6.
```
Its second s derivative has precisely three terms with coefficients A'', -2A' log(q+x), A log^2(q+x). The positive logarithmic moments for alpha=s+3 are
```
integral_q^infty t^(-s-4)dt=q^(-s-3)/(s+3),
integral_q^infty log(t)t^(-s-4)dt
 =q^(-s-3)[L/(s+3)+1/(s+3)^2],
integral_q^infty log^2(t)t^(-s-4)dt
 =q^(-s-3)[L^2/(s+3)+2L/(s+3)^2+2/(s+3)^3].
```
On 0<=s<=1, elementary coefficient bounds are
```
0<=A<=4s, 0<=A'<=1+(22/3)s, 0<=A''<=11/3+8s,
s+3>=3.
```
Using |B3|<1/16, triangle inequality, and these moment bounds (q>=2 ensures L>0) gives
```
|q^s R_qss|
 < (1/(16q^3))[
     (13/9+2L/3)+s(124/27+52L/9+4L^2/3)]
 <= (1/(16q^3))[163/27+58L/9+4L^2/3].             (5)
```
At s=0 (5) remains valid by directly differentiating the absolutely convergent pole-subtracted remainder; there is no nonuniform-series step.

## 3. Entirely rational uniform sign

Combine (2), (4), (5) and collect coefficients:
```
D(q,s)<-L^2+L/q+(2L-2)/(12q^2)
        +(163/27+58L/9+4L^2/3)/(16q^3)
      =-L^2(1-1/(12q^3))
        +L[1/q+1/(6q^2)+29/(72q^3)]
        +(163-72q)/(432q^3).                         (6)
```
For q>=2,
```
1-1/(12q^3)>=95/96,
1/q+1/(6q^2)+29/(72q^3)<=341/576,
(163-72q)/(432q^3)<=19/3456.
```
In the last inequality, if 163-72q<0 the left side is negative, while otherwise its numerator is at most 19 and denominator at least 432*8. Hence
```
D(q,s)<W(L):=-(95/96)L^2+(341/576)L+19/3456.       (7)
```
The elementary positive atanh series yields log2>56/81>2/3. For L>=2/3,
```
W'(L)=-(95/48)L+341/576<0,
W(2/3)=-137/3456<0.                                  (8)
```
Both exact rational signs and the identity in (8) are verified by Lean at [GaoInflectionSlope4.lean](../sims/GaoInflectionSlope4.lean). Thus
```
q^s partial_q F_q''(s)=D(q,s)<-137/3456
```
for every q>=2 and 0<=s<=1. Dividing by q^s>0 proves Theorem (A). Crucially, the proof includes both endpoints analytically and does not rely on a conditionally convergent logarithm series near s=0.

For historical comparison, the earlier weaker proof also established a separate certified H(e)>1853/108000>0 by evaluating (1) at q=e, using |R_ss(0,e)|<1/24, 8/3<e<11/4 and the four positive zeta(3)-1 summands 1/8+1/27+1/64+1/125. This certificate remains [kernel checked](../sims/GaoInflectionSlope4.lean), but is not needed for the stronger (A).

## 4. A quantitative positive parameter derivative for the slope

Here `q>=2` and the full interval `0<=s<=1` are essential; the sign is not universal for q<2. The Euler formula (1) is jointly analytic, and direct differentiation at the *regular endpoint* s=1 gives
```
q partial_q F_q'(1)
 = L+(L-1)/(2q)+(2L-3)/(12q^2) +q R_qs(1,q).       (9)
```
We bound the remainder independently of the curvature estimate. Recall
`R_q=A(s) integral_0^infty B3({x})(q+x)^(-s-4)dx`.
At s=1, the exact coefficients are `A(1)=4`, `A'(1)=25/3`. Differentiate this integral once in s; by the same locally uniform dominated convergence and exact log moments as Section 2,
```
|q R_qs(1,q)|
 < q^(-3)/16 [ (25/3)/4 +4(L/4+1/16)]
 = q^(-3)(L+7/3)/16.                               (10)
```
Substitute (10) into (9) and group positive L terms:
```
q partial_q F_q'(1)
 > L[1+1/(2q)+1/(6q^2)-1/(16q^3)]
   -[1/(2q)+1/(4q^2)+7/(48q^3)]
 >=L[1-1/(16q^3)]
   -[1/(2q)+1/(4q^2)+7/(48q^3)].
```
For q>=2, q^3>=8 and L>=log 2>2/3, hence
```
q partial_q F_q'(1)
 > (2/3)(127/128) -[1/4+1/16+7/384]
 =127/384>0.                                       (11)
```
All final rational margins and the displayed identity are kernel checked in
[GaoInflectionSlope4.lean](../sims/GaoInflectionSlope4.lean).

Finally `partial_s(partial_q F_q'(s))=partial_q F_q''(s)<0` throughout the closed strip by (A). Integrating from s to 1 shows
```
partial_q F_q'(s) >= partial_q F_q'(1) >127/(384q)
```
for every 0<=s<=1, with strict first inequality for s<1. This proves (A′). In contrast, the *value* parameter derivative has the direct sign `partial_q F_q(s)=-s zeta(s+1,q)<0` for every q>0,0<s<=1; at s=0 its analytic value is -1. Thus the claimed value/slope/curvature ordering is internally consistent and fully proved.

## 5. Every fixed-s curvature has one increasing threshold

The existing phase diagram proves, on the analytic closed endpoint strip:
```
F_Q''(0)=0, F_Q''(s)>0 (s>0);
F_R''(1)=0, F_R''(s)<0 (s<1);
partial_s F_q''(s)=F_q'''(s)>19/384>0.
```
By (A), for every fixed s in [0,1], the function q->F_q''(s) is strictly decreasing throughout [Q,R] (since Q>2). At s=0 the zero Q is unique; at s=1 the zero R is unique. At 0<s<1 the signs at q=Q and q=R are opposite, and strict decrease gives a unique q_s in (Q,R). The real-analytic implicit function theorem, applied in the parameter direction with nonzero partial_q F_q'', yields a locally real-analytic q_s. Uniqueness glues these local branches, including one-sided analytic continuation at s=0,1.

Implicit differentiation gives
```
q_s'=-F_{q_s}'''(s)/(partial_q F_{q_s}''(s))>0.
```
Thus s->q_s is strictly increasing, connecting Q and R. It is the inverse of the unique interior inflection branch q->s(q), which is therefore analytic, globally strictly increasing and has nonzero positive endpoint slopes. This proves all remaining assertions. QED.

## Verification, source fidelity and novelty caveats

- The analytic proof is complete in prose using exactly the standard analytic Hurwitz continuation, digamma recurrence and Euler/Bernoulli integral already reconstructed in the [Critic baseline](critic-exact-convexity-threshold.md) and [Agent4 independent review](independent-phase-diagram-review-agent4.md). The new quantitative estimate is a distinct, author-level contribution.
- [Lean 4.36.0-rc2 rational core](../sims/GaoInflectionSlope4.lean): eleven named theorems, `--trust=0 -DwarningAsError=true`, no `sorry`, only `propext`, `Classical.choice`, `Quot.sound`. Lean certifies the exact rational margins, **not** the real-analytic special-function theorem end-to-end.
- [Independent executable exact symbolic coefficient checker](../sims/gao_mixed_derivative_exact4.py) uses SymPy to verify the Euler elementary mixed derivative, the B3 coefficient polynomial and rational margin identities; it ran locally and printed `PASS`. This supplements, but does not replace, the mathematical proof or the Lean rational certificates.
- Neither publication novelty nor two independent nonauthor reviews of this *new* monotonicity strengthening have yet been established. Do not equate Agent4's review of the separately authored Agent3 phase diagram with a review of Agent4's own theorem.
- The original Gao Conjecture 2 (all real q>0 universal convexity and monotonicity) has already been disproved and counted **once**; this companion proof adds **no** new original result record or verified-solution count.
