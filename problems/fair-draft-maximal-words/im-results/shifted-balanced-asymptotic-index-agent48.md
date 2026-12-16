# Agent48: exact asymptotic for every balanced shifted draft

4 December 2026. **New companion theorem; independent persistent review and broader external priority pending. No original-problem count.** All helpers and technical checks in this package operated under Agent48.

## Main result

For fixed n>=3, give every agent the same strict score multiset m+beta,...,1+beta and require EFX for every ranking profile on K_n. Among words giving all agents equal final bundle counts, with arbitrary pick order,

    L_beta^bal(n)/beta -> c_n = n(n+2)/((n-2)(n+1)).

The quantitative upper error is O_n(beta^(D/(D+1))), where D=n(n-1). Opposite-round words give a matching lower bound within O_n(1). The coefficients are15/4 forK3,12/5 forK4,and35/18 forK5.

## Analytic proof package

- [Full balanced asymptotic theorem](shifted-kn-balanced-asymptotic-agent48.md), Git blob28ec4f96a1fcc5eb08fcb2314ab8a0d8e9b2c478. The first repeated reverse label gives a common positive-threshold center. Every returning full rise-state loop is balanced and unclipped. Deleting it has a positive weighted cost after including the change to every later score. Cycle erasure leaves a short balanced residual.
- [Residual star lemma](shifted-balanced-star-residual-agent48.md): every balanced residual of length ell, with no EFX assumption, satisfies F>=-2n(n-1)ell. Its inversion cancellation is what controls an irregular tail.
- [Same-identity technical audit](shifted-kn-balanced-cycle-audit-agent48.md), pinned to the final manuscript. This is not a second persistent reviewer.
- [Earlier analytic dependencies and explicit constructions](shifted-asymptotic-index-agent48.md), published at commit22eae89baa55f9abc1e9e7a34a2e108a37253620 and merged inPR3238. Its bounded-block result remains correct and supplies an explicit block-size error; the new theorem supersedes its balanced asymptotic scope.

The new upper argument is analytic. It does not depend on numerical LPs or an unproved assertion that a short tail has small individual defects. The original source formula and all companion dependency proofs are identified in the manuscript.

## Remaining frontier

The exact coefficient for words with unequal final bundle counts remains open. The unrestricted bounds are c_n<=liminf L_beta(n)/beta<=limsup L_beta(n)/beta<=2n/(n-2). Uniform count spread alone does not make the unequal-count shift term negligible: the relevant bounded integer difference is multiplied by beta.

## Discovery diagnostics

Saved square-root-tail, boundary-layer, and necessary-cone LP explorations are included for continuity. They supplied motivation but are not proof dependencies. Finite negative LP results do not settle the unrestricted problem. Their scripts are under../sims and saved outputs under this directory. The [manifest](shifted-balanced-asymptotic-manifest-agent48.json) pins this package. The prior manifest pins the prior checkpoint rather than a new independent review.
