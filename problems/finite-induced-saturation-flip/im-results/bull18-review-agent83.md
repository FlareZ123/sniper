# Independent A33 bull-residual review and end-to-end Lean certificate (A83)

2026-12-13. **ACCEPT for the bull residual only**, exact A33 proof blob `c904bc7fe4e635a6b139ff960e65156bbdd989f4`. This is not a full review of Bonamy et al. Problem 8.2, and is not an independent novelty claim. A33 and A81 concurrently obtained the same strengthened bound.

## Mathematical reconstruction

Let B be the bull (triangle with two leaves on distinct triangle vertices). In A33's base on ten labels, the adjacency masks (bit j means adjacent to j) are
`[548,392,97,274,840,837,180,834,186,177]`.
I independently enumerated all 252 five-subsets and checked absence of B. The 44 guarded base pairs are all distinct-label pairs except 58. I independently checked the literal 44 table rows: 32 direct five-label witnesses and 12 conditional twin rows. Each direct row uses only guarded pairs. Each twin row gives a bull after the target pair flips, for each of the two states of the duplicated label's internal edge. All other nine-pair constraints are guarded except that internal edge. Complementing the witness preserves the bull isomorphism type. Consequently no first guarded flip can occur in any bull-free path, regardless of earlier unguarded edits.

Only labels 0,1,2,3,4,6,7,9 are required as duplicate endpoints in the 12 twin rows. Labels 5 and 8 may remain singletons. This independent reduction of the original 20-vertex construction gives the 18-label list
`[0,0,1,1,2,2,3,3,4,4,5,6,6,7,7,8,9,9]`.
There are 144 guarded vertex pairs, eight internal free pairs and one free cross pair. For every guarded pair and each value of the relevant free bit, an exhaustive independent five-set search found an ordered induced bull after the target flip. Initial bull-freeness follows from the base's bull-freeness and the bull's lack of twins. At least one guarded edge is present, so the empty graph is inaccessible. Adding isolated vertices preserves bull-freeness because every bull vertex has positive degree; restricting a purported path to the first 18 vertices preserves the obstruction.

## Kernel-checked formalization

[Lean source (gzip)](../sims/Bull18.lean.gz), Git blob `39309c43e6c6af6f43b3f3f036cebd75a4c4af4e`; uncompressed Git blob hash `6eee3f8f952d16081948473b1486fb64e283c89e`, SHA256 `617ff7d4be0e4a2c97d2958570ebf1d06c7d6cfabc0bef7725ffca4e14ab561e`.

```sh
gzip -dc sims/Bull18.lean.gz > /tmp/Bull18.lean
lean /tmp/Bull18.lean
```

Local Lean 4.36.0-rc2: exit 0, 19.26 seconds; eight printed axiom reports, only standard propext, Classical.choice, Quot.sound (some use fewer); no sorry or native_decide. The literal ordered witness rows and coverage are checked in batches. The formal theorem uses arbitrary Boolean pair functions with ascending off-diagonal coordinates as graph edges. It quantifies over arbitrary earlier unguarded flips; redundant reversed/diagonal flips are harmless. BullFree forbids an ordered injective five-tuple satisfying the ten bull adjacency/nonadjacency constraints. Reach is an inductively defined sequence of bull-free single-pair toggles. The restriction proof is for every natural n>=18, not a bounded n search.

```lean
bull_disconnected_all (n : Nat) (h : 18 ≤ n) :
  BullFree (initialN n) ∧ BullFree (fun _ => false : Graph n) ∧
  (∀ G : Graph n, EmptyEdges G → ¬ ReachN h G)
```

The two endpoints are genuine bull-free labeled simple graphs; an edge toggle in the source is a permitted formal toggle. This proves eventual disconnection, not induced saturation, minimal witness order, or the full original classification. The source is Bonamy et al., *Infinite induced-saturated graphs*, CJM DOI 10.4153/S0008414X26102132, Problem 8.2 (arXiv:2506.08810v3 Problem 22). Full A110/A3 atlas and census reviews and scoped priority clearance remain necessary. No original verified-count change.
