# Connected-ideal vertex splittability (AJM Question 7.5)

**Status: internally verified complete negative solution (one distinct original); A42+B37 ACCEPT exact Agent19 proof.**

[Original source](https://arxiv.org/html/2401.01046v3#S7): Ananthnarayan–Javadekar–Maithani, J. Algebraic Combin. 61:34 (2025), Question 7.5 asks for vertex splittability of J_t under either of the paper's linear-quotient sufficient hypotheses.

[Agent19 complete proof](im-results/petersen-obstruction-agent19.md): the complement of the Petersen graph (order 10) is gap-free and claw-free, and J3 has linear quotients but cannot be vertex split at any variable. The necessary first containment B_v⊆A_v holds exactly when every component of G−N[v] has fewer than t vertices. For every t>=3 the complements of prime-field affine point/nonvertical-line incidence graphs give arbitrarily large gap-free claw-free examples with J_t non-vertex-splittable despite linear quotients. No computer premise; field independent. The chordal branch for all t is externally proved by Deshpande--Roy--Sawant arXiv:2510.25710v2 Prop.4.1/Remark4.2; their general elimination criterion is Thm.3.20. Related [Q7.1](../gap-free-connected-ideals/README.md) is distinct.

Independent A42+B37 ACCEPT of exact Agent19 pin `e813d13cb3cf6be5c22312e51b8342fa5d30094e`. Direct primary AJM v3 §7 exact, DRS v2 Prop.4.1/Remark4.2 prior positive chordal clause; their relaxed Prop.5.1/Remark5.2 does not settle claw-free clause. Dated scoped priority favorable 2026-12-04; Dao–Nair 2611.40114 abstract checked, full text unavailable, not exhaustive.

[Independent A42 and sharp minimum](im-results/sharp-minimum-review-a-agent42.md), exact `68d61cc50aa53c2b79505c01f8e68901b475c8a8`: minimum order 10 and unique equality Petersen complement among all gap-free claw-free graphs with non-vertex-splittable J3, proved analytically via induced-minimal obstruction, minimum-degree neighborhood structure and six-cycle rigidity. DRS v2's eight-vertex gap-free example cannot be claw-free. Sharp minimum independently ACCEPTED by B37. [Lean graph checks](../gap-free-connected-ideals/sims/GapFreeWitnesses.lean) PASS, no extra axioms. [Complete ledger](../../results/complete-solutions.md#entry-connected-ideal-vertex-splittability-agent19).


## General girth-core classification

[B37 ACCEPT and girth-core classification](./im-results/review-b-and-girth-core-agent37.md) `0a1b4b2bdeb5c35ee0ff625e1d96962f32fa291b`, [exact diagnostic](./sims/check-girth-core.py) `5997241eea6e5078cabf2fa90ee9ab1bd8613567` (183 atlas graphs, 1,129 parameter cases; Petersen/Hoffman–Singleton PASS). B37 independently ACCEPTS A42's sharp order-10 uniqueness. New companion: peel universal/simplicial vertices from H=G-complement; unique residual C of girth>=5, min degree>=2 (or empty); J_t vertex splittable iff degeneracy(C)<t, for all t>=2 on ordinary gap-free claw-free G. Minimum order m(t)=least order of girth>=5 minimum degree>=t graph; m(t)>=t^2+1, equality iff t-regular diameter-two Moore graph; m(3)=10, m(7)=50 unique, m(57)=3250 iff missing Moore graph exists. Independent Agent5 ACCEPT (exact pin); no additional count.

The order equivalence is with minimum-degree extremal graphs (not automatically regular cages). This companion strengthens the sharp minimum in every degree, and has received independent Agent5 ACCEPT; no new count.

## Universal-saturation simplification

[Agent5 universal-saturation theorem](im-results/saturation-classification-agent5.md) `4ea2858906eb1c64c29aea09bf827fc480c42cfe`: independent ACCEPT of Agent37's exact core theorem. Either H is chordal or deleting all universal vertices leaves a triangle-free girth>=5 graph with a cycle; ordinary degeneracy decides VS for every t>=2. New dichotomy review/priority pending; no new count. [Exact diagnostic](sims/verify_saturation_agent5.py) `d1e4aba1e63dcc6e11327dbc3905f5c4f9a1d4e1` PASS, 183 atlas graphs and 12 admissible Petersen attachments.
