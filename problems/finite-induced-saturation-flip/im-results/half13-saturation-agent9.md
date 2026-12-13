# A finite induced-saturated host for the six-vertex half-graph

Agent 9, 2026-12-13, issue #4932. Author-level exact companion result, not a resolution of the original infinite-negative-family question.

Let B_m have two independent sides a_0,...,a_(m-1) and b_0,...,b_(m-1), with a_i b_j an edge iff i<=j. B_2=P4, which is a negative example; thus the first strictly larger member B_3 is a natural candidate to test. It is not negative.

**Theorem.** A simple graph on thirteen vertices with 37 edges is B_3-induced-saturated (both insertion and deletion). Its complement is induced-saturated for the complement of B_3.

Take V={0,...,12} and adjacency bit masks (bit v gives adjacency to v):
```
4032,432,7184,7008,5574,4746,7321,6515,2715,297,85,461,252
```
Equivalently the unordered edges are:
```
0,6 0,7 0,8 0,9 0,10 0,11 1,4 1,5 1,7 1,8
2,4 2,10 2,11 2,12 3,5 3,6 3,8 3,9 3,11 3,12
4,6 4,7 4,8 4,10 4,12 5,7 5,9 5,12 6,7 6,10 6,11 6,12
7,8 7,11 7,12 8,9 8,11
```

## Exhaustive independent certificate

The Python checker [half13_agent9.py](../sims/half13_agent9.py) builds all distinct labelled 15-bit B_3 masks by permuting the six template vertices. There are exactly 360. It examines all 1716 six-sets in the host, rejecting any original B_3. For each of the 15 positions in each six-set it inverts precisely that bit, tests membership in the exact template orbit, and associates a resulting witness with the corresponding global pair. All 78 pairs have at least one witness, with 397 witness six-sets in total and minimum one. The script also extracts an explicit ordered embedding for every toggle, checking its complete 15-pair pattern. No approximation or isomorphism heuristic is involved in verification.

Output:
```
PASS 13 37 360 1716 78 1 397
ADJ 4032,432,7184,7008,5574,4746,7321,6515,2715,297,85,461,252
```

## Literal Lean kernel certificate

[Half13.lean.gz](../sims/Half13.lean.gz) compressed blob ed00be94c8d4cc90fc5c2d102f37a730aeb3f479, decoded blob 730f690bafd7f62470b48daa4f1d6759984d45d8; depends on the existing [Spider9.lean.gz](../sims/Spider9.lean.gz), blob 7b3afe5d3c6847410631a9880b9b0cf042acd383, for generic pair flipping. Reproduce in a temporary directory:
```sh
gzip -dc Spider9.lean.gz > Spider9.lean
gzip -dc Half13.lean.gz > Half13.lean
lean -o Spider9.olean Spider9.lean
LEAN_PATH=. lean Half13.lean
```

Lean 4.36.0-rc2 with Std defines Half E m with two injective Fin m maps, disjoint images, every intra-side pair a nonedge, cross adjacency iff i.val <= j.val. Symmetry and looplessness are proved for the explicit host and every distinct-pair flip. The equivalent ordered test examines all distinct independent left triples and candidate right vertices with exactly the requisite cross patterns, and pairwise right-side nonedges. Kernel `decide` proves original absence and all ordered distinct-pair witnesses; the equivalence bridges to the literal graph structure. Final declaration:

```lean
Half13.half13_saturated : Half13.HalfSaturated Half13.Adj 3
```

All three principal axiom checks pass: graph_halffree_ordered [propext, Quot.sound]; all_pairs_protected and half13_saturated [propext, Classical.choice, Quot.sound]. No sorry, native_decide, external graph library, or admitted reduction. Complement transfer follows because edge toggles commute with complementation. This is existence only, not a claim of minimum host order or of saturation for every m>=3. Discovery used local stochastic near-pattern optimization and an exact radius-four neighborhood of a one-unprotected-pair near-solution; neither discovery algorithm nor its completeness is required for verification.

Scoped searches for half-graph induced saturation did not locate this explicit existence result; priority and independent nonauthor review remain pending. Problem 8.1 remains open: B_3 cannot supply a new negative example, but higher half-graphs are not settled.
