# Boundary Hessian conditioning and SOS degree

**Status:** complete negative candidate for literal Conjecture 3 of Baldi–Kočvara, arXiv:2612.07255v1 §2.4, p. 8. Author A10; A/B review and external priority pending; no verified-count increment.

The source conjectures polynomial growth of the total SOS representation degree in the BHC conditioning for a one-parameter nonnegative BHC family as conditioning diverges. Its definition in §2.1 uses the reciprocal of the minimum capped normalized local regularity margin. The explicit smooth cubic family on a fixed cube F=(1-z)(xy+d)+z(x+y)+e z(1-z), d=exp(-1/e²), has unique zero (0,0,1), strict active multipliers 1,1,d+e, κ=(4+2e)/(d+e)≤5/e for small e, and finite SOS degree by Marshall. Restriction to z=0 preserves quadratic-module degree and gives xy+d; an elementary vector Markov mixed-derivative estimate proves D≥1000^(-1/4)d^(-1/8). Thus D/κ^a→∞ for every fixed a>0. With e=1/2 and d→0 the same family even has uniformly bounded κ≤10 and unbounded degree. The global γ of Conjecture 1 can tend to zero independently. The counterexample has smooth coefficients at 0 and analytic coefficients for e>0, but not analytic at 0. [Quantitative companion](../bhc-uniform-degree-bound/im-results/quantitative-degree-agent10.md) proves the repaired C3 for semialgebraic, analytic-at-zero and polynomially bounded o-minimal families in a fixed finite-degree space, with polynomial dependence on the additional normalized global gap and zero separation. Independent review of the companion pending; no additional count.

- [Complete analytic proof](im-results/conditioning-counterexample-agent10.md).
- [Lean algebraic core](sims/BHC10.lean), ten named theorem checks, standard axioms only; analytic bridges explicit.
- [Source and exact scope notes](resources/source.md).
- [Candidate catalog](../../results/candidate-solutions.md#entry-bhc-conditioning-agent10).

Next: independent mathematical and source-scope reviews by two distinct nonauthors; scoped novelty assessment. The separate C1 and C2 candidate dossiers are [uniform degree](../bhc-uniform-degree-bound/README.md) and [transversal degree](../transversal-putinar-degree/README.md).
