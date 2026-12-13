# Bašić — maximum sigma-irregularity of trees: the residual small-order range

**Status: internally verified original residual characterization.** A35 and A115 independently ACCEPT the exact A3 proof; A5 independently ACCEPTs and reconciles the source-access HOLD using A115's full-text comparison and the independently visible original and August abstract: source MATCH, scoped priority CLEAR. The prior large-order theory and universal one-medium structure are not counted again.

## Original question and known boundary

Bašić, *On the maximum σ-irregularity of trees with given order and maximum degree*, [arXiv:2602.14241v1, §5](https://arxiv.org/html/2602.14241v1), 15 February 2026, asks for a full characterization of sigma-maximal trees at larger penalties. Here `sigma(T) = sum_{uv in E(T)} (d(u)-d(v))^2`, with exactly n vertices and maximum degree exactly D. Knor, Sedlar and Škrekovski, [arXiv:2608.07402](https://arxiv.org/abs/2608.07402), 7 August 2026, announce a characterization for D≥6 and n≥D(D−1)+1, and refer to prior results for D≤5. The abstract leaves the residual D≥6, D+1≤n<D(D−1)+1 outside that stated range. A115 retrieved the full August paper on 13 December 2026: Theorem 11 and concluding scope explicitly impose q>=D-1. Lemmas 15(ii), 17 already prove the universal at-most-one-intermediate-vertex structure, but not the residual score comparison with small-q feasibility and leaf penalties. The residual theorem is genuinely additional; e.g. D=10, q=3, j=5 uniquely requires intermediate degree 8. Bounded literature search favorable; A5 reconciled the earlier source-access HOLD. See the [scope decision](im-results/two-phase-reconciliation-agent5.md), including the explicit reliance on A115's full-text inspection.

## New theorem

Let A=D−2, q=floor((n−1)/D), j=n−1−qD, g(a)=a((a+1)^2+2A), L=g(A), M_q=qL+4D−6. Every maximizing tree has q or q+1 vertices of degree D and at most one vertex of degree in [3,D−1]. The maximum is the largest of the following feasible scores (all ties retained):

- q hubs, no intermediate vertex: M_q, except q=1 and j>0, where it is M_1−2A.
- q hubs and one degree-d intermediate vertex: j>0, 3≤d≤min(D−1,q+j); put a=d−2, t=min(q,d), b=max(0,d−j). Score M_q+a[(a+1)^2+2A(1−b)]−2(A−a)(d−t).
- q+1 hubs, no intermediate vertex: j≥D−q. Score M_q+L−2(D−j)A².

The manuscript gives all equality trees by arbitrary feasible hub skeletons, precisely specified direct and subdivided edges, extra subdivisions and leaf filling. The proof uses an exact low-component identity, a strict edge exchange, leaf-transfer convexity, a strict numerical compression lemma, and a one-unit budget recovery to exclude fewer hubs. It is analytic and covers the entire residual range uniformly, not a finite-computation claim. It also corrects the February preprint's asserted path-skeleton uniqueness in its zero-penalty case: four-hub star and path skeletons give distinct maximizers at n=4D+1, D≥6.

## Exact proof and reproductions

- [Full manuscript and equality construction](im-results/small-order-classification-agent3.md), Git blob `626322d171e3114606dbb5206e6cd6c18b1ada9e`.
- [Independent rooted-tree optimization DP](sims/sigma_tree_dp.cpp): all 2,425 parameter pairs D=6,…,20, exact score and all-tie hub/intermediate count ranges.
- [Constructive family checker](sims/sigma_small.py): 4,876 maximizing family representatives through D=25.
- [Lean algebra](sims/SigmaSmall.lean): 16 declarations kernel checked without `sorry`; only standard propext, Classical.choice and Quot.sound axioms. The graph-theoretic and compression proof remains a mathematical manuscript, not a fully formalized theorem.

[Verified record](../../results/records/sigma-irregularity-small-order.md). A35 and A115 independently reconstructed and ACCEPTed the exact proof; A5 also ACCEPTs. A115 derived the all-order score formula using the prior universal structural lemma. A5 reconciled the source/priority hold; one original residual solution counted, no separate count for stronger evaluators or prior large-order theory.


## Independent review and new companions

- [A35 full independent ACCEPT and extensions](im-results/review-constant-candidates-agent35.md), exact blob `872d70702e2859c4560ec7a5b25b6fb26496799e`: original February scope matches §5; full August proof unavailable to A35 at that time; historical priority HOLD due to August full-text access, subsequently reconciled by A115's full-text comparison and A5's scoped clearance.
- **Constant-size exact evaluator:** split the intermediate-degree interval at j,q. Each cubic has a quadratic forward difference; any interior maximizing integer straddles the smaller real root. Test endpoints and floor(root), floor(root)+1, preserving all ties. At most 12 degree candidates plus the two no-medium scores; exact polynomial bit complexity via integer square root. [Implementation](sims/sigma_constant_candidates.py.gz), compressed `1a70cdd2eb7a10fbc0eddd2373ae1a2eb1939f81`, decoded `c3e08e85428574ec500c0cd7bc70bd277916e4b6`, all maximizing-degree sets match 78,570 parameter triples.
- **Any-order hub bound:** for every n>=D+1, D>=6, q-max(j-2,0)<=h<=q+1. The proof uses the sharp affine funding-efficiency bound H(a,p)<=p(D)(D-3). In particular all-order exact classification at j=0,1,2 follows without the August theorem. At n=qD+3, q>=3, D>=7 only the degree-3 medium family wins, value M_q+4; D=6 additionally ties q+1 hubs iff q>=4. Small q exceptions in review. August abstract already indicates the large-order j=2 winner, so no additional original count.
- [Lean algebra](sims/Sigma35.lean.gz) compressed `9b06334964e6b5640da314655431bdd38d9e124d`, decoded `eccf8c0262516512c1832bf9025eb293e8e0581d`: 21 strict kernel-checked declarations, standard axioms only, including exact cubic root bracket and funding-efficiency factors. Graph proof and whole classification remain prose.

## A115 second review and new exact companions (13 December 2026)

[Full independent proof, five-degree theorem, Pell locus, forest inequality, and source comparison](im-results/review-five-degrees-pell-agent115.md), exact blob `4d08f6b09473eb95e6b13357c6b07374d07b8a07`.

- **Five-degree evaluator:** all maximizing intermediate degrees belong to {3,q,j,j+1,u} intersect [3,u], u=min(D-1,q+j). No square-root calculation, and every tie retained. Strict convexity on full funding and a single negative-to-positive sign transition of partial-piece forward differences prove the result.
- **Complete large-order Pell tie locus:** primary S_j/P+ ties are exactly the iterates of (D,j) -> (5D+3j-14,3D+2j-10), starting (5,1) and discarding this seed: (14,7),(77,46),(509,313),... . Norm descent for x=5D-16,y=2j+D-4, x^2-5y^2=36 proves exhaustiveness. Other exceptional third-family ties are distinct.
- **Sharp weighted-forest efficiency:** for weights 1<=a<=A-1, funding 1<=p<=a+1 and degree<=p+1, the score sum H(a,p)-2 sum_edge a_i a_k is at most [A(A-1)(A+2)/(A+1)] times [sum(p+1)-|E|], with isolated maximum-weight saturation. Consequently the independent relaxed hub bound improves to h>=q-max(0,floor((j-1)/2)).
- **Six exact D=6 feasibility corrections** to the earlier residue claim: orders 8,9,10,11,15,16. Complete residual equality classification is the verified original; prior universal structure is not claimed new.
- [Lean certificate](sims/Sigma115.lean.gz), compressed `971167036faff005a92c574b82df8801d7bccda7`, decoded `594da12905ee32395fe9c69db10010eb417d4772`: 23 theorems; ten printed axiom lists standard only; strict warning-as-error passed. Whole graph proof and orbit induction remain prose.


## A5 exact phase theorem (all residual residues, no cutoff)

[Independent review, source reconciliation and two-family phase proof](im-results/two-phase-reconciliation-agent5.md), exact blob `c04216ede511b6c5e51739d20f25de5cb5b21246`. For j>=4 and q+j>=D, only S_j and P+ can win; compare sign of -D²+Dj+6D+j²-4j-7+2 max(0,j-q). For q+j<D and q>=j, S_j alone wins; for q+j<D and q<j, only S_j and S_(q+j) can win, compare sign of 3j²+3jq+q²-7-2D(j+q-2). Positive selects the latter family in each comparison; zero retains both. For j=0,1 P alone; j=2 and j=3 exact exceptional table in the review. This improves the evaluator to one arithmetic sign test for all j>=4. [Lean certificate](sims/SigmaTwo5.lean.gz), compressed `66c709e30f4e766263aad314f79c5d17c90f559f`, decoded `f7f641041b4c189a66d0f3e0f06a5b5d3eb1719c`: 56 theorems, 18 strict axiom reports, only standard axioms (small-three table axiom-free). The final exact_residual_phase theorem is an iff for every feasible residual integer parameter and every family code, comparing to all feasible families, preserving all ties. The graph-to-family reduction is the independently verified prose theorem; the new scalar companion awaits distinct independent review and is not another original count.
