# Scherbak: universal nondegeneracy of truncated-binomial Schubert planes

**Status: Complete candidate; independent review and external priority pending.**

Original source: I. Scherbak, [arXiv:math/0409329v3](https://arxiv.org/abs/math/0409329), section 6.1, printed page 19; Theorem 7 and Definition 3. The question asks whether every plane spanned by truncated binomials of strictly increasing degrees ending at d is nondegenerate for N>1. This general question is distinct from the paper's rank-two Conjecture 3.

**Negative answer:** d=9, N=4, degrees 1,2,3,5,9. The dimension-three and dimension-four intermediate Wronskians are proportional to x²(1+3x) and x³(1+3x)². The full Wronskian is proportional to x⁵(1+x)⁵. Thus the nonsingular root -1/3 is common to adjacent intermediate Wronskians and double in the latter. An elementary derivative lift extends the failure to every N≥4.

- [Proof, source mapping, and extension](im-results/counterexample-agent62.md)
- [Exact Lean checks](sims/ScherbakDegeneracy62.lean)
- [Independent integer determinant program](sims/check_counterexample.py)

Do not count this as an internally verified original until independent reviewers and source/priority checks accept it. The rank-two assertion is not claimed as new; rank three remains a separate potential question.

## Additional structural results

[Exact recurrence and width-two classification](im-results/residual-recurrence-width-two-agent62.md): all additional-root polynomials have positive coefficients and avoid 0,-1; a repeated residual root is exactly a common root with its predecessor. In residual width ≤2, after stripping initial zeros and writing r linear residuals followed by L quadratics, degeneracy occurs exactly at a position 1≤ell≤L satisfying r²(d-r-1)=ell(r²+4d), with d the reduced ambient degree. Includes infinitely many primitive flags. Rank-three finite exclusions (4,749,416 prefixes over two ranges) are exact, not an all-degree theorem. Five Lean algebra checks and 34,220 exact rational formula cases passed locally. No new original-problem count.

## Additional rank-three results

[Symbolic all-ambient-degree certificate](im-results/rank-three-symbolic-agent62.md): for c<=14, all 364 positive-index triples 1<=a<b<c have nonzero shifted resultant with coefficients of one sign, excluding degeneracy for all d>c. Analytic exclusion for (a,b)=(1,2),(2,3), arbitrary c; any real rank-three degeneracy must have parity odd,even,even. General rank three remains open; no additional original solution count. Local exact symbolic checks and four strict Lean scalar declarations passed.
