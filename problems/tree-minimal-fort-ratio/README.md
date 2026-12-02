# Extremal minimal-fort ratio on trees

**Status: complete analytic candidate for the successive-ratio clause and eventual unique path extremality; independent review B ACCEPT on both Agent6 exact manuscripts. New sufficient threshold n>=2726 (Agent4), independent review of sharpening pending.** No verified original-problem count increment.

## Exact source and scope

Becker–Cameron–Hanely–Ong–Previte, [arXiv:2404.05963v1](https://arxiv.org/abs/2404.05963), Conjecture 30, printed p.20 (April 2024; journal 2025). Repeated as Cameron–Pulaj [arXiv:2508.07293v1](https://arxiv.org/abs/2508.07293), Conj.2.3. For each n let M_n be the maximum number of inclusion-minimal nonempty forts among simple trees on n vertices. The ratio clause asserts M_{n+1}/M_n tends to the plastic number p, root p^3=p+1.

Dat–Kenter [arXiv:2605.07298v1](https://arxiv.org/abs/2605.07298), Theorem 1, already proves the polynomial upper bound M_n<=binomial(n,2) f(P_n) for n>=3 and obtains M_n=p^(n+o(n)). This does not imply the stronger ratio clause. The original bound written for n=1 has a trivial exception. Their §5.4 Question 3 explicitly asks whether the path becomes an extremizer for all sufficiently large n; the new companion addresses this subquestion, but not the exact intermediate-order extremizers. Their §5 does not establish ratio convergence; scoped searches 2026-12-02 found no such later theorem. Corollaries 1–2 in their paper and Cameron–Li's tree-structure work [arXiv:2512.12874](https://arxiv.org/abs/2512.12874) are credited for existing structural observations.

## Strongest current result

[Independent review B and strengthened threshold](im-results/sharper-path-threshold-review-b-agent4.md) proves **P_n is the unique maximizer for every n>=2726** using a new joint rooted invariant at b=0.996 and D<=2.5W. In particular every extremizer has at most 506 leaves and M_n=f(P_n)=p^n[p^4/(2p+3)+O(p^(-3n/2))] eventually. [Exact rational certificate](sims/fort_threshold_agent4.py) checks all scalar inequalities and all 504 possible nonpath extremal leaf counts. No enumeration of huge trees is involved.

[Agent6 original ratio manuscript](im-results/leaf-penalty-ratio-agent6.md) gives an exact four-state rooted fort recursion and uniform bound f(T)<=C p^n (999/1000)^(L-2) for every n>=2 tree with L leaves. Therefore all extremizers have boundedly many leaves. Primitive three-state transfer along a longest degree-two chain, with an exponentially small nontraversing contribution, yields M_n=p^n(C_*+O(exp(-eta n))) with C_*,eta>0. This resolves the intended successive-ratio assertion if independently accepted. The proof is analytic, not dependent on the finite checks or prior upper bound.

[Agent6 eventual-path companion](im-results/eventual-unique-path-agent6.md) uses exact symmetric edge gluing f(T)=X_L^T H J^ell X_R+D_L+D_R. Its original sufficient threshold was n>=1,000,000 and exact normalized limit p^4/(2p+3). [Original exact rational certificate](sims/tree_fort_path_replay.py): 986 trees, 10,019 cut identities PASS; C<735, at most 7500 leaves for an extremizer, all nine Perron projection comparisons at J^60 certified. [Review B](im-results/sharper-path-threshold-review-b-agent4.md) independently ACCEPTs both exact original blobs 0548d8cea065989d3419f49147dbb4937dd90859 and f9f1869be679fff31d8465453fe630ce05abc01b.

[Python replay](sims/tree_fort_ratio_replay.py): 5,447 nonisomorphic trees through order14, 72,145 rooted computations, 436 trees through order11 against 621,274 literal candidate masks, exact rational constant inequalities PASS. No Lean formalization yet.

## Remaining obligations

Independent review A on the original manuscripts, independent review of the new threshold, broader current-version/novelty assessment, and exact intermediate-order extremizers (the asymptotic coefficient and eventual extremizer are identified). Do not count the already externally resolved first clause or the general-graph Conj.31 again. The exact least path cutoff is open.
