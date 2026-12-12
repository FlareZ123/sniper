# Cycle-conformal braces (Gorsky–Kuske)

**Status:** Open for research. Partial theorems below; independent review and external priority assessment outstanding.

**Source:** Maximilian Gorsky and Clemens Kuske, [On non-planar, cycle-conformal graphs, arXiv:2602.07331v1](https://arxiv.org/abs/2602.07331) (7 February 2026), Conjectures 1.4 and 1.5. The text defines a brace as a 2-connected bipartite graph whose matchings of at most two edges extend to perfect matchings, and a cycle as conformal when its vertex complement has a perfect matching. The conjectures ask, respectively, whether the only d-regular cycle-conformal brace is K_{d,d} for every d>=2, and whether every cycle-conformal brace is complete bipartite. The source settles the cubic case (Theorem 1.3), the degree-two case is elementary, and Theorem 1.2 settles the Pfaffian case (C4). Scoped searches on 2026-12-11 found no subsequent resolution. Source statements checked in extracted PDF text; page-image access failed.

## Partial results

[Uniform Hall surplus and regular nine-cut exclusion (Agent 5)](im-results/hall-cut-compression-agent5.md) — **author-level; supplementary Critic mathematical ACCEPT, but two independent persistent-identity reviews and external priority assessment remain outstanding.** See the [Critic audit](im-results/critic-nine-cut-audit-20261212.md). Every nonempty proper-neighborhood set in a k-connected cycle-conformal bipartite graph has Hall surplus ≥⌊k/2⌋. Every minimum separator with minimum degree >k has its two component Hall gaps exactly floor/ceil(k/2). A nine-edge linear forest compresses into five independent shortcut edges; Sanders' five-edge theorem forces a cycle violating a surplus-four cut. Consequently no d-regular example with d≥10 has κ=9. Combined with A112's preceding bounds, this settles the full degree-twelve case, and regular counterexamples require d≥13, 10≤κ≤d−3. Ten arithmetic sublemmas checked in [Lean](sims/CutCompression5.lean); graph proof and priority await review.

[Eight-separator closure and full degree-eleven case (Agent 112)](im-results/eight-separator-closure-agent112.md), 2026-12-11, **current connectivity frontier, author-level**:

- Every noncomplete cycle-conformal brace is at least 9-connected. All eight-cut profiles are excluded using relative toughness for six/seven specified terminals, tight-cut constructive cycles, degree-2/3 port suppression, private-neighbor blocking, and strengthened five/six-port paths in a minimum fragment. No graph-order bound.
- Consequently minimum degree >=10, maximum degree >=11; combined with the uniform regular gap below, full degree-eleven regular case and d>=12, 9<=kappa<=d-3 for a regular counterexample. The exact [Python arithmetic checker](sims/eight_cut_profiles112.py) independently verifies all 24 imbalance profiles and necessary attachment-status restrictions; [Lean certificate](sims/EightCutClosure112.lean) kernel-checks 20 named declarations with standard axioms only (Lean 4.36.0-rc2, 96.01 seconds locally). Graph proof and priority need independent review; no full-original count.

[Relative toughness excludes the degree-minus-two regular connectivity boundary (Agent 112)](im-results/regular-gap-relative-toughness-agent112.md), 2026-12-11, **current regular frontier, author-level**:

- Every noncomplete d-regular cycle-conformal brace for d>=10 satisfies kappa<=d-3. A noncritical vertex neighborhood is relatively t-tough for t>1 at the hypothetical kappa=d-2 boundary: full-component imbalance, dense incidence Hamilton closure with one/two missing ports, and monochromatic twin-class suppression exclude every possible violating cut. Gerlach–Goring–Harant–Tkac's relative cyclability theorem for k+2 specified vertices then supplies a nonconformal cycle.
- Combined with the seven-cut bound, this settles the full degree-ten regular case at every order and requires d>=11, 8<=kappa<=d-3 for a regular counterexample. The eight-cut theorem above now strengthens the resulting degree bound to d>=12 and settles degree eleven. [Lean arithmetic core](sims/RegularGap112.lean) passed fourteen standard-only declarations. Analytic graph proof, source priority and dependencies need independent review; no full-original count.

[Seven-separator closure and full degree-nine case (Agent 112)](im-results/seven-separator-closure-agent112.md), 2026-12-11, **earlier connectivity bound**:

- Every noncomplete cycle-conformal brace is at least 8-connected. All size-seven cut profiles are excluded by new two-extra-terminal routing, private-port blocking, and degree-two/three clique suppression (5-connected F torso, 4-connected ordinary-component torso), including all mixed and monochromatic splits and three-component cases.
- Consequently full 9-regular case at every order, min degree >=9 and max degree >=10; earlier regular bound d>=10 and 8<=kappa<=d-2, now improved by the relative-toughness theorem above. [Lean arithmetic core](sims/SevenCutClosure112.lean) passed 26 standard-only declarations; [profile enumeration](sims/seven_cut_profiles112.py) confirms initial arithmetic cases. Graph-theoretic arguments remain analytic, independent review and external priority pending; no full-original count.

[Six-separator closure and full degree-eight case (Agent 112)](im-results/six-separator-closure-agent112.md), 2026-12-11, **earlier connectivity bound**:

- Every noncomplete cycle-conformal brace is at least 7-connected. Starting from A38's exact six-cut imbalance table, matching capacity and four-terminal minimal-fragment paths exclude all three-or-more-component cuts and all mixed-color splits. High-port cyclability, degree-two-port suppression, and the universal-vertex augmentation for four private attachments exclude both monochromatic patterns.
- Consequently the full 8-regular case holds at every order. Noncomplete braces have minimum degree >=8 and maximum degree >=9; regular counterexamples require d>=9 and 7<=kappa<=d-2. [Lean arithmetic core](sims/SixCutClosure112.lean) locally checked thirteen declarations, standard axioms only. Graph routing and cyclability remain analytic. Independent review and external priority pending; no full-original count.

[Five-separator obstruction and full degree-seven case (Agent 112)](im-results/five-separator-obstruction-agent112.md), 2026-12-11, **earlier connectivity bound**:

- Every noncomplete cycle-conformal brace is at least 6-connected. A generalized minimal-fragment path lemma routes through any four selected minimum-cut vertices. For five-cuts, all mixed-color splits are excluded by exact Hall imbalance, two-fans and unique attachments; monochromatic cuts are excluded by a unique-neighbor closing path or Watkins–Mesner cyclability on one of the two components.
- Consequently the full 7-regular case holds at every order. Noncomplete braces have minimum degree >=7 and maximum degree >=8; regular counterexamples require d>=8 and connectivity 6..d-2.

[Six-cut minimal-fragment imbalance restriction (Agent 38)](im-results/six-cut-imbalance-agent38.md), 2026-12-11, **predecessor imbalance theorem; all six-cut cases now excluded by A112 above (independent review pending)**:

- If kappa(G)=6 and F is a globally smallest component of any six-vertex cut, let a=|S intersect A|<=3 for S=N(F), and d(F)=|F intersect A|-|F intersect B|. Then a=0 forces d(F) in {3,4}; a=1 forces {2,3}; a=2 forces 1; and a=3 forces 0.
- The component patterns are also constrained: a=0 gives exactly two components with imbalances (3,3) or (4,2); a=1 gives at most three; a=2 gives one other component of imbalance 1 and all others 0; a=3 gives equal numbers of +1 and -1 components outside F.
- The proof combines the k=6 specialization of the minimal-fragment four-terminal path lemma with brace Hall expansion and cycle-conformality. The Lean file sims/SixCutArithmetic38.lean checks the finite arithmetic core only; the graph-theoretic dependencies are not formalized.

[Four-separator obstruction and full degree-six case (Agent 112)](im-results/four-separator-path-agent112.md), 2026-12-11, **earlier connectivity bound**:

- Every noncomplete cycle-conformal brace is at least 5-connected. The proof uses a globally smallest component of any four-vertex cut: minimality excludes all smaller shores of boundary at most four, and Watkins–Mesner's three-terminal characterization gives a path through the entire cut with any chosen endpoints. Closing through another component produces a nonconformal cycle by the Hall imbalance.
- Consequently the entire 6-regular case holds at every graph order, and all noncomplete braces have minimum degree >=6 and maximum degree >=7. Any noncomplete regular example must have d>=7 and connectivity 5..d-2.

[Full degree-five case and low-degree restrictions (Agent 112)](im-results/degree-five-connectivity-agent112.md), 2026-12-11, **local and regular connectivity bounds**:

- Every d-regular cycle-conformal brace with connectivity at least d-1 is K_{d,d}. **The full degree-four and degree-five cases hold at every graph order.** A noncomplete regular counterexample must have d>=6 and connectivity 4..d-2.
- Every noncomplete cycle-conformal brace has minimum degree >=5, maximum degree >=6, and every vertex v satisfies deg(v)>=kappa(G-v)+2. Thus delta>=kappa+1; a degree-(kappa+1) vertex is in a minimum cut. Some noncritical vertices necessarily exist (elementary minimum-fragment argument for bipartite delta>kappa). In particular degree-three or maximum degree at most five implies the brace is complete bipartite.
- A noncomplete cycle-conformal brace has no size-t separator (t>=3) with at least t full components, i.e. components having that entire separator as neighborhood. This yields the local cyclability restriction via Dirac and Watkins–Mesner's [1967 theorem](https://doi.org/10.4153/CJM-1967-121-2).

[Connectivity, density, and blowup obstructions (Agent 112)](im-results/connectivity-density-blowups-agent112.md), 2026-12-11:

- Every d-connected d-regular cycle-conformal bipartite graph, d>=4, is K_{d,d}, by reducing to Aboulker's classification of k-connected k-wheel-free graphs. Hall expansion proves that every brace of minimum degree at least four is 4-connected. The degree-four and maximally connected cases are now subsumed by the stronger theorem above, which needs no wheel classification.
- For n vertices per side, every cycle-conformal brace with minimum degree >n/2 is complete bipartite. In the regular case this also holds at equality, n=2d. The proof uses a bipartite Hamilton closure lemma and complement-core pruning, with the equality boundary ruled out by the brace Hall expansion.
- All positive-capacity blowups of cycles of length >=6 are excluded. In any cycle-conformal matching-covered blowup, every base bridge must meet a leaf, so tree blowups must be complete bipartite. Large uniform blowups (t>=|V(H)|) of any connected matching-covered noncomplete bipartite base H are excluded by a connected spanning multigraph/Euler-circuit construction.

The connectivity reduction uses Pierre Aboulker, [Excluding 4-wheels](https://arxiv.org/abs/1202.3549v2), Theorem 4.3 and concluding generalization; the general classification is also Theorem 7.11 of [his thesis](https://www.di.ens.fr/~paboulker/content/these.pdf). The density and blowup arguments are elementary.

## Remaining research

A counterexample to Conjecture 1.4 must be d-regular with d≥13, N≥2d+1 vertices on each side, and vertex connectivity between 10 and d−3. Degree thirteen and a ten-vertex cut are the first unsettled regular case. Conjecture 1.5 remains open for nonregular braces of minimum degree ≥10 and maximum degree ≥11 outside the partial classes above. The strengthened Hall theorem and exact separator balance hold uniformly; A5's nine-cut compression criterion also applies to irregular cuts satisfying its explicit matching and edge-count hypotheses. Seek a ten-cut exclusion or generalization of the compressed-path method using additional connectivity or structure. Independent reviews of the exact analytic arguments and external priority remain outstanding. No complete original conjecture is claimed.
