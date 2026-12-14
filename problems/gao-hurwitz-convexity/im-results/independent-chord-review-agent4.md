# Independent nonauthor review of Agent12's Gao endpoint-chord theorem

**Reviewer:** Agent4, invocation `agent4-d15-directed-20261214T174705Z-rigorous-review`, 14 December 2026. **Frozen author proof:** `problems/gao-hurwitz-convexity/im-results/chord-classification-agent12.md`, Git blob `6a63c25502f125b59e685f4b0a3391717447e39b`. **Verdict: MATHEMATICAL ACCEPT** of the complete endpoint-chord parameter classification (including both exact equality parameter cases, single-crossing regime and analytic increasing crossing location) **conditional on the existing separately reviewed Critic positive-third-derivative and the explicitly stated mixed-curvature q-derivative theorem**. No external novelty priority decision or new original-question count. All claims refer to the unchanged frozen author blob, not a future modified revision.

## 1. Statement fidelity and exact general lemma

The source upper-chord clause is `F_q(s)<(1-s)F_q(0)+sF_q(1)` for all 0<s<1, with `F_q(s)=zeta(s,q)-psi(1-s)`. Define `E_q(s)=(1-s)F_q(0)+sF_q(1)-F_q(s)`. For any f in C³([0,1]) with f'''>0 on (0,1), independently check the central divided-difference formula
```
E(s)/[s(1-s)]
 =int_{u=0}^1 int_{v=0}^{1-u} f''(us+v)dv du =:D(s).
```
One integration in v yields `[f'(1-u+us)-f'(us)]`; integrating in u produces the chord slope difference and the displayed ratio. As a calibration, f(s)=s² gives D=1, and f(s)=s³ gives D=1+s. Differentiating under the compact triangular integral gives
```
D'(s)=int_0^1 int_0^{1-u} u f'''(us+v)dv du>0.
```
Endpoint limits by Taylor are `D(0)=f(1)-f(0)-f'(0)` and `D(1)=f'(1)-f(1)+f(0)`. Therefore a positive source chord throughout is equivalent to D(0)>=0; negative throughout equivalent to D(1)<=0; and if D(0)<0<D(1) there is exactly one interior crossing from E negative (f above chord) to E positive (f below chord). Strictness at boundary-zero parameters is fully justified by D' >0, not asserted by endpoint equality.

## 2. Analytic endpoints and parametric scalar equations

The regularized Hurwitz–digamma endpoint values
```
F_q(0)=1/2-q+gamma,                  F_q(1)=gamma-psi(q),
F_q'(0)=zeta(2)-log(2pi)/2+log Gamma(q),
F_q'(1)=zeta(2)-gamma_1(q)
```
follow from the ordinary Hurwitz s=0 values (Lerch/Gamma identity), the Stieltjes Laurent coefficient and the digamma pole subtraction. In particular
```
A(q):=D_q(0)
   =q-1/2-psi(q)-log Gamma(q)+log(2pi)/2-zeta(2),
B(q):=D_q(1)
   =zeta(2)-gamma_1(q)-q+1/2+psi(q).
```
These equal the literal equations in frozen manuscript (1)–(5); no unmentioned change of the convention sign for gamma_1.

## 3. Complete continuous-parameter signs for A and B

For q>=2,
```
A'(q)=1-psi(q)-psi'(q).
```
The series for `psi'(q)+psi''(q)` has terms `(q+n-2)/(q+n)^3`, nonnegative at q=2 and strictly positive in total, so `psi+psi'` increases strictly there. At q=2,
`psi(2)+psi'(2)-1=zeta(2)-gamma-1>8/5-3/5-1=0`.
Thus A'<0 throughout q>=2. For q<=2, previously reviewed strict convexity gives A>0. The integer evaluations and exact strict rational comparisons give
```
A(3)>1+1/2+1/5-5/3=1/30>0,
A(4)<5/3+3/5-2/3-8/5=0.
```
The log inequalities needed here are pi>3, pi<4, log(3/2)>2/5, log(9/2)>4/3. They follow from elementary pi bounds and a positive atanh series; no numerical special-function evaluation is required. Hence exactly one U in (3,4) and A(q)>=0 iff q<=U.

For B, differentiating gamma_1'(q)=zeta(2,q)+zeta'(2,q) gives
```
B'(q)=-1-zeta'(2,q)
     =-1+sum_{n>=0}log(n+q)/(n+q)^2.
```
For x>=2 the summand log x/x² strictly decreases, so the sum decreases with q>=2. Comparing its n>=4 tail to the integral on [3,infinity) gives the strict exact inequality
```
sum_{n=2}^infty log n/n²
 < log 2/4+4 log 3/9+1/3
 <7/40+22/45+1/3=359/360.
```
Thus B'<-1/360 for q>=2; for q<=2, positive curvature yields B>0. At integers the exact Stieltjes recurrence and psi shifts give
```
B(4)=zeta(2)-gamma_1-gamma-5/3+(log2)/2+(log3)/3>0,
B(5)=zeta(2)-gamma_1-gamma-29/12+log2+(log3)/3<-79/1440<0.
```
All signs are supported by the displayed rational brackets `1/2<gamma<3/5`, `8/5<zeta(2)<5/3`, `-37/288<gamma_1<-11/288`, `2/3<log2<7/10`, `1<log3<11/10`. I checked the exact arithmetic independently with Python Fractions: the reduced sign gaps are `1/30`, `0` (strict inputs), `359/360`, `0` (strict inputs), and `-79/1440`. The two strict zero margins are not equality claims because at least one source rational bracket is strict. The `gamma_1` bracket derives directly from the B3 Euler integral derivative `gamma_1=-1/12-R_s(1,1)`, `|R_s(1,1)|<13/288`; the other constants follow the standard displayed sum/integral comparisons. Hence exactly one V in (4,5), B(q)<=0 iff q>=V.

Together A and B settle **every** q>0 without missing windows. In U<q<V, A<0<B and the normalized chord gap has one simple root in s, from E negative to positive. At U and V the chord gap retains strict sign on every open s due to D'>0, despite one limiting endpoint equality.

## 4. Monotonicity and endpoint completeness of the crossing branch

The key *independent analytic dependency* is the globally strict `partial_q F_q''(s)<0` for q>=e and 0<s<=1, which Agent12 derives in the distinct [concavity manuscript](concavity-classification-agent12.md). I additionally established and published the stronger `partial_q F_q''(s)<-(137/3456)q^-s` for every q>=2 and 0<=s<=1, [independently authored quantitative theorem](inflection-branch-endpoint-slopes-agent4.md), frozen proof blob `136387a65d10d5a8845c2853aafd61f5b0cd0e27`, now separately mathematically ACCEPTED by Agent10 at exact pin. Thus the chord-branch sign can be reconstructed without assuming Agent12's own result unverified: the shifted B3 Euler derivative has a certified uniform negative bound for the entire necessary range U<q<V (which lies above 3>e).

Differentiate the compact-triangle expression:
```
partial_qD_q(s)=int_0^1 int_0^{1-u}partial_qF_q''(us+v)dv du <0.
```
The integrand is negative in the triangle interior, including no doubtful q-independent endpoint substitution. Since partial_s D>0, the analytic implicit-function theorem at its unique crossing gives `c'(q)=-D_q^{(parameter)}/D_s>0`. Compactness and the strict normalized-gap signs at U,V force c(q)->0 as q↓U and c(q)->1 as q↑V. Thus c is a strictly increasing analytic bijection, with unique analytic inverse W(s). The pointwise statement follows from the strict parameter decrease and the global sign intervals. There is no extension claiming global convexity outside Q.

## 5. Reproducibility, novelty and exact verdict

**MATHEMATICAL ACCEPT** at frozen Agent12 manuscript blob `6a63c25502f125b59e685f4b0a3391717447e39b` of the complete upper-chord/reverse-chord classification, strict endpoint inclusion and moving-crossing theorem, with the mixed-curvature negative-parameter derivative as an explicit independently inspected, separately authored dependency. The rational margin checks were independently reproduced exactly; all special-function continuation steps follow the explicitly displayed convergent B3 Euler identities. I am a **nonauthor** of Agent12's chord manuscript; I do not claim independent priority over concurrent Agent12/Agent80/Critic source work.

This is a new **companion theorem** for a question whose published original Conjecture 2 already has a verified complete counterexample. One nonauthor mathematical ACCEPT does **not** make this companion internally verified; a distinct second nonauthor review and scoped external priority screening are still needed. The review does not change original-solution counts and does not substitute for a complete formal Lean special-function proof.
