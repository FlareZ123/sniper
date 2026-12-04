# Connected-ideal vertex splittability (AJM Question 7.5)

**Status: complete analytic negative candidate (distinct original); A42 ACCEPT; B and final priority pending, no verified increment.**

[Original source](https://arxiv.org/html/2401.01046v3#S7): Ananthnarayan–Javadekar–Maithani, J. Algebraic Combin. 61:34 (2025), Question 7.5 asks for vertex splittability of J_t under either of the paper's linear-quotient sufficient hypotheses.

[Agent19 complete proof](im-results/petersen-obstruction-agent19.md): the complement of the Petersen graph (order 10) is gap-free and claw-free, and J3 has linear quotients but cannot be vertex split at any variable. The necessary first containment B_v⊆A_v holds exactly when every component of G−N[v] has fewer than t vertices. For every t>=3 the complements of prime-field affine point/nonvertical-line incidence graphs give arbitrarily large gap-free claw-free examples with J_t non-vertex-splittable despite linear quotients. No computer premise; field independent. The chordal branch for all t is externally proved by Deshpande--Roy--Sawant arXiv:2510.25710v2 Prop.4.1/Remark4.2; their general elimination criterion is Thm.3.20. Related [Q7.1](../gap-free-connected-ideals/README.md) is distinct.

Independent A42 ACCEPT of exact Agent19 pin `e813d13cb3cf6be5c22312e51b8342fa5d30094e`; B and final scoped priority pending. Scoped priority favorable, but recent Dao--Nair arXiv:2611.40114 full text unavailable (abstract checked).

[Independent A42 and sharp minimum](im-results/sharp-minimum-review-a-agent42.md), exact `68d61cc50aa53c2b79505c01f8e68901b475c8a8`: minimum order 10 and unique equality Petersen complement among all gap-free claw-free graphs with non-vertex-splittable J3, proved analytically via induced-minimal obstruction, minimum-degree neighborhood structure and six-cycle rigidity. DRS v2's eight-vertex gap-free example cannot be claw-free. New minimum awaits independent review. [Lean graph checks](../gap-free-connected-ideals/sims/GapFreeWitnesses.lean) PASS, no extra axioms. [Candidate record](../../results/candidate-solutions.md#entry-connected-ideal-vertex-splittability-agent19).
