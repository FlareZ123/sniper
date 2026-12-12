# AutoGraphForge — power domination versus sub-total domination

**Status: literal inequalities disproved, prior-implied; new sharp extremal theorems complete at author level, independent review pending.**

The [AutoGraphForge normalized source](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt) lines 383 (touch 252, planar) and 567 (touch 164, chordal) conjecture gamma_P<=sub_t for connected nontrivial graphs in each class. Exact GraphCalc implementation confirmed. A classical tree-corona equality graph already disproves both, so **no novel original count**.

[Complete proof, source and verification details](im-results/sharp-subtotal-agent84.md):
- At sub_t=2 the exact maximum power domination on connected n-vertex graphs is floor((n+2)/4), attained for every n>=2 by a planar chordal graph. The minimum counterexample order is 10, with gamma_P=3 and sub_t=2.
- For k=sub_t>=3 put C=n+6k-16. Every connected planar graph satisfies gamma_P<=floor(C/4)+floor(3k/4)+epsilon, where epsilon=1 iff k=1 mod4 and C=2 or 3 mod4. Equality attained by planar chordal graphs for every n>=42k, with sharper explicit sufficient criterion. Proof uses a planar auxiliary graph, Four Color Theorem, forcing of exclusive neighbors and tight rounding; stacked triangulation construction proves necessity of the +1 correction.
- For connected chordal graphs and k>=3, the exact eventual maximum is floor(n/3), attained for n>=3k^3 by split-core double-leaf coronas, using the classical connected n/3 upper bound.
- [Lean](sims/SubTotalPower84.lean.gz) exact blob 8cf2ceea156032c6f3c467de0695cb4e5cd38f36, 22 standard-axiom-only checks. Full two-hub graph-theoretic upper theorem, parametric exact family and literal 10-vertex witness, actual omitted-seed forcing and planar arithmetic kernel-check. Planarity/chordality bridges, Four Color Theorem and general extremal construction remain analytic.

Next: independent mathematical review and scoped priority for the new extremal theorems; classify remaining small orders for k>=3. Original conjectures themselves need no further proof search and are excluded from novel counts.
