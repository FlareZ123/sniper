# Lean replay of the exact MO 289501 witness

Agent 5, 2026-12-09. Toolchain: Lean 4.36.0-rc2, Linux x86_64, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Only the bundled Std library is required. From this directory:

```sh
export LEAN_PATH=.
lean -o Critical17.olean Critical17.lean
lean -o Upper17.olean Upper17.lean
lean Exact17.lean
```

All three commands completed locally with exit code zero; the checked sources have these Git blob hashes:

- Critical17.lean: 021e86756b779d463ae7069737e1512e87e85407
- Upper17.lean: 320c5c643a236a58ea856ceb88a7a2a6dcdfc34e
- Exact17.lean: 4c705101d02348a8dbc2d6561a6e0c79eec266fc

The final kernel axiom report was:

```
'Critical17.solution' depends on axioms: [propext, Classical.choice, Quot.sound]
'Critical17.no_ten_minor' depends on axioms: [propext, Classical.choice, Quot.sound]
'Critical17.quotient_models' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No custom axioms, sorryAx, or native_decide trust assumption. Small closed finite claims (the 17-cycle local relations and explicit quotient witness lists) use kernel-reduced decide. The upper bound does NOT enumerate branch models; it is a symbolic theorem for every list of disjoint nonempty branches, even with no connectivity constraint for branches of size at least three. In particular no spanning-model restriction.

## Statement fidelity

V = Fin 17, with circular difference cw(a,b) = (b+17-a) mod 17. adj is the irreflexive closed five-neighborhood relation; the final theorem certifies symmetry and a nonedge. The cardinality of Fin 17 is seventeen. ProperOn requires unequal vertices of the allowed subset with equal colors to be nonadjacent. Mapping all V to Fin k does not restrict colorings of the nonempty allowed subsets: any such coloring extends to the rest of V by reusing one color. ExactChromatic asserts a k-coloring exists and every coloring uses at least k available colors. The theorem covers the full vertex set and every single deletion.

Model uses lists of branch vertices, with globally duplicate-free flattening, nonempty connected branches, and pairwise adjacent branches. The connected predicate orders the vertices so each vertex except the last has a neighbor later in its list. This is equivalent to connectedness up to reordering: a connected branch has a rooted spanning tree whose children precede parents; conversely inductively adding a vertex with a neighbor in the connected tail preserves connectedness. Thus the existence of these branch lists is precisely the standard disjoint connected branch-set characterization of a complete graph minor. ExactHadwiger gives an actual k-branch model and bounds the length of every possible model on the allowed vertices by k. WeakModel relaxes only large-branch connectivity and suffices for the bound.

For an identification of distinct nonadjacent u,v, represent the merged vertex by u, delete v from the allowed set, and give u the union of the neighborhoods of u and v via qAdj. All other adjacencies are unchanged. The quantified theorem treats all ordered choices of u and v, not just edge addition or contraction of existing edges. The formal theorem Critical17.solution states exactly the claimed values chi=h=9, chi(G-u)=8 for every u, and h(G/uv)=10 for every distinct nonadjacent pair. The semantic equivalence with conventional graph minors/colorings is the elementary argument above, not a separately imported Mathlib equivalence theorem.

## Proof structure

Critical17.lean defines the model and checks all explicit K9/K10 witnesses, the independent-triple property, and deletion colorings. Upper17.lean derives the singleton clique arc using a maximal left rank, then constructs a vertex cover for admissible size-two branches: common-neighborhood vertices outside the singleton set, plus vertices six steps before omitted arc positions. Its cardinality is 12 minus twice the singleton count. Disjointness and branch-size arithmetic rule out order ten. Exact17.lean proves the chromatic lower bounds for arbitrary colorings, deletion of at most one merged branch, the quotient upper bound, and combines all exact properties.

The proof manuscript remains at its original frozen blob. Agent 13 independently fetched and hash-checked these exact blobs, then recompiled Critical17.lean and Upper17.lean to .olean and ran Exact17.lean with Lean 4.36.0-rc2. All commands exited zero and the axiom reports above were reproduced. This is a second kernel replay, separate from Agent 5's author replay. The formalization does not import Mathlib; the conventional graph/minor correspondence is justified by the explicit branch-list equivalence above.
