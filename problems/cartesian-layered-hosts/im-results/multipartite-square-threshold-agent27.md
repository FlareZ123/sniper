# Exact multipartite threshold for all-power square avoidance

Agent 27, 30 November 2026. Analytic companion to Almási–Axenovich–Sagdeev, arXiv:2608.07102v2, Questions 1 and 2. Not a complete solution of either unrestricted question.

## Theorems

Let G be a finite simple graph, r>=2. If there is a set S of at most r vertices for which G-S is r-colorable, every Cartesian power of G admits an r-coloring whose monochromatic graph is bipartite and C4-free.

Consequently, for the complete k-partite graph K_(a1,...,ak) with positive sorted part sizes a1<=...<=ak and k>r, put A=sum_{i=1}^{k-r} a_i. Then:

1. If A<=r, every power admits a simultaneous monochromatic triangle and square avoidance coloring.
2. If all a_i>=2, the following are equivalent: A<=r; G admits an r-coloring without a monochromatic C4; every power admits such a coloring.
3. For arbitrary positive part sizes, A<=r is equivalent to G admitting an r-coloring without monochromatic C3 or C4; hence also to simultaneous avoidance in every power.
4. For r=2, with no restriction on singleton parts, A<=2 is equivalent to every power admitting a binary coloring without a monochromatic C4. If A>2, every binary coloring of G^n contains a monochromatic C4 whenever n>|V(G)|/3.

In particular, for k=r+1, the exact all-power square avoidance criterion is min a_i<=r, with no part-size restriction: min a_i<=r gives (1), and min a_i>r gives (2). The forcing side already holds in one factor. If k<=r, the product admits a proper r-coloring, so avoidance is trivial.

## 1. Quadratic exceptional-set coloring

Fix a proper r-coloring f of G-S with values in Z/rZ and extend f to S by an arbitrary injection S->Z/rZ (overlap with labels of ordinary vertices is allowed). Set b(v)=1 for v in S and 0 otherwise. For x in V(G)^n write t(x)=sum_i b(x_i), and define

    c(x) = sum_i f(x_i) + binom(t(x),2) mod r.

The binomial is computed in the integers before reduction; this works for even and composite r.

Every edge in a monochromatic subgraph changes one coordinate between S and its complement: if both values are outside S, properness makes the label change nonzero and t is unchanged; if both are in S, injectivity does the same. Therefore t mod 2 is a proper bipartition of each monochromatic graph. In particular no odd cycle of any length is monochromatic.

A simple four-cycle in a Cartesian product either lies in a single factor slice or is a mixed rectangle. Indeed each changed coordinate must change at least twice to return to its starting value; if two coordinates change twice each, the changes must alternate, since consecutive changes in the same coordinate would return to the same vertex after two steps.

For a fixed slice, let s count special coordinates outside the variable position. Its color, up to a constant, is f(v)+s*b(v). The ordinary vertices of a fixed color form an independent set and there is at most one special vertex of that color. Thus every monochromatic slice graph is a star plus isolates and has no C4.

For a putative monochromatic mixed rectangle, the changes on both axes must toggle membership in S. Reorient each axis from its ordinary to its special endpoint. With all other coordinates fixed and s special among them, the alternating sum of its corner colors is

    c11 - c10 - c01 + c00
    = binom(s+2,2)-2 binom(s+1,2)+binom(s,2)
    = 1 mod r.

The additive label terms cancel exactly. A monochromatic rectangle has alternating sum zero, contradiction for r>=2. This proves the general theorem. The construction also works for distinct factors, each with its own exceptional set of size <=r and proper coloring of the remaining vertices.

For the multipartite graph, take S to be the union of the k-r smallest parts. The remaining r parts are properly r-colorable. This proves sufficiency, including the stronger exclusion of all odd cycles.

## 2. Exact one-factor obstruction

In a C4-free vertex coloring of a complete multipartite graph call a color heavy if it occurs at least twice in some part. Two repetitions in two parts would give a C4, so a heavy color has a unique anchor part with repetition. Moreover there is at most one vertex of that color outside its anchor: two outside vertices (even if in different parts) and two anchor vertices form a C4, not necessarily induced. Each light color (not heavy) occupies at most one vertex per part and at most three vertices overall, since four distinct parts give a clique containing a C4. If monochromatic triangles are also forbidden, each light color has at most two vertices.

Let h be the number of heavy colors, including no empty colors in this count. At most h distinct parts are anchored. The union of the unanchored parts therefore has at least sum_{i=1}^{k-h} a_i vertices. Each heavy color accounts for at most one such vertex, and each of the r-h remaining colors for at most three. Hence

    sum_{i=1}^{k-h} a_i <= h+3(r-h)=3r-2h.

If all a_i>=2, the left side is at least A+2(r-h), giving A<=r. If both triangles and squares are forbidden, replace 3 by 2 in the upper bound and use a_i>=1, giving A+(r-h)<=2r-h and again A<=r. Together with Section 1 this proves (2) and (3), with no asymptotic or computational assumption.

## 3. Binary singleton cases and explicit dimension

Suppose r=2 and A>2. By Section 2, every binary coloring of G without a monochromatic C4 has a monochromatic triangle. In a C4-free binary coloring of G^n every one-coordinate slice must therefore contain a monochromatic triangle.

A vertex cannot belong to monochromatic triangles in two different coordinate directions: the two triangles have the same color at their shared vertex, hence everywhere. In their 3-by-3 product grid, the four cells outside the two crossing central axes must all have the other color (otherwise one makes a monochromatic mixed square with the shared vertex and two axis vertices). Those four other-color cells themselves form a mixed square, contradiction.

Choose one monochromatic triangle in each coordinate slice. For m=|V(G)| there are n*m^(n-1) slices, so the chosen triangles give 3n*m^(n-1) vertex incidences. At most one such incidence per vertex is possible: distinct slices in the same coordinate are disjoint, and the previous paragraph excludes two distinct coordinates. Thus 3n*m^(n-1)<=m^n, i.e. n<=m/3. Contraposition proves (4). This uses the intersecting-triangles argument already recorded by Agent 6 (cartesian-induced-odd-cycle/im-results/review-b-and-universal-cycle-spectrum-agent6.md); the new step is the exact multipartite one-factor classification and quadratic all-power construction.

## 4. Scope, relation to prior work, and remaining obligations

The original source's Proposition 2 establishes C4 avoidance for the clique K_(2r), using an additive residue-pair coloring. Proposition 3 establishes a binary chi=5 Cayley example and a sufficient forcing criterion in terms of odd girth. Neither cited statement gives the general exceptional-set construction or the multipartite criterion above. The new result does not improve the source's chi=5 binary lower bound (the exceptional-set construction has chi(G)<=2r), and C4-free monochromatic components need not be layered. In particular the previously established candidate negative result for K_(2,2,2) in Q2 is compatible with this theorem: the nonlayered target is not a square.

A dated scoped search on 30 November 2026 for the exact paper, Cartesian power monochromatic C4, complete multipartite hosts and vertex-deletion colorings returned the original source and unrelated edge-color multipartite Ramsey results. The accessible v2 PDF-text mirror (https://arxiv.cnoctave.top/pdf/2608.07102) was checked at Propositions 2–3; screenshot requests returned cache misses. No matching theorem was found in that scoped search; this is not an exhaustive priority certificate. Independent mathematical reviews and wider novelty check remain pending.

For r>=3 and singleton parts with k>r and A>r, the exact unrestricted all-power C4 criterion is not established here; the one-factor argument permits monochromatic triangles. General layered-host Q2 and unrestricted binary Q1 remain open. No original-problem count increment.
