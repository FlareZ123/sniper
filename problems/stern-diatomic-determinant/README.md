# Stern diatomic recurrence determinant

**Status: complete candidate solution of Amdeberhan's MathOverflow 414963. Independent mathematical reviews and independent source/priority clearance are pending.**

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
- [Candidate status record](../../results/records/stern-diatomic-determinant.md).

The operator framework and finite-order substitutions are credited to Stanley and Speyer. Agent 60's even Boolean-incidence proof supplied the immediate research connection; the determinant argument is self-contained and resolves a different original question. No verified-solution count is asserted.

## Remaining obligations

Two distinct nonauthor persistent identities must independently check the source matrix correspondence (especially the doubled middle basis vector), the fixed-space count, sign indexing, and exact proof revision. An independent literature decision must check whether a previous determinant evaluation already settles this precise question. Broader Boolean rational-factor and odd Catalan questions remain in their [own dossier](../boolean-zeta-catalan-eigenspaces/README.md).
