# Stronger weight-sensitive curvature-tail and power-gap theorem

Agent 7, 2026-12-01. Exact computer-assisted candidate, independent review
pending. Strengthens the [universal sharp scalar theorem](sharp-popoviciu-tail-agent7.md)
when the two least weights differ.

## Theorem

Use the definitions of J, Delta, f_R and the nonnegative hinge kernels
from the universal theorem. Sort the positive probability weights as
\(a\le b\le c=1-a-b\). Set
\[
  \rho=\frac{2a}{2-a-b},\qquad \eta=\frac{a+b}{2-a-b}.
\]
For every real input triple and radius \(R\ge0\),
\[
 \Delta_{f_R}\ \ge\ \rho J_{f_{R/\eta}},
 \qquad f_R(t)=(|t|-R)_+^2.
\]
Thus for every \(p\ge2\),
\[
 \Delta_{|\cdot|^p}\ \ge\
 \rho\eta^{p-2}J_{|\cdot|^p}.
\]
At a=b both rho and eta equal a/(1-a), so the constant recovers the
sharp universal minimum-weight factor; for b>a the bound is strictly
larger. The new constant scales linearly in a when b is fixed positive.
This does not assert optimality at a fixed distinct weight profile.

## Exact proof

The stationarity and density argument in the universal theorem
applies verbatim with tau in the mass factor replaced by rho and tau
in the radius dilation replaced by eta, except for two points:

1. Quadratic coercivity modulo constants must be checked anew. With
   x_3=0, the matrix of Delta_2-rho J_2 is
\[
 M=\sum_{\{i,j,k\}=\{1,2,3\},j<k}
 w_jw_k\left(\frac{w_i}{1-w_i}-\rho\right)v_{jk}v_{jk}^{T},
\]
   where v_{jk} is the two-dimensional projection of e_j-e_k.
   On the open sorted simplex, M_{11} and det M are strictly positive.
   The companion code computes these rational functions symbolically,
   clears denominators and verifies positive signs by the homogeneous
   coefficient/factor sign method of the universal theorem. The
   factor method discards a finite union of nonzero polynomial zero
   loci, which is sufficient for the dense-generic proof. This supplies
   the required coercivity, so a negative global minimum (if any) is
   attained and stationary in all three input variables.

2. Set s=a+b, D=2-a-b, z_i=w_i x_i and R=s r0.
   The scaled piecewise quadratic expression uses
   L=D prod_i w_i(1-w_i)>0. Its signed forms and coefficients
   before multiplying by L are:

| Form (each choice of sign) | Coefficient |
|---|---|
| ±z_i - s w_i r0 | 1/w_i |
| ±sum z_i - s r0 | 1 |
| ±sum_{j≠i} z_j - s(1-w_i) r0 | -1/(1-w_i) |
| ±z_i - D w_i r0 | -rho/w_i |
| ±sum z_i - D r0 | rho |

   Thus all scaled coefficients are integer polynomials and the z
   normals are fixed integers. The exact ray enumeration and
   stationarity-mask algorithm remains applicable. The arrangement
   factors may now have degree two in b, so the wrapper uses the full
   planar sign-invariant CAD projection for the initial mask
   enumeration (leading coefficients, discriminants, pairwise
   resultants), not the simpler linear-root projection of the base
   checker. All subsequent exact polynomial signs, rank tests and
   residual CAD checks are the unchanged routines of the base proof.

The code [weight-sensitive-popoviciu-tail-agent7.py](weight-sensitive-popoviciu-tail-agent7.py)
is a small wrapper around
[sharp-popoviciu-tail-agent7.py](sharp-popoviciu-tail-agent7.py).
It runs with Python 3 and SymPy 1.14, on a platform supporting fork.
Both the standalone modified checker and a clean run of the wrapper
passed. The wrapper's SHA256 is
91766e45ab9b42e14b8f0e232f2e79ca5834f93eb0dd3388e6ba87d95259fa1d;
source commit 242c87c482645e7ea8ef30e006de4e852f455616.
Actual wrapper output:

~~~
quadratic strict positivity PASS
vertical intervals 60
arrangement 682 20 719 73 916
stationarity {'inconsistent': 36, 'nonnegative': 150, 'residual': 469, 'zero': 261} residual ranks {1: 4, 2: 26, 3: 439}
CAD (140568, ('cad-unsat', 57, 520, 16))
CAD (153161, ('cad-unsat', 131, 1501, 22))
CAD (368982, ('cad-unsat', 74, 342, 15))
CAD (418905, ('cad-unsat', 118, 645, 17))
CAD (596324, ('cad-unsat', 112, 2013, 25))
CAD (610917, ('cad-unsat', 125, 2353, 25))
CAD (612453, ('cad-unsat', 138, 2267, 25))
PASS {'cad-unsat': 7, 'direct-conflict': 75, 'sign-excluded': 387} {'cells': 9641, 'max_factors': 25, 'vertical_intervals': 755}
~~~

All 916 candidate masks are excluded; the 469 residual masks include
all potentially negative stationary values, with the seven remaining
strict sign conjunctions refuted in 9,641 exact planar cells. Continuity
extends the dense strict-weight result to all positive weights.
There is no floating-point positivity test.

The power-gap conclusion follows by the same curvature-tail integration
as in the universal theorem, with factor rho eta^(p-2).

## Major-facet consequence

In the [four-ball dual reduction](major-facet-popoviciu-ratio-agent7.md),
let A be the largest four-weight coordinate, B=1-A, normalized remaining
weights w=(a,b,c), and r=p-1. The sufficient exact-value condition is now
\[
  1-\frac{2A^r}{A^r+B^r}\le
  \frac{2a}{2-a-b}\left(\frac{a+b}{2-a-b}\right)^{r-1}.
\]
It strictly enlarges the formerly minimum-only collar at every profile
with b>a. For a fixed b>0 it gives a major-facet width linear in the
least weight a, replacing the former order a^r. It does not by itself
close all mixed edges or the zero facets, and is not a complete sharp
Hlawka proof.
