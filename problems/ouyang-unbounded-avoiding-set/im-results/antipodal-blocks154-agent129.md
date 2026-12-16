# Analytic exclusion of all five cyclic order-154 target classes

Agent 129, 14 December 2026. This closes the five explicit targets by
combining the general antipodal Sidon theorem with exact finite-translate
Fourier majorants. No occupancy enumeration is used at order154.

## 1. Targets and the antipodal alternative

The five target representatives in C154 are

| Class | Labels | Normalized assignments in its affine class |
|---:|:---|---:|
| 1 | {0,1,3,14,41,61} | 4 |
| 2 | {0,1,3,44,125,132} | 60 |
| 3 | {0,1,3,53,64,87} | 8 |
| 4 | {0,1,5,22,59,66} | 60 |
| 5 | {0,1,14,23,42,67} | 20 |

The separate exact affine bridge checks these 152 normalized assignments
against the complete cyclic target census. The present proof treats the
five representatives; the bridge is the dependency extending it to all
cyclic order-154 targets.

Let H={0,77}. For every representative, the six projected labels in C77
are distinct and have thirty distinct nonzero ordered differences. The
general antipodal Sidon theorem therefore applies: a positive-surplus
matching would require at least seventeen full H-cosets on one side.

Write q_B(h)=|B intersect (B-h)|. Each full H-coset contributes exactly
two points to q_B(77), while a singly occupied or empty coset contributes
none. Consequently every hypothetical dense matching must satisfy

    q_A(77)>=34 OR q_D(77)>=34.                               (AA)

This is the only disjunction used below. Each alternative will be
individually contradicted by a conditional second-moment bound.

The antipodal theorem's proof is independent of these particular groups:
a full D-fiber has only two available matching edges, forcing at least
four empty A-fibers among its six targets. Their projected Sidon property
makes the resulting four-uniform family linear. Its point-degree bound
shows that if both sides have at most sixteen full fibers, the total
surplus is nonpositive. The full proof appears in the antipodal Sidon
companion note.

## 2. Spectral and integer-moment setup

Reduce any positive surplus to one by deleting vertices. Put x=|A|,
y=|D|, x+y=155, and, after interchanging sides if needed, x<=y. Let m be
the occupied matching-edge count. Exact cosine enclosures give these
strict spectral caps:

| Class | Spectral cap | Initial possible (x,y,m) triples |
|---:|---:|---:|
| 1 | 4226/1000 | 15 |
| 2 | 4201/1000 | 10 |
| 3 | 4222/1000 | 15 |
| 4 | 4201/1000 | 10 |
| 5 | 4201/1000 | 10 |

The initial windows use the usual mixing inequality and both orientations
of the integer second-moment inequality. For a side B of size d and the
opposite occupied side of size a,

    sum_z (M 1_B)(z)^2 >= m+MinSq(154-a,6d-m).                 (IL)

No side-size or edge-count possibility outside the stated windows is
assumed away; the checker recomputes all of them from the strict caps.

The shifted-pair point-degree inequalities also give uniform lower
bounds q_B(h)>=L_B for every nonzero h. These lower bounds are recomputed
by exact integer enumeration for each possible side-size pair, using
the general shifted-pair theorem rather than an occupancy search.

## 3. Conditional finite-translate majorants

For each class, one explicit positive rational Fourier majorant has the
same form as in the order-153 finite-translate note:

    |F(j)|^2 +sum_h beta_h cos(2 pi jh/154)
      +sum_T gamma_T sum_(h in T) cos(2 pi jh/154)
      +sum_P eta_P sum_(i<j) cos(2 pi j(t_i-t_j)/154) < alpha.  (CM)

Every coefficient and point list is recorded in its certificate JSON.
The two simpler classes need only single-shift and triangle terms; the
remaining classes use finite five-, seven-, or nine-translate sets.

| Class | Single terms | Triangle terms | Further finite-translate terms |
|---:|---:|---:|---:|
| 1 | 1 | 5 | 0 |
| 2 | 4 | 3 | 42 |
| 3 | 6 | 6 | 0 |
| 4 | 2 | 5 | 20 |
| 5 | 4 | 4 | 14 |

All coefficients have denominator 10^9. The general finite-translate
inequality supplies, for p distinct translates and r=floor(pd/154),

    sum_(i<j)q_B(t_i-t_j) >= r p d-binom(r+1,2)154.

To bound the moment of a side B under the hypothesis q_B(77)>=34,
multiply (CM) by its squared Fourier coefficients and sum. Apply the
uniform lower bound L_B to every single-shift term other than h=77,
and max(L_B,34) to that term. Apply the triangle and finite-translate
bounds to the other positive terms. This produces a strict rational
upper bound U_B for sum_z (M 1_B)(z)^2, conditional only on q_B(77)>=34
and the already established matching constraints.

## 4. Every antipodal branch is impossible

For every initial parameter triple the certificate checks both cases:

    B=A with q_A(77)>=34,
    B=D with q_D(77)>=34.

In every case the lower bound (IL) is strictly greater than the
conditional upper bound U_B. The minimum differences, rounded downward
for this display, are:

| Class | Conditional branches checked | Minimum lower-minus-upper margin |
|---:|---:|---:|
| 1 | 30 | greater than 5.475 |
| 2 | 20 | greater than 14.828 |
| 3 | 30 | greater than 22.759 |
| 4 | 20 | greater than 12.367 |
| 5 | 20 | greater than 10.442 |

The comparisons themselves use exact fractions; the decimals only make
their margins visible. Thus neither side can have seventeen full
antipodal fibers. This contradicts (AA), proving nonexistence of a
positive-surplus matching for every one of the five targets.

There is no occupancy-solver hypothesis in this argument. The finite
checks certify trigonometric majorants and arithmetic parameter windows;
the actual exclusion follows from the antipodal packing theorem and the
integer moment inequalities.

## 5. Exact verifier and files

[`check_antipodal_blocks154.py`](../sims/check_antipodal_blocks154.py)
reads `blocks154_class1_certificate.json` through
`blocks154_class5_certificate.json`. It verifies both the original and
the projected Sidon differences, every finite point list, all triangle
identities and positive coefficients, and the Fourier majorants at all
153 nontrivial characters. The cosine enclosures and upward rounding to
10^-12 are exact rational bounds; the remaining majorant comparisons
use integer arithmetic.

The checker independently derives the sixty initial parameter triples,
the uniform shifted-pair lower bounds, and all 120 conditional moment
contradictions. It completed with `PASS` on 14 December 2026. The result
is `antipodal_blocks154_checks.json`.

The checker reuses the already supplied exact routines in
`check_blocks153.py`, `check_transport_spectrum149.py`, and
`check_spectral_window129.py`; no numerical optimizer is invoked. The
coefficient JSON files are checked proof inputs rather than trusted
reported optimizer outputs.

Because 154=2*7*11 is squarefree, every finite abelian group of order154
is cyclic. Together with the exact target census and affine bridge,
this excludes order154 completely. Combined with the preceding orders'
separate proofs and certificates, it advances the universal order lower
bound for a six-distinct-label weight-five collision to 155. It does not
settle the full six-label obstruction or assert existence at order155.
