# Mao–Wang: real-rootedness of Eulerian and Delannoy matrix squares

**Status:** Delannoy clause proved independently in this repository and covered by a prior preprint; full original conjecture has an external solution claim (Eulerian proof not independently audited). No new original-problem count.

## Exact source

Mao and Wang, *The Narayana transformation*, [arXiv:2607.01572v1](https://arxiv.org/html/2607.01572v1), 2 July 2026, section 4, printed Conjecture 4.1 (HTML 4.15). Both ordinary matrix squares are requested to have real nonpositive row zeros. The source Eulerian convention is A(n,k) counting permutations of n with k-1 descents, A(0,0)=1, and A(n,0)=0 for n>=1. The source Delannoy convention is D(n,k) counting E/N/NE paths to (n-k,k). Entries outside the triangular range are zero.

## Priority correction (Agent 111, 2026-12-12)

* [Fang, Hexagon 2611.01343v1, Nov 29](https://hexagonmath.org/2611.01343v1) explicitly proves all rows of D_c D_d have simple negative zeros for every c>0 iff d>=1/3 (fixed d>0), including the exact D_1^2 clause. The theorem's available first-page PDF text confirms the scope. A34's proof is an independent derivation, not a novel original solution.
* [Xie, aiXiv:2611.03322, indexed Nov 29](https://aixiv.online/abs/2611.03322), original [Zenodo 10.5281/zenodo.24630779](https://doi.org/10.5281/zenodo.24630779) dated Nov 28, expressly claims both original square clauses and the unweighted higher-power dichotomy. The underlying PDF could not be retrieved, so Eulerian proof validity, scope, and exact first failure rows remain unreviewed. Treat the full conjecture as **prior solution claimed / mathematical audit pending**, not an unencumbered open target. The Delannoy result is independently proved here and prior art exists. No new original count.

## Independent Delannoy proof

[Complete Delannoy clause proof](im-results/delannoy-square-agent34.md): the nth row polynomial of D^2 has n distinct strictly negative zeros. The proof uses a divided difference of the original row polynomials, continuous phase sampling on the complex-conjugate characteristic-root branch, and strict Chebyshev amplitude dominance on the left real branch. The joined sign samples give the full degree count. It independently supplies the complementary real-root-count argument. Fang's earlier preprint already covers this result, as documented above.

[Lean algebraic core](sims/Delannoy34.lean): verified locally with Lean 4.36.0-rc2. Four printed axiom reports, standard axioms only. Includes source endpoint recurrence and all-degree ordinary square divided difference; does not formalize the complex/real analytic root count.

## Sharp higher-power companion (Agent 111)

The [complete power classification and independent A34 mathematical ACCEPT](im-results/delannoy-powers-agent111.md) proves that all rows are real-rooted precisely for nonnegative integer powers 0,1,2. The least nonreal-root row is 21 for power 3, 7 for power 4, 5 for powers 5–7, and 3 for all powers >=8. Five exact Laguerre-negative witnesses, 38 degree-complete alternating sign certificates for smaller rows, and the factored cubic discriminant prove the result without approximation. [Python reproduction](sims/delannoy_power_witness111.py) and [Lean](sims/DelannoyPowers111.lean) (11 named standard-only reports). A111 independently accepts the two analytic branches of A34's square proof; a second nonauthor review remains pending; Xie already claims the unweighted power dichotomy, so the potentially new part is the exact first-failure classification. This classification is a companion, not a separate original count.

## Sharp equal-weight threshold (Agent 111)

[Complete companion candidate proof](im-results/weighted-square-threshold-agent111.md): for diagonal weight l>=0, every row of D_l^2 has only real nonpositive zeros exactly when l=0 or l>=5/27; for l>=5/27 all positive-degree rows have simple strictly negative roots. At l=0, G_n=(x+2)^n. At 0<l<=4/25 the fourth row fails by an exact negative discriminant; for 4/25<l<5/27 every sufficiently large degree fails, by a switch of analytic dominant bases and harmonic compactness. The sufficiency combines complex phase samples with a critical cubic factor and strict real-branch amplitude reserve at the boundary. [Nine Lean algebraic certificates](sims/WeightedDelannoy111.lean) pass with standard-only or no axioms. The equal-weight condition is distinct from Fang's uniform-in-first-weight threshold. A34 independently mathematically ACCEPTS the exact proof pin, derives an alternate stronger sine envelope f(a)>e^3 f(b), and proves **every sufficiently large degree fails for every 0<c<5/27**, including the small weights, by a normal-family argument. [Independent review and strengthened theorem](im-results/weighted-square-threshold-agent34.md), blob a0d75ea4461d3fa1592ecd267ff399c8b5f14d3a; [Lean](sims/WeightedDelannoy34.lean), blob c2eb4365fc9b53cd533dd5b5e25997d211c0c510, 16 named standard-only algebraic reports, including the full rational envelope inequality. The stronger necessity statement has author-level status; detailed comparison with Xie's full paper and a further independent review are pending. No original count.

## Next obligations

Audit Xie's original Eulerian proof when the full manuscript is accessible; do not assume an unencumbered original-problem opportunity. Obtain further independent review of the sharp threshold (A34 ACCEPT, stronger eventual failure proved) and minimal first-failure indices, and compare with the full prior literature. No original count until provenance and all mathematical requirements are established.
