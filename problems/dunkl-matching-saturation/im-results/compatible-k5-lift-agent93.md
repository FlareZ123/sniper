# Compatible contraction theorem for admissible cubic matching spans (A93)

Date 2026-12-11. New analytic reduction at every order, with a finite order-nine base. Author-level partial theorem, independent review and priority pending.

## Statement

Let H be a graph on h>=10 vertices, let A,B be subsets of V(H) of size at least four, and let J=H+w where the added vertex w has neighborhood C=A union B. Assume J is 5-connected. Write S_3(H;A,B) for the span of 3-matching products in H leaving distinct unused representatives of A,B, and W_3(V) for the complete matching span over any field.

Let xy be a 5-contractible edge of J lying in H, and let z be its contraction. Call this edge compatible if neither a size-four A nor a size-four B contains both x and y. Equivalently, writing K=H-{x,y}, A0=A intersect V(K), B0=B intersect V(K), and A',B' for the images of A,B in H'=H/xy, we have |A0|,|B0|>=3 and |A'|,|B'|>=4.

**Theorem.** If S_3(H';A',B')=W_3(V(H')), then S_3(H;A,B)=W_3(V(H)) over the same field. In particular any instance admitting a sequence of compatible 5-contractions down to h=9 is fully admissibly saturated over every field by the [order-nine theorem](order-nine-k5-lift-agent93.md). The hypothesis includes every contractible edge entirely outside C, but is substantially broader. Only edges internal to a size-four side and those incident to the distinguished vertex w are excluded. This does not claim that such a sequence exists for all graphs.

## 1. The two exact sequences

For an edge xy identify x_x=x_y=z as in the characteristic-free [contraction lemma](degree-three-agent12.md), Section 3, with k=3. The kernel in W_3(V) is (x_x-x_y)W_2(V(K)). On the identified image, the z^2 coefficient has kernel W_3(V(K) union {z}) and quotient W_1(V(K)). We show all three layers are filled by admissible graph products.

Since J is 5-connected and xy is 5-contractible, J-{x,y} is 4-connected: delete the contracted vertex z and up to three other vertices in J/xy. Thus K is 3-connected, and J-{x,y}=K+w with w-neighborhood A0 union B0. Compatibility gives both sets size at least three. Since |K|=h-2>=8, the existing all-field admissible two-span theorem of [A12](contractible-lift-agent12.md) together with the [disjoint-triple completion](disjoint-triple-lift-agent93.md) applies. It gives S_2(K;A0,B0)=W_2(V(K)). Multiplying its matching products by the actual edge xy supplies the entire first kernel, with the reserved vertices still unused.

Every admissible 3-matching of H' lifts to an admissible matching of H: at most one edge meets z, which can be lifted using an actual preimage endpoint. If z is used, the two distinct reserved vertices avoid z, so remain unused; if z is unused and is one of the reserved vertices, choose a preimage of z in the required original attachment set. The other reserved vertex is different from z. Thus the assumed full S_3(H';A',B') fills the second kernel. It remains to fill the W_1 quotient.

## 2. The four-set Hall problem

Let X=N_H(x) minus {y} and Y=N_H(y) minus {x}, subsets of V(K). Since J has minimum degree five, each has size at least three (only y or x and possibly w were excluded). The sets A0,B0 also have size at least three. Since J-{x,y} is 4-connected, |A0 union B0|>=4. Since J/xy is 5-connected, z has at least four neighbors in K, so |X union Y|>=4. Let T=A0 union B0 union X union Y. In J/xy the two distinguished vertices w,z have all their K-neighbors in T. As |K|>=8, if |T|<=4 deleting T separates w,z from the nonempty K minus T, contradiction. Hence |T|>=5.

An edge e=pq in K is eligible for the z^2 coefficient if the four sets A0,B0,X,Y, after excluding p,q, have four distinct representatives. Such representatives give disjoint edges x-a_x,y-a_y,e and leave distinct unused a_A,a_B, so the matching product is admissible and its z^2 coefficient is exactly the difference along e (up to orientation sign). We prove that eligible edges span a connected graph on K, whence their differences span W_1 by path telescoping.

By Hall's theorem and the size bounds, a one-set family cannot fail Hall after deletion of two vertices. Every triple of the four sets contains both A0,B0 or both X,Y, so its original union has size at least four. Thus for |T|>=6 a forbidden edge has both endpoints in either a pair-union of size three or a triple-union of size four; these conditions are also sufficient to violate Hall. Indeed a pair of size at least four, triple of size at least five and full union of size at least six all retain enough vertices. If |T|=5, every edge not internal to T is eligible: it removes at most one vertex from each union, and the original union bounds are at least 3,3,4,5 for subfamilies of sizes 1,2,3,4.

### Case |T|=5

The eligible graph contains all edges of K except possibly those internal to T. Every component Q of K minus T has at least five neighbors in T, since in J/xy neither w nor z has neighbors outside T and deleting fewer than five boundary vertices cannot disconnect Q from w,z. Hence every such component attaches to every vertex of T. There is at least one such component. The graph using these component-internal and component-to-T edges is connected, as desired.

### Case |T|>=6: classify the forbidden sets

A pair-union of size three means its two sets are the same three-element set. It cannot be the pair A0,B0 or X,Y, whose union sizes are at least four. These cross equalities form a matching between the two pairs of index sets: a set equal to both sets of the opposite pair would force their union size three. There are at most two equal pairs.

If two equal pairs occur, their two distinct three-element supports must be disjoint, since their union T has size at least six and at most six. Every triple union equals T. Thus the forbidden edges are internal to two disjoint triples.

If exactly one equal pair occurs with support F of size three, any triple not containing both equal members has union T, since it still contains the common set and both remaining sets. The only possible four-element triple unions contain the equal pair and one remaining set. Both cannot have size four, because they share the three-element F and their union T would have size at most five. If one occurs it contains F. Thus every forbidden edge is internal to one set of size three or four.

If no equal pair occurs, all pair unions have size at least four. Any two distinct four-element triple unions share a pair of original sets whose union has size at least four, so both four-element unions would be identical and would contain all four sets, contradicting |T|>=6. Hence at most one forbidden quadruple occurs. There may be no forbidden set, in which case K itself is connected.

### Case of one forbidden set F, |F|<=4

Let L be K with all edges internal to F deleted; L is a subgraph of the eligible graph. Assume disconnected. Since K is connected and only F-internal edges were deleted, every L-component meets F. There is a component Q containing a vertex outside F because |K|>=8. Removing F intersect Q from K disconnects its nonempty outside portion from another L-component. By 3-connectivity of K, |F intersect Q|>=3. Another component meets F, so |F|=4, Q has exactly three F-vertices, and only one F-vertex f remains. Any other component containing an outside vertex would also require at least three F-vertices; impossible. The other component is precisely the singleton f, whose K-neighbors lie entirely in F minus {f}.

A forbidden set of size four arose as a triple union (not an equal pair); it therefore includes the entire union A0 union B0 or X union Y. Accordingly one of w,z in J/xy has all its K-neighbors inside F. Delete the other of w,z together with F minus {f}, four vertices. The remaining f and the distinguished vertex whose neighborhood lies in F have no edges to the nonempty K minus F, contradicting 5-connectivity. This proves L connected.

### Case of two disjoint forbidden triples F1,F2

Here T=F1 union F2 has size six. Delete all edges internal to either triple to obtain L. Every component of L containing a vertex outside T must contain at least five vertices of T: otherwise deletion of its T-vertices disconnects the outside portion from w,z in J/xy, since neither distinguished vertex neighbors outside T and all deleted cross-component edges have both endpoints in T. Since |K|>=8, such a component exists. Any other component has at most one T-vertex remaining, cannot contain outside vertices (would require five T-vertices), and must be a singleton f in one forbidden triple. Its K-neighbors can lie only in the two other vertices of that triple, contradicting minimum degree three of K. Thus L connected here too.

We have proved connectedness of eligible edges in all cases. Taking the z^2 coefficients of the matching products associated to their Hall representatives yields all W_1(V(K)). The two identification exact sequences from Section 1 finish the proof. No division by a characteristic-dependent integer occurs.

## 3. Consequences and remaining problem

This is a genuine induction step for the admissible cubic span, rather than a numerical conjecture. If an instance with h>=10 fails over any field, either it has no compatible 5-contractible edge or contracting such an edge leads to a smaller failure with the same conditions. The order-nine theorem rules out failure at h=9. Hence it suffices to study rooted 5-connected graphs in which every 5-contractible edge is incident to w or internal to one of the tight size-four attachment sets. At any stage where both attachment sets have size at least five, every 5-contractible edge away from w is compatible. A larger attachment set may become tight under contractions, so one must recheck compatibility at every step; the final rooted critical case can have tight sides even if the initial instance did not.

There is also a simple vertex-deletion extension. Suppose q in H can be deleted while J-q stays 5-connected and A-q,B-q still have size at least four. If S_3(H-q;A-q,B-q) is full, so is S_3(H;A,B). Indeed the coefficient of x_q on admissible graph products containing qy, for a neighbor y, contains all W_2(V minus {q,y}) by the degree-two admissible theorem: J-{q,y} is 4-connected, H-{q,y} is 3-connected, and the two remaining attachment sets have size at least three. The union over all H-neighbors y spans W_2(V minus {q}). To see the latter, use the elementary one-reserve lemma in any degree r: when a vertex set S has size at least r+1 and the ambient order at least 2r+1, the complete W_r is spanned by W_r with one vertex of S omitted. A matching covering S has an edge with both endpoints in S; replace its difference by a two-edge telescoping path through an unused vertex outside S. Each new matching omits one endpoint in S. Here r=2, |N_H(q)|>=4, and the order bound holds. The degree-three branching exact sequence then gives the extension.

For reference, the same one-reserve lemma twice proves a useful independent sufficient criterion: for every a in some at-least-four-element set of centers, there are at least four other b forming valid reserved pairs with a such that H-{a,b} is 3-connected (h>=9). Each deletion has order at least seven, so A12's degree-three saturation theorem gives W_3 on it. Summing first over b and then over a proves full admissible span. In particular all 5-connected H satisfy the criterion, since a in A minus B can pair with every b in B, while a in A intersection B can pair with every b in C minus {a}, of size at least four. This criterion does not assume the rooted graph is contraction-reducible.

The hard remaining case is the rooted contraction-critical class, and possibly a more effective algebraic reduction when every available contraction is internal to a tight side. The unrestricted degree-five graph problem additionally requires treatment of contraction-critical graphs for G itself and the larger-order exceptional contractions. The known 3-by-4 rook obstruction at order 12 is not contradicted.

## 4. Formal arithmetic check

[DunklK5Hall93.lean](../sims/DunklK5Hall93.lean) encodes four-set union cardinalities using the 15 nonempty Venn atom counts and proves the five taxonomy inequalities, two Hall surplus implications and two component-budget implications. All nine declarations passed Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), with only propext, Classical.choice and Quot.sound. The graph connectivity and exact-sequence arguments above are analytic and are not an end-to-end Lean formalization. Independent review and external novelty assessment remain pending.
