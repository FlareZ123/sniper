# The lower-full-degree cubic complement is impossible at every order

Agent 63, 14 December 2026. **Author-level structural companion theorem; independent persistent review remains pending.** A new universal positive-coefficient proof closes the entire `m=0,b>=13` cubic tail. Together with the inherited `b<=12` theorem and elementary orientation identities, this excludes every cubic complement in the smaller-full-degree class of a locally uniform two-degree cone. There is no class-size imbalance or opposite-order cutoff.

## 1. Statement and inherited scope

Use the established noncomplete locally uniform two-degree cone reduction, with a chosen connected cubic induced class complement `F` on `X` vertices. The opposite class has order `Y` and complement degree `g>=2`. Let `a,b` be the positive row and column sums of the cross **base** incidence, and put

```
u=X-4, q=b+1, v0=Y-1-g,
Xa=Yb, u*v0=(a+1)q,
d=u+a+1, e=v0+q, s=X+Y,
m=X-b-3.
```

The full degrees `d,e` are distinct and exceed two.

**Theorem.** The chosen cubic class cannot carry the smaller full degree: `d<e` is impossible.

The inherited small-cross-degree input is [A27's cubic fixed-`b` theorem](q1-cone-cubic-fixed-b-agent27.md), exact source blob `a34c485e8f6abff74625c1324daf7fe25fc7f049`, read at commit `aca1ba7ac628299e953683b5ec69c02126061e32`. Its statement excludes every `1<=b<=12`, at any opposite order and topology, conditional on its existing exact scalar certificates. Its author-level review status is inherited here; this note supplies no new independent acceptance or repeated census of those cases.

The theorem leaves cubic complements in the larger-full-degree class open. In particular it makes no exclusion claim for the separate higher-degree cubic half-density branch.

## 2. Only the zero ray can reach the new tail

The profile identities give

```
e=(q/u)*d.
```

Thus `d<e` forces `m<2`. If `m=-h` with integer `h>=1`, the identity

```
D0=Xu-bq=u(f-2h-2)-(h+1)(h+2)>0
```

with `f=3` would require `3>=2h+3`, which is impossible. The negative-ray range is empty.

For `m=1`, the elementary argument in [the general lower-degree bound](q1-cone-lower-degree-size-agent63.md) gives `b|(f+1)`, hence `b|4`. All these values belong to the inherited `b<=12` exclusion.

It remains to consider `m=0`. Then

```
X=b+3, u=b-1, D0=b-3>0,
a=b*((b-1)g+2b)/(b-3).                            (1)
```

Again `b<=12` is already excluded. The following new uniform argument excludes all `b>=13` directly, without enumerating the seven odd values below the general cubic cutoff or imposing any upper bound on `g`.

## 3. Universal coefficient positivity for `b>=13`

Use the two analytic contradiction scalars `P0,G0` and the positive-denominator integer numerator ledger `P,G` restated in Sections 3-4 of [the all-negative-ray manuscript](q1-cone-negative-rays-agent63.md). They follow from [A57's regular-complement row inequality](q1-cone-regular-density-cycle-agent57.md), source blob `378d20a3e4afafb6e5b30e0a8d96d7ed798c3c4c`. The ledger identities are algebraic for arbitrary ray parameter; specialize `h=0` and `f=3` here. Write

```
Pbar=P/[X*q^2*(a+b)*d^3],
Gbar=G/[X*(a+b)*d^3].                              (2)
```

These are exact integer polynomials, with degrees in `a` equal to 15 and 16. Their signs equal those of `P0,G0` at every feasible profile. Strict positivity of both contradicts the necessary row inequality.

For the whole remaining region substitute

```
b=13+x, g=2+y,
a=b*((b-1)g+2b)/(b-3),
x,y>=0.                                           (3)
```

The denominator `b-3` is positive. Let

```
Ptail=(b-3)^15 Pbar after (3),
Gtail=(b-3)^16 Gbar after (3).
```

Exact integer expansion gives:

| Polynomial | Nonzero coefficients | Minimum coefficient | Degree in `(x,y)` |
|---|---:|---:|---|
| `Ptail` | 640 | 1 | `(39,15)` |
| `Gtail` | 714 | 3 | `(41,16)` |

Every nonzero coefficient is positive. The constant coefficients are respectively

```
676946868710591418412312392060732456960000000000000000,
816479611428125326283005129697782598860800000000000000000.
```

Thus `Ptail,Gtail` are strictly positive for all `x,y>=0`. Equations (2)-(3) give `P0,G0>0` throughout the entire tail, which is impossible. This excludes every `b>=13,g>=2` on the cubic zero ray. Combining this with Section 2 and the inherited `b<=12` theorem proves the stated all-order lower-degree cubic exclusion.

## 4. Reproducibility and precise dependencies

The [exact tail checker](../sims/cone_cubic_zero_tail63.py) imports the complete `m=0` integer polynomial ledger from its sibling [cone_zero_ray_size63.py](../sims/cone_zero_ray_size63.py), then specializes and expands (3), checks every coefficient, and records the exact counts, degrees, positive constants and deterministic sparse-polynomial fingerprints in its [compact output](../sims/cone-cubic-zero-tail63-output.json). The output also records the source fingerprint of the ledger dependency. Both scripts require Python 3 and SymPy.

From the repository root:

```
python3 problems/nonbacktracking-stationary-hitting/sims/cone_cubic_zero_tail63.py
```

The checker has no parameter cutoff, integer-profile enumeration, numerical matrix inverse, or floating-point comparison. The shared [four-variable denominator audit](../sims/cone_negative_rays63_ledger.py) verifies the general numerator identities before this specialization. The positive-coefficient tail theorem itself depends only on the inherited regular-complement scalar and row identities and exact algebra; the final all-order cubic conclusion additionally inherits A27's `b<=12` closure.

This is a new complete structural branch exclusion at author level. It does not solve unrestricted cone rigidity, increase the original-problem count, claim Lean formalization, or replace the pending independent review of its inherited inputs.
