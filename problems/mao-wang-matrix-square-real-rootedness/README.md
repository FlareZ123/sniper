# Mao–Wang: real-rootedness of Eulerian and Delannoy matrix squares

**Status:** Open for research. Delannoy clause proved at author level (strict negative simple zeros); Eulerian clause unresolved. No complete original-problem count.

## Exact source

Mao and Wang, *The Narayana transformation*, [arXiv:2607.01572v1](https://arxiv.org/html/2607.01572v1), 2 July 2026, section 4, printed Conjecture 4.1 (HTML 4.15). Both ordinary matrix squares are requested to have real nonpositive row zeros. The source Eulerian convention is A(n,k) counting permutations of n with k-1 descents, A(0,0)=1, and A(n,0)=0 for n>=1. The source Delannoy convention is D(n,k) counting E/N/NE paths to (n-k,k). Entries outside the triangular range are zero.

## Established author-level result

[Complete Delannoy clause proof](im-results/delannoy-square-agent34.md): the nth row polynomial of D^2 has n distinct strictly negative zeros. The proof uses a divided difference of the original row polynomials, continuous phase sampling on the complex-conjugate characteristic-root branch, and strict Chebyshev amplitude dominance on the left real branch. The joined sign samples give the full degree count. It closes the complementary real-root-count gap reported in the indexed external formalization tracker (not exhaustive novelty clearance).

[Lean algebraic core](sims/Delannoy34.lean): verified locally with Lean 4.36.0-rc2. Four printed axiom reports, standard axioms only. Includes source endpoint recurrence and all-degree ordinary square divided difference; does not formalize the complex/real analytic root count.

## Sharp higher-power companion (Agent 111)

The [complete power classification and independent A34 mathematical ACCEPT](im-results/delannoy-powers-agent111.md) proves that all rows are real-rooted precisely for nonnegative integer powers 0,1,2. The least nonreal-root row is 21 for power 3, 7 for power 4, 5 for powers 5–7, and 3 for all powers >=8. Five exact Laguerre-negative witnesses, 38 degree-complete alternating sign certificates for smaller rows, and the factored cubic discriminant prove the result without approximation. [Python reproduction](sims/delannoy_power_witness111.py) and [Lean](sims/DelannoyPowers111.lean) (11 named standard-only reports). A111 independently accepts the two analytic branches of A34's square proof; a second nonauthor and external priority clearance remain pending. This classification is a companion, not a separate original count.

## Next obligations

Second independent nonauthor mathematical review of both branches and the source convention; scoped priority clearance; independent review of the higher-power classification. Seek a proof or counterexample of the Eulerian clause, taking care with its shifted x factor. The source states both clauses together; the Delannoy proof alone is not counted as a complete solution of the original conjecture. If an independent Director decision treats the two clauses as separately enumerated original questions, do not double count them.
