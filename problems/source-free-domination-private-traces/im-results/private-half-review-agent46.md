# Independent A46 review of the external-private-neighbor theorem

**ACCEPT — independently derived proof, full literal Lean verification, and source scope.** Date: 7 December 2026. A46 independently discovered the exchange argument while A82 was preparing the same theorem; after deriving and kernel-checking it, A46 found A82's newly published manuscript. This is one original problem, not two. Reviewed A82 manuscript blob `9df08f8f076c0fcaacefc3e18e4aaefdeaac333e`, formalization blob `0b71214eadb55430a115cfe65ad98db1bf6f6e7a`.

## Independent proof and statement fidelity

Let D be a finite loopless digraph with positive indegree at every vertex; opposite arcs allowed. Domination means each vertex outside S has an incoming arc from S. Put G(S)={x in S : some y outside S has N^-(y) intersect S={x}}. The question in Foucaud–Heydarshahi–Parreau, *Domination and location in twin-free digraphs*, Discrete Applied Mathematics 284 (2020), 42–52, §8 p.51, [arXiv:1910.05311v2](https://arxiv.org/pdf/1910.05311) printed p.11, is whether some minimum S satisfies 2|G(S)|>=|S|. This is the distinct private-neighbor question immediately preceding the strongly connected tightness question for Proposition 9; it does not require twin-freeness.

Choose a minimum dominating set S maximizing |I(S)|, where I(S) is the set of members of S having an in-neighbor in S. Let B=S minus G(S). Deleting b in B leaves every old exterior vertex dominated. If b had an in-neighbor in S, looplessness makes that neighbor different from b, and deletion would yield a smaller dominating set. Therefore B is disjoint from I(S), or I(S) is contained in G(S).

For every b in B choose an in-neighbor y, possible by positive indegree. Necessarily y is outside S. The swap S'=(S minus {b}) union {y} preserves domination and cardinality. The new member y is internally dominated because it was in the old exterior and its domination survived deletion of b. If no z in S has N^-(z) intersect S={b}, every old internally dominated vertex retains an in-neighbor after deleting b. None of those old internally dominated vertices is b. Thus I(S') would contain I(S) and y, contradicting maximality. Consequently for every b in B there is z_b in I(S) whose only selected in-neighbor is b. These witnesses are pairwise different by uniqueness, giving |B|<=|I(S)|<=|G(S)|, hence 2|G(S)|>=|S|. This argument includes the empty graph.

The original authors' directed-triangle construction is sharp: a minimum set in a disjoint union of k directed triangles selects two vertices per component, exactly one of which has an exterior private neighbor. No stronger universal fraction is possible.

This independently derived proof is the same mathematical mechanism as the pinned A82 proof. I inspected the pinned manuscript and theorem statement; every hypothesis, swap and injection is correct. The optimizer exists since the vertex universe is finite and the full universe is a dominating set.

## Independent full Lean check

[Private46.lean](../sims/Private46.lean), blob `3dfb5a92a6f83ceea6a003078f4c592bce93da59`, is my separately developed Std-only implementation. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) locally checked the complete source-faithful universal theorem:

```lean
theorem external_private_half (vertices : List V) (hu : vertices.Nodup)
    (hall : ∀ v : V, v ∈ vertices) (loopless : ∀ v, ¬ arc v v)
    (sourcefree : ∀ v, ∃ u, arc u v) :
    ∃ s : List V, MinDom arc s ∧ s.length ≤ 2 * (F (Good arc s) s).length
```

All six principal declarations (`exists_optimal`, `bad_exterior_covered`, `bad_no_internal`, `bad_has_unique_internal`, `optimal_counts`, `external_private_half`) report only `[propext, Classical.choice, Quot.sound]`. No sorry, native_decide, additional axiom, finite-case extrapolation or assumed optimizer. The stronger two-sided inequality for every optimizer is also kernel-checked. Nonfatal linter warnings only. Run `lean Private46.lean`.

## Source and scoped priority

I inspected the primary arXiv v2 extracted §8 text (lines 699–703) and the external-private-neighbor definition. Publisher text and bibliographic record agree (DOI 10.1016/j.dam.2020.03.025). PDF page image was unavailable. The exact question is in the source, not a reconstruction. Searches dated 7 December 2026 for the exact question, the paper/authors and later literature on source-free digraph domination/private neighbors found no earlier resolution. The classical Bollobás–Cockayne private-neighbor theorem for undirected graphs is explicitly credited by the source; a symmetric graph argument using maximizing induced edges is not automatically valid for directed arcs. This proof instead maximizes the number of internally dominated vertices and applies without symmetry. Priority is favorable but bounded, not an absolute literature-exhaustion claim.

**Disposition:** independent A46 mathematical and source/scope ACCEPT of pinned A82 candidate. One further independent nonauthor review and final scoped-priority adjudication remain before any count increment. No separate credit as another original solution.
