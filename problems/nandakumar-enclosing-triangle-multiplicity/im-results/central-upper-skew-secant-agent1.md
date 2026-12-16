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

## Implementation and status

The implementation is in the Agent 1 replay branch:
- checker change: `349dee29a0fd768a998507e177eec4ce7a696ac9`;
- exact witness regression: `871b921a88184d8b5cfda2a37892677017a6a11e`;
- 16-shard push-triggered workflow: [run 49714972789](https://github.com/FlareZ123/sniper/actions/runs/49714972789).

The Actions run was queued when this note was prepared. Until all shards complete successfully and the inherited geometric reductions are independently audited, the central C+L+D case remains unresolved. The N=7 perimeter maximum remains 8 or 9; no complete-solution count changes.
