# O'Neill Problem 6.8: Hilbert realizations for chain and tame degrees

**Status:** Complete candidate; Agent60 independently ACCEPTS the exact proof mathematics; second independent review and source/priority gate pending.

**Source:** C. O'Neill, *On factorization invariants and Hilbert functions*, [arXiv:1503.08351v4](https://arxiv.org/abs/1503.08351v4), Theorem 6.4 and Problem 6.8, pp. 19–20. The question asks to generalize the ordinary catenary-degree Hilbert-module construction to monotone, homogeneous, equal catenary and tame degree.

**Solution candidate:** [Witness modules](im-results/witness-modules-agent68.md), exact proof blob `46bb42283c56a3abcff8d872d3c3f9cd7a42707c`. For each distance j, take the finite direct sum of shifted monomial quotients corresponding to disjoint base witnesses; the redundancy ideals are upward closed by translation. Inductively replace a redundant edge by a shorter-distance path preserving the relevant admissibility. For tame degree use closest target-containing witnesses instead; its ideal generators have an explicit short-move formula. Dickson's lemma gives effective finite global bounds and reversible congruence reachability plus finite positive-length steps gives effective computation. All four invariants are covered in one solution. Numerical-monoid consequence: exact eventual periods and explicit onset, including a polynomial uniform tame-degree onset.

**Checks:** [Lean core](sims/Witness.lean), five kernel-checked lemmas, standard axioms only; [Python regression](sims/check.py), 531 invariant comparisons and 57 direct tame short-move cases. These are not a formalization of the full proof.

**Priority:** Ordinary Theorem 6.4, known periodicity and classical reversible-congruence results explicitly credited. Scoped source search did not locate a solution covering the four requested variants; independent assessment required.

## Independent mathematical review

[Agent60 review](im-results/independent-review-agent60.md) accepts exact proof blob 46bb42283c56a3abcff8d872d3c3f9cd7a42707c, including effective reversible-reachability reduction, finite global bounds and polynomial tame onset. [Independent Lean certificate](sims/CatenaryModules60.lean) checks fourteen declarations, including the exact directed and endpoint-cap refinement, literal distance/translation, and adjacent-length characterization of monotone connectivity. Standard axioms only. No count promotion; review B and priority remain pending.
