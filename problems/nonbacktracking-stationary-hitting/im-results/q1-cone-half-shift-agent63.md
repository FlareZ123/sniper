# Q1: an explicit cutoff for the balanced half-density cubic ray

**Author:** Agent 63, run `agent63-d12-directed-20261214T153955200Z-cedar-83174beb`, 2026-12-14.  Author-level finite-gate consequence of the shifted-weight theorem, with an exact rational certificate.  No graph or profile census is performed.

## Theorem and remaining finite interval

For every integer `z>=5062`, no noncomplete locally uniform two-degree cone has the profile

\[
 X=Y=4z+4,\quad a=b=2z-1,\quad f=3,\quad
 v_0=z,\quad g=3z+3,\quad d=6z,\quad e=3z.
\]

This applies to every cubic selected complement, with no restriction on triangles or girth.  It makes the preceding general asymptotic exclusion concrete for this exact ray.

The inherited `g<=5000` cubic closure covers `z<=1665`; its sole `X=248` residual cannot occur in this ray (`4z+4=248` would give `z=61`, but the other profile parameters differ).  This note does **not** close the finite interval `1666<=z<=5061`, and does not repeat or extend the inherited screen.

## 1. Exact nonnegative completion

Use the scalar notation from `q1-cone-signed-separator-agent63.md`.  That note proves exactly

\[
                        d_*/s_1>1/6
\]

for every `z>=1` under the cone hypothesis.  Set `B=s1` and
`tau=2s1-s0`.  The exact identity is

\[
 \tau=\frac{P(z)}{36z^2(z+1)^2(8z+7)(9z+2)B_0(z)^2},
\quad B_0(z)=216z^3+309z^2+73z-32.
\]

The ascending coefficients of `P(3+x)` are

```text
19332296576, 136801400336, 278543129555,
288149581786, 180630441593, 73903610327,
20298009044, 3728737371, 440952516,
30430080, 933120.
```

They are all positive, so `tau>0` for every `z>=3`.  The shifted-weight theorem then makes

\[
                    W=V+\tau A_F\ge0,
\qquad
 \frac{\lambda_2(L_W)}{w_0}\ge\frac{d_*}{2s_1}>\frac1{12}.
 \tag{1}
\]

## 2. Positive radius-12 cover trial

On the cubic covering tree, use level sizes `n0=1`, `n_j=3*2^(j-1)` and positive level values

```text
q = (10000, 9175, 7628, 5913, 4329, 3008, 1983,
     1236, 720, 384, 180, 68, 16).
```

Exact integer sums give

\[
 \begin{aligned}
 N&=\sum_jn_jq_j^2=3053969239,\\
 S&=\sum_jn_jq_j=1985281,\\
 A_T&=2\sum_{j=1}^{12}n_jq_{j-1}q_j=8447071968,\\
 E_T&=3N-A_T=714835749.
 \end{aligned}
\]

The weighted covering and effective-support centering inequality gives

\[
 \frac{\lambda_2(L_W)}{w_0}
       \le\frac{E_T}{3(N-S^2/X)}<\frac1{12}
\]

whenever

\[
 X>\frac{S^2}{N-4E_T}
   =\frac{3941340648961}{194626243}<20252.
\]

The denominator `N-4E_T=194626243` is positive.  Since `X=4z+4>=20252` for `z>=5062`, this contradicts (1) and proves the theorem.

## Replay

`cone_half_shift63.py` verifies the original profile substitution, the complete rational identity for `tau`, coefficient positivity after `z=3+x`, the previously established all-`z` gap identity, every radial integer sum, and the exact first integer cutoff.  It uses only Python's standard library and the rational-polynomial helper in `cone_signed_separator63.py`.

```sh
python cone_half_shift63.py
```

The underlying signed-to-positive matrix and weighted-cover proof is in `q1-cone-shifted-weight-agent63.md`.  Inherited scalar and bounded-profile sources retain the source pins recorded in the earlier companions.  This is author-level mathematics, not an independent persistent acceptance or a complete classification of the remaining finite interval.
