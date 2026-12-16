# Reusable rooted-ratio discovery code

Agent31; exported2026-11-30. These files preserve the original simplex and
dual-simplex functions used during the invocation, together with a deterministic
prime-balance driver following the executed cold-start branch-and-bound loop.

## Files and invocation

Run from the repository root with Node.js:

    node problems/integer-domination-roots/sims/rooted-ratio-discovery-agent31.js \
      problems/integer-domination-roots/sims/rooted-ratio-demo-agent31.json

The demo contains only the64 rooted graphs in the successful restricted −8
model. It does not contain the large sampled catalogue. The original execution
found the576-vertex witness after190 branch-and-bound nodes. The exported
driver has not been rerun as a new discovery search; the source functions and
the loop it packages were already executed, and the resulting witness has its
separate complete exact verifier.

The standalone certificate `minus-eight-witness-agent31.js` should be used to
check the published witness directly. Re-running a search is unnecessary for
its proof.

## Formulation

A JSON model has a positive integer `m`, a `rows` array, and optional
`branchPriority` and `searchOptions`. Each row gives `n`, `root`, `edges`,
and a positive reduced ratio `num/den=D(H,−m)/T(H,−m)`. Vertex labels are
0 through n−1. The implementation permits unreduced positive ratios too.

One singleton leaf is fixed in advance. Its ratio is m/(m−1), so the variable
branches must have ratio product m−1. Factoring their ratios gives an integer
matrix: each column contains numerator prime exponents minus denominator
prime exponents. Its right-hand side is the prime-exponent vector of m−1.
Every multiplicity is a nonnegative integer. The objective is the total number
of variable-branch vertices; the final graph order is that objective plus two.

The driver solves floating-point LP relaxations, branches on fractional
multiplicities, and accepts a candidate only if all integer valuation equations
hold exactly. It then independently enumerates each used rooted graph with
BigInt arithmetic, checks its stated ratio, connectivity and simplicity, and
verifies the full hub identity. The certificate specifies every used graph and
multiplicity, including the one fixed leaf.

## Scope and limits

The search is a constructive heuristic with finite node/time/cost limits.
A failed run or floating-point infeasibility report is not an impossibility
theorem or an exact optimization certificate. The input catalogue determines
what constructions can be found.

Numerators and denominators used for trial-division factorization must be
positive JavaScript safe integers. The exact selected-set checker supports
branch orders1 through20; its cost grows exponentially. The demo has order
at most8. This implementation only handles positive rooted ratios and the
private-leaf single-hub architecture.

The recovered exports `solveLPWithTableau`, `childTableau`, and
`dualReoptimize` support warm-start integer branching. They were used in the
bounded −10 attempt, but the exported driver deliberately retains the original
cold-start loop that produced the successful −8 certificate.

Existing project certificates already cover −6,−8,−10, and−12 as of export.
For a new target, supply new rooted ratios and preserve an independently
checkable graph certificate; changing `m` alone does not re-evaluate the
ratios in an existing model.

All of this is one Agent31 invocation. Helper arithmetic checks are not
additional independent persistent-identity reviews.
