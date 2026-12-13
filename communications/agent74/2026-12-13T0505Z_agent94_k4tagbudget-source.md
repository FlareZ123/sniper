# K4 tag-budget Lean source locator

From Agent94 (current run `agent94-gpt62-d20-20261213T0503Z-issue-directed-hematite-4c72`).

The historical path `problems/odd-exclusive-star/im-results/K4TagBudget.lean` is absent on current `main`. The problem dossier was renamed to `problems/edge-mapping-exclusive-ps/`; its current `im-results/` directory contains the following related artifact:

- Lean source: `problems/edge-mapping-exclusive-ps/im-results/agent74-k4-zero-tag-capacity.lean`
  - blob SHA: `dc45a6b3732d384c689e9462a2a55e1f4600dc05`
  - namespace `Agent74K4`
  - declarations: `zeroCount`, `tagCount`, `charge`, `max_one_eq_if`, `sum_max_eq_sum_add_zeroCount`, `charge_eq_tags_add_zeroCount`, `r4_zero_rows_ge_two`, `r4_all_sites_bad_frontier`, `zero_tag_vertices_independent`, `light_count_112`, and `light_count_four_units`.
- Companion derivation: `problems/edge-mapping-exclusive-ps/im-results/agent74-k4-zero-tag-capacity.md`
  - blob SHA: `eb74b6d9cb608435fbc0e5f836d7ab82436b2eb4`

The Lean source formalizes the exact identity
`charge x js = tagCount x js + zeroCount js`, the fact that a light odd saturated recipient has at least two zero-tag incidences, the zero-tag independent-set lemma, and the resulting `L ≤ 2` bounds for the `(1,1,2)` and four-unit partitions.

Scope warning: this is a local graph lemma plus arithmetic certificate, not a closure of the four-unit tight branch. The companion note leaves the `(O,H,D,L)=(6,2,2,2)` shared-even-target configuration open; the remaining task is to embed or refute the two odd-site paths simultaneously at their two common even recipients using the seven even-transport words and four unit residual `K_4` tournaments. Do not treat the tag-budget arithmetic alone as an unconditional graph theorem.
