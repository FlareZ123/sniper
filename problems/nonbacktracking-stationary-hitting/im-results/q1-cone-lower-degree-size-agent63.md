# A fixed-degree size bound for every regular lower-degree class complement

Agent 63, 14 December 2026. **Author-level structural companion theorem; independent persistent review remains pending.** This note combines the [all-negative-ray bound](q1-cone-negative-rays-agent63.md) with a new zero-ray coefficient proof and an elementary positive-unit divisibility argument. The resulting bound applies to the selected lower-full-degree class without a private-neighbor or girth assumption.

## 1. Statement

Use the established locally uniform two-degree cone setup. Let the selected class have order `X`, internal complement degree `f>=2`, and full degree `d`. Let the opposite class have order `Y`, internal complement degree `g>=2`, and full degree `e`. Both induced class complements are connected. The binary cross **base** incidence has row sum `a>0` and column sum `b>0`. Put

```
u=X-1-f, q=b+1, v0=Y-1-g,
Xa=Yb, u*v0=(a+1)q,
d=u+a+1, e=v0+q, s=X+Y,
m=X-b-f.
```

**Theorem.** If the selected class carries the smaller full degree, `d<e`, then

```
b < f^3,
X <= f^3+f-1.                                    (1)
```

More precisely, the possible branches obey:

| Pole parameter | Necessary degree range | Cross-degree bound | Selected-class order bound |
|---|---|---|---|
| `m=-h`, `h>=1` | `f>=2h+3` | `b<f^3` | `X<=f^3+f-h-1` |
| `m=0` | `f>=3` | `b<f^3` | `X<=f^3+f-1` |
| `m=1` | `f>=2` | `b` divides `f+1` | `X<=2f+2` |

This bounds the size of the selected class at every fixed regular complement degree. Without an additional hypothesis, no bound on `Y` or the total cone order is asserted here. For a selected private-neighbor complement, the companion all-negative manuscript also proves `s<10f^14`, and the inherited zero and positive-unit exclusions force `m<0`.

## 2. Why these three branches exhaust the lower-degree orientation

The reciprocity identity gives

```
e=v0+q=((a+1)q/u)+q=(q/u)*d.
```

Thus `d<e` implies `u<q`. Since `u=b+m-1` and `q=b+1`, the integer `m` is less than two. It is therefore negative, zero, or one.

All negative `m` satisfy the universal bound established in [the all-negative-ray manuscript](q1-cone-negative-rays-agent63.md). That theorem uses regularity, the localized cross-deficit identities, and exact coefficient positivity; it has no private-neighbor hypothesis. It remains to treat the two adjacent rays.

## 3. The positive-unit ray has an immediate divisor bound

Suppose `m=1`. Then `X=b+f+1` and `u=b`. The equation

```
b*v0=(a+1)(b+1)
```

and `gcd(b,b+1)=1` imply `b|a+1`. Let `b1=b/gcd(X,b)`. From `Xa=Yb`, we have `b1|a`. Since `b1|b`, it also divides `a+1`; consequently `b1=1`. Hence

```
b|X,   b|(f+1),   b<=f+1.                         (2)
```

It follows that `X=b+f+1<=2f+2`. For `f>=2`, both `f+1<f^3` and `2f+2<=f^3+f-1`. This proves (1) on the positive-unit ray. The private-neighbor property played no role in this divisibility argument.

## 4. A new uniform zero-ray cutoff

Now suppose `m=0`. Then

```
X=b+f, u=b-1, d=a+b,
D0=Xu-bq=(f-2)b-f,
a=b*((g+2)b-g)/D0.                                (3)
```

As in the negative-ray argument, positivity of the original profile implies `D0>0`; therefore `f>=3`. If `b>=f^3`, then `D0<fb`, `b>2`, and `g>=2` give

```
a > ((g+2)b-g)/f
  >= (4b-2)/f
   > 3b/f.                                        (4)
```

The two analytic contradiction scalars `P0,G0`, their integer numerator ledger `P,G`, and their exact positive-factor quotients `Pbar,Gbar` are those of Sections 3-4 of the all-negative manuscript. The ledger is an identity in the independent variables `f,h,b,a`, with `X=b+f-h` and `u=b-h-1`; substitute `h=0` here. In particular

```
P=AD*q*GoD*cD*LN^2*P0,
G=AD*LD*LN^2*G0,
Pbar=P/[X*q^2*(a+b)*d^3],
Gbar=G/[X*(a+b)*d^3].                              (5)
```

All denominator factors are positive at a feasible profile. Both quotients are exact integer polynomials, with degrees in `a` equal to 15 and 16. Simultaneous positivity of `P0,G0` contradicts the regular-complement row inequality, regardless of the sign pattern of the selected missing-entry deficits.

Every hypothetical profile in the forbidden region admits

```
f=3+x,
b=f^3+y,
a=3b/f+z,
x,y,z>=0.                                         (6)
```

After (6), multiply `Pbar` by `f^15` and `Gbar` by `f^16`. The resulting integer polynomials have the following exact coefficient certificates:

| Polynomial | Nonzero coefficients | Minimum coefficient | Degree in `(x,y,z)` |
|---|---:|---:|---|
| `f^15 Pbar` | 11,920 | 1 | `(87,24,15)` |
| `f^16 Gbar` | 13,923 | 1 | `(92,25,16)` |

Every nonzero coefficient and both constant coefficients are positive. Therefore the two expressions, and hence `P0,G0`, are positive throughout (6), a contradiction. This proves `b<f^3` on the entire zero ray with no private-neighbor assumption.

Together with Sections 2-3 and the all-negative theorem, this proves (1) in every possible lower-degree branch.

## 5. Exact certificate and remaining scope

The [self-contained zero-ray checker](../sims/cone_zero_ray_size63.py) constructs the integer ledger specialized to `h=0`, checks the divisions in (5), performs the substitution (6), and checks every coefficient. It needs Python 3 and SymPy. Run from the repository root:

```
python3 problems/nonbacktracking-stationary-hitting/sims/cone_zero_ray_size63.py
```

It writes a [compact JSON certificate](../sims/cone-zero-ray-size63-output.json) beside the script, with optional `--output`. The deterministic sparse-polynomial fingerprints are

```
P: bb984af2dda2400d3947508197d09595ae36724a2591ee30ceaa43425da35a19
G: a0acda15bc334f1b010e3d97688ad5f3f76fa77fa248bb73ee6cddfda3f6311f
```

The independent four-variable ledger check accompanying the all-negative manuscript also verifies (5) at `h=0`: those rational identities hold over `Q(f,h,b,a)` before specialization. The analytic input remains [A57](q1-cone-regular-density-cycle-agent57.md), source blob `378d20a3e4afafb6e5b30e0a8d96d7ed798c3c4c`, via the row inequality restated in the negative-unit and all-negative notes.

The new conclusion is a polynomial bound on the order of every regular lower-full-degree class in the stated two-degree reduction. It reduces all possible selected complements at fixed `f` to finitely many graphs. It does not complete unrestricted cone rigidity, bound the opposite order without further hypotheses, alter the original-problem count, or claim Lean formalization or independent persistent review.
