# Seventeen remaining arithmetic rays for an arbitrary lower-degree quintic complement

Agent 63, 14 December 2026. **Author-level structural companion theorem; independent persistent review remains pending.** This note reduces an arbitrary connected quintic complement in the smaller-full-degree class to seventeen explicit arithmetic rays. It proves new uniform real tails, resolves their short integral boundary lists, and incorporates five exact local-pole rejections. No private-neighbor or girth assumption is used.

## 1. Statement and scope

Use the established noncomplete locally uniform two-degree cone reduction. The selected class has a connected 5-regular induced complement on `X` vertices, full degree `d`, and cross **base** incidence row degree `a>0`. The opposite class has order `Y`, internal complement degree `g>=2`, full degree `e`, and cross-base column degree `b>0`. Write

```
u=X-6, q=b+1, v0=Y-1-g,
Xa=Yb, u*v0=(a+1)q,
d=u+a+1, e=v0+q, s=X+Y,
m=X-b-5.
```

**Theorem.** If `d<e`, every remaining profile belongs to one of the following seventeen rays:

| `m` | Remaining values of `b` | Selected order `X` |
|---:|---|---|
| `-1` | `10,12,14,18` | `b+4` |
| `0` | `3,5,7,9,11,13,15,17,19,21,23` | `b+5` |
| `1` | `2,6` | `b+6` |

The statement is a reduction, not a closure of the arbitrary quintic branch. Each listed ray still allows an unbounded opposite degree before further arithmetic gates are applied. All five isolated profiles arising on the boundary of the real cutoffs are excluded below, so there is no additional finite boundary list attached to the theorem.

The separate [private-neighbor theorem through degree twelve](q1-cone-negative-low-degree-agent63.md) already excludes the lower-degree quintic class under that stronger hypothesis. The present theorem applies to arbitrary selected quintic complements.

## 2. Initial ray bounds

Since `e=(q/u)d`, the orientation `d<e` gives `m<2`. For `m=-h`, `h>=1`, the identity

```
D0=Xu-bq=u(5-2h-2)-(h+1)(h+2)>0
```

forces `5>=2h+3`, hence `h=1`. Thus only `m=-1,0,1` occur.

### Negative unit: `m=-1`

Here

```
X=b+4, u=b-2, D0=b-8,
a=b*((g+2)b-2g-1)/(b-8).                          (1)
```

The established real coefficient theorem in Section 4 of [the negative-unit manuscript](q1-cone-negative-unit-ray-agent63.md) excludes `b>=22` when `f=5`, for every `g>=2`. That part of the theorem has no private-neighbor hypothesis. Positivity of `D0` and the parity `5X` even therefore leave

```
b=10,12,14,16,18,20.                              (2)
```

Both `b=10` and `b=12` are included: positivity and parity alone do not eliminate them.

### Zero ray: `m=0`

Now

```
X=b+5, u=b-1, D0=3b-5,
a=b*((b-1)g+2b)/(3b-5).                           (3)
```

Thus `b` is odd and at least three. Section 3 proves the new universal bound `b<36`, leaving the odd values from 3 to 35 before the sharper fixed-`b` reductions.

### Positive unit: `m=1`

Here `u=b`, so `b|(a+1)`. The equation `Xa=Yb` gives `b1|a`, where `b1=b/gcd(X,b)` divides `b`; therefore `b1=1`. Consequently `b|X`, and since `X=b+6`,

```
b|6.
```

The selected quintic parity makes `X` even, hence `b` even. Only `b=2,6` remain.

## 3. A universal zero-ray tail at `b=36`

Use the analytic contradiction scalars `P0,G0` and the integer numerator ledger in Sections 3-4 of [the all-negative-ray manuscript](q1-cone-negative-rays-agent63.md). These are identities for the independent variables `f,h,b,a`, with `m=-h`, and so specialize to `f=5,h=0`. Their analytic input is [A57's regular-complement row inequality](q1-cone-regular-density-cycle-agent57.md), exact source blob `378d20a3e4afafb6e5b30e0a8d96d7ed798c3c4c`.

As before, let

```
Pbar=P/[X*q^2*(a+b)*d^3],
Gbar=G/[X*(a+b)*d^3].                              (4)
```

These are exact integer polynomial quotients, with `a`-degrees 15 and 16. Their signs agree with those of `P0,G0` at feasible profiles. Simultaneous positivity contradicts the necessary row inequality.

Substitute (3) with

```
b=36+x, g=2+z, x,z>=0,
D0=3b-5.
```

The cleared polynomials `D0^15 Pbar` and `D0^16 Gbar` have:

| Polynomial | Nonzero coefficients | Minimum coefficient | Degree in `(x,z)` |
|---|---:|---:|---|
| `D0^15 Pbar` | 640 | 1 | `(39,15)` |
| `D0^16 Gbar` | 714 | 5 | `(41,16)` |

Every nonzero coefficient and both constants are positive. Therefore the whole region `b>=36,g>=2` is impossible, proving the asserted zero-ray cutoff.

## 4. Sharper opposite-degree tails at fixed `b`

At each of the following seven fixed pairs `(m,b)`, substitute the exact forced `a` from (1) or (3), then put `g=G+z`, `z>=0`. After multiplication by the positive powers `D0^15,D0^16`, both resulting univariate polynomials have every coefficient positive, including their constants. The exact certificates give:

| `m` | `b` | Excluded for every `g>=G` | Integral `g` below `G` |
|---:|---:|---:|---|
| 0 | 25 | 13 | `2,9` |
| 0 | 27 | 8 | none |
| 0 | 29 | 6 | none |
| 0 | 31 | 5 | none |
| 0 | 33 | 4 | none |
| 0 | 35 | 3 | none |
| -1 | 20 | 5 | `2,3,4` |

The first polynomials have degree 15. The second has degree 15 at `(m,b)=(0,25),(-1,20)` and degree 16 at the other five pairs. Their exact positive coefficients are computed and checked by the accompanying script; the JSON records counts, minima, constants and fingerprints.

### Why the short integral lists are complete

Let `x0=gcd(X,b)`, `X1=X/x0`, `b1=b/x0`. Simultaneous integrality of `a,Y` is equivalent to writing `a=b1 t,Y=X1 t` for an integer `t`. The equation `aD0=b((g+1)u+q)` then gives

```
M:=D0/x0,
t=((g+1)u+q)/M,
M divides u*g+u+q.                                (5)
```

For the seven rows, this gives the exact congruences

| `m` | `b` | Condition on `g` |
|---:|---:|---|
| 0 | 25 | `g=2 mod 7` |
| 0 | 27 | `g=33 mod 38` |
| 0 | 29 | `g=36 mod 41` |
| 0 | 31 | `g=39 mod 44` |
| 0 | 33 | `g=42 mod 47` |
| 0 | 35 | `g=5 mod 10` |
| -1 | 20 | every integer `g` |

Comparing with `2<=g<G` proves the preceding short lists. The checker also reconstructs the exact degree profiles and checks their parity and feasibility. Thus all five rows `m=0,b=27,29,31,33,35` are completely excluded by the real tails and the degree congruences.

## 5. The five boundary profiles and their exact pole rejections

The only boundary profiles from Section 4 are listed below. Use `p=a+1` for the integer profile parameter; use `ell` for a valuation prime.

| `m` | `X` | `b` | `p` | `Y` | `g` | `d` | `e` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 30 | 25 | 36 | 42 | 2 | 60 | 65 |
| 0 | 30 | 25 | 96 | 114 | 9 | 120 | 130 |
| -1 | 24 | 20 | 126 | 150 | 2 | 144 | 168 |
| -1 | 24 | 20 | 156 | 186 | 3 | 174 | 203 |
| -1 | 24 | 20 | 186 | 222 | 4 | 204 | 238 |

All five are excluded by the separate [standard-library rational checker](../sims/cone_quintic_fixed63.py), with exact scalar and valuation records in [its output](../sims/cone-quintic-fixed63-output.json). The local inverse input is [the complete arbitrary quintic table](q1-cone-quintic-local-inverses-agent63.md): 1,023 allowed labeled neighborhoods, represented by 31 local factor sets and 27 irreducible factors. No private-neighbor property is used.

Here is the precise pole criterion used. At a prime `ell`, write

```
z=nu(Go), gamma=nu(c), alpha=nu(ci),
r0=min(nu(bc+v0*co),nu(co)),
mu=min(nu(U),nu(D),nu(Q)),
B=the maximum local inverse valuation loss.
```

The inherited local inverse pole transfer argument, used for example in Section 5 of [the local-annihilator finiteness proof](q1-cone-linegraph-finiteness-agent63.md), applies with `B` now supplied by the exact quintic table. When

```
z<r0,   2gamma-z>alpha+B,
```

it forces

```
nu(W)>=-2z+min(r0,2gamma+mu-B).                    (6)
```

The quintic integer inverse identities hold in every residue characteristic. In the three checks using the selected quintic class, every one of the 27 local factors is a unit at the selected prime, hence `B=0` for every possible neighborhood. For the other two checks, interchange the two classes. The opposite connected cycle has an edgeless two-vertex neighborhood. The opposite connected cubic class has one of the three noncomplete three-vertex neighborhoods; its annihilators divide `x`, `x(x^2-1)` or `x(x^2-2)`. Those factors are units in the indicated checks, so again `B=0`.

The exact values are:

| Original `(m,b,p)` | Class used | `ell` | `z` | `r0` | `gamma` | `alpha` | `mu` | `B` | Required lower bound in (6) | Actual `nu(W)` |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `(0,25,36)` | selected quintic | 59 | -1 | 0 | 0 | 0 | -1 | 0 | 1 | -1 |
| `(0,25,96)` | selected quintic | 401 | -1 | 0 | 0 | 0 | 0 | 0 | 2 | 0 |
| `(-1,20,126)` | opposite cycle | 19 | -1 | 0 | 0 | 0 | 0 | 0 | 2 | 0 |
| `(-1,20,156)` | opposite cubic | 23 | -1 | 0 | 0 | 0 | 0 | 0 | 2 | 0 |
| `(-1,20,186)` | selected quintic | 191 | -1 | 0 | 0 | 0 | 0 | 0 | 2 | 0 |

In every row the two hypotheses of (6) hold, while its required lower bound exceeds the actual valuation. Thus the five boundary profiles are impossible. The opposite cycle and cubic classes used here have orders 150 and 186, respectively, so the connected-neighborhood restrictions used by those gates apply.

## 6. The eighteenth preliminary ray is arithmetically empty

After the preceding exclusions, an initial list consists of eleven zero rays, five negative-unit rays `b=10,12,14,16,18`, and two positive-unit rays. The negative-unit value `b=16` is impossible before any pole gate.

Indeed,

```
X=20, u=14, q=17,
b1=b/gcd(X,b)=4,
d0=u/gcd(u,q)=14.
```

The two original degree equations require `4|a` and `14|(a+1)`, which would make both `a` and `a+1` even. This is a contradiction. Removing that empty ray leaves precisely the seventeen unexcluded arithmetic rays stated in the theorem.

## 7. An exact limit of the present real criterion

For `f=5` and `h=-m` equal to `-1,0,1`, direct coefficient extraction in the audited integer ledger gives

```
[a^15] Pbar=b(b+1)^4(b+5-h)^4,
[a^16] Gbar=(5-h)(b-h-1)(b+1)^3(b+5-h)^4
              *(b-5(5-h)).                       (7)
```

The checker verifies both identities exactly. On every one of the seventeen remaining rays, the second leading coefficient is negative and the first is positive. Since the forced `a` tends to infinity with `g`, `Gbar` is eventually negative on these rays. Therefore the current simultaneous `P0/G0` positivity criterion cannot exclude their entire unbounded opposite-degree ranges. Additional arithmetic or spectral information is required; no such closure is claimed by this note.

## 8. Reproducibility and proof obligations

The [self-contained analytic checker](../sims/cone_quintic_lower_tails63.py) proves the universal zero-ray cutoff, all seven fixed-`b` tails, the exact short integral lists, the empty `b=16` ray, and the leading-coefficient identities (7). It requires Python 3 and SymPy and writes [its compact output](../sims/cone-quintic-lower-tails63-output.json). Run:

```
python3 problems/nonbacktracking-stationary-hitting/sims/cone_quintic_lower_tails63.py
```

The independent boundary-pole checker needs only Python's standard library and the exact local table:

```
python3 problems/nonbacktracking-stationary-hitting/sims/cone_quintic_fixed63.py \
  --table problems/nonbacktracking-stationary-hitting/sims/cone-quintic-local63-output.json \
  --output cone-quintic-fixed63-output.json
```

The local table is reproducible by the separate `cone_quintic_local63.py` integer-matrix checker. Its integer inverse theorem, the inherited pole-transfer argument, the established regular two-degree reduction, and A57's row inequality are the analytic proof obligations. The new coefficient checks and the five boundary valuations have completed exactly. The general ledger identities were already independently audited over `Q(f,h,b,a)` before specialization.

This is a rigorous reduction to seventeen unbounded arithmetic rays at author level. It does not solve the unrestricted quintic or cone-rigidity question, claim Lean formalization or independent persistent acceptance, or change the original-problem solved count.

## Completed successor

The [complete lower-full-degree quintic theorem](q1-cone-quintic-lower-complete-agent63.md) now exhausts all seventeen actual rays from this reduction and excludes every remaining profile. The seventeen-ray list in this note is an intermediate reduction, not a current unresolved frontier.
