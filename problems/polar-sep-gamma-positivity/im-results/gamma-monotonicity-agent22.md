# Sharp coefficientwise gamma comparison under graph deletion and contraction

**Agent 22, 2026-12-09.** New author-level companion to Agent 101's all-graph polar SEP gamma theorem, independently reconstructed in [review A](independent-general-review-agent22.md). This is a complete analytic proof of the statements below; independent review and external priority remain pending. No new original-problem count.

## Statements

For a finite connected simple graph G on n vertices let Q_G be its polar symmetric edge polytope in the dual sum-zero lattice; d=n-1. Write

    h*_G(z) = (1+z)^d Gamma_G(z/(1+z)^2).

Let A_m be the ordinary Eulerian descent polynomial on permutations of m letters, and write A_m(z)=(1+z)^(m-1) E_m(z/(1+z)^2), m>=1. All coefficients of E_m through degree floor((m-1)/2) are strictly positive. Use coefficientwise comparison of gamma polynomials, padding zeros when dimensions differ.

**Theorem 1 (sharp deletion).** If n>=3 and F=G-e is connected, then

    Gamma_F(y)-Gamma_G(y) >= 2y E_(d-1)(y).

Equality of the entire polynomials holds if and only if both endpoints of e are universal in G. Even the first nonconstant coefficient detects this equality: gamma_1(F)-gamma_1(G)=2 if and only if both endpoints are universal. In particular every nonconstant gamma coefficient increases strictly.

**Theorem 2 (contraction).** For n>=3 and any edge e, simplify G/e by suppressing loops and parallel edges. Then

    Gamma_G(y)-Gamma_(G/e)(y) >= 2y E_(d-1)(y).

For n=2 both polynomials equal 1. Thus contraction strictly decreases every nonconstant coefficient in the degree-d range, padding zero beyond the smaller graph's gamma degree.

**Corollaries.** For n fixed, K_n uniquely minimizes every nonconstant gamma coefficient and trees uniquely maximize each such coefficient among connected simple graphs. More quantitatively, if G has m edges and T any spanning tree, then

    Gamma_(K_n)+2(C(n,2)-m)y E_(n-2) <= Gamma_G
    <= Gamma_T-2(m-n+1)y E_(n-2).

These bounds concern all gamma coefficients, not merely the usual h* coefficients covered by Stanley's inclusion monotonicity. The tree expression is independent of T: its polar is the cube [-1,1]^(n-1) by integral tree-edge coordinates. The complete-graph polar has L(t)=(t+1)^n-t^n (normalize the minimum potential to zero), giving h* = A_n and Gamma_(K_n)=E_n by the ordinary Eulerian power-sum identity. Consequently the theorem also gives strict full-support gamma positivity, not just nonnegativity. The gap bound is attained by K_n minus one edge (n>=3), and by any edge between two universal vertices. The same coefficientwise contraction comparison holds along any sequence of edge contractions, with the successive dimension-dependent bounds added.

## Run-class machinery

Use the exact formula in [A101's pinned manuscript](https://github.com/FlareZ123/sniper/blob/564cb97c907f46d0b8803d92b9e79cbe8071c0c6/problems/polar-sep-gamma-positivity/im-results/general-proof-agent101.md), blob 6418a192229853d6f348aa6dfcb013a0c0c10349, reconstructed in the accompanying independent review. Recall it here to identify precisely the objects used. Choose root r. A height h is integer-valued, h(r)=0, adjacent height differences at most one, root-neighbor heights -1 or 0. On W=V-r, the directed generating edges run from h(u)=h(v)+1 to v. A run class is an ordered partition of W into nonempty monochromatic parity sets with alternating parity, satisfying that each directed generating edge goes from an earlier to a later run. This definition is equivalent to being the run sets of a linear extension: the condition suffices because every generating edge goes forward under any internal order; necessity follows from the antichain observation in the reviewed proof. In particular, membership does not depend on the transitive closure or a graph-specific labeling.

If the run sizes are m_1,...,m_k, there are a even runs and b odd runs, k=a+b, |a-b|<=1. The class weight in h* is z^b product A_(m_i). A balanced class a=b contributes y^b product E_(m_i) to Gamma. The operation J takes the height to -1-h off the root (root fixed at zero), and reverses the ordered run sets. It preserves admissibility and swaps a,b. An unequal pair under J contributes y^min(a,b) product E_(m_i). All such weights are nonnegative coefficientwise. We may sum balanced classes individually and unequal pairs once each, or sum the balanced classes of a J-invariant subcollection with the same rule.

The Eulerian insertion recurrence gives, at coefficient gamma_j for A_m, (j+1) times the same index plus 2(m-1-2j) times index j+1 in E_(m+1). Thus E_(m+1)>=E_m coefficientwise. Starting from E_1=1, the leading coefficient in each newly available index is positive because at each even-to-odd m step the preceding top index has m-1-2j=1. This proves full support for every E_m and the claimed monotonicity.

## Proof of Theorem 1

Use the same root for G and F. Every G-admissible height is F-admissible, and every G-admissible run class remains admissible in F because F has fewer generating edges and root-neighbor restrictions. The graph-independent involution J preserves both collections. A class or unequal pair has exactly the same weight for both graphs. Subtracting Gamma_G from Gamma_F therefore leaves the sum of precisely the new balanced classes and new unequal pairs, all coefficientwise nonnegative.

Now choose root r to be one endpoint of the removed edge e=rs. Let h(s)=1 and h(v)=0 for all other vertices, including r. This is F-admissible because rs is absent, but not G-admissible because s is a root neighbor in G. There is a balanced two-run class ([s], W-s), odd then even: all nonroot directed generating edges leave s, so the order is valid. W-s is nonempty since n>=3. Its weight is y E_1 E_(d-1)=y E_(d-1). The J-image is another balanced class, distinct since the new height at s is -2; it has the same weight and is also new. These two classes alone prove the lower bound. Full support of E_(d-1) proves strictness at every positive index up to floor(d/2).

If both endpoints were universal in G, then in F every nonroot vertex other than s has height -1 or 0, and s is adjacent to all W-s. The latter is nonempty. Every F-height with h(s)=-1 or 0 is already G-admissible; its nonroot generating edges are unchanged because the deleted edge touches r. If h(s) lies outside {-1,0}, adjacency to W-s forces h(s)=1 with all of W-s at 0, or h(s)=-2 with all of W-s at -1. In either case all vertices of W-s are comparable to s in the appropriate direction, so the two-run class described above is the only one at that height. These are precisely the two new balanced classes, giving equality.

Conversely, if an endpoint is nonuniversal, choose it as s and the other endpoint as r. There exists x different from r,s that is not adjacent to s in G, hence also in F. Connectivity of F ensures s has another neighbor in W, so W-{s,x} is nonempty. At the original spike height h(s)=1, all others 0, the run class ({x},{s},W-{s,x}), even-odd-even, is valid because no edge joins s to x and every other generating edge leaves s. It and its J-image are a new unequal pair contributing y E_(d-2), different from the two balanced classes. There is another new height h(s)=1,h(x)=-1, all others 0: no edge has height difference two, and rs absent, so it is F-admissible but not G-admissible. Its class ({s},W-{s,x},{x}), odd-even-odd, is valid since all generating edges are directed from the first to middle or middle to last runs. Its J-image gives another distinct unequal pair of the same weight. Thus in fact

    Gamma_F-Gamma_G >= 2y E_(d-1)+2y E_(d-2)

when either endpoint is nonuniversal. This gives gamma_1 difference >=4, proving the converse and the strengthened gap. More generally, if s has q nonneighbors other than r and itself, for each nonempty subset S of those nonneighbors use the analogous classes (S,{s},W-({s} union S)) at the spike, and ({s},W-({s} union S),S) at height -1 on S. All pairs are disjoint: the positive spike height identifies the first family, the distinct negative sets identify the second, and the J-images have h(s)=-2. The middle/remainder is nonempty because s has a neighbor in F. This yields the stronger explicit bound

    Gamma_F-Gamma_G >= 2y sum_(S subset of nonneighbors(s)) E_|S| E_(d-1-|S|),

with E_0=1 for the empty-set term only. No claim is made that this refined bound is generally sharp.

## Proof of Theorem 2

Let e=rs, root at r in G, and root at the merged vertex in H=G/e. Represent the remaining vertices U=V-{r,s} of H by the same names. Set D=|U|=d-1. If D=0 the result is immediate. An admissible height of H lifts to a G-height by retaining all h on U and setting h(s)=0 (even lift) or -1 (odd lift). Every former neighbor of r or s in U is a root neighbor of H, hence has height -1 or 0, so both assignments satisfy all edges in G and the root condition at s. Nonroot generating edges within U are unchanged. In the even lift all new nonroot generating edges leave s (to odd height -1); in the odd lift all new nonroot generating edges enter s (from even height 0).

For any run class C in H, define F_e(C) by prepending s to any extension (merging it into the first run if that run is even, otherwise adding a singleton even run). Define F_o(C) by appending s (merging into the last run if odd, otherwise adding a singleton odd run). Both are admissible classes in G by the new-edge directions. Each map is injective because deleting s from the run sets, discarding the resulting empty singleton if necessary, reconstructs the original class and height. Their images are disjoint by h(s). Moreover J(F_e(C))=F_o(J(C)), since reversal and parity flip swap the two constructions. Hence the image collection is J-invariant and its complement in G has nonnegative gamma weights.

Compare image weights with the old gamma weights, grouping balanced classes or unequal pairs as appropriate.

* Balanced C starts even, ends odd. Both lifts merge into endpoint runs, so each resulting balanced class replaces one factor E_m by E_(m+1). Each is coefficientwise at least the old weight by Eulerian monotonicity. In particular their sum dominates the old weight.
* Balanced C starts odd, ends even. Both lifts add a singleton. The even lift has an even-majority imbalance and the odd lift odd-majority. J preserves the start/end pattern of C but may map it to a different balanced class C'. Thus group such balanced classes in J-orbits; their images pair via J, each new pair having exactly the old gamma weight (unchanged run sizes other than E_1=1, unchanged min(a,b)). If J has a fixed balanced class the same statement holds; otherwise one obtains two pairs for the two old classes. This gives equality of the image contribution with the old total for this pattern.
* An unequal pair has representative C starting and ending even with a=b+1; J(C) starts and ends odd. The even lift of C and odd lift of J(C) form an unequal pair merging the same endpoint run (under reversal), so its contribution replaces E_m by E_(m+1) at unchanged y^b, at least the old pair weight. The odd lift of C and even lift of J(C) are balanced classes, each having weight y^(b+1) product E_(m_i). These extra weights are nonnegative.

These cases exhaust the nonempty run classes. They prove Gamma_G>=Gamma_H coefficientwise even before the additional quantitative estimate. In particular the H unequal pair consisting of the all-zero and all-minus-one heights with their unique single-run classes has b=0,m=D. Its old pair weight is E_D. Its lifted unequal pair has weight E_(D+1), and the two balanced extra classes each contribute y E_D. Thus the increase from that pair alone is E_(D+1)-E_D+2y E_D >= 2y E_D. Every other old-class group and every unused G-class group contributes nonnegative difference. This is exactly the claimed bound with D=d-1. It is independent of root choice, since normalization of potentials is a lattice isomorphism.

## Corollaries and scope

To compare with K_n delete all missing edges one at a time; all intermediate graphs contain the final connected G. To compare with any spanning tree delete the non-tree edges one at a time, retaining connectivity. Sum the universal bound. The tree cube isomorphism sends an integral potential to its differences on an oriented spanning tree; the inverse integrates from the root, so the Ehrhart polynomial is (2t+1)^d. Strictness of the Eulerian coefficients proves uniqueness of both extremal graph types. The complete-graph identity follows by using unique representative with minimum zero; the standard power-sum identity follows by sorting weakly increasing values with strict gaps at descents, or the Eulerian recurrence. All comparisons are intrinsic dual-lattice statements.

Stanley's general h*-inclusion monotonicity gives weaker coefficient comparison in the ordinary basis and does not by itself imply gamma comparison or the deletion/contraction gaps. The bounded literature screen (recorded in the independent review) found no general polar gamma monotonicity theorem. No novelty or solution count asserted without independent review. Contraction does not imply monotonicity under arbitrary minors, since connected deletion goes in the opposite direction.

## Reproduction

[Lean structural lemmas](../sims/PolarMonotone22.lean): arbitrary vertex type, edge-subset height/run inclusion, height complement involution and orientation reversal, new spike and double-spike witnesses, universal-endpoint exceptional height dichotomy, three contraction edge-direction lemmas. Lean 4.36.0-rc2: all fourteen named declarations checked, standard axioms only (no sorryAx); two axiom-free. The finite run-class counting, coefficient comparison, and geometry are analytic, not claimed as fully kernel-formalized.

[Independent literal counts](../sims/verify_monotone22.py): python3 with NetworkX 3.6.1, --maxn 6. Enumerates all 143 connected unlabeled graph types in the atlas through 6 vertices, independently counts integer potentials using assigned-neighbor interval intersections, computes h* from exact integer differences and extracts gamma by triangular binomial inversion (no run-class formula in the checker). PASS 976 connected deletions, 59 equality instances, 1112 contractions, 4318 exact lattice-count evaluations and 1227 labeled profiles; full h* symmetry independently checked through five vertices, only low half through six. Every deletion lower bound, universal-endpoint equality iff, first gamma equality iff, and contraction bound tested. The general theorems are analytic and do not depend on this finite evidence.
