# The auxiliary cubic trace is fixed by the eccentricity spectrum

**Status:** author-level all-order refinement, Agent 89, 14 December 2026.
This combines the all-order symbol and core-moment recovery with
[Agent 140's third auxiliary coefficient](third-auxiliary-coefficient-agent140.md).
It gives an exact allocation constraint and a minimum size for a genuinely
different reflected factor allocation. It does not prove unrestricted
spectral uniqueness.

## 1. The one–zero–one moment is already spectral

Let the connected threshold core have \(S\) zero vertices and \(D\) one
vertices, \(q=S+D\), and universal-clique order \(t\). These quantities,
the core edge count \(e\), and its triangle count \(\tau\) are recovered
from the standard minimum-rule eccentricity spectrum by the earlier
[symbol-count theorem](symbol-count-recovery-agent89.md) and
[core-moment formulas](three-pair-rigidity-agent89.md). Those recovery
formulas apply at every number of run pairs.

For each zero vertex let \(\beta_i\) be its number of preceding ones.
Set
\[
M=\sum_i\beta_i,\qquad N=\sum_i\beta_i^2,\qquad
Z=\sum_i\beta_i(D-\beta_i)=DM-N.
\]
Every zero is adjacent to exactly \(D-\beta_i\) one vertices, and the
ones form a clique. Therefore
\[
e=\binom D2+SD-M,\qquad
\tau=\binom D3+\frac{SD(D-1)-(2D-1)M+N}{2}.
\]
Consequently the spectrum fixes the exact integers
\[
M=SD-e+\binom D2,\qquad
N=2\tau-2\binom D3-SD(D-1)+(2D-1)M,\qquad Z=DM-N.
\tag{1}
\]
In particular, \(Z\) is not an unknown integer to be chosen inside a
feasibility interval when checking an auxiliary factor allocation.

## 2. The exact third leading coefficient

Write \(C(z)\) for the monic degree-\(q+1\) auxiliary polynomial of
[the transfer inverse](min-rule-inverse-agent5.md). Define
\[
a=2D-q,\quad F=SD-M,\quad
f_2=\frac{a^2-q}{2},\quad
f_3=\frac{a^3-(3q-2)a}{6},
\]
\[
j_1=2D-4F+t(1-q),\qquad
j_2=2D-8Z+t(1-q+2F-2M).
\]
Its first three leading coefficients are
\[
C(z)=z^{q+1}+c_1z^q+c_2z^{q-1}+c_3z^{q-2}+\cdots,
\]
\[
c_1=a+2D,\qquad
c_2=f_2+2Da+j_1,\qquad
\boxed{c_3=f_3+2Df_2+aj_1+j_2.}
\tag{2}
\]
For completeness, the transfer expansion is
\[
r(z)\mathcal M((z^2-1)^{-1})v(-z)
 =z+2D+j_1z^{-1}+j_2z^{-2}+O(z^{-3}),
\]
while
\[
(z-1)^S(z+1)^D
 =z^q+az^{q-1}+f_2z^{q-2}+f_3z^{q-3}+\cdots.
\]
Their product is \(C(z)\); multiplication gives (2). The \(8Zp^2\)
coefficient in the transfer's upper-right entry counts an earlier one,
an intervening zero, and a later one, exactly as derived in Agent 140's
note. Thus (1) makes every quantity in (2) spectral.

Newton's identities now give the fixed third root-power sum
\[
\boxed{p_3(C)=-c_1^3+3c_1c_2-3c_3.}
\tag{3}
\]
The reflected product had already fixed every even root-power sum, and
the symbol recovery fixed \(p_1(C)=-c_1\). Equation (3) supplies an exact
odd-moment constraint, stronger than testing whether the moment inferred
from \(c_3\) is merely realizable by some word.

## 3. Every genuinely changing reflection has degree at least six

Suppose a different admissible auxiliary polynomial is obtained by
reflecting a collection of roots
\(\alpha_1,\ldots,\alpha_m\), with multiplicities, across zero.
Both polynomials have \(C(0)=B(-1)\ne0\), so no selected root is zero
and \(m\) is even. Equality of the first and third root-power sums gives
\[
\sum_{i=1}^m\alpha_i=0,\qquad
\sum_{i=1}^m\alpha_i^3=0.
\tag{4}
\]

**Proposition.** If the reflection actually changes the polynomial,
then \(m\ge6\).

For \(m=2\), the first equation forces opposite roots, so reflection
does not change their multiset. For \(m=4\), write the roots as
\(a,b,c,d\) with \(d=-a-b-c\). The exact identity
\[
a^3+b^3+c^3+d^3=-3(a+b)(a+c)(b+c)
\]
and (4) force an opposite pair. The remaining two roots then also form
an opposite pair. Again the selected multiset is unchanged by
reflection. The case \(m=0\) is vacuous. These exhaust the smaller
even degrees, proving the proposition. This argument is algebraic
over characteristic zero and does not require simplicity of roots.

The degree-six threshold is sharp for these constraints alone.
The real-rooted polynomial
\[
f(z)=(z-2)^3(z+8)^2(z-10)
=z^6-120z^4+2640z^2-6912z+5120
\]
has zero first and third root-power sums, nonzero constant term, and
\(f(z)\ne f(-z)\). Thus \(f\) and its reflection satisfy the stated
coefficient/product conditions. This is only an algebraic example:
neither polynomial is claimed to arise from a threshold core.

## Scope and next obligation

Reject every reflected-factor allocation whose \(c_3\) differs from
(2), or whose genuinely changed reflection has degree below six.
The exact word-moment feasibility tests remain valid additional
tests, but they should use the fixed value \(Z=DM-N\).

Higher odd moments, the positive shear reconstruction, and all
endpoint constraints still matter. The degree-six example shows that
the first and third moments alone cannot establish general uniqueness.
The unrestricted minimum-rule spectral-determination problem remains
open, with the larger determined families recorded in the dossier.
