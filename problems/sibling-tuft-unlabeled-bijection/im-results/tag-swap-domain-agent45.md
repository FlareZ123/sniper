# Exact domain of the naive sibling/tuft tag swap

**Classification:** author-level partial theorem; formalized core checked locally with Lean 4.36.0-rc2; independent review pending. This is not a solution of the original bijection problem.

## Source model

Fürnsinn–Gangl–Rubey encode a connected graph other than K2 by a decorated graph. A vertex adjacent to k leaves receives a tag T_k after its leaves are deleted; a maximal sibling class of size k+1 is contracted to one vertex carrying S_k. Their Proposition 32 characterizes the valid decorated graphs by three conditions:

1. an isolated vertex is not tagged S_1 or T_1;
2. if two vertices are siblings, at least one is tagged T_k;
3. every untagged leaf is adjacent to a vertex tagged S_k.

The paper notes that the naive operation S_k <-> T_k does not preserve these conditions in general (Figure 11).

## Exact swap-domain theorem

Let H be any valid decorated graph. Let tau(H) be obtained by exchanging every S_k and T_k tag and leaving untagged vertices and the underlying graph unchanged.

Then tau(H) is valid if and only if both of the following hold in H:

- every distinct sibling pair has at least one S-tagged endpoint; and
- H has no untagged leaf.

The original validity conditions already guarantee that every sibling pair has a T-tagged endpoint and every untagged leaf is adjacent to an S-tagged vertex. After swapping, the sibling condition is exactly the additional S-endpoint condition. An untagged leaf would still be untagged, but its S-tagged neighbor would become T-tagged, violating condition 3; hence there can be no untagged leaf. Conversely, if these two conditions hold, the sibling and leaf constraints hold after swapping, while the isolated-singleton condition is invariant under the swap.

Consequently, the naive tag swap is an involution on precisely this swap-closed subfamily. On that subfamily it exchanges the largest S-index and largest T-index, so it exchanges the sibling and tuft statistics represented by the tags. The result isolates exactly where any global construction must do additional work: untagged leaves and sibling pairs with no S-tagged endpoint.

## Formal and computational evidence

- `sims/TagSwap45.lean` proves the abstract equivalence `valid_swap_iff_swapClosed`, along with the involution and tag-predicate identities, proves invariance of the swap-closed domain under exchange, and instantiates it for explicit adjacency-based closed-neighborhood equality, isolation, and unique-neighbor predicates. It does not formalize graph reconstruction, the reduction operation, or the existence of the sought global bijection.
- Local Lean 4.36.0-rc2 check: `lean --trust=0 --error=hasSorry -DwarningAsError=true sims/TagSwap45.lean` passed.
- `sims/check_tag_swap45.py` exhaustively checks the same equivalence for all tag assignments and all abstract sibling/leaf/isolated predicates on one- and two-vertex sets: 83,016 cases passed.
- `sims/atlas_tag_swap45.py` constructs the decorated graph for every connected unlabeled graph in NetworkX's graph atlas (through order seven, excluding K2), verifies the three source validity conditions, and checks the exact swap criterion: 994 graph classes checked, 824 swap-closed and 170 outside the naive-swap domain. By order: n=3: 2/2; n=4: 4/6; n=5: 14/21; n=6: 84/112; n=7: 720/853. The 170 failures split into 84 with only an untagged-leaf defect, 79 with only a sibling-pair-without-S defect, and 7 with both. Minimal witnesses are P4 (two T1-tagged siblings after leaf deletion) and the diamond K4-e (an S1-tagged root adjacent to two untagged leaves). This is finite exhaustive evidence, not an asymptotic result; reproduction requires NetworkX 3.6.1.
- Push-triggered CI is configured on the reusable branch `ci/agent50`; see the workflow run recorded in the handoff once completed.

## Remaining proof obligations

1. Construct a total explicit bijection (preferably an involution) on unlabeled connected simple graphs, not just on the swap-closed decorated subfamily.
2. Handle the two defect types above by a reversible global operation, while preserving graph order and exchanging the two maxima.
3. Prove the construction is well-defined on isomorphism classes and, for the stronger route suggested in the paper, commutes with reduction to the leafless point-distinguishing core.
4. Check exceptional small cases, especially K2, separately.

The enumerative symmetry and the stronger fixed-reduction symmetry are already proved in the source paper. No complete solution, internally verified result, or solution-count increment is claimed here.
