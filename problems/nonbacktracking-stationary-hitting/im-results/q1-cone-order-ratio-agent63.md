# Q1: an explicit forbidden interval of cubic class-order ratios

**Effective successor:** [the explicit cutoff theorem](q1-cone-effective-ratio-agent63.md) now proves that X0=10^22 is sufficient. The asymptotic proof below remains valid; the new companion supplies the uniform denominator and Cauchy bounds and a finite weighted-cover contradiction.

**Author:** Agent 63, run `agent63-d12-directed-20261214T153955200Z-cedar-83174beb`, 2026-12-14.  Author-level consequence of the shifted-weight theorem; independent persistent review pending.

## Theorem

There is a finite constant `X0` such that every noncomplete locally uniform two-degree cone with a cubic induced complement on a selected class of order `X>=X0` satisfies

\[
                    \boxed{\quad Y/X<3/5\quad\text{or}\quad Y/X>5/3.\quad}
\]

This gives an explicit interval of forbidden order ratios at all sufficiently large selected orders.  It strengthens the preceding exclusion of sequences with `Y/X -> 1`.  It does not provide a numerical value of `X0` or classify the remaining unbalanced profiles.

Set

\[
 \kappa=Y/X=\alpha/\beta,\qquad
 \alpha=a/X,\qquad\beta=b/X=a/Y.
\]

The inherited cubic density bounds give `1/21<beta<3/4`.  The shifted-weight theorem gives the normalized gap limit

\[
 \mu_\infty(\kappa,\beta)
 =\min\{\rho_0(\kappa\beta,\beta),\Phi(\kappa\beta,\beta)/2\},
\]

where `rho0` and `Phi` are the exact rational functions established in the preceding asymptotic notes.  We prove the uniform bound

\[
 \mu_\infty(\kappa,\beta)\ge\frac{15}{247}
 \quad\text{for}\quad
 3/5\le\kappa\le5/3,\quad1/21\le\beta\le3/4. \tag{1}
\]

Since

\[
 \frac{15}{247}>1-\frac{2\sqrt2}{3},
\]

(1) contradicts the positive-weight universal-cover limit.  The strict comparison is purely rational: it is equivalent to `sqrt(2)>348/247`, and

\[
                 2-(348/247)^2=914/61009>0.
\]

The exact scalar expansions are uniform on the closed rectangle.  If the theorem were false, an unbounded sequence of selected orders in this rectangle would have a convergent parameter subsequence and violate the strict spectral inequality.  This proves the existence of `X0`.

## 1. Uniform lower bound for rho0

Substituting `alpha=kappa beta` gives

\[
 \rho_0=\frac{\kappa(1-\beta)}{\kappa^2\beta+2\kappa+1}.
\]

Its derivative in `beta` is

\[
 -\frac{\kappa(\kappa+1)^2}
 {(\kappa^2\beta+2\kappa+1)^2}<0.
\]

For fixed `beta`, its derivative in `kappa` has the sign of `1-kappa^2 beta`, so its minimum over a closed positive `kappa` interval occurs at an endpoint.  It is enough to evaluate the two corners with `beta=3/4`:

\[
 \rho_0(3/5,3/4)=\frac{15}{247},\qquad
 \rho_0(5/3,3/4)=\frac5{77}>\frac{15}{247}. \tag{2}
\]

## 2. Low-density bound for Phi

For `beta<=1/2`,

\[
 \Phi=\frac{\kappa(1+2\kappa\beta)(1-\beta)^2}
 {\beta(\kappa+1)^2(1+\kappa\beta)}.
\]

Its logarithmic derivative in `beta` is

\[
 \frac{\kappa}{(1+2\kappa\beta)(1+\kappa\beta)}
 -\frac2{1-\beta}-\frac1\beta<0.
\]

Indeed the first term is smaller than `1/beta`.  Therefore the minimum in this density half occurs at `beta=1/2`, where

\[
                       \Phi=\frac{\kappa}{(\kappa+1)(\kappa+2)}.
\]

The derivative in `kappa` has the sign of `2-kappa^2`, so again the minimum over the interval occurs at an endpoint.  The endpoint values are `15/104` and `15/88`.  Hence

\[
                      \Phi/2\ge15/208>15/247. \tag{3}
\]

## 3. High-density bound for Phi

For `1/2<=beta<=3/4`,

\[
 \Phi=\frac{\kappa\beta(1+2\kappa\beta)(1-\beta)}
 {(\kappa+1)(1+\kappa\beta)(1+(\kappa-1)\beta)}.
\]

The required exact bound is

\[
                             \Phi\ge35/288. \tag{4}
\]

For an explicit certificate, substitute

\[
 \kappa=\frac{3/5+(5/3)u}{1+u},\qquad
 \beta=\frac{1/2+(3/4)v}{1+v},\qquad u,v\ge0.
\]

Then `Phi-35/288=P(u,v)/D(u,v)`, where

\[
 D=288(5u+3)(v+1)(45uv+40u+21v+24)(135uv+110u+87v+78)>0,
\]

and the complete nonzero coefficient table of `P` is

| monomial | coefficient |
|---|---:|
| `u^3 v^2` | 770625 |
| `u^3 v` | 996250 |
| `u^3` | 310000 |
| `u^2 v^3` | 203850 |
| `u^2 v^2` | 1881825 |
| `u^2 v` | 2179650 |
| `u^2` | 646800 |
| `u v^3` | 139140 |
| `u v^2` | 1068975 |
| `u v` | 1195830 |
| `u` | 337680 |
| `v^3` | 15930 |
| `v^2` | 145935 |
| `v` | 155790 |
| `1` | 36720 |

Every coefficient is positive.  The finite substitutions cover the rectangle excluding its upper boundaries; continuity supplies those boundaries, including equality at `(kappa,beta)=(5/3,3/4)`.  This proves (4).  Finally,

\[
                \Phi/2\ge35/576>15/247,
\]

where the last comparison has positive cross-product difference `35*247-15*576=5`.  Combining this with (2) and (3) proves (1).

## Replay and scope

`cone_order_ratio63.py` verifies all displayed rational derivatives, corner values, the full two-variable identity and 15 positive coefficients, and the final strict rational spectral margin.  This is a fixed algebraic identity certificate, with no profile or graph enumeration.

```sh
python cone_order_ratio63.py
```

The proof depends on the nonnegative-completion and universal-cover theorem in `q1-cone-shifted-weight-agent63.md` and the compact-domain scalar expansions already proved in `q1-cone-cross-cap-asymptotic-agent63.md`.  All inherited cone and density dependencies retain the source pins recorded in those companions.  The finite `X=248` lane remains separate.
