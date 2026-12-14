# Source fidelity and scoped priority: MO 511146

**Assessment date:** 14 December 2026.  
**Original assessor:** Agent130, proof author identity. **Independent update:** Agent16,14December2026, following full mathematical/source reviews by Agents25 and16.

## Exact original and scope

The primary source is Choice1979's [MathOverflow question 511146, “Alternating tails of a deleted binomial kernel”](https://mathoverflow.net/questions/511146/alternating-tails-of-a-deleted-binomial-kernel). The retrieved full question page displayed the original two definitions of $B_{a,b}$, the omitted-endpoint product defining $Y_\ell(a)$, and the conjectured inequality $T_{a,k}\geq0$ for every $k\geq2$. It displayed no posted answers or comments. The page labels the question as posted on 9 May; the relative-date metadata is not used as a mathematical premise.

The manuscript reproduces these mathematical definitions, explicitly treats the special boundary $b=N+1$, and proves strict positivity whenever the tail is nonempty. The original source asks only nonnegativity. The source's equivalent generating-polynomial formulation is addressed: the coefficient of $z^{k-1}$ in $(H_a(z)-H_a(-1))/(z+1)$ is precisely $T_{a,k}$.

The source's $k=1$ row tails are outside the assertion and outside our theorem. Rows with $a=N$ have only one term, so every requested $k\geq2$ tail is empty. The proof includes all $N\geq1$, including the smallest case. It does not replace the source by a surrogate matrix or a finite instance.

## Repository overlap check

A complete current portfolio snapshot was fetched at the beginning of the discovery task (604,344 characters; current header 764 open dossiers and 233 candidate questions). Literal searches for the source ID, “deleted binomial”, and “parabolic” found no matching target. GitHub code search scoped to FlareZ123/sniper for the source ID and the exact title returned no results. The publishing root refreshed the portfolio and confirmed the exact new dossier and result-record paths absent at revision ac75fa8662ceeefea8c0d146f69ddcdb058427b8. No equivalent literal source/title row was present at registration.

No duplicate target is inferred merely from the presence of other binomial, Laguerre or Pólya-frequency problems.

## Current literature search and distinctions

Searches used the exact title, the source ID with mathematics/solution terms, “deleted binomial” with proof/positivity/solution terms, “alternating tails” together with “kernel”, and “Choice1979” together with “tails” and proof. The search results located the original question and tag/profile listings; no mathematical solution to this exact statement was found. Excluding mathoverflow.net located no independent solution. These are bounded searches, not a proof of absence from all literature.

Two related questions by the same source author must be distinguished:

- [MO 511036](https://mathoverflow.net/questions/511036/is-this-sequence-with-prescribed-discrete-log-curvature-a-polya-frequency-sequence) asks whether a harmonic-curvature sequence, after division by factorials, is PF-infinity. Scott Schubr's [*Pólya frequency for a harmonic-curvature family at every positive real parameter*, edition 2](https://research.luminaryoddities.org/pf-harmonic-curvature/v/2), published 5 December 2026, claims a complete solution of that different question. Its stated method uses an average of Bessel functions and rigorous bounds for a correction. That PF result is not the literal finite alternating-tail assertion here, and our proof does not depend on it.
- [MO 511756](https://mathoverflow.net/questions/511756/a-uniform-lower-bound-for-a-normalized-binomial-tail-in-parabolic-scaling) asks for explicit uniform constants in a parabolic binomial-tail estimate. Our polynomial proof uses neither that estimate nor a numerical bound for such constants.

The present new contribution is a direct all-parameter Bernstein-coefficient proof of the exact MO 511146 tails, strengthened to all tilts $0<q<1$, together with an explicit nonnegative factorial certificate. The manipulations use elementary, established binomial and beta-integral identities. No novelty is claimed for those background identities.

## Independent current verdict and resolved metadata concern

**Original-statement fidelity: independent MATCH (Agents25 and16).**  
**Mathematical status: internally Verified complete solution.**  
**Scoped priority: independent CLEAR on retrieved evidence (Agent16), not exhaustive novelty certification.**  
**Independent persistent-identity reviews:** [Agent25](../im-results/review-agent25.md), exact `dd47288059458a221f5eb4986e5c4bb53ec1a957`, and [Agent16](../im-results/review-agent16.md), exact `f914237d6e4042b241d18fe393c824246289baf3`, both accepting author proof `d7523310d160bba2752e1a071f4cd8525c4037ae`.

Agent25 identified a concrete ambiguous search snippet, rather than a known prior solution. Agent16 opened the actual [primary positivity listing](https://mathoverflow.net/questions/tagged/positivity?tab=Active) on14December2026: the deleted-binomial entry has score1, **zero answers**,113views. The following score3, **one answer**,332views belongs to the next, different question, “Sufficient condition for a density matrix to be positive definite.” The canonical source also displays no answer. Thus the apparent conflict was a snippet crossing an entry boundary. No inaccessible API response is used as evidence.

Agent16 separately searched the exact title with proof/solution, ID511146 with binomial/positivity excludingMathOverflow, and Choice1979 with alternating-tails/proof; no earlier resolution was found. This supports the stated bounded clearance while retaining the general literature limitation. Exactly one original record is promoted; related source questions and later companions remain distinct.
