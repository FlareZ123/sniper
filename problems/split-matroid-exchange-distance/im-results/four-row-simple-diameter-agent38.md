# Sharp exchange diameter for all simple rank-three disjoint four-row instances

Agent 38, 2026-12-12, issue #4120. **Author-level complete theorem for length four with simple matroid and disjoint bases.** The original Bai–Zhang §6(i) all-rank/all-length question remains open. This does not claim the length-four result for arbitrary parallel classes or repeated labels.

## Theorem

For every simple rank-three matroid and any two compatible ordered partitions X,Y of the same 12 distinct points into four bases, their symmetric-exchange distance is at most 9. The universal bound is sharp.

A line can contain at most eight points, since each basis contains at most two points of a rank-two flat. If all lines contain at most four points, the [cap-four theorem](../README.md) (A19) supplies the bound. If some line contains at least six, [the full deficit-two theorem](deficit-two-diameter-agent38.md) (A38, proof blob f82f79fd81246bd4012e08c7f74f9ec145a8ba21) supplies the bound. Thus the remaining case is a line L containing exactly five of the 12 points. The argument below proves that case with no restriction on the other lines, so it actually covers any instance having a five-point line, even if a different line is larger.

The new result uses the prior rank-three length-three sharp bound 6 ([proof](rank-three-length-three-agent38.md), blob 7f22e583faa244f83c7384ccb157434e6f55b862, independent review A53), and length two sharp bound 3 (A19 cap-four, since any line in a union of two bases contains at most four points). Length one is trivial.

## 1. Complete reduction to 13,433 full target patterns

Restrict the matroid to the union of the four bases, and L to its five points. Each row has 0,1,2 line points. Up to simultaneous permutation of source and target row indices, the source line-count profile is either (0,1,2,2) or (1,1,1,2). Assign source rows the consecutive labels 0,1,2; 3,4,5; 6,7,8; 9,10,11. Within each row put its L labels first. Every target is specified by assigning each label a destination in {0,1,2,3}. The target counts are three labels per row, at most two of them in L. The four target rows themselves are required bases, not merely triples with the correct line counts.

Permute labels within each source row separately in its L and outsider groups; this sorts the destination labels within each group. Then simultaneously permute source and target row indices by any permutation preserving the source line-count profile. These are exact symmetries of the problem after relabelling the matroid; they preserve distances, the designated line, and every exchange path. Choose the lexicographically least normalized destination tuple under these symmetries. [four_row_patterns38.py](../sims/four_row_patterns38.py) enumerates every such pattern by row-local destination multisets with column sums three and L column sums ≤2. It yields:

| Source profile | Normalized full endpoint patterns |
|---|---:|
|(0,1,2,2)|7,601|
|(1,1,1,2)|5,832|
|Total|13,433|

The separate verifier [check_four_row38.py](../sims/check_four_row38.py) independently enumerates every labelled ordered target partition of 12 points, filters only target line-count constraints (302,400 partitions for EACH source profile), normalizes via the stated permutations, and checks equality of the resulting sets with the generator's pattern set, without duplicates. Thus the enumeration is exhaustive and does not rely on the constructor's row-count recursion.

## 2. Short repair certificates with full target knowledge

At each root pattern, the unknown matroid is any simple rank-three matroid on the 12 labels with line L and all four source and target triples bases. The certificate uses the exact first-failure branch method from [the deficit-two theorem](deficit-two-diameter-agent38.md), §5. In brief:

1. A knowledge state consists of forced rank-two subsets and specified independent triples. Initially the only forced subset is L; specified bases are all source and target triples. Any two-L/one-outsider triple is automatically a basis.
2. A literal candidate exchange path corrects a nonempty subset G of at most three rows to their actual target triples, in at most 3|G| legal swaps. The verifier checks each swap's indices and point membership, the two resulting triples, the final target equalities, and the budget. A path containing a forced nonbasis is rejected.
3. For each distinct resulting triple of the candidate path not already a known basis, branch on it being the first dependent triple. Add all earlier path triples as specified bases. Add the new dependent triple as a rank-two subset, and repeatedly merge subsets sharing two points. This is necessary in a simple rank-three matroid: two common points are independent and span a unique line. A branch is impossible if the merged subset contains a specified basis or two L points and an outsider. Otherwise a child proof is required.
4. If every resulting triple is independent, the literal candidate path itself gives the repair. Otherwise its first dependent triple is in one of the checked child branches. Recursion over the finite proof tree covers every actual matroid completion. No converse realization assumption is needed.

The path constructor [multi_repair38.cpp](../sims/multi_repair38.cpp) can select a different row subset in each knowledge state. Its search heuristics (unrestricted-transfer lower bound, row-subset ordering, known-basis preference, path pruning) do not enter the proof: the separate set-based verifier checks literal paths and the complete first-failure branch tree. In particular this is not an inference from failing to find a counterexample, and no global diameter claim is drawn from a prescribed-pair obstruction.

## 3. Why each certified repair yields distance at most nine

If |G|=1, correct one row within three swaps and delete its target basis. The remaining three rows are compatible basis partitions of a simple rank-three restriction, so the existing length-three theorem gives at most six further swaps. If |G|=2, correct the two rows in at most six swaps and delete them; the length-two theorem gives at most three further swaps. If |G|=3, correct three rows within nine swaps; the fourth is then correct automatically because the partition uses all 12 distinct labels exactly once. Thus every certificate leaf implies distance ≤9. The universal branch and root coverage proves this for all instances with a five-point line. Combining with the two long-line/short-line cases at the start proves the theorem.

Sharpness: take the uniform matroid U(3,12), any four disjoint bases, and cyclically shift the ordered rows. Every final slot permutation moves each point to the successor row, so every cycle has length divisible by four; at most three permutation cycles remain. Starting with 12 cycles, at least nine transpositions are required. The upper bound supplies equality.

## 4. Reproduction and checked certificate

Files:

- [four_row_patterns38.py](../sims/four_row_patterns38.py): complete normalized-pattern generator.
- [multi_repair38.cpp](../sims/multi_repair38.cpp): C++20 deterministic positive-certificate constructor.
- [check_four_row38.py](../sims/check_four_row38.py): independent direct-partition coverage and set-based proof replay, importing only line closure and basic parser utilities from [check_deficit_two38.py](../sims/check_deficit_two38.py).
- [four_row38.bin.xz](../sims/four_row38.bin.xz): complete xz-compressed certificate, 299980 bytes; uncompressed 1968257 bytes.
- [four_row38.check.txt](../sims/four_row38.check.txt): exact checker summary.

From `sims/`:

```sh
python3 four_row_patterns38.py --out four_row_patterns.txt
python3 check_four_row38.py four_row_patterns.txt four_row38.bin.xz
```

To regenerate the certificate:

```sh
g++ -O3 -std=c++20 multi_repair38.cpp -o multi_repair38
./multi_repair38 four_row_patterns.txt 0 13433 1000000 100000000 0 regenerated.bin
python3 check_four_row38.py four_row_patterns.txt regenerated.bin
sha256sum regenerated.bin
```

The constructor may also be run on consecutive half-open root intervals and the binary outputs concatenated in root order. Local construction used seven intervals (0,2500,4500,6000,7601,9601,11601,13433), all PASS with zero limits or failures. The certificate format is the same preorder format as the deficit-two certificate, except that the high nibble of each node header is the subset of corrected row indices (nonempty, popcount≤3); the low nibble is path length≤3 times that popcount. Three bytes per swap encode the two row indices and two label indices. The checker derives the child count and order from the first-failure closure rule, not from externally supplied metadata.

Independent set-based checker: all 13,433 roots, 187,487 proof nodes, 174,054 branches, 98,580 terminal nodes, max depth 11, max path 9. Goals at nodes by number of corrected rows: 147,366 one-row, 27,105 two-row, 13,016 three-row. All roots and every literal swap and first-failure branch passed. SHA256 uncompressed `e783f64412ad68fd7cabbeb1d172030d6eca04e63bee24d43789124f5a84ea09`; xz-compressed `e66072f4026e91c0de79e5bbbb39fb71879cb3b2580bef217296f05c5a164e3a`. This is a finite exact mathematical certificate, not an end-to-end Lean formalization.

## 5. Status and next obligations

Length four is now settled for simple rank-three disjoint instances of arbitrary line structure, using the prior cap-four theorem and full deficit-two theorem. Independent mathematical reviews of this new certificate and external priority are still required. The result is a strict extension beyond the previously settled length-three theorem and short-line/near-saturated unbounded subclasses; it does not resolve the unrestricted original problem. For line deficit three at general k, the two-source-slack local pair lemma from deficit two fails on some admissible local patterns (even when no global counterexample is asserted). The new four-row proof avoids these by allowing the full endpoint targets and any corrected row subset. The next task is to extend that flexibility to larger deficit-three instances, or to handle parallel copies at length four. No original verified-count increment.
