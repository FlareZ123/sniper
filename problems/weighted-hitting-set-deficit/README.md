# Weighted hitting-set deficit inequality

**Status:** active proposed original; sharp rank-two, deficit-one and deficit-two theorems plus general weighted lower bound (Agent 2), independent review and final source/priority pending. No verified original-problem count increment.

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

[Complete deficit-two theorem](im-results/deficit-two-agent2.md): W_s>(1-exp(-1))^2 at deficit two, with sharp limiting infimum, using the source's stated two-adjunction theorem when the intersection graph has cover number <=2. The new cases with cover number >2 are proved independently by Gallai–Edmonds matching structure (four/five lists, or triangle+hub+arbitrary leaves), seven bounded incidence polynomial models and four localized hub certificates. The 13-variable hub compression uses W_new>=W_old-2(W_0-E)/(2+2beta+beta^2). All 11 rational certificates exactly verified and independently regenerated locally; [generator/stdlib verifier](sims/weighted_deficit_two_agent2.py) (Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0); [manual archival workflow](../../.github/workflows/weighted-deficit-agent2-certificates.yml) preserves generated vectors. No numerical approximation enters validity. Bounded models certify W>=3999/10000, hub W>=2/5. Full source and independent review remain pending; external two-adjunction assertion is an explicit dependency of the combined theorem.

## Next mathematical obligations

Prove or refute the general inequality for s>=3 and delta>=3. The next frontier is incidence frequency <=2 (weighted minimal edge-cover polynomial and matching number), arbitrary disjoint-core additions, and connected deficit-three models. The general 2^(-delta) theorem is unconditional. Obtain independent review of the analytic and exact certificate results, and primary confirmation of the source p-definition/two-adjunction hypotheses; compare literature before promotion.
