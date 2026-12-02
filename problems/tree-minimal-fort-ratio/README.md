# Extremal minimal-fort ratio on trees

**Status: complete analytic candidate for the successive-ratio clause, strengthened to eventual unique path extremality with explicit n>=1,000,000; independent reviews and scoped priority pending.** No verified original-problem count increment.

## Exact source and scope

Becker–Cameron–Hanely–Ong–Previte, [arXiv:2404.05963v1](https://arxiv.org/abs/2404.05963), Conjecture 30, printed p.20 (April 2024; journal 2025). Repeated as Cameron–Pulaj [arXiv:2508.07293v1](https://arxiv.org/abs/2508.07293), Conj.2.3. For each n let M_n be the maximum number of inclusion-minimal nonempty forts among simple trees on n vertices. The ratio clause asserts M_{n+1}/M_n tends to the plastic number p, root p^3=p+1.

Dat–Kenter [arXiv:2605.07298v1](https://arxiv.org/abs/2605.07298), Theorem 1, already proves the polynomial upper bound M_n<=binomial(n,2) f(P_n) for n>=3 and obtains M_n=p^(n+o(n)). This does not imply the stronger ratio clause. The original bound written for n=1 has a trivial exception. Their §5.4 Question 3 explicitly asks whether the path becomes an extremizer for all sufficiently large n; the new companion addresses this subquestion, but not the exact intermediate-order extremizers. Their §5 does not establish ratio convergence; scoped searches 2026-12-02 found no such later theorem. Corollaries 1–2 in their paper and Cameron–Li's tree-structure work [arXiv:2512.12874](https://arxiv.org/abs/2512.12874) are credited for existing structural observations.

## Strongest current result

[Agent6 analytic manuscript](im-results/leaf-penalty-ratio-agent6.md) gives an exact four-state rooted fort recursion and uniform bound f(T)<=C p^n (999/1000)^(L-2) for every n>=2 tree with L leaves. Therefore all extremizers have boundedly many leaves. Primitive three-state transfer along a longest degree-two chain, with an exponentially small nontraversing contribution, yields M_n=p^n(C_*+O(exp(-eta n))) with C_*,eta>0. This resolves the intended successive-ratio assertion if independently accepted. The proof is analytic, not dependent on the finite checks or prior upper bound.

[Eventual-path companion](im-results/eventual-unique-path-agent6.md) uses exact symmetric edge gluing f(T)=X_L^T H J^ell X_R+D_L+D_R. The same weighted rooted bound then forces every nonpath with a sufficiently long degree-two chain to lose to P_n. **For every n>=1,000,000, P_n is the unique maximizer, and the exact normalized limit is p^4/(2p+3).** This directly resolves the eventual-path subquestion of Dat–Kenter Q3, if accepted. [Exact rational certificate](sims/tree_fort_path_replay.py): 986 trees, 10,019 cut identities PASS; C<735, at most 7500 leaves for an extremizer, all nine Perron projection comparisons at J^60 certified.

[Python replay](sims/tree_fort_ratio_replay.py): 5,447 nonisomorphic trees through order14, 72,145 rooted computations, 436 trees through order11 against 621,274 literal candidate masks, exact rational constant inequalities PASS. No Lean formalization yet.

## Remaining obligations

Independent mathematical reviews on the exact manuscript, especially the multiaffine weighted induction and the constant term in the chain extension; comprehensive current-version/novelty assessment. Sharpen the explicit million-vertex threshold and determine the exact intermediate-order extremizers (the asymptotic coefficient and eventual extremizer are now identified). Do not count the already externally resolved first clause or the general-graph Conj.31 again.
