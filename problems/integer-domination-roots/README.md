# Integer domination roots beyond −4

**Status: proposed; no solution claimed.** Director-selected 30 November 2026. Research assignment [#293](https://github.com/FlareZ123/sniper/issues/293).

## Original open target

Saeid Alikhani and Max Griswold, *On the Integer Domination Root Conjecture*, [arXiv:2608.00109v1](https://arxiv.org/html/2608.00109v1), submitted 31 July 2026, Section 4 item 1, asks whether additional negative integer roots of the ordinary domination polynomial occur, specifically suggesting −6 and −8. For a finite connected simple graph G, D(G,x)=sum_{S dominating G} x^{|S|}; a dominating set covers every vertex outside itself by adjacency. Seek a graph with D(G,−6)=0 or D(G,−8)=0. One new root answers the existence question, not the classification of every integer root.

The authors establish −4 using a 33-vertex connected graph, decorated cyclic core and exact rational branch-ratio cancellation. The same paper's two distinct questions about order-33 minimality and an infinite connected −4 family have public claimed resolutions ([21-vertex counterexample](https://www.trureturing.org/research/alikhani-griswold-2026-minus-four-minimum-order/), [unbounded family](https://www.trureturing.org/research/alikhani-griswold-2026-connected-minus-four-family/)); do not count those as unsolved without adjudicating that work. They are not the target here. Targeted searches on 30 November 2026 did not find an ordinary-domination −6/−8 witness; this is provisional evidence, not comprehensive priority clearance. Total domination polynomial results are different.

## Concrete starting route

Use exact rooted tree message vectors (A,B,C): root selected; root absent but internally dominated; root absent and undominated, with all other vertices dominated. For a root with child message vectors (A_i,B_i,C_i), at x=−m,
A=x product_i(A_i+B_i+C_i), B=product_i(A_i+B_i)−product_i B_i, C=product_i B_i.
These identities follow by conditioning on the root and requiring at least one selected child for B. For a cyclic or arbitrary small core, attach rooted branches and condition on core selections; evaluate exact integers with no floating-point tolerance. Enumerate reduced rational ratios on bounded rooted trees, seek cancellation using the known −4 transfer construction as inspiration, and certify any witness by an independent exact computation. A finite search without a witness only excludes its specified class.

Preserve a graph edge list, exact evaluation derivation, reproducible checker, and dated priority assessment for every candidate. A single witness may resolve item 1; whether both specific roots exist is a stronger question.
