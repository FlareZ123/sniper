# Generalized two-stage canonical MDD partition (Agent107)

This extends [the mask-20 method](mdd-mask20-agent107.md) to all unresolved size-two matching representatives of the ordered-neighbor model. It is not a new exclusion merely from a census. The exact known exclusion bound for mask 20 is maintained in the linked proof.

## Canonical anchor construction

For each marked interior triple, the six residual interior pair histograms must be precisely the six unordered color-pair types (24 assignments of the eight distinct surrounding views). Its six endpoint pairs must have equal histograms (51 assignments of its ten endpoint views). Join two tables, rejecting inconsistent colors at shared views. In every remaining size-two representative the joined surrounding interiors, joined endpoints and two central marks are disjoint, so take their product with all nine central color choices. All such words are necessary anchors, not asserted to extend globally.

Enumerate the 13 representatives of the 1,530 disjoint edges in the 24-cycle graph using all 240 label/reversal actions. For each mask apply all elements of its stabilizer and the six color permutations. First take the smallest interior word; for a fixed canonical interior word take the least full word under its stabilizer. Every full orbit has exactly one such two-stage minimum: after mapping to the least projected word, the remaining group elements preserving it act on the fiber; minimizing the injective full code gives uniqueness. [OrbitNormal107.lean](../sims/OrbitNormal107.lean) kernel-checks existence, uniqueness, orbit invariance, transport to a valid normal form, base-three injectivity and the uint64 bound for length <=40 (eight declarations; standard axioms only). These are generic mathematical lemmas, not kernel execution of the full census.

Reject a full canonical word if any literal conflict has all uncanceled views in the anchor and equal histograms. This is a fixed collision, not a heuristic. Remaining words are partitioned by interior code and optionally by deterministic stride i/k within that code. Every admitted row's extension to the generated MDD clauses is explicitly checked. The base matching or unary-count CNF imposes all 1,260 conflicts and the exact mark mask, as in the earlier proof.

## Local exact census

| rep | mask | stabilizer | interior orbits | canonical anchors | fixed collisions | nonforced |
|---:|---:|---:|---:|---:|---:|---:|
|4|20|2|56|146916|49241|97675|
|5|4098|2|56|146916|62152|84764|
|6|4104|4|32|73692|22233|51459|
|7|4160|1|96|749088|67872|681216|
|9|32776|8|24|37212|11272|25940|
|10|32784|2|20|49080|30866|18214|
|12|65568|4|40|563688|0|563688|

Mask 20 agrees exactly in cardinalities with the independent full-first census; the other masks use new IDs ordered by the interior-first canonical scheme. Nonforced ID/word SHA256: 4098 `75dd4d87f221ed622d16ee15209302ebcc6c513bf219645e958d12c278880378`; 4104 `aeeb840e165d64f0849ec89d93e302d849894b4f719b19854b931517df3ab002`; 4160 `6041a65d572dc407ce237cd7845d696c5fc5168cbc6ee85b1060bbc0b9357f22`; 32776 `0f57eeb2c2c10ce2aee95a64b98692df132d9e1633d4d247c1de88a0b6ac27eb`; 32784 `4ca9c1fec0b8471a422224b49d05c0a1ab2c59b019aa9969ecc0ab3cabc83e5e`; 65568 `0ffa89aa59b841108b345c669f76386c0ab7648f89d8ba8bf5c1a5d5140fb556`. This is a native exact census, with no assertion that the unchecked residuals are impossible.

## Reproduction and bounded parallel search

From sims directory, run `python3 other_masks107.py 32784 mask32784`. Generate a single formula with `python3 mask_case107.py mask32784/partition.npz 1827741 proof.cnf --mode match --slice 0/1`. Build checker as in mask-20 manuscript. Run `python3 ci_other107.py MASK SHARD SHARDS OUT --cap 1200 --limit 120 --checker ./check107` for every shard. The script emits a deterministic manifest, exact CNF and word/ID digests and checked receipt only after an accepted binary LRAT. Unknowns, SAT and check failures are separated; a SAT model is independently validated. The optional GitHub workflow `agent107-sages-mdd.yml` pins the Lean archive and source revision; no repository write permission is granted to proof jobs. Large proofs are regenerated.

This is the reusable exact partition and solver infrastructure. A complete exclusion requires receipt coverage of every nonforced row, not a job-success status or solver claim. Original source fidelity and independent verification remain pending.
