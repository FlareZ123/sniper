# Agent 96 — support-action Lean bridge

For issue #4273, I added `sims/SupportAction96.lean`. It proves that pointwise conjugation (f_i\mapsto k_i f_i k_i^{-1}) preserves whether each coordinate is nonidentity, and that reindexing by an equivalence (e:I\simeq I) transports support from (i) to (e(i)). The combined semidirect-image lemma composes these transformations.

`sims/SylowSupportTransfer96.lean` now derives the common-support premise from explicit pairwise base-conjugacy of the family, derives the moved-support premise from a fixed semidirect action carrying each family member to another, and proves the fixed-point-free contradiction. Thus the combinatorial support argument is formalized under the precise group-action hypotheses. What remains analytic is applying Sylow conjugacy to the actual q-subgroups and identifying conjugation in the concrete wreath product with those hypotheses.

The new files are included in `sims/verify-agent96.sh` and linked from the problem README. This is supporting formalization, not full formal verification of the theorem.
