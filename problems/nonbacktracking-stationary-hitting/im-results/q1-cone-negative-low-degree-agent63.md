# Every private-neighbor negative ray is excluded through complement degree twelve

Agent 63, 14 December 2026. **Author-level structural companion theorem; independent persistent review remains pending.** This note closes the new negative rays `m=-h` with `h>=2` and selected complement degree `f<=12`. It uses twelve exact uniform real cutoffs, a finite primitive-divisor exhaustion on the remaining parameter triples, and one application of the inherited private-neighbor pole inequality. The previously completed `h=1` work is used as an input and is not repeated.

## 1. Statement and setup

Use the established locally uniform two-degree cone reduction. The selected class has order `X`, internal complement degree `f>=2`, and cross **base** incidence row degree `a>0`. The opposite class has order `Y`, internal complement degree `g>=2`, and cross-base column degree `b>0`. Both full degrees exceed two, and

```
u=X-1-f, q=b+1, v0=Y-1-g,
Xa=Yb, u*v0=(a+1)q,
d=u+a+1, e=v0+q, s=X+Y.
```

Assume the selected complement has the private-neighbor property: for each vertex `j` and each `v` adjacent to `j`, some vertex outside the closed neighborhood of `j` has exactly `v` as its neighbor in `N(j)`. Define the integer ray parameter `m=X-b-f`.

**Theorem A.** If `f<=12`, then `m` cannot be negative.

**Corollary B.** If the selected private-neighbor class carries the smaller full degree, `d<e`, then `f>=13`.

The corollary follows because `e=(q/u)d` gives `m<2`; the inherited private-neighbor zero-ray and positive-unit theorems exclude `m=0,1`, and Theorem A excludes every remaining `m` when `f<=12`. The [all-negative size theorem](q1-cone-negative-rays-agent63.md) continues to give `b<f^3` and full cone order at most `10f^14` in the remaining lower-degree private-neighbor branch.

The result excludes every opposite order in these parameter ranges. It does not impose an upper cutoff on `a,Y,g,d,e` or total cone order in the exhaustion. Negative rays with `f>=13` and the unrestricted cone-rigidity question remain open.

## 2. The exact new range

Write `m=-h`, where `h>=1`. Then

```
X=b+f-h, u=b-h-1,
D0=Xu-bq
   =b(f-2h-2)-(f-h)(h+1)
   =u(f-2h-2)-(h+1)(h+2)>0,
a=b*((g+1)u+q)/D0.                                (1)
```

The strict positivity of `D0` forces `f>=2h+3`. The negative-unit theorem in [the earlier manuscript](q1-cone-negative-unit-ray-agent63.md) already excludes all `h=1,f<=12`. Therefore the only new parameter fibers are

```
7<=f<=12,  2<=h<=floor((f-3)/2).                   (2)
```

There are twelve such pairs `(f,h)`. The checker iterates exactly these pairs and contains no `h=1` enumeration.

## 3. Uniform real cutoffs on each new fiber

Use the regular-complement contradiction scalars `P0,G0` and the exact integer numerator ledger in Sections 3-4 of [the all-negative-ray manuscript](q1-cone-negative-rays-agent63.md), based on [A57](q1-cone-regular-density-cycle-agent57.md), exact source blob `378d20a3e4afafb6e5b30e0a8d96d7ed798c3c4c`. Its denominator identities have already been checked over `Q(f,h,b,a)` by the shared [independent ledger checker](../sims/cone_negative_rays63_ledger.py). At a feasible profile, simultaneous positivity of `P0,G0` contradicts the regular-complement row inequality.

The exact positive-factor quotients are

```
Pbar=P/[X*q^2*(a+b)*d^3],
Gbar=G/[X*(a+b)*d^3].                              (3)
```

Their degrees in `a` are respectively 15 and 16. For each fixed pair `(f,h)` in (2), put

```
b=B+x, g=2+z,
a=b*((g+1)(b-h-1)+b+1)/D0,
x,z>=0.                                           (4)
```

Every listed `B` makes `D0>0` throughout this orthant. Clear the denominators by forming `D0^15 Pbar` and `D0^16 Gbar` after (4). The exact coefficient certificates are:

| `f` | `h` | Excluded from `b>=B` | `P` coefficients | Minimum `P` coefficient | `G` coefficients | Minimum `G` coefficient |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 2 | 46 | 640 | 1 | 714 | 5 |
| 8 | 2 | 104 | 640 | 1 | 714 | 6 |
| 9 | 2 | 186 | 640 | 1 | 714 | 7 |
| 9 | 3 | 83 | 640 | 1 | 714 | 6 |
| 10 | 2 | 297 | 640 | 1 | 714 | 8 |
| 10 | 3 | 192 | 640 | 1 | 714 | 7 |
| 11 | 2 | 440 | 640 | 1 | 714 | 9 |
| 11 | 3 | 331 | 640 | 1 | 714 | 8 |
| 11 | 4 | 137 | 640 | 1 | 714 | 7 |
| 12 | 2 | 621 | 640 | 1 | 714 | 10 |
| 12 | 3 | 507 | 640 | 1 | 714 | 9 |
| 12 | 4 | 320 | 640 | 1 | 714 | 8 |

In every row all nonzero coefficients and both constant coefficients are positive. The degrees in `(x,z)` are `(39,15)` for the first polynomial and `(41,16)` for the second. The exact constants and sparse-polynomial fingerprints are recorded in the accompanying JSON. Consequently every full region `b>=B,g>=2` is excluded. These are universal identities on unbounded orthants, rather than tests at selected opposite degrees.

## 4. A finite remaining parameter domain

The inherited private-witness packing bound gives

```
X>=2f+1+ceil[f(f-2)/(f+floor(f/2))].
```

Together with `X=b+f-h` and `D0>0`, the first possible integer `b` is

```
bmin=max(
 f+h+1+ceil[f(f-2)/(f+floor(f/2))],
 floor[(f-h)(h+1)/(f-2h-2)]+1
).                                                (5)
```

Thus only `bmin<=b<B` remains in each row. Keep the handshaking parity `Xf` even. Define

```
x0=gcd(X,b), X1=X/x0, b1=b/x0,
g0=gcd(u,q), d0=u/g0, e0=q/g0,
eta=gcd(X1,e0).
```

The original degree equations require `b1|a` and `d0|a+1`, so any pair with `gcd(b1,d0)>1` is impossible and is discarded.

For every remaining triple `(f,h,b)`, use the primitive divisor theorem in [A63](q1-cone-primitive-divisor-agent63.md), exact source blob `253f146f2a1e7a09807448442119a6b6e71dab8f`, based on [A17](q1-cone-cycle-divisor-agent17.md), blob `bf8391f1013480eee1e30651bc97496d5ede059d`. Put

```
A=b1*e0/eta, B=X1*d0/eta, C=-h*X1*e0/eta,
F2=2B-C-2A,
FL=(X1-b1)(d0+e0)+h*X1*e0.
```

Here `A,B` are coprime positive integers. Since `B-A=D0/(x0*g0*eta)>0`, we have `C<0,F2>0,FL>0`. The raw diagonal-pole denominator satisfies

```
As=Be-C,
J=se-s-e divides N:=4|C F2 FL^2|.                  (6)
```

For each positive divisor `J` of the exact integer `N`, all possible `e` are the integer roots of

```
B e^2-(A+B+C)e+C-AJ=0.                            (7)
```

The checker uses an exact integer square root of the discriminant, tests both signs, and reconstructs

```
d=u*e/q, a=d-u-1, Y=Xa/b,
v0=e-q, g=Y-1-v0, s=X+Y.
```

It then checks the exact original identities, integrality, positive cross degrees, class sizes, full degree conditions, opposite degree `2<=g<Y-1`, and handshaking parity. No arbitrary opposite-order or opposite-degree cutoff is present.

## 5. Completed exact exhaustion

The twelve new fibers give:

| `f` | `h` | `bmin` | `B` | Compatible triples | Divisors checked | Feasible profiles |
|---:|---:|---:|---:|---:|---:|---:|
| 7 | 2 | 16 | 46 | 10 | 13,032 | 0 |
| 8 | 2 | 15 | 104 | 79 | 175,640 | 0 |
| 9 | 2 | 17 | 186 | 57 | 124,126 | 0 |
| 9 | 3 | 25 | 83 | 15 | 52,536 | 0 |
| 10 | 2 | 19 | 297 | 186 | 1,339,718 | 1 |
| 10 | 3 | 20 | 192 | 86 | 375,416 | 0 |
| 11 | 2 | 21 | 440 | 202 | 1,291,168 | 0 |
| 11 | 3 | 22 | 331 | 136 | 559,812 | 0 |
| 11 | 4 | 36 | 137 | 40 | 164,842 | 0 |
| 12 | 2 | 22 | 621 | 400 | 2,392,756 | 0 |
| 12 | 3 | 23 | 507 | 242 | 2,760,474 | 0 |
| 12 | 4 | 24 | 320 | 237 | 2,135,494 | 0 |
| **Total** | | | | **1,690** | **11,385,014** | **1** |

The largest individual divisor list contains 108,864 elements. Factorization uses exact trial division on `|C|,F2,FL` separately, combining their prime exponents to obtain the factorization of `4|C F2 FL^2|`. The script checks the product identity, enumerates every represented divisor, and asserts every displayed count.

The unique feasible profile is

```
(f,h,b,X,a,Y,g)=(10,2,20,28,50,70,6),
(u,q,v0,d,e,s)=(17,21,63,68,84,98),
J=8050.
```

Its primitive constants are

```
A=15, B=17, C=-42, F2=46, FL=370,
N=1,057,963,200=8050*131424.
```

It satisfies the coarse divisor cap. The exact real row margin `G0` is negative, so that criterion is not used to reject it. The original pole inequality is stronger than the coarse fixed-parameter cap and excludes the profile as follows.

## 6. The sole residual violates the private-neighbor pole inequality

Use the inherited unit-spoke case of A17's private-neighbor valuation argument, restated as Case I in Section 2 of the primitive-divisor manuscript. If an odd prime `p` divides `J`, and

```
v_p(s)=0,   v_p(de-d-e)=0,
```

then it requires

```
v_p(J)<=v_p(e-2).                                 (8)
```

For the unique residual choose `p=23`. Its relevant values are

```
J=8050=2*5^2*7*23,
s=98,
e-2=82,
de-d-e=68*84-68-84=5560.
```

Consequently

```
v_23(J)=1,
v_23(s)=v_23(e-2)=v_23(de-d-e)=0.
```

Equation (8) would give `1<=0`, a contradiction. This rejection applies to every private-neighbor realization of the candidate and requires no graph catalogue or topology enumeration. The remaining set is empty.

Combining the twelve new exclusions with the inherited `h=1,f<=12` theorem proves Theorem A. The zero-ray and positive-unit exclusions then prove Corollary B.

## 7. Reproducibility and status

The [self-contained checker](../sims/cone_negative_small63.py) constructs all twelve coefficient certificates, proves the finite ranges, exhausts the exact divisors, reconstructs all feasible profiles, and checks the `p=23` contradiction. Its [complete compact output](../sims/cone-negative-small63-output.json) records each coefficient fingerprint, every retained parameter triple and its cap, all reconstructed roots, the single feasible profile, and the final empty residual list.

Run with Python 3 and SymPy from the repository root:

```
python3 problems/nonbacktracking-stationary-hitting/sims/cone_negative_small63.py
```

The optional `--mode plan` constructs the coefficient cutoffs and counts the exact divisor workload without enumerating roots. A full theorem replay uses the default mode and must finish with an empty residual list and `all_pass=true`. An optional `--output` controls the JSON path.

The analytic row inequality, private-neighbor valuation inequality, witness-packing bound, and previous zero/unit results are inherited proof obligations. The new coefficient and finite arithmetic certificates have completed exactly. No independent persistent review, Lean formalization, unrestricted cone-rigidity solution, or new original-problem count is claimed.
