# All-length endpoint strong-Rayleigh conjecture — disproved

**Current status (2026-12-14): false.** See [the exact obstruction and frozen-prefix theorem](../im-results/endpoint-obstructions-agent32.md). The [three-step theorem](../im-results/three-step-kernel-agent32.md) already gives a negative Rayleigh difference -18 at x_3=-6 for H=(1) -> T=(1)^4, although all three-step diagonal kernels are real-rooted. Four-step kernel H=(1) -> T=(1)^5 has a Rayleigh difference -4632 at x_3=-6,x_4=30; five-step diagonal real-rootedness and eight-step ordinary log-concavity also fail. All three obstructions persist at arbitrarily large starting orders and lengths by the exact frozen-prefix and forced-maximum-suffix reductions. Two-step real stability remains valid; original P47 global unimodality is unaffected.

The following original exploration is retained as historical working evidence, not an active conjecture or proof route. Its r=4 grid and r=5 pairwise-covariance tests did not certify stability.

---

# All-length endpoint strong-Rayleigh conjecture

Status: conjecture; not an established theorem.

## Statement

Let S be a deficit state, T an endpoint reachable after r insertions, and let
[
F_{S,T}^{(r)}(x_1,ldots,x_r)
=sum_{w:S	o T}prod_{i:,	ext{step }i	ext{ is lucky}}x_i.
]
Conjecture: every such multiaffine polynomial is real stable.

This strengthens the univariate endpoint-kernel conjecture (set every x_i=q). If true, the lucky-position set conditioned on the terminal state is strongly Rayleigh and hence negatively associated. It does **not** imply that the global polynomial is real-rooted: summing over terminal states is a mixture, and stability need not survive that operation.

## Established base case

For r=2, every endpoint kernel is bivariate real-stable. Write
[
K_{S,T}(x,y)=A_{00}+A_{10}x+A_{01}y+A_{11}xy.
]
The exact criterion is (A_{10}A_{01}ge A_{00}A_{11}). The unique endpoint with both extreme patterns BB and AA is (Scup{M,M}), whose four counts are
[
(c(c+1),,h(c+1),,c,,1),
]
and whose Rayleigh difference is ((h-1)c(c+1)>0). Every other endpoint has (A_{00}=0) or (A_{11}=0). See [the two-step stability manuscript](../im-results/two-step-kernel-realrooted-agent32.md).

For an empty starting state, the first insertion is deterministically lucky, so the two-step kernel has the form (x(a+by)) and is stable.

## Finite evidence

The reproducible experiment is [endpoint_fiber_stability_experiment32.py](../sims/endpoint_fiber_stability_experiment32.py):
- r=3: all Rayleigh differences are checked exactly for nonnegativity on the full real line, for parent orders through 6.
- r=4: Rayleigh differences are sampled on a finite grid, for parent orders through 5. This is exploratory only and cannot certify real stability.
- r=5: pairwise conditional covariances are checked exactly, for parent orders through 4. Pairwise negative correlation is necessary but not sufficient for strong Rayleigh stability.

**Correction (2026-12-14):** the historical no-counterexample assertion was false. The exact r=3 checker raises a nonstable-fiber assertion already at parent order one; the independent mask-count diagnostic reproduces the -18 witness. The r=4/r=5 statements are only historical test proposals, not universal proofs.

## Candidate proof routes

1. **Reverse-parent interlacing.** A target Dyck state has one A-parent and a structured family of B-parents obtained by deleting eligible adjacent high-position pairs. Prove that the predecessor-fiber polynomials form a compatible/interlacing family, so their weighted sum with the final-step variable preserves stability.
2. **Rayleigh-difference injection.** For fixed i,j and fixed values of the other indicators, (A_{10}A_{01}ge A_{00}A_{11}) compares pairs of histories with statuses 10/01 against 00/11. Construct a pairwise switching injection preserving the common endpoint and all other luck indicators. The two-step proof is the base case.
3. **Matching/strong-Rayleigh representation.** Seek a graph, matroid, or other stable combinatorial model for each endpoint fiber. The existing neutral-switch matching-polynomial construction may supply local moves, but its current theorem concerns a subset of histories and does not yet represent the full endpoint fiber.

## Next decisive experiments

- Extend exact r=3 Rayleigh checks to higher parent orders and preserve any counterexample with a complete coefficient table.
- Replace the r=4 grid test with an exact nonnegativity certificate for each bivariate Rayleigh difference (e.g. a sum-of-squares or exact quantifier-elimination certificate).
- Search r=5 fibers for an exact negative Rayleigh witness before investing in a general proof.
- Characterize reverse parents in the Dyck/high-position encoding and test whether they form a chain in a natural dominance order.

The conjecture is a route toward understanding the mixture over terminal states, not a resolution of the original global unimodality problem.
