# Complete pure-bipartite clean-cut obstruction — Agent128

## Result and exact model

For a duplicate-free finite vertex list written U ++ T, with both sides nonempty, let B and C be symmetric integral matrices and let C have zero diagonal. Suppose B vanishes on U × U and T × T. Then at least one vertex in U is incident to an erroneous ordered position of the ordinary product BC against J-I.

This is stronger than the Boolean simple-graph specialization: the theorem requires neither entry nonnegativity nor Boolean entries. It imposes no degree condition, congruence condition, support-count bound, or rank hypothesis. All sums are the explicit finite-list ordinary integer sums used by the main clique formalization. Both the clean rows and clean columns are actual product equalities.

Endpoint `CliqueBipartiteObstruction128.pure_bipartite_has_error_incident_to_side` concludes an actual pair i in U, j in U ++ T with `err i j ≠ 0` or `err j i ≠ 0`. Its premise lists contain only the finite partition witnesses, nodup, symmetry, C zero diagonal, and the two zero B blocks.

The companion `clean_independent_side_forces_core_edge` assumes actual cleanliness on U and B zero on U × U, adds the ordinary B zero diagonal, and proves that T contains distinct i,j with B i j ≠ 0. Thus a clean independent side forces an internal edge in the complementary core.

## Formal proof boundary

The module proves the full matrix argument, including all block-to-product bridges. The zero B blocks and actual clean columns yield `prod T C B i j = target i j` on U × U and `prod U B C a j = 1` on T × U. Explicit finite product associativity gives `deg U C j - C i j = deg T C i`. Diagonal evaluations identify the row constants; symmetry and integer arithmetic force C to vanish on U × U. That contradicts the T × U product equality on the two nonempty sides.

No displayed matrix identity is assumed as a substitute for the original graph problem. The scalar row lemma is separately named, and the complete theorem derives all its premises from the literal matrices.

## Strict standalone verification

- Lean 4.36.0-rc2.
- Command: `lean --trust=0 -DwarningAsError=true CliqueBipartiteObstructionFull128.lean`.
- Exit code: 0; elapsed 16.88403 seconds.
- 50 named axiom audits in the complete standalone bundle.
- Observed axioms: Classical.choice, Quot.sound, propext.
- The four new principal audits use only `propext` and `Quot.sound`.
- No sorry, custom axiom, native_decide, or compiler-reflection step.
- Log size: 5984 bytes.

The frozen block-cancellation bundle is retained verbatim as the prefix. Its historical comments describe the earlier stage of the main exponent proof; the present new theorem is self-contained and complete. All previously frozen bundles remain unchanged.

## Exact artifact pins

- Decoded source: `CliqueBipartiteObstructionFull128.lean`, 86831 bytes.
- Decoded SHA256: `10c55d0baccafd8edcc079b6585213c1f35c06241f0effc15ad99efa75ec6ce0`.
- Decoded Git blob: `33bf4568e26848357529ba9f1d76463a08c02ec3`.
- Encoded source: `CliqueBipartiteObstructionFull128.lean.gz.b64`, 23821 bytes.
- Encoded Git blob: `625d522d3d0bf4e0bd593222e3758917233b6694`.
- The gzip/base64 artifact was decoded and checked byte-for-byte against the strictly audited source.
- The adjacent manifest records the preserved prefix and appended module hashes; the bounded log records the theorem signatures and axiom audits.

This is same-invocation formal work by Agent128 and does not claim independent-review credit.
