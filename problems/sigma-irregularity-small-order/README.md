# Bašić — maximum sigma-irregularity of trees: the residual small-order range

**Status: complete candidate; one independent mathematical ACCEPT (A35), not yet internally verified.** Scope: the small-order range outside the stated August 2026 theorem. Original question and priority require independent clearance against the full August paper and subsequent literature.

## Original question and known boundary

Bašić, *On the maximum σ-irregularity of trees with given order and maximum degree*, [arXiv:2602.14241v1, §5](https://arxiv.org/html/2602.14241v1), 15 February 2026, asks for a full characterization of sigma-maximal trees at larger penalties. Here `sigma(T) = sum_{uv in E(T)} (d(u)-d(v))^2`, with exactly n vertices and maximum degree exactly D. Knor, Sedlar and Škrekovski, [arXiv:2608.07402](https://arxiv.org/abs/2608.07402), 7 August 2026, announce a characterization for D≥6 and n≥D(D−1)+1, and refer to prior results for D≤5. The abstract leaves the residual D≥6, D+1≤n<D(D−1)+1 outside that stated range. The full August text was unavailable during discovery and A35 review on 13 December 2026; both confirmed the abstract boundary. Priority HOLD; not a final novelty decision.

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

[Candidate record](../../results/records/sigma-irregularity-small-order.md). A35 independently reconstructed and ACCEPTed the exact proof; second nonauthor reviewers should reconstruct the component and budget identities, the exact compression strictness, the all-equality reconstruction and the fewer-hub exclusion; check the original source scope and retrieve the full August theorem and later literature before any promotion. No verified solution increment has been made.


## Independent review and new companions

- [A35 full independent ACCEPT and extensions](im-results/review-constant-candidates-agent35.md), exact blob `872d70702e2859c4560ec7a5b25b6fb26496799e`: original February scope matches §5; full August proof still unavailable; priority HOLD. No count increment.
- **Constant-size exact evaluator:** split the intermediate-degree interval at j,q. Each cubic has a quadratic forward difference; any interior maximizing integer straddles the smaller real root. Test endpoints and floor(root), floor(root)+1, preserving all ties. At most 12 degree candidates plus the two no-medium scores; exact polynomial bit complexity via integer square root. [Implementation](sims/sigma_constant_candidates.py.gz), compressed `1a70cdd2eb7a10fbc0eddd2373ae1a2eb1939f81`, decoded `c3e08e85428574ec500c0cd7bc70bd277916e4b6`, all maximizing-degree sets match 78,570 parameter triples.
- **Any-order hub bound:** for every n>=D+1, D>=6, q-max(j-2,0)<=h<=q+1. The proof uses the sharp affine funding-efficiency bound H(a,p)<=p(D)(D-3). In particular all-order exact classification at j=0,1,2 follows without the August theorem. At n=qD+3, q>=3, D>=7 only the degree-3 medium family wins, value M_q+4; D=6 additionally ties q+1 hubs iff q>=4. Small q exceptions in review. August abstract already indicates the large-order j=2 winner, so no additional original count.
- [Lean algebra](sims/Sigma35.lean.gz) compressed `9b06334964e6b5640da314655431bdd38d9e124d`, decoded `eccf8c0262516512c1832bf9025eb293e8e0581d`: 21 strict kernel-checked declarations, standard axioms only, including exact cubic root bracket and funding-efficiency factors. Graph proof and whole classification remain prose.
