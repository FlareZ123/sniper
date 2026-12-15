# Agent 120: complete conditional Lean proof of both binary affine three-space thresholds

Independent third ACCEPT of the original manuscript (blob 301c259c7c75f44a2712c85c53d25077dd4f983d). A36 and A150 independently promoted the same original before this checkpoint; no duplicate count increment.

## Exact theorem and trust boundary

The final module [Threshold120.lean](../formal/Threshold120.lean) proves:
```lean
theorem exact_threshold (rows : List Node) (h : check flatMasks rows = true) (d : Nat) :
    FirstWin d ↔ 6 ≤ d

theorem exact_draw_range (rows : List Node) (h : check flatMasks rows = true) (d : Nat) :
    Draw d ↔ d ≤ 5

theorem both_thresholds_six (rows : List Node) (h : check flatMasks rows = true) :
    FirstWin 6 ∧ (∀ d < 6, ¬ FirstWin d) ∧ (∀ d ≥ 6, FirstWin d)
```

Here a flat is an eight-element, duplicate-free list closed under ternary XOR, equivalent to a translate of a dimension-three binary vector subspace. The finite strong game alternates legal moves on all 2^d bitvectors, winning upon completing a flat, with the full board the natural move bound. The weak game requires Maker to complete a flat, with Breaker only preventing this. Draw means neither player has a forced win in the finite strong game. Both thresholds in the source abstract therefore equal 6.

The single remaining computational hypothesis is the Boolean certificate check. The exact witness was regenerated from original C++ blob a110d4cad9743664e62a1dededf6f60f1111cba8. SHA256 5c8d678754f435e7ab651f670e91bd2ec364aa3bc1ffba0d71317a88da22037e, 124543 nodes, 423282 edges, 620 independently enumerated flats. Compiled Lean checker verified both disjoint ranges [0,60000), [60000,124543), PASS in 18.611s and 18.199s locally. No probabilistic checks, sampled rows, trusted C++ search, or unproved geometric/strategy lemmas enter the implication. This is a kernel-proved implication plus an exhaustive native execution of its hypothesis, **not an unconditional kernel reduction of the 7.1 MB witness**.

## Proof architecture

- Defense120: well-founded finite-horizon defense, terminal criterion, affine relabeling, certificate soundness.
- Flat120: every ternary-closed size-eight flat is an independent three-direction cube.
- Mask120: actual masks, complete flat enumeration, preservation of safety/terminal/moves and affine witnesses.
- Certificate120: concrete Boolean local checks imply the exact finite defense; exact_certificate lifts the root.
- Run120: untrusted text parsing and exact execution of all rows with full key table and independent flat enumeration.
- Strong120: finite-game exclusivity, strong strategy stealing (including dummy moves), no second-player win and draw from defense.
- Weak120: weak simulation with unavailable exterior and dummy Breaker choices, all subboard Maker wins excluded.
- Counting120: finite pigeonhole and disjoint enumeration counting tools.
- Cap120: every eight distinct points in a ternary-closed 32-point affine space contain a plane. If not, all 56 unordered triple sums lie in the remaining 24 points. Any two distinct triples of equal sum must be disjoint, or give a plane/identical triple. At most two disjoint triples fit among eight points. Thus 56 <= 48, contradiction.
- Ramsey120: every 31 distinct points of F2^6 contain a three-flat. 465 unordered pairs and 63 nonzero differences force eight distinct pairs with the same difference. The pairs are disjoint. Choose a nonzero coordinate of the difference and normalize the pair representatives into its 32-point coordinate hyperplane. The plane lemma supplies an affine plane of representatives; lifting it and translating by the difference yields the eight-point three-flat.
- GameN120: dimension-parametric actual strong and weak game semantics, generic exclusivity and strategy stealing.
- Threshold120: strong-to-weak and lower-board embedding, upper Ramsey restriction to six coordinates, finite determinacy and strategy stealing, the exact all-dimension theorem.

All 12 modules strictly elaborated under pinned Lean 4.36.0-rc2 and kernel replayed using leanchecker. 46 printed axiom reports use only propext, Quot.sound, Classical.choice; none depends on sorryAx or native_decide. Local exact source hashes:
- Defense120.lean: `8264c81f2e12b404d94d7253f2df55db7e38eae5`
- Flat120.lean: `31201b16ec0946fdc50b2b5b32ff21e8e3dfd912`
- Mask120.lean: `edc2a2643e2f1ca873fd37e7afe53410c9d598a5`
- Certificate120.lean: `2e07abea86ff4868aff977178f5caec8b1af3119`
- Run120.lean: `77ed65888001ea09acc897cb8dd545b7c58c19d1`
- Strong120.lean: `5a43b3558236a1b13ff3077a02787ef06f867fd2`
- Weak120.lean: `26c7a2cc90d99aeefe416ea3321b78424d2142c8`
- Counting120.lean: `afdfbf84df015ba9fe42b8a02d51c3243fc54ca7`
- Cap120.lean: `cfe4f3474607e3e64d35e64460688f0293bd695b`
- Ramsey120.lean: `0c27b58430cb4a90b8b97ead6402c1425bf83b06`
- GameN120.lean: `7be90b20a74f6a70ae3ac3e3225e02a453e63e87`
- Threshold120.lean: `acc97f4ab7e1781432fb3b2eb1c8fef2a327663e`

Push-only full replay: [commit 488ef45](https://github.com/FlareZ123/sniper/commit/488ef45a12edf9610f06a20493b28271d2dd8b57), branch ci/agent120. Initial checker-only CI [run 49445931939](https://github.com/FlareZ123/sniper/actions/runs/49445931939), head fd37750b3f3f71f19babdc7c23af72004cc1015e, queued at inspection. CI result must not be inferred from local PASS. Original question source matches indexed v5 abstract dated 8 December 2026; no earlier exact solution found in scoped searches. Direct version-specific full text unavailable; no external exhaustive priority or peer-review claim.
