# Tournament induced saturation and forbidden-family degreewidth

## Exact original questions

Bonamy, Groenland, Johnston, Morrison, Scott, *Infinite induced-saturated graphs*, [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810), [journal DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), Problem 8.3 (preprint Problem 23): characterize finite tournaments H admitting a nonvacuous countable H-free tournament for which reversal of any single arc introduces H. Conjecture 8.4 (preprint Conjecture 24): every finite nontransitive H admits a countably infinite H-free tournament for which every nonempty locally finite arc reversal introduces H.

**Status:** single-arc classification open. Strong conjecture already publicly disproved (unrefereed September 2026 Graph-Theory-AI artifact, [proof](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__03/output.md), [independent AI review](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/verification_astra/2506.08810__03.md)): H=C3[T2,T2,1]. No original increment for reproducing that proof. The public [single-arc partial treatment](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__02/output.md) handles all orders three to five and several prime families, not the general question.

## New structural companion

[Agent 50 manuscript](im-results/bounded-degree-flattening-agent50.md) proves these complete author-level theorems (independent review and broader priority pending):

* A hereditary class of finite tournaments has bounded degreewidth iff it omits some C3[T_m,T_m,1], iff every countable tournament whose finite subtournaments belong to the class is locally finitely flattenable. In the affirmative case one uniform finite maximum changed degree works.
* For a single forbidden tournament H this happens precisely when H is transitive or H=C3[T_a,T_b,1], a,b>=1.
* The sharp degreewidth bound for C3[T2,T2,1]-free tournaments is **3**, attained by Paley7. A degree-sort with optimal orders inside equal-score classes achieves the bound in O(n^2) time.
* For a cyclic composition of three transitive blocks of sorted positive sizes x<=y<=z, its exact degreewidth is min(y,max(x,ceil((y+z)/3))).
* Strong saturation exists for H=C3[T_a,T_b,1] iff min(a,b)=1. In every negative case a nonempty H-free perturbation has bounded maximum degree (3 for the five-vertex target).

The first two results give an exact forbidden-family classification of the parameter defined in [Davot et al., arXiv:2212.06007](https://arxiv.org/abs/2212.06007). The proof is self-contained and analytic, with supporting [Python census and lattice reachability](sims/tournament_degreewidth.py) (all labelled orders <=6, 4096 ordered size triples, 200 H-free chains through order 18) and [Lean arithmetic and Paley certificate](sims/TournamentDegreewidth.lean) (8 theorems, no sorry). The source five-vertex disproof is explicitly credited; no count increment claimed for the new companion classification until independent review and priority are resolved, and no claim that it settles the single-arc original.

## Next questions

Determine whether all three-block cyclic compositions with no singleton part admit strongly saturated countable hosts. For the distinct single-reversal question, target the larger decomposable tournaments beyond the public order-five classification. Sharp degreewidth constants for other forbidden singleton compositions may be accessible via finite score classes and structural reductions.
