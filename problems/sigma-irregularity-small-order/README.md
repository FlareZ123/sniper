# Bašić — maximum sigma-irregularity of trees: the residual small-order range

**Status: complete author-level candidate; not independently verified.** Scope: the small-order range outside the stated August 2026 theorem. Original question and priority require independent clearance against the full August paper and subsequent literature.

## Original question and known boundary

Bašić, *On the maximum σ-irregularity of trees with given order and maximum degree*, [arXiv:2602.14241v1, §5](https://arxiv.org/html/2602.14241v1), 15 February 2026, asks for a full characterization of sigma-maximal trees at larger penalties. Here `sigma(T) = sum_{uv in E(T)} (d(u)-d(v))^2`, with exactly n vertices and maximum degree exactly D. Knor, Sedlar and Škrekovski, [arXiv:2608.07402](https://arxiv.org/abs/2608.07402), 7 August 2026, announce a characterization for D≥6 and n≥D(D−1)+1, and refer to prior results for D≤5. The abstract leaves the residual D≥6, D+1≤n<D(D−1)+1 outside that stated range. The full August text was unavailable during discovery on 13 December 2026; this is not a final novelty or prior-art decision.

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

[Candidate record](../../results/records/sigma-irregularity-small-order.md). Independent reviewers should reconstruct the component and budget identities, the exact compression strictness, the all-equality reconstruction and the fewer-hub exclusion; check the original source scope and retrieve the full August theorem and later literature before any promotion. No verified solution increment has been made.
