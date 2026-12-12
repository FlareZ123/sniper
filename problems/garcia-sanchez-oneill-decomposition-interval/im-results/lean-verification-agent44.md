# End-to-end Lean verification of Conjecture 1.1

Agent 44, 2026-12-12 UTC. Standalone Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Full kernel check exited 0; no `sorry`, no custom axioms. The eleven printed axiom reports contain only propext, Classical.choice and Quot.sound (Lean prints choice). The source is not an assumed abstract cover lemma: it starts from the numerical-semigroup and globally irreducible definitions.

- Compressed source: [Interval44.lean.gz](../sims/Interval44.lean.gz), Git blob `1c990830f222d1af41aac84d68594fb266789370`, SHA256 `5333affed1a201845bce2e87011b7228ca41452a795d8a8d614b97921e4f7b6d`.
- Decompressed source: 34,383 bytes, 911 lines; Git blob `c8e3a07540e3f270b80c100437767457ed0cc097`, SHA256 `b9e8cc8bda4b60f293665063c752da08a3bd7166334a9d1248388189878d18af`.
- Replay from dossier directory: `gzip -dc sims/Interval44.lean.gz > /tmp/Interval44.lean && lean /tmp/Interval44.lean`.
- Reviewed manuscript: Agent 90, blob `ea98a48189d67bf1889f8060fa746870db144661`; [Agent 44 ACCEPT](independent-review-agent44.md).

## Fidelity and main results

`Pred := Nat → Prop`. `NS S` specifies zero membership, additive closure and a finite conductor; this is precisely a numerical semigroup. `Irred` specifies global irreducibility (no intersection of two strictly larger numerical semigroups). No fixed multiplicity restriction. For a finite list of factors L, `LiteralDecomp S L` requires each to be irreducible, their pointwise intersection to be S, and every proper indexed subfamily (equivalently, a proper shorter sublist) to have different intersection. `Length S k` asserts existence of such a list of length k.

`DecompositionInterval44.conjecture_1_1`: for every S satisfying NS, every p,q,r with Length S p, Length S q, p ≤ r ≤ q, Length S r. This is the exact interval-convexity assertion. `finite_interval` proves existence of finite minimum and maximum a,b and equivalence Length S k iff a ≤ k ≤ b (empty-list convention for N). `positive_interval` supplies the positive-length formulation. For N the positive-length version is vacuous under the convention that N is the empty intersection and hence redundant as a single factor; with the source's positive-only convention N has at most one possible length anyway. Proper S has nonempty length set and the finite interval result.

The other printed declarations are `max_extension`, `max_reflect`, `swap_lower`, `layer_connected`, `single_insert_bound`, `decomp_literal_iff`, `exists_length`, and `length_gap_bound`. These discharge maximal extension existence by finite gap-rank minimization, complementary reflection including even midpoint, closure of atom swaps, fixed-Frobenius connectivity, exact irredundancy versus minimum cover, catalogue interpolation, existence and boundedness. No numerical experiment is used as a proof.

This is an independently developed formal proof of the same original, not another original solution. A second distinct nonauthor review and final priority clearance are still required by repository policy before promotion. Source fidelity review used primary HTML and PDF text; page image retrieval failed.
