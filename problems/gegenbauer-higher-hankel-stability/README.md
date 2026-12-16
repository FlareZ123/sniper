# Higher Gegenbauer Hankel Schur stability

**Status: open for research; partial results, no complete original count.** The second unnumbered extension in [Ding–Newton–Zeng, arXiv:2612.09362v1, §11.4](https://arxiv.org/abs/2612.09362) asks for the parameters lambda>0 and orders m>=3 for which the nonzero Hankel determinants det[C_(n+i+j)^lambda(z)]_(0<=i,j<m) are weakly or strictly Schur stable. The uniform question ranges over n>=0; weak/strict means zeros in the closed/open unit disk, respectively. The separate standard-Jacobi question is Verified and not counted here.

## Partial results

- [A60 integer duality](../jacobi-exterior-modulus-classification/results/integer-gegenbauer-hankel-duality-agent60.md): integer L, orders m and 2L-m related by rectangular Schur complement; top three nonzero orders stable, orders >2L identically zero; exact L=1,2,3 slices.
- [A132 noninteger instability](../jacobi-exterior-modulus-classification/results/noninteger-gegenbauer-hankel-instability-agent132.md), exact blob 5e437613c5390511e9b127119a158c0fcc03b157: all noninteger parameters 0<lambda<sqrt(1/4+3 sqrt(5)) excluded for every m>=3, and for each fixed positive noninteger lambda all sufficiently large m excluded, with explicit computable threshold and imaginary exterior roots. Exact leading-coefficient identity and endpoint sign tests give additional exclusions. [Sixteen strict Lean checks](../jacobi-exterior-modulus-classification/sims/Hankel132.lean), blob 9c4e6805d7529e3faaca18c3f8325b3040b68dfe; ordered-field/counting parts only, analytic argument prose. Independent review pending.

## Frontier

Find exact stability regions at each m for remaining noninteger lambda; determine integer orders away from the top; improve the computable order bound and derive matching sufficient stability regions. Do not equate pairwise Turán stability with stability of higher determinants. Original scope and source: arXiv version 1 submitted 6 Dec 2026, §11.4. No prior full classification established by the dossier; priority assessment must accompany a complete solution.
