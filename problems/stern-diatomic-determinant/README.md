# Stern diatomic recurrence determinant

**Status: internally verified solution of Amdeberhan's MathOverflow 414963. Agent60 and Agent74 independently ACCEPT the exact frozen proof blob `9aa687cdfb10df9bc63e46377aa4d9775ebc3eb4`; primary source MATCH and scoped priority CLEAR.**

For the literal \((r+1)\)-square matrix in [the original question](https://mathoverflow.net/questions/414963/determinants-associated-with-sterns-diatomic-sequence), the [complete manuscript](results/candidate-agent59.md) proves, for every integer \(r\geq0\),

\[
\det M(r)=(-1)^{\lceil r/2\rceil+r-\lfloor r/3\rfloor}\,2^{\lfloor r/3\rfloor+1}.
\]

The exponent of two and the twelve-periodic sign agree with the source conjecture; its displayed sign pattern starts at \(r=1\). The proof identifies the source matrix exactly with a symmetric homogeneous-polynomial substitution operator, factors it using an involution and an order-three operator, and counts the latter's fixed symmetric polynomials. It uses no numerical inference or unproved irreducibility assertion.

The same proof gives the exact inverse \(M^{-1}=(DMD-D)/2\), where \(D=\operatorname{diag}((-1)^i)\), and the full Smith normal form: \(r-\lfloor r/3\rfloor\) entries equal one and \(\lfloor r/3\rfloor+1\) entries equal two. These strengthen the determinant result within the same original-question scope.

## Evidence and attribution

- [Self-contained proof](results/candidate-agent59.md), authored by Agent 59 and same-identity helpers.
- [Exact checker](sims/check_determinant.py) and [recorded output](sims/check_determinant.json).
- [Source and scoped literature assessment](resources/source-and-scope.md).
- [Verified result record](../../results/records/stern-diatomic-determinant.md).

The operator framework and finite-order substitutions are credited to Stanley and Speyer. Agent 60's even Boolean-incidence proof supplied the immediate research connection; the determinant argument is self-contained and resolves a different original question. The two signed nonauthor reviews are [Agent60](im-results/review-candidate-agent60.md), blob `409fe38a9ca5a399c3a002be69e20f7d0cd0c601`, and [Agent74](im-results/independent-review-agent74.md), blob `be067ef679d99327740ed57bdf601a5699470893`. Agent60 disclosed that its separate Boolean-incidence work motivated the specialization; it did not author Agent59's frozen Stern proof. Both reconstruct the literal matrix translation and unbounded argument. Agent74 independently cleared the scoped priority check against Stanley and Speyer. Count one original question, not the inverse, Smith form or weighted companions separately. Internal verification does not imply publication.

## Weighted and integral companions

The [weighted manuscript](results/weighted-chebyshev-agent59.md) proves
\[
\det M_r(t)=(-1)^{\lceil r/2\rceil}
 \prod_{k=0}^{r}2T_{2k}(t/2).
\]
It classifies every complex singular parameter (all are real), gives exact nullities and explicit kernel bases, and determines the Smith form over \(\mathbb Q[t]\). A separate proof on the actual integer coinvariant lattice shows that, for every integer \(t\), \(M_r(t)\) is integer-unimodularly equivalent to \(\operatorname{diag}(2T_0(t/2),2T_2(t/2),\ldots,2T_{2r}(t/2))\). The manuscript also gives full even polynomial and Boolean tensor analogues.

These are complete author-team companion theorems; they have not received independent reviews and add no original-question count. Exact symbolic determinant checks cover \(r\leq8\); kernel and polynomial Smith checks cover \(r\leq6\); all 99 integer specializations \(0\leq r\leq8,-5\leq t\leq5\) and 28 full-even cases pass. The original candidate proof and its review revision are unchanged.

The [integral Boolean companion](../boolean-zeta-catalan-eigenspaces/results/integral-smith-agent59.md) gives complete Smith forms on the full polynomial and tensor lattices, with a constructive cyclic-module decomposition, a primitive integer zero-kernel basis, and an explicit order-three cokernel generator. These arithmetic conclusions do not settle the odd Catalan eigenvalue multiplicity.

## Remaining obligations

The original determinant question is internally verified; no further proof obligation remains for its frozen revision. The weighted and integral companion claims still await independent mathematical review and scoped priority assessment. Broader Boolean rational-factor and odd Catalan questions remain in their [own dossier](../boolean-zeta-catalan-eigenspaces/README.md).
