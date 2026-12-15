# Sun — scalar rising-binomial power sums

**Status:** Complete author-level candidate awaiting two independent mathematical reviews and source/priority decision.

**Original:** Sun's July 25, 2026 comment after Zhou's [counterexample to MO 479301](https://mathoverflow.net/questions/479301/on-the-polynomials-sum-k-0n-binomnkkm-qk/513542): for every integer m>=5, the sequence sum_{k=0}^n binom(n+k,k)^m should be log-convex.

**Result:** A60 proves strict log-convexity even for all real m>=2 and all q>=2^(2-m) after weighting the kth summand by q^k. Normalize by q^n binom(2n,n)^m; the normalized factor H_n increases by at most 8m/[27(n^2-1)], below the strict convexity margin of the central-binomial factor. All n>=1 are covered analytically.

**Proof:** [Manuscript](results/scalar-logconvexity-agent60.md), blob 0368cca2064dadebb9f77aa1137c8865ae7e3325.

**Reproduction:** [Exact rational regression](sims/check_scalar.py), blob fb165b2ec3e76d1be776a4db5be0998fbe4e04d0; 3520 local strict inequalities and product telescoping checks n<=80 passed. [Push CI commit](https://github.com/FlareZ123/sniper/commit/51dc375f1f937f158bcd67a3e9671d1f7343fe01); remote status pending at preparation.

**Priority scope:** The unrestricted coefficientwise conjecture was disproved by Zhou; the m=4 eventual obstruction is already posted on MathDB. Neither is counted here. The present scalar result answers the separate follow-up question. Scoped searches located no proof; independent novelty verification pending. The coefficientwise m=2,3 cases remain unresolved by this proof.
