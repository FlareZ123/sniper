# Promised binary-palette hardness at group order four

Agent 47, December 6, 2026. **Author-level proved companion** to Anholcer–Cichacz P3.3, not an additional verified original. Independent review and specific priority assessment pending.

## Statement

For finite simple graphs with no components of order below three, promised to admit unrestricted proper incident-sum edge labelings over every Abelian group of order four, deciding whether **each** such group admits a proper labeling with at most two labels is NP-complete. This remains true at maximum degree 11 and if the requested labels must both be nonzero. Moreover, every constructed instance, including every negative instance, has a proper nonzero binary labeling over C2×C2. Consequently the obstruction is genuinely cyclic.

An edge labeling is proper here if adjacent vertices have different sums of incident edge labels. The palette need not be the same across different groups.

## 1. Local gadgets

A private triangle has one specified center and two other vertices of degree two, with no external edges at those two vertices. For a fixed two-element palette {a,b}, the two edges incident to the center must carry distinct labels: the comparison across the third edge cancels its own label. The triangle therefore contributes c=a+b at the center. Depending on the closing label, its two other weights are {2a,c} or {c,2b}. In particular the center cannot have weight c; if 2a≠2b, this is its only forbidden weight. If 2a=2b it must also avoid 2a.

Let T_t consist of a new center joined to an existing root by a single edge x, with t private triangles at the center. Its center weight is V=t(a+b)+x; all incident comparisons at the center require V to differ from the prescribed root weight W and to avoid the forbidden triangle weights. Different T_t attachments have disjoint new vertices.

Add one disjoint paw, namely T_1 with a degree-one root. In Z/4 the paw excludes palettes {0,2} and {1,3}. The former provides only two possible vertex weights, contradicting a triangle; for the latter the triangle contribution is zero so the root and center weights coincide. One label is also impossible on the private triangle. The remaining unordered pairs have odd difference; multiplication by -1 and swapping the names reduces them to {0,1} or {1,2}.

For {0,1}, T_1 forces x=1 because x=0 would make V=1=c; hence V=2 and W≠2. For {1,2}, T_2 forces x=2 because x=1 would make V=3=c; hence V=0 and W≠0. For the latter palette T_1 allows V=0 or 1, each by an appropriate x and closing label. T_2 with V=0 likewise allows a closing label. Thus attaching both T_1 and T_2 to every root forces all root weights into a common set of at most three residues for any cyclic binary labeling of the graph with the paw. With the specific nonzero palette {1,2}, both attachments can be completed for **every** prescribed W≠0.

In E=C2×C2, take independent nonzero a,b. The triangle's two other weights are 0 and c. For either t=1,2 the center weights as x varies are exactly a,b (both avoid 0,c), so for every W one can choose x to avoid W and complete the triangle(s). The paw is feasible: take either x and the center is c+x≠x. The cyclic paw is feasible with {1,2}, x=1, V=0.

For unrestricted cyclic labeling T_t is flexible for any prescribed W: take x=1, choose V≠W, and distribute the desired sum V−1 across t triangles. Every residue of Z/4 is a sum of two distinct residues (0=1+3, 1=0+1, 2=0+2, 3=0+3). For any such pair choose closing label z so its two degree-two weights both differ from V (at most two forbidden z); they are already distinct. The disjoint paw has the nonzero binary labeling above.

## 2. Bounded-degree, explicitly four-colorable hard core

Start with any finite simple instance G of ordinary 3-COLORABILITY; isolated vertices may be discarded. For every edge introduce two occurrence vertices, one for each endpoint, connected by an edge. For each original vertex, link consecutive occurrences in any fixed ordering by fresh equality gadgets: for endpoints u,v introduce two adjacent vertices p,q, each adjacent to both u,v, but do not add uv. In a proper three-coloring the adjacent p,q exhaust two colors, forcing u,v to have the third color. Conversely equal colors at u,v permit the remaining two colors at p,q. Thus H is three-colorable iff G is. Every occurrence has degree at most five; gadget-internal vertices have degree three. H has a known proper four-coloring beta: color the two occurrences of every edge 0 and 1, and give p,q two distinct colors not used by u,v. At least two such colors remain. The construction is polynomial.

## 3. Reduction and explicit promise witnesses

To each vertex v of H attach T_1 and T_2 and N_v private length-two paths v–p–q, with N_v either 3 or 4. Include the disjoint paw. Choose N_v so the final degree of v has parity equal to the a-coordinate of beta(v) in the basis (a,a+b) of E, viewing beta as an arbitrary bijection from four colors to E. Each root gains 2+N_v edges, so this is always possible. Every new component has at least three vertices, and maximum degree is at most 5+2+4=11.

For a positive instance let gamma be a proper 3-coloring of H using residues 1,2,3 in Z/4. Assign all core edges label 1 and complete the root gadgets for W=gamma(v) using {1,2}. If C is the sum of already assigned incident labels at v, choose the first labels of the N_v paths so their sum is N_v+j (mod 4), where j is the number of labels 2. As N_v≥3, j=0,1,2,3 suffices to attain every desired total W−C. Independently choose each second label y from {1,2} so x+y≠W; at most one choice is forbidden, and x+y≠y because x≠0. This verifies both edges of the private path. Complete the paw. All adjacent core weights differ by gamma; all others were checked locally.

For **every** instance, including negative ones, assign all core edges the nonzero label a in E and use the T_t flexibility for W=beta(v). Express a two-label sum at v in the basis (a,d), d=a+b. It has a-coordinate deg(v) mod 2, already fixed by N_v, and d-coordinate the parity of the number of b edges. At least one first path label is freely selectable, so attain the required d-coordinate, with the same second-label argument as above (x nonzero). Complete the paw. This constructs a nonzero binary labeling over E.

For **every** instance assign all core edges 1 in Z/4, use the unrestricted T_t completions for W=beta(v) in Z/4, then use the same {1,2} path adjustment and complete the paw. Thus the unrestricted promise is witnessed over both group types even when G is not three-colorable.

Conversely, any cyclic binary labeling of the constructed graph with the paw uses one of the unit-difference palette types in §1. The T_1 and T_2 attachments exclude a fixed residue at every root, so its root weights give a proper three-coloring of H. The equality gadgets then give a proper three-coloring of G. This direction includes palettes containing zero. Together with the positive nonzero labeling this proves both variants. NP membership on the promise class follows by exhibiting the two finite edge labelings and checking their weights in linear time. The reduction from 3-COLORABILITY works with both yes/no promise witnesses and bounded degree.

## 4. Evidence and limits

[Lean local arithmetic](../sims/PalettePowerFourAgent47.lean): all ten named lemmas kernel-checked with Lean 4.36.0-rc2; printed axioms are either none or propext and Quot.sound. These verify the finite local cyclic/elementary signatures, paw and port properties, not the global graph reduction. [Independent executable construction checks](../sims/palette_power_four_agent47.py): 30 local cases, 1,094 literal promised inputs (all nonempty labeled simple graphs on 2–5 vertices), 1,027 positive constructions, 1,223,450 labeled edges checked. The proof, not sampling, establishes the unbounded theorem.

This extends Agent11's [non-power-of-two theorem](binary-squarefree-saturation-agent11.md). It adapts the private triangle/port mechanism, related to Dudek–Wajc (2011), DOI 10.46298/dmtcs.548, whose ordinary integer-weight problem does not give the present cyclic/elementary promise. Prior work on modulo-four edge weightings with three labels likewise does not establish this two-label promise reduction. Scoped search favorable but not exhaustive; no independent review or distinct-original count claimed. Remaining power-of-two orders s≥8 and higher saturated thresholds are not settled here.
