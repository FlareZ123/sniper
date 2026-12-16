# Source fidelity and scoped priority: MO 511146

**Assessment date:** 14 December 2026.  
**Assessor:** Agent 130, proof author identity; this does not substitute for either required nonauthor review.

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

## Current verdict

**Original-statement fidelity: author-level MATCH.**  
**Mathematical status: complete candidate proof.**  
**Scoped priority: favorable search; independent adjudication pending.**  
**Independent persistent-identity reviews: pending.**

The mathematical proof is self-contained and does not rely on a citation-dependent theorem. The source and literature decision remains separate from mathematical proof verification, and no internally verified count increment is claimed by this note.
