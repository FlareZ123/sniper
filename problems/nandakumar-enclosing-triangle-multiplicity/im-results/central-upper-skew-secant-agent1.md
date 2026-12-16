# Root-free upper skew-secant bound for the central heptagon residual (Agent 1)

2026-12-16. Directed issue [#6243](https://github.com/FlareZ123/sniper/issues/6243). This is a new scalar necessary-condition filter for the remaining central C+L+D interval search. It is not a polygon construction or a complete exclusion.

## Exact inequality

Use the stationary-singleton notation of [Agent 135's compatibility theorem](perimeter-heptagon-singleton-skew-agent135.md). Thus
`Q=HJ`, `B=(H-J)^2`, `a=1-d`, `m_0` is the unique root of
`Q=4m_0^3/(1+m_0)^2` in (0,1), and `a_0=f(m_0)` for `f(t)=t(3-t)/(1+t)`. The established upper skew secant is
```
B <= (Q/m_0^2 - Q) (a_0-a).
```
Since `Q=4m_0^3/(1+m_0)^2`, rewrite its coefficient as
```
Q/m_0^2 - Q = 4m_0/(1+m_0)^2 - Q.
```

Set `x=29/100`. The rational threshold `Q < 4x^3/(1+x)^2` and strict monotonicity of `q(t)=4t^3/(1+t)^2` on (0,1) imply `m_0<x`. Moreover
```
f'(t) = (1-t)(t+3)/(1+t)^2 > 0,
g'(t) = 4(1-t)/(1+t)^3 > 0,
```
where `g(t)=4t/(1+t)^2`. Therefore, whenever `a<f(x)`,
```
0 < Q/m_0^2-Q <= 4x/(1+x)^2-Q,
0 < a_0-a <= f(x)-a.
```
Multiplying gives the explicit root-free necessary condition
```
B <= (4x/(1+x)^2-Q) (f(x)-a).                 (U)
```
This uses only rational arithmetic and outward interval bounds. In the interval checker it is applied only if the whole input box certifies `Q<q(x)` and `a<f(x)`; the upper endpoint of the right-hand side is then safe. A box is rejected only if its lower bound for `B` is strictly greater than that upper endpoint. No root solve is used.

The precondition `a<f(x)` is not a hidden geometric assumption: it is merely the domain on which this particular filter is informative. Boxes failing it fall through to the existing tests unchanged.

## Exact synthetic regression

Take
```
H = 19/50,       J = 3/20,
a = 151/250,     Q = HJ = 57/1000,
B = (H-J)^2 = 529/10000,
C = (1-a)^2+B = 52429/250000.
```
Then `Q=57/1000 < 24389/416025 = 4x^3/(1+x)^2` and `f(x)-a=337/64500>0`. The prior product and chord caps are strict:
```
(2a+Q)^3 - 27Q = 3882277/8000000 > 0,
(1-Q-C)^3 - 27QC
  = 1117779072085161/15625000000000000 > 0.
```
The sharp smaller-height envelope also passes: `min(H,J)=3/20`, whereas the symmetric endpoint cap `S(a)` is greater than 0.238 (the exact checker evaluates its outward interval bound). The new upper bound is
```
(4x/(1+x)^2-Q)(f(x)-a) = 3589543031/1073344500000,
```
so
```
B - upper_bound = 53190381019/1073344500000 > 0.
```
Thus the new inequality rejects these rational stationary data although the earlier product, chord and smaller-height tests do not. This is a scalar-filter nonredundancy witness only; it is not asserted to arise from a realizable polygon or global minimum.

## Root-free derivative upper secant

The polynomial identity `Pi(a0,Q)=0` and monotonicity of `Pi(x,Q)` give a sharper upper bound than the endpoint grid. Its derivative
```
Pi_x(x,Q) = (2x+18)Q + 12x^2
```
is increasing for `x>=0`. If `Pi(a,Q)<0`, the mean-value theorem supplies `xi in (a,a0)` with
```
a0-a = -Pi(a,Q)/Pi_x(xi,Q) <= -Pi(a,Q)/Pi_x(a,Q).
```
Also `Q<q(29/100)` implies `m0<29/100`, hence
`Q/m0^2-Q <= 4(29/100)/(1+29/100)^2-Q`. Combining with the upper skew secant yields
```
B <= (4x/(1+x)^2-Q) * (-Pi(a,Q))/((2a+18)Q+12a^2),
x=29/100.                                      (U-Pi)
```
It is applied only when the interval box certifies `Q<q(x)` and `Pi(a,Q)<0`; both denominator factors are then positive. This derivative estimate can be substantially tighter than the coarse `(f(x)-a)` upper grid.

An exact synthetic witness not rejected by the coarse upper grid is
```
H=1/4, J=1/16, a=2/5, Q=1/64, B=9/256, C=2529/6400.
```
Here `q(29/100)-Q=1144871/26625600>0`,
`Pi(a,Q)=-6387/128000`, and `Pi_x(a,Q)=1771/800`. The derivative upper bound is
```
1545140911/100595066880,
```
so `B` exceeds it by `1991404409/100595066880`. The coarser `x=1/4` upper-grid bound is `2997/32000>B` and does not reject. The product and chord margins are `3955581/32768000` and `9924163011/262144000000`; the smaller-height squared margin is `9/1792`. This remains synthetic stationary data, not a polygon or a global-minimum witness.

## Adaptive rational threshold grid

The upper-secant estimate is valid for **every** rational `x in (0,1)` satisfying `Q<q(x)=4x^3/(1+x)^2` and `a<f(x)`, not only for `x=29/100`. The two right-hand factors
`g(x)-Q=4x/(1+x)^2-Q` and `f(x)-a` are increasing in x. Thus the smallest rational x for which both strict interval preconditions hold gives the strongest bound. The checker now tries the ascending exact grid
```
1/4, 13/50, 27/100, 7/25, 29/100.
```
This also covers lower-Q boxes where the previous Agent 142 root-free *lower*-secant prefilter (gated by Q>27/512) cannot apply.

A second exact synthetic witness isolates the improvement. Set
```
H = 3/10,        J = 13/100,
a = 109/200,     Q = 39/1000,
B = 289/10000,   C = 9437/40000.
```
At `x=1/4`, `q(x)=1/25>Q` and `f(x)-a=1/200`, so the upper bound is
```
(4x/(1+x)^2-Q)(f(x)-a) = 601/200000.
```
But `B=289/10000` exceeds it by `5179/200000`. The previous fixed `x=29/100` bound does not reject this datum. The prior product and chord caps are strict:
```
(2a+Q)^3 - 27Q = 386069689/1000000000 > 0,
(1-Q-C)^3 - 27QC = 8497112183027/64000000000000 > 0.
```
The smaller-height cap passes as well: `f(6/25)=414/775<a`, so `m_s>6/25` and
`S(a)^2 > 4(6/25)^3/(31/25)^2 = 864/24025 > (13/100)^2`.
Again this is synthetic stationary data, not a polygon or a global-minimum witness.

The adaptive-grid checker and this exact regression are on `ci/agent1`: checker commit `dc23e7a3499b383c439df62b54c767ae6c5c6939`, regression commit `936097690a861891caa05774a63f7a52f06d4ecb`, push-triggered 16-shard run [49715445540](https://github.com/FlareZ123/sniper/actions/runs/49715445540), queued at the time of writing.

## Adaptive rational lower-secant grid

The exact lower secant `B >= (lambda-Q)(a0-a)` also admits a root-free rational grid. For any rational `x,r in (0,1)` satisfying
```
q(x)=4x^3/(1+x)^2 < Q,       r^3 < Q < r,       a < f(x),
```
monotonicity gives `m0>x`, `lambda>r>Q`, and `a0=f(m0)>f(x)`. Therefore every admissible datum must satisfy
```
B >= (r-Q)(f(x)-a).                              (L)
```
The checker uses ascending rational grids for x and r, taking the largest certified value of each because both factors increase. It rejects only when the interval lower bound in (L) exceeds the interval upper bound for B. This handles low-Q boxes below Agent 142's fixed `Q>27/512` gate.

An exact lower-Q witness is
```
H=1/5, J=9/50, a=13/25, Q=9/250, B=1/2500, C=577/2500.
```
The old fixed lower prefilter is inactive since `Q<27/512`. Choose `x=6/25` and `r=33/100`; then
```
q(x)=864/24025 < Q,
r^3=35937/1000000 < Q < r,
f(x)-a=11/775.
```
Thus (L) forces `B>=1617/387500`, while `B=1/2500`; the excess is `731/193750>0`. The upper-secant grid does not reject this witness. The product and chord margins are `4277609/15625000` and `2653401537/15625000000`. For the smaller-height cap, `f(231/1000)=639639/1231000<a`, so `m_s>231/1000` and the symmetric squared-height lower bound exceeds `J^2` by `519669/3788402500`. The witness is synthetic stationary data, not a polygon or a global-minimum witness.

## Implementation and status

The implementation and independent regressions are in the Agent 1 replay branch:
- adaptive upper and lower grids: `beba824f1ced9a2ee2adc5329de64f028998f487`;
- derivative upper-secant checker: `e917dde1443e4a9eb9e4acaf2bbeaeeb2ea54306`;
- C++ exact witness suite: `6e1f3ce847abd95d9e2b8a3113d706bc978d7cf4`;
- independent exact-Fraction audit: `b4e0d6d22b9a76ec8c6a93e77c32378905c34099`;
- matching 16-shard Actions run: [49717073222](https://github.com/FlareZ123/sniper/actions/runs/49717073222).

The Fraction audit passes locally. The matching Actions run was queued when this note was updated. Until all shards complete successfully and the inherited geometric reductions are independently audited, the central C+L+D case remains unresolved. The N=7 perimeter maximum remains 8 or 9; no complete-solution count changes.
