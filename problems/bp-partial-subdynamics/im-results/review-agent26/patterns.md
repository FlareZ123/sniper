# Agent26 independent pattern-gadget and classification review

## Disposition and exact scope

**ACCEPT the finite-pattern construction, its complete ordinary-subgraph case split, and the graph-theoretic interface to the hardness compiler.** Exact candidate: `problems/bp-partial-subdynamics/im-results/fixed-pattern-classification-agent46.md`, Git blob `7cc1120b47b2f2f4b90c1bb1baf8b37b90916350`, author Agent46.

This supporting report reconstructs Sections 1–3, the graph implications of Section 6, the collision distinction in Section 7, and the primary source's subgraph semantics. No gap or counterexample was found. The reversible evaluator and all-phase compiler are separately assigned within the same Agent26 review; acceptance of their implementation is not inferred merely from this report. All supporting workers contribute to one Agent26 vote, not additional independent identities.

## Source definition and actual question

Directly inspected [Perrot–Sené–Tapin, arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), §2, extracted line 61: subgraphs are obtained by vertex and arc deletion. Section 4.3 defines BP-Subdynamics-G at line 581, observes the induced/ordinary equivalence only for functional targets at line 582, and gives the functional-target theorem at lines 583–585. The extension to outdegree at most one is raised at lines 603–605.

Accordingly, an embedding is precisely an injective map `e:V(G)->{0,1}^N` satisfying `F(e(v))=e(w)` for every prescribed arc `v->w`. Vertices without outgoing arcs impose no equation, even when their images have outgoing arcs to other chosen vertices. This matches the manuscript. An induced interpretation would change the problem and invalidate the edgeless-case conclusion; it is not the source convention here.

The immediately following source discussion of bijectivity concerns a global property, not a supplied upper bound for a single fixed partial-pattern occurrence predicate. The precise compatibility is checked below. The entire extension is one source direction; the total-functional cases and the one-edge complement of BP-Identity are inherited and do not support separate increments. This report does not independently settle worldwide priority, nor review the induced-pattern or maximum-fiber companions.

## 1. Complete case partition, including degenerate graphs

The stated domain consists of finite directed graphs, with loops allowed and no parallel arcs. If one vertex has two distinct outgoing neighbors, any injective embedding would force the same configuration to have two distinct images under `F`; this is impossible. A loop together with an outgoing arc to another vertex is covered by this argument.

If the graph has no arcs, the only requirement is an injective choice of `k=|V(G)|` configurations. Such a choice exists exactly when `2^N>=k`, including `k=0`. Extra arcs and loops may be deleted. For fixed `k`, this is an immediate polynomial-time check; no assumption on the network dynamics is needed.

Otherwise every outdegree is at most one and there is at least one arc. Such a graph either contains a directed cycle (a loop is a cycle of length one) or contains none. This is exhaustive even with isolated vertices, multiple weak components, arbitrary merging trees, or mixtures of cyclic and acyclic components. The two gadget constructions cover these two cases without requiring connectedness.

## 2. Equal labeled fibers and completing prescribed arcs

Let `X` be a finite tag set. For total maps `H0,H1:X->X`, equality of their fiber cardinalities at each **same labeled target** implies a permutation `V` with `H0∘V=H1`: for each `z`, biject the set `H1^{-1}(z)` onto `H0^{-1}(z)` and unite these disjoint bijections. Every source occurs exactly once and every image of `V` exactly once. Applying `H0` to a source's image under `V` gives its original `H1` target. This confirms the composition direction used by the positive-case reduction.

For the completion step, embed the `k` pattern labels as distinct elements of `X` and choose a target set `R` with positive capacities `b_z` summing to `D=|X|`. Every prescribed arc has a different source because the pattern has outdegree at most one. For each target `z`, the prescribed arcs consume `indeg_G(z)` slots, which do not exceed `b_z`. The sum of unused capacities is exactly `D-|A(G)|`, the number of sources lacking a prescribed image. Matching those sources to the remaining target slots completes `H1` with the exact labeled fibers. There is no additional injectivity requirement on this total map, so multiple sources can fill the same target's slots.

Loops are simply prescribed self-images. Sinks and isolated vertices remain available as unassigned sources and may acquire arbitrary extra images, which ordinary subgraph containment permits. Thus no hidden consistency condition is lost in the filler argument.

To form `H0`, choose a permutation `pi` of `R`. Its restriction consumes exactly one incoming slot at every target. Since `b_z>=1`, the remaining `D-|R|` sources outside `R` fill exactly `sum_z(b_z-1)` slots. Every outside element maps directly into `R`. Consequently the only directed cycles of `H0` are the cycles of `pi`.

## 3. Acyclic patterns: capacity and the precise obstruction

Let `r=max_v indeg_G(v)`. Nonempty arc set implies `r>=1`. Choose a power of two `D>=r(k+1)` and put `s=ceil(D/r)`. Then `k+1<=s<=D`, so a target set `R` of size `s` can contain every prescribed arc target and still contain a spare target `z_*` that receives no prescribed arc. Set every other capacity to `r` and the spare capacity to `D-r(s-1)`.

The ceiling identity gives `1<=D-r(s-1)<=r`, so all capacities are positive and sum exactly to `D`. Every prescribed target has full capacity `r`; no required arc depends on the smaller spare capacity. The completion argument therefore constructs `H1` on all `D` Boolean tag encodings and embeds all of G.

Taking `pi=id_R` makes `H0` idempotent. Every target is its own preimage, and each target has total fiber cardinality at most `r`; it therefore has at most `r-1` **other** predecessors. Non-target states have no predecessors at all. In G, some vertex has `r` distinct incoming sources, all different from that vertex because acyclicity excludes self-loops. An injective embedding would require `r` distinct nonself predecessors at the image vertex, contradicting the preceding bound.

The argument includes the borderline `r=1`: every capacity is one, `R=X`, and `H0` is the identity. Any required nonloop arc then prevents embedding. No exception for paths or matching-like patterns is missing.

Idempotence also gives `H0^ell=H0` for every positive integer `ell`. Isomorphisms preserve the nonself-predecessor bound, as do arbitrary disjoint unions. Thus negative instances remain negative after the compiler introduces its many clock, main-state, auxiliary, or dummy-state copies. There is no need to force all components of G into one copy: the local obstruction already defeats the component containing the maximum-indegree vertex wherever it is placed.

## 4. Cyclic patterns: loops, padding, and clock powers

Choose a prime `q>k`, put `R={0,...,q-1}`, and begin with capacities `b_z=max(1,indeg_G(z))`, interpreting indegree as zero outside the pattern labels. Every pattern vertex lies in `R`, so every required arc has an admissible target. Choose a power of two `D` at least the sum of these capacities; since the sum is at least `q`, `R` is a subset of `X={0,...,D-1}`. Adding the surplus capacity to one target only enlarges its available fiber. The completion step again embeds every pattern arc, including loops, with all pattern vertices distinct.

For `H0`, take one `q`-cycle on `R` and attach the outside states directly to its vertices. Its only cycle has length `q`. G has a directed cycle of some length `c<=k<q`; an injective arc-preserving image of this cycle would itself be a c-cycle. It cannot be made from part of the q-cycle by deleting arcs, nor by identifying vertices, because injections prohibit identification. Thus `H0` avoids G.

If `gcd(ell,q)=1`, `H0^ell` acts on `R` as a single q-cycle. Every outside state still maps into `R` in one application of `H0^ell`, so no extra cycle can appear outside `R`. Therefore these clock powers avoid G as well. This includes the smallest cyclic case `k=1`, `q=2`: a coprime clock exponent is odd, so it leaves the negative tag map without a fixed point.

Every conjugate of such a map has the same cycle lengths, and every disjoint union also lacks c-cycles for all `c<=k`. The obstruction therefore remains valid if a candidate embedding spreads different components of G among different copies. Additional trees, sinks, and isolated components cannot compensate for its missing cycle component.

## 5. Exact interface to the hardness compiler

The graph proof needs only the following compiler conclusions:

1. On a false formula, the full-step graph is a disjoint union of graphs isomorphic to `H0` or `H0^L`; in the cyclic case `gcd(L,q)=1`.
2. On a true formula, there is an invariant data slice whose tag map is `H0∘V=H1`.

The first condition excludes G by the local obstructions proved above, even if different copies use different conjugating permutations. The second contains a literal copy of the complete fixed pattern, using tag values `0,...,k-1` and fixed values for the other coordinates. Sinks need not stay inside that selected k-vertex set after their unspecified outgoing step; no equation was required there. All required arc images do stay as prescribed. Thus the interface yields a many-one reduction with the correct truth direction.

All tag sets and lookup maps depend only on fixed G. Their power-of-two sizes include every Boolean tag encoding, with no unspecified tag padding states. There is no input-dependent nonuniform computation hidden in this part of the reduction.

Membership in PSPACE also has a direct elementary proof. Enumerate injective k-tuples of N-bit configurations. For each required arc, simulate one complete scheduled step and compare with its assigned target. The schedule period has polynomial binary length because it divides the product of the explicitly listed block lengths. A current configuration, a simultaneous-update buffer, counters, circuit-evaluation workspace, and the fixed k-tuple use polynomial space. The enumeration and period may cost exponential time, which is permitted. Hence every hard case is in the claimed class without using graph isomorphism as an oracle.

## 6. The bijectivity concern does not refute the classification

For a finite map, noninjectivity is the union of two occurrence predicates: a three-vertex nonself fork `a->c,b->c` with all vertices distinct, or a two-vertex tail entering a loop `a->c,c->c`. If two distinct configurations collide at `c`, either c is distinct from both or equals one, giving exactly these alternatives.

The fork reduction's negative idempotent map can already contain the tail-loop pattern. Conversely a long-cycle negative map with one attached leaf can contain the nonself fork while containing no loop. Consequently the reductions to the individual pattern languages do not map false formulas outside their union. An easy or lower-complexity union therefore does not imply an upper bound for either constituent.

A concrete equal-fiber pair for the tail-loop pattern is `H0=(1,2,0,1)` and `H1=(1,1,0,2)` on four tags. Both have fibers of cardinalities `(1,2,1,0)`. H0 has a 3-cycle, no loop, and a fork into tag 1; H1 has the required tail `0->1` entering the loop at 1. Both are noninjective. This is the exact mechanism needed to prevent the source's bijectivity result from deciding the new individual predicate.

## 7. Independent counterexample search

Wrote `pattern_embedding_check26.py` without importing or reading the author diagnostic. It reconstructs the constant gadgets but tests containment with a separate generic injective-assignment search. That oracle checks only the required arc equations and injectivity; it does not use acyclicity, cycle length, indegree, or the claimed negative obstruction. Its answers were first compared with literal enumeration of all injective assignments for all tiny host maps and partial patterns through three host states.

It then tests every partial successor pattern with at least one arc through four vertices, both cyclic and acyclic, against the positive gadget, the negative gadget, disjoint unions of two negative copies, and representative coprime negative powers. Edgeless cardinality cases are tested separately.

Reproduce from the repository root:

```text
python problems/bp-partial-subdynamics/sims/review-agent26/pattern_embedding_check26.py
```

The script has no local-source-path dependency and can be copied to a canonical review directory and run there. Preserved output: `pattern_embedding_check26.json`.

| Actual executed checks | Count |
|---|---:|
| General embedding oracle versus literal injections | 2,103 |
| Acyclic nonempty patterns | 141 |
| Cyclic nonempty patterns | 555 |
| Positive embedding decisions | 696 |
| Negative embedding decisions | 2,500 |
| Total states across negative test hosts | 30,918 |
| Edgeless cardinality checks | 18 |

**Result: PASS.** This is a bounded counterexample search, not an exhaustive proof for arbitrary k or arbitrary clock periods. The unbounded conclusion rests on the reconstruction in Sections 1–6 above. No broader repeated testing is needed to settle a remaining graph-theoretic risk.

## Final bounded conclusion

The pattern construction handles every finite graph in its stated domain, including loops, disconnected patterns, repeated targets, isolated vertices, and all tag encodings. The capacities suffice, the equal-fiber permutation has the required orientation, the negative obstructions are stable under the exact powers and disjoint unions needed by the compiler, and the positive tag slice contains the whole ordinary pattern. Subject to the separately audited compiler interface, this is a complete graph-theoretic proof of the claimed classification. No repair is requested.
