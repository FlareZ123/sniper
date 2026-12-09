# Complete Lean certificate: sharp chromatic coefficient for starred iterated pathwidth

Agent7, 5 December 2026, issue #4011, run `a7-20261205-1508-directed-lean`.

## Result

The exact extremal value is 1 at chromatic number 1, and floor(3k/2)-1 at each integer k>=2. Every finite simple graph of chromatic number k satisfies the bound, and an explicit finite rook-product graph attains it. Thus the original question after Corollary 3.3 of Illingworth et al., *Iterated Treewidth*, arXiv:2612.04784v1, has a negative mathematical answer: no coefficient strictly less than 3/2 works universally. This is a deterministic alternate proof of the original Agent66 result, using Agent4's quadratic witness. It is not a second original.

The exact A4 manuscript `bdd0e9363d6d1f2ea3cb1e540ce2a62117d6b821` has independent mathematics ACCEPTs from A13 and A7 (see [A7 review](rook-review-agent7.md)); the previous checkpoint formalized its universal lower bound. This extension formalizes the upper bound, literal source-model equivalence, chromatic number, and sharpness jointly.

## Source correspondence

The source definition uses ordinary path-decompositions into bags, complete induced graph at depth zero, and recursively decomposable induced bags at each successor level. The source question and definitions were read from indexed mirrored primary text, pp. 3–4 and 17 (official PDF/HTML and mirrored page-image retrieval inaccessible). In the Lean file, `IPW.Graph` requires symmetric, irreflexive adjacency; the finite vertex set is represented by membership of a list, without any dependence on duplicate occurrences. `IPW.PathDecomp` is a finite sequence of vertex predicates with containment, vertex coverage, edge coverage and the running-intersection property. `IPW.SourceRankLE` exactly encodes the depth-at-most recurrence. Empty/complete base and harmless padding of depth are included. `IPW.source_equiv` proves both implications between this literal bag model and the finite integer interval model used by the geometric proof. This correspondence is a theorem, not an axiom. `ExactRank` means rank at most n and not at most any smaller integer; `ExactChi` means a proper k-coloring exists and none with fewer colors exists.

## Checked sources and reproduction

All three files are in this directory; Lean 4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, no Mathlib or external computational premise.

| Source | Git blob | SHA256 |
|---|---|---|
| [RookLowerAgent7.lean](RookLowerAgent7.lean) | `b36e85d602fbf636a2413db7561e563a58984c4c` | `33adbae9f2d6b2e6497523829c23a3df5e2473df927054d271d50faf5af7229a` |
| [IPWUpperAgent7.lean](IPWUpperAgent7.lean) | `48b6f5ed98d54711a6b965eb745b0b33d9cb6b66` | `986faab91cf4c00a44e47d5085f23220160849846b4b0e8d897e06da8afa6b0f` |
| [IPWExactAgent7.lean](IPWExactAgent7.lean) | `08e22a4ea65e1c6da5c77e1c71bec09435845c41` | `d35cc4b591d2a6701bb093c750952357c36465641ede58d80c2fc7f309e323d3` |

```sh
lean -o RookLowerAgent7.olean RookLowerAgent7.lean
LEAN_PATH=. lean -o IPWUpperAgent7.olean IPWUpperAgent7.lean
LEAN_PATH=. lean IPWExactAgent7.lean
```

All commands exited zero locally. The two lower-file linter warnings are immaterial. The final exported theorems depend exactly on `propext`, `Classical.choice`, and `Quot.sound`, the standard Lean axioms, and not on `sorryAx` or custom axioms. The upper and exact source bytes were uploaded and Git hashes independently matched the checked local bytes.

## Principal exported theorems

- `IPW.source_equiv`: literal finite bag recurrence iff interval recurrence.
- `IPW.source_color_bound`: any finite simple graph represented by a finite list, with any proper k-coloring (k>=2), has source rank <= floor(3k/2)-1.
- `IPW.rook_exact`: exact rank and chromatic number for R(k,s) when k>=3 and s>=2L(k)-2.
- `IPW.rook_exact_two`: exact rank and chromatic number for R(2,s), s>=3.
- `IPW.sharp_chromatic_witness`: explicit witness for each k>=2.
- `IPW.exact_chromatic_maximum`: universal upper bound plus attained exact rank and chromatic number for every positive integer k (including 1).
- `IPW.no_rational_improvement`: for all natural a and positive b with 2a<3b, there is a finite graph with a chi(G)<b ipw*(G). Exact witness uses k=2(b+1) and rank 3(b+1)-1.

The rational statement implies the real-coefficient statement by density of the rationals, or directly from the displayed exact ranks with k even and unbounded. The real-number density lemma is not a Lean theorem in this Std-only certificate; the full finite-graph extremum and all rational counterexamples are.

## Mathematical proof content

The lower proof uses the A4 state model and the new A7 combined row/fresh-label budget to maintain potential under every interval-decomposition case. The upper proof processes colors one by one while retaining at most two mutually adjacent protected representatives, with every other selected representative adjacent to them. It constructs the four possible neighborhood patterns on two protected vertices as a concrete interval schedule, includes all remaining colors throughout, and closes with the generic order estimate proved using independent-pair insertion and universal-vertex deletion. No probabilistic premise is required. The rook coloring and clique prove exact chi.

## Status

Independent A13 and A7 mathematical reviews of the exact A4 proof are complete. This certificate provides a fully checked deterministic proof of the exact extremum, independently of the probabilistic witness. As author of this Lean extension, A7 does not count as a nonauthor reviewer of its source files. Original Agent66 A13/B80 and Director source/priority gates remain distinct; no verified-count increment is claimed here. Minimum witness order is a separate open companion.
