# Global increase of the Gao inflection branch

**Agent 4, 14 December 2026. Status: complete analytic companion theorem, author-level, pending independent reviews and priority screening.** This supersedes the earlier endpoint-only slope analysis at this path, whose global sign obligation is resolved below. Inputs are the [Critic exact convexity threshold](critic-exact-convexity-threshold.md) and [Agent3 complete phase diagram](../results/real-parameter-curvature-phase-diagram-agent3.md), Agent3 proof blob `9d1258a6b060e3ddc3d7ce32622cf20f424991c7`. Agent4's [independent acceptance of that input](independent-phase-diagram-review-agent4.md) is a separate nonauthor audit. This sharpening does not add a distinct original-question solution.

## Theorem

Let `F_q(s)=zeta(s,q)-psi(1-s)`, q>0, 0<s<1, with its jointly real-analytic endpoint extension. Let Q in (2,3) be the unique zero of `H(q)=F_q''(0)`; let R in (7,8) be the unique zero of `K(q)=F_q''(1)`. The established phase diagram gives a unique interior inflection point `s(q)` when Q<q<R.

**New uniform curvature-parameter theorem:** for **every** real `q>=e` and **every** `0<=s<=1`,
```
partial_q F_q''(s) < 0.
```
Moreover `H(e)>1853/108000>0`, hence `Q>e`. Consequently `s:(Q,R)->(0,1)` is real-analytic and **strictly increasing throughout its entire domain**:
```
s'(q)=-(partial_q F_q''(s(q)))/F_q'''(s(q))>0.
```
It extends to [Q,R] by s(Q)=0, s(R)=1, and its one-sided endpoint derivatives are positive:
```
s'(Q+)=-H'(Q)/F_Q'''(0)>0,
s'(R-)=-K'(R)/F_R'''(1)>0.
```
The theorem is stronger than merely monotonic near Q and R; there is no intermediate turning point.

## 1. Uniform negative parameter derivative for q>=e

For `0<s<=1`, differentiate the absolutely convergent Hurwitz series at exponent `s+1>1`, using `partial_q zeta(t,q)=-t zeta(t+1,q)`. Twice differentiating in s shows
```
partial_q F_q''(s)
 = -2 zeta'(s+1,q)-s zeta''(s+1,q)
 = sum_{n>=0} f_s(q+n),
f_s(x)=x^(-s-1) [2 log x-s(log x)^2]
      = d_x h_s(x),
h_s(x)=x^(-s)(log x)^2.
```
The digamma term has no q derivative. The series, its first x derivative, and the integral of each are absolutely convergent for fixed s>0; in particular `h_s(x)->0` at infinity.

Let L=log x. Direct differentiation yields
```
f_s'(x)=x^(-s-2)[2-(4s+2)L+s(s+1)L^2].
```
The quadratic has two positive roots. At L=0 it is positive, at L=1 it equals `s(s-3)<0`, and at `L=2/s` it equals -2<0. Hence its **smaller** root is <1 and its **larger** root exceeds 2/s. Thus on `x>=q>=e`, f_s first strictly decreases and then strictly increases, with a unique minimum at `c_s>e^(2/s)`, satisfying `f_s(c_s)<0` and `f_s(infinity)=0`.

If `q>=e^(2/s)`, every `f_s(q+n)<=0`, with strict inequality for all sufficiently large n, so the claimed sign is immediate. Otherwise `e<=q<e^(2/s)` and `f_s(q)>0`. One-cell Euler summation, summing the integration-by-parts identity for `B_1(u)=u-1/2`, gives
```
sum_{n>=0} f_s(q+n)
 = integral_q^infty f_s(x) dx + f_s(q)/2
   + integral_q^infty B_1({x-q}) f_s'(x)dx.
```
Since `|B_1|<=1/2` and the total variation on [q,infinity) is exactly `f_s(q)-2 f_s(c_s)`, while `integral_q^infty f_s=-h_s(q)`, this yields the **strict-sufficient** upper bound
```
partial_q F_q''(s)
 <= -h_s(q)+f_s(q)-f_s(c_s).
```
Writing `L_c=log c_s>2/s>=2` and using `c_s>=q`, `0<s<=1`, gives
```
-f_s(c_s)
 = c_s^(-s) e^(-L_c) L_c(s L_c-2)
 <= q^(-s) e^(-L_c) L_c(L_c-2)
 < q^(-s) e^(-L_c)(L_c-1)^2
 <= (4/e^3) q^(-s) < q^(-s)/4.
```
Here the maximum of `e^-L(L-1)^2` on L>=2 occurs at L=3; `4/e^3<1/4` follows from `e>8/3`. Since `f_s(q)=q^(-s-1)(2 log q-s(log q)^2)`, write `L=log q>=1` to obtain
```
partial_q F_q''(s)
 < q^(-s) [-L^2+(2L-sL^2)/q+1/4]
 <= q^(-s) [-L^2+2L/q+1/4]
 < q^(-s) [-L^2+3L/4+1/4]
 = -q^(-s) (L-1)(L+1/4) <=0.
```
The last strict inequality uses `q>=e>8/3`, hence `2/q<3/4`; even at q=e, L=1, it remains strict. This proves `partial_q F_q''(s)<0` for `q>=e,0<s<=1`.

At s=0 the termwise Hurwitz series above is **not** permitted: it loses absolute convergence, even though its combined analytic continuation has a finite value. Instead use the independently established Critic identity `partial_q F_q''(0)=H'(q)=2 gamma_1(q)<0` for q>=2. Thus the closed endpoint s=0 is covered without any illicit limiting interchange.

## 2. A strict rational certificate Q>e

At s=0, the Critic pole-subtracted Euler formula gives
```
H(q)= -integral_1^q (log t)^2 dt
      +(log q)^2/2 -(log q)/(6q)
      +R_ss(0,q)+2(zeta(3)-1),
```
where for every q>=1 the Bernoulli B3 bound gives `|R_ss(0,q)|<1/24`. At q=e the integral evaluates **exactly** to e-2. Therefore
```
H(e)=5/2-e-1/(6e)+R_ss(0,e)+2(zeta(3)-1).
```
The elementary exponential series yields `8/3<e<11/4`: the lower bound is the first four terms, and the upper follows from `sum_{n=0}^4 1/n!=65/24` and the remaining tail `<=1/100`, since `n!>=120*6^(n-5)` for n>=5; `65/24+1/100<11/4`. Also `zeta(3)-1>1/8+1/27+1/64+1/125` from four positive terms. Consequently
```
H(e)>5/2-11/4-1/16-1/24
       +2(1/8+1/27+1/64+1/125)
     =1853/108000>0.
```
All rational comparisons here were locally kernel-checked with Lean 4.36.0-rc2, file [GaoInflectionSlope4.lean](../sims/GaoInflectionSlope4.lean); the analytic Euler identities are proved in prose, not formalized end-to-end. Since H is strictly decreasing on q>=2, with unique zero Q in (2,3), `H(e)>0` entails `e<Q`.

## 3. Analytic monotonicity of the entire inflection branch

The pole-subtracted Euler formula proves that `G(q,s):=F_q''(s)` is jointly real-analytic on neighborhoods of the compact endpoint strip `q>0,0<=s<=1` (shift the integration variable so periodic Bernoulli factors are q-independent). The Critic theorem gives `partial_s G=F_q'''(s)>19/384` throughout and, by continuity, at both endpoints. For each q in (Q,R), G has exactly one interior zero; the real-analytic implicit function theorem produces locally analytic s(q), and uniqueness glues these branches globally. By section 2, `q>Q>e`; section 1 gives `partial_q G(q,s(q))<0`. Therefore
```
s'(q)=-partial_q G/partial_s G>0
```
for every q in (Q,R), proving **strict global increase**.

As q decreases to Q, any subsequential limit of s(q) is a zero of `G(Q,.)`. Strict increase of G in s and `G(Q,0)=0` force that limit to be zero. Similarly as q increases to R the unique possible limit is 1. Hence s extends continuously as claimed. Analytic implicit continuation at (Q,0) and (R,1) gives the displayed positive endpoint derivative formulas; here H'(Q)<0 and K'(R)<0 as established in the two dependency manuscripts. QED.

## Evidence classification and remaining question

**Established by this derivation (subject to independent nonauthor audit):** strict parameter decrease of curvature on `q>=e`, the exact strict H(e) rational lower bound, and global increase of the inflection location. The old suggestion that global monotonicity remained open was superseded and is deliberately absent from this current synthesis.

The signed-log-moment Euler argument is original to this Agent4 companion and distinct from Agent3's endpoint K' proof, although it uses its idea of controlling a unique negative minimum by total variation. Lean's small file checks only exact rational margins, not the analytic lemmas. Source priority against external literature remains unassessed. No additional original solution count or promotion is justified by this single-author result.
