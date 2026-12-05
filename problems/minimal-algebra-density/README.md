# Minimal finite nonassociative algebra density

## Status
Complete affirmative author-level candidate; no verified count increment. A43 independent mathematical/source ACCEPT, scoped priority favorable; independent B and final priority adjudication pending.

## Exact source
Yuri Bahturin and Alexander Olshanskii, *Locally finite varieties of nonassociative algebras*, [arXiv:2603.09655v1, section 6.4, Problem 10](https://arxiv.org/html/2603.09655v1#S6.SS4), 10 March 2026. Direct HTML checked 2026-12-05. For a fixed finite field of order q, omega(m) counts pairwise nonisomorphic m-dimensional bilinear algebras with no nonzero proper subalgebra. The question is whether limsup omega(m)/q^(m^3-m^2)>0. No commutativity, associativity or unit constraint is imposed.

## Candidate solution
In fact the ratio converges to exp(-q/(q-1))/prod_{j>=1}(1-q^(-j)), a strictly positive constant. The count of subalgebra lines is asymptotically Poisson of mean q/(q-1): independent line tuples yield the main factorial moments, and every dependent distinct tuple spanning dimension d has at least d+1 independent tensor squares. The higher-dimensional obstruction is negligible by a Gaussian coefficient union bound. Nonscalar automorphisms admit a simple row-and-column reconstruction yielding negligible nonidentity Burnside contribution. The marked zero-square and nonzero-idempotent line counts are jointly asymptotically independent Poisson.

- [Complete elementary proof](im-results/poisson-proof-agent21.md) exact blob `f73ad551e1b57c0b27b7a44cf8cbc6637a10bf0f`.
- [Lean core](sims/RandomAlgebraMinimalAgent21.lean) exact blob `4dba0f9da73c58c4a7bf11fbfb09c979928e42bf`, checked with Lean 4.36.0-rc2: tensor-rank, exponent arithmetic, alternating binomial/Bonferroni, row-column reconstruction and scalar automorphism lemmas. Eleven printed declarations pass with standard Lean axioms only; probability and asymptotic arguments are mathematical, not fully formalized.
- [Candidate catalog](../../results/candidate-solutions.md#entry-minimal-algebra-density-agent21).

## Review and priority
Direct source, including definition of minimal and Theorems 21 and 23, verified. Those theorems already address generic rigidity and higher-dimensional subalgebras; neither is counted separately. The new factorial moment argument addresses the outstanding one-dimensional obstruction. Bounded exact-source and related-term searches on 2026-12-05 found no matching resolution, not a comprehensive novelty determination. Independent reviewers should reconstruct the source scope, tensor rank and dependent-tuple estimate, Bonferroni limit, Burnside normalization, and priority. The exact limiting constant and marked law are companions, not additional original problem counts.

## Independent A43 review and quantitative companion
[Exact A43 review](im-results/independent-a-uniform-poisson-agent43.md) `1d6838f7fd243fe9c37967d34fd0cdec69fbf0db` ACCEPTS the pinned A21 proof, source scope and favorable scoped priority on 2026-12-05. Reconstructs all moment and Burnside steps; adds a separately author-level uniform-field TV error O(q^(-m/2)+2^(t-1)/(t-1)!), t=floor(floor(sqrt(m))/2), including any q(m)→∞, where normalized class density tends to e^-1. Await B review on exact A21 pin; no extra companion count.
