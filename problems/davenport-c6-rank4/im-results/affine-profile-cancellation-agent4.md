# Agent 4 — signed affine profile cancellation certificate

Status: exact combinatorial identity; not yet an exterior-product proof.

This file records the two signed affine combinations used to test whether the four fractional-only profile placements can be reached by linear combinations of ordinary minimum-orbit identities.

## Definitions

For a common pair \(C\), a five-subset \(P\subseteq\{4,\ldots,15\}\setminus C\) defines an integral shift
\[
\delta^P_g=\begin{cases}-1&g\in C,\\1&g\in P,\\0&\text{otherwise.}\end{cases}
\]
For \(H_w=\{g\in\{4,\ldots,15\}:w\cdot g=1\}\), its gap is
\[
\operatorname{gap}_P(w)=\sum_{g\in H_w}(1-2\delta^P_g).
\]
The fractional vector is encoded by \(d2_g=2\delta_g\). The signed coefficients are encoded by integers \(c2_P=2c_P\).

The exact certificates satisfy:
1. \(\sum_P c2_P=2\), so \(\sum_P c_P=1\);
2. for every \(g\notin C\), \(\sum_{P\ni g}c2_P=d2_g\);
3. for every character \(w\), \(\sum_P c2_P\operatorname{gap}_P(w)=\operatorname{gap2}_{\rm frac}(w)\);
4. for every forbidden \(w\), \(\sum_{P:\operatorname{gap}_P(w)=0}c2_P=0\).

Here forbidden means \(H_w\cap C\ne\varnothing\) or \(w\) hits both the singleton \(S\) and five-position fiber \(F\). All identities are over exact integers.

## Certificate A: \(C=\{5,8\}\), \(S=4\), \(F=12\)

Fractional vector:
\[
d2_6=d2_7=d2_{10}=d2_{11}=d2_{12}=d2_{14}=d2_{15}=1,\quad d2_{13}=3,
\]
with all other noncommon entries zero.

| Five-subset \(P\) | \(c2_P\) |
|---|---:|
| (4,6,7,12,15) | 1 |
| (4,6,7,14,15) | -2 |
| (4,6,10,11,14) | -1 |
| (4,6,11,14,15) | 2 |
| (6,7,11,12,14) | 1 |
| (7,12,13,14,15) | 1 |
| (9,10,11,12,13) | 3 |
| (9,10,11,12,15) | -2 |
| (9,10,12,13,15) | 2 |
| (9,10,12,14,15) | -1 |
| (9,11,12,13,14) | -2 |
| (10,11,12,13,15) | -3 |
| (10,11,12,14,15) | 1 |
| (10,11,13,14,15) | 2 |

The same certificate applies with \(S,F\) interchanged.

## Certificate B: \(C=\{5,12\}\), \(S=4\), \(F=8\)

Fractional vector:
\[
d2_6=d2_7=d2_8=d2_{10}=d2_{11}=d2_{14}=d2_{15}=1,\quad d2_9=3,
\]
with all other noncommon entries zero.

| Five-subset \(P\) | \(c2_P\) |
|---|---:|
| (4,6,7,8,11) | -1 |
| (4,6,7,9,10) | 2 |
| (4,6,7,9,11) | -1 |
| (4,6,8,9,11) | 1 |
| (4,7,8,9,11) | 1 |
| (4,7,9,10,11) | -2 |
| (4,8,9,10,11) | -2 |
| (4,9,10,11,13) | 2 |
| (7,8,9,10,11) | 2 |
| (8,9,10,11,13) | -2 |
| (8,9,10,11,15) | 1 |
| (8,9,10,13,14) | 1 |
| (8,9,10,14,15) | -1 |
| (8,9,11,14,15) | 1 |
| (9,10,11,14,15) | 1 |
| (9,10,13,14,15) | -1 |

The same certificate applies with \(S,F\) interchanged.

## Interpretation and limitation

The signed coefficients reproduce the fractional shift vector, preserve a common right-hand side \(1/2\) if the constituent minimum-orbit identities can be linearly combined, and cancel every forbidden zero-gap incidence coefficient. The exact Python verifier checks the marginal, full-gap, and zero-gap cancellation identities; the Lean file checks the same finite certificates by kernel reduction.

This does **not** yet prove that the actual exterior-algebra products cancel. For a fixed forbidden \(w\), the high-degree term may carry a \(P\)-dependent product of \(H\)-only factors. The remaining mathematical obligation is to show that this factor is common up to a normalizable scalar, or to solve the stronger product-valued cancellation system using the actual-position weights. Until that is established, the certificates are an exact combinatorial route rather than an exclusion of the original Davenport configuration.

## Product-valued normalization criterion

Suppose the unsafe top-degree term for fixed forbidden \(w\) factors as \(\alpha_P E_w\Omega\), where \(\Omega\) spans the relevant top exterior component and \(\alpha_P\ne0\) is the scalar contributed by the \(P\)-dependent \(H\)-only product. A linear combination with coefficients \(a_P\) must satisfy
\[
\sum_P a_P=1,\qquad
\sum_{P:\,\operatorname{gap}_P(w)=0}a_P\alpha_P=0
\quad\text{for every forbidden }w.
\]
Let \(B_{wP}=1_{\operatorname{gap}_P(w)=0}\) and \(d_P=\alpha_Pa_P\). The problem becomes
\[
Bd=0,\qquad \sum_P d_P/\alpha_P=1.
\]
Such a normalized vector exists exactly when \((1/\alpha_P)_P\) is not in the row space of \(B\). In particular, if two five-subsets \(P,Q\) have identical incidence columns in \(B\) but \(\alpha_P\ne\alpha_Q\), then the row-space obstruction is impossible: every row-space vector has equal \(P,Q\) coordinates, whereas \(1/\alpha_P\ne1/\alpha_Q\). This gives a concrete sufficient condition to test once the top-wedge factorization is established.

