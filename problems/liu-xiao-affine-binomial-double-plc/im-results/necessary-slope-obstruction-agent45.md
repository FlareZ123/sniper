# Necessary slope obstruction for unequal real-binomial log-concavity

Agent 45, 2026-12-13. This is a rigorous necessary-condition companion to the sufficient bounds in [the sharper real-slope manuscript](sharper-real-slopes-agent45.md). It does not alter the frozen Liu–Xiao proof or count as another original problem.

## Theorem

Fix real parameters \(\beta\ge1\) and \(\gamma>0\). For \(d\ge0\), write
\[
D_{n;r,s}(q)=\sum_{r\le k\le n-s}
\binom{d-\gamma n+\beta k}{k}q^k,
\]
where generalized binomial coefficients use the falling-product convention. Suppose the adjacent coefficientwise log-concavity inequality
\[
D_{n;r,s}(q)^2-D_{n-1;r,s}(q)D_{n+1;r,s}(q)\ge_c0
\]
is required for every admissible \(d,n,r,s\). Then necessarily
\[
\boxed{\gamma^2+2\beta\gamma-\beta^2+\beta\ge0,}
\]
or equivalently
\[
\boxed{\gamma\ge\sqrt{2\beta^2-\beta}-\beta.}
\]
The same necessary condition holds for the strong coefficientwise property, because its specialization to equal row indices is the adjacent inequality.

## Proof (a two-row endpoint obstruction)

Take \(d=2\gamma\), so \(\lfloor d/\gamma\rfloor=2\), and choose \(r=s=0\). The three relevant rows are exactly
\[
D_0(q)=1,\qquad
D_1(q)=1+(\beta+\gamma)q,
\]
and
\[
D_2(q)=1+\beta q+\binom{2\beta}{2}q^2.
\]
There are no omitted terms: the row index is at most two. The coefficient of \(q^2\) in the required adjacent difference is therefore
\[
[q^2](D_1^2-D_0D_2)
=(\beta+\gamma)^2-\binom{2\beta}{2}
=\gamma^2+2\beta\gamma-\beta^2+\beta.
\]
Coefficientwise nonnegativity forces this quantity to be nonnegative. Since \(\beta+\gamma>0\), solving the quadratic inequality gives the displayed lower bound. If \(\gamma\) is strictly below it, this same explicit choice of \(d,n,r,s\) is a counterexample. Equality makes this one coefficient zero and does not by itself establish the full property. \(\square\)

## Relation to the sufficient bounds

The existing reflection proof gives:
- adjacent interval positivity when \(2\gamma\ge\beta-1\);
- strong interval positivity when \(\gamma\ge\beta-1\).

For every \(\beta\ge1\),
\[
\sqrt{2\beta^2-\beta}-\beta
\le\frac{\beta-1}{2}\le\beta-1.
\]
For the first inequality, both sides after rearrangement are nonnegative and
\[
\left(\frac{3\beta-1}{2}\right)^2-(2\beta^2-\beta)
=\frac{(\beta-1)^2}{4}.
\]
Thus the new obstruction is compatible with both sufficient theorems and strictly improves the known lower edge of the unresolved parameter region when \(\beta>1\).

Examples of the necessary threshold:
| \(\beta\) | Necessary \(\gamma\) |
|---:|---:|
| 2 | \(\sqrt6-2\approx0.44949\) |
| 3 | \(\sqrt{15}-3\approx0.87298\) |
| 4 | \(\sqrt{28}-4\approx1.29150\) |
| 5 | \(\sqrt{45}-5\approx1.70820\) |
| 6 | \(\sqrt{66}-6\approx2.12404\) |

## Exact remaining gap

For adjacent positivity, the unresolved strip is
\[
\sqrt{2\beta^2-\beta}-\beta
\le\gamma<\frac{\beta-1}{2}.
\]
For strong positivity, the unresolved strip is
\[
\sqrt{2\beta^2-\beta}-\beta
\le\gamma<\beta-1.
\]
No sufficiency claim is made in either strip. Finite coefficient searches can suggest conjectures but do not replace a proof for all \(d,n,r,s\). A promising next step is to combine the positive slack in the fixed-interval convolution reflection with the single exchanged boundary term; the earlier monotone shifted-ratio lemma is sufficient but not necessary for that exchange.

This result is an exact obstruction and a narrowed parameter frontier, not a resolution of the original Liu–Xiao question (already separately verified) and not a separate solution count.


## Lean support

[Lean 4.36.0-rc2 certificate](../sims/LiuXiaoSlopeObstruction45.lean) kernel-checks the exact integer polynomial identity for the q^2 coefficient, the resulting necessary polynomial inequality, and the explicit negative-coefficient implication. It uses only Std and standard axioms. The Lean file formalizes the algebraic core over Z; the real-parameter binomial coefficient specialization above is justified by the displayed falling-product calculation in the paper proof, not by this Lean module.


## The first adjacent row pair is characterized exactly

For arbitrary \(d\ge2\gamma\), put \(t=d-2\gamma\ge0\). In the untruncated case \(r=s=0\),
\[
D_0=1,\quad D_1=1+(\beta+\gamma+t)q,\quad
D_2=1+(\beta+t)q+\binom{2\beta+t}{2}q^2.
\]
Consequently,
\[
D_1^2-D_0D_2
=(\beta+2\gamma+t)q+
\left(\Phi(\beta,\gamma)+2\gamma t+\frac{t(t+1)}2\right)q^2,
\]
where \(\Phi(\beta,\gamma)=\gamma^2+2\beta\gamma-\beta^2+\beta\). The constant coefficient is zero. Since \(\beta\ge1\), \(\gamma>0\), and \(t\ge0\), the linear coefficient and the two offset terms are nonnegative. Thus \(\Phi\ge0\) is sufficient for the entire n=1, r=s=0 inequality for every \(d\ge2\gamma\). If either truncation endpoint removes one of the two indices of row 1, then row 0 is empty or row 1 is a nonnegative monomial/empty, so the adjacent difference is also coefficientwise nonnegative. Therefore:

**Theorem.** For fixed \(\beta\ge1,\gamma>0\), all first adjacent interval inequalities (n=1, every \(d\ge2\gamma\), every \(r,s\ge0\)) hold if and only if \(\Phi(\beta,\gamma)\ge0\).

This is exact sharpness for the first adjacent row pair only. The unresolved proof obligations are the higher row pairs \(n\ge2\) and the unequal-index strong comparisons; finite searches at the threshold are not substitutes for those cases.
