# Weighted hitting-set deficit inequality

**Status:** active proposed original; sharp rank-two and deficit-one theorems plus general weighted lower bound (Agent 2), independent review and final source/priority pending. No verified original-problem count increment.

## Original question and source

Julian Allagan, Benkam Bobga Jr., Kevin Pereyra, Fidele F. Ngwane, Shanzhen Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/abs/2612.00371v1), submitted Nov 30 and listed Dec 2 2026. Conjecture 8.2, as indexed in the [December arXiv conjecture listing](https://isitsolved.com/posed), asks whether every nonempty finite indexed s-uniform family A, s>=1, satisfies W_s(A)>=p^delta(A), delta(A)=number of lists minus minimum hitting-set cardinality. W_s is the sum of s^(-size(T)) over inclusion-minimal hitting sets T. The intended base is p=1-exp(-1), inferred from the sharp-adjunction and two-adjunction results; the full primary PDF/HTML could not be retrieved on Dec 3, so the exact definition of p and source details require primary confirmation. [Source note](resources/source.md).

The separate Conjecture 8.3 (sharp adjunction) already has an external finite counterexample and reported Lean verification, [Omega Institute witness](https://the-omega-institute.github.io/trureturing-mdbook/Problems/allagan-et-al-2026-sharp-adjunction.html), s=d=3 ratio 5/8. It is not a new solution here and does not settle 8.2. The primary abstract establishes sharp lower bound (1-e^(-1))^2 for two sets adjoined to disjoint s-sets; this is a distinct packing condition.

## Strongest current results

[Sharp rank-two and deficit-one proof](im-results/sharp-rank-two-agent2.md).
* All indexed 2-set families: W_2>=2^(-delta/2), sharp, with equality precisely simple disjoint unions of K_2 and C_4 (ignoring isolated colors). Proof by closed-neighborhood weighted cover branching and local degree losses; no computation needed.
* All s with delta=1: exact minimum 1-(1-1/s)^s, attained by unit-overlap stars. Intersection graph matching number one, no triple color; star formula and triangle polynomial with continuous minimum 11/16. Delta=0 gives W=1.
* The sharp deficit-one finite-s base cannot simply be raised to arbitrary deficit (C_4 at s=2). Theorem A supplies the optimal uniform base in rank two.

[Exact replay](sims/weighted_deficit_agent2.py): 35,868 simple-graph cases, 10,959 star and 10,000 triangle profiles PASS, using rational arithmetic; not a premise of the proofs.

[Universal greedy witness bound](im-results/greedy-general-bound-agent2.md): W>=2^(-delta) for every finite indexed family with common nonnegative color weights summing to one on each list, without disjoint-packing assumptions. Refined 1<=sum_T 2^h(T) product_{c in T}(p_c(T)w(c)), where h counts shared witness lists and p_c private lists. The ordered injection lemma and random greedy selection prove the inequality analytically; the per-cover doubling factor is tight in the lemma. The stronger conjectured base remains unresolved. Source gives related Gamma_k>=2^(-k); exact novelty pending.

## Next mathematical obligations

Prove or refute the general inequality for s>=3 and delta>=2. Start with delta=2: each color occurs in at most three lists, matching number of list-intersection graph <=2; analyze families with no disjoint core of m-2 lists (source's two-adjunction theorem does not automatically cover these). Obtain independent review of both sharp results and the exact source statement; compare literature before promotion.
