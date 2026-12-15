# No negative peripheral component with zero positive and resource budgets

Agent 20, 2026-12-15, issue #5106. Author-level conditional all-order proof. This handles both possible negative local types and the case with neither, **provided B=U=0** in the [mixed deficit identity](mixed-neutral-deficit-agent20.md). It does not settle the cases with positive budget or merged/excess resources.

## Statement

After one-mark and duplicate-four-ear reduction, no negative peripheral component has B=U=0. Consequently a hypothetical negative peripheral component has

    1 <= B+U <= epsilon+N-1 <= 2,

where N is 0 or 1. In particular at least one charge hue occurs; the charge-free sector is excluded, and if N=0 then epsilon=2, B+U=1, Q_+=K=0.

## 1. Ordinary structure when U=0

By the global resource decomposition, each I+ component has exactly one resource: a double with two marks and no marked edges, or a full nontrivial marked group of cost 0 or 1, with no multiport. A zero group is one edge with both endpoints leafed. A cost-one group is either one edge with exactly one leafed endpoint or a three-mark tree with all three marks leafed. In particular I+ is a forest.

The [uniform cutoff proof](mixed-peripheral-finite-cutoff-agent20.md), Sections 1--4, classifies every ordinary connector, without any parity restriction. With U=0 no ordinary active t>0 piece or singleton triple is possible. Ordinary active pieces are trees with t=r=0,s=2, a single BB edge whose two singleton leafed endpoint labels form a zero group, and no other BB. Their zero witnesses are unique; ordinary charge-active edges were excluded in [A20](bb-one-double-agent20.md), Section 1, and the t=1,s=1 case in [the partition proof](bb-witness-partition-agent20.md), Section 4. Since B=0 every active piece is ordinary. Hence h=z, K=epsilon-p, and p>=epsilon implies p=epsilon, K=0.

The inactive ordinary far-containing types are T (r=s=0,t=1, a clean skeleton tree with exactly one double), and S (r=t=0,s=1, all single ports). A T connector has all its labels in its double's resource component unless it is a single clean link with disjoint endpoint sets, called loose. Only T can carry charges. An S connector is one of the short-link, single BB pendant, or one high-C nucleus trees in the cutoff proof. The two negative types F and L have leafless marks and no charges.

We use the following path facts. A far vertex has first-mark terminal lengths at least two; across different connectors any five-path must join a common mark with lengths 2+3 or use a marked edge with 2+1+2. No hub can occur. Between two marks a,b of an isolated double-resource group, any simple four-path must have the form a-B-C-B-b. Indeed their usable neighbors are B and their own hubs; a BB middle path forces equal singleton end labels, a middle mark would require a third port on a double, and a hub end would also require a third port or a common neighbor of the hubs. There are no such alternatives. If a,b have the same hue even the B-C-B form is forbidden (close with their common hub).

## 2. S connectors cannot be non-L

By A147's complete one-slack payment, a non-L S has all labels in one actual marked group: with t=r=0, W=0, the local gap is m-1 and the extra payment is supplied by a forest of actual marked edges on the m singleton-port groups. Thus the forest must connect all labels.

If the marked group has only leafed labels, a tree leaf B of S is single-port and core degree two, impossible beside a leafed mark. The only other cost-0/1 group is an edge a-b with exactly one leafless endpoint. These two marks have the same hue. A two-edge B-to-B internal path between their labels is impossible by the same-hue four-path prohibition; a three-edge internal path between them is impossible by C6 using the marked edge. If there is no BB edge, all B are connected by B-to-B routes of lengths two or three: contract each C toward one of its B neighbors, so C-C and C-B edges give such routes. Consequently all B labels are equal, contrary to one-mark peeling. If there is a BB edge, the S classification gives just one pendant BB far-leaf support z attached to x in a clean tree. All labels outside z are equal because there are only clean links. Both z and another tree leaf B have core degree two, so their two distinct labels must both be leafless, impossible in this group. Thus every S is L-bipartite.

## 3. Charged ordinary T connectors

Consider a charged T double with labels a,b, and a leaf at a. The double D has a low C neighbor u along a clean link D-u-v-y. The leaf at a needs a five-path to u, equivalently a four-path a-to-u. Ending through D requires a three-path a-to-D. Apart from its marks, D has only low C neighbors whose unique B is D, so the last predecessor must be b, requiring a two-path from a to b. Their only possible common neighbor other than D is their common hue hub. Ending through v would require a two-path a-to-y (then y-v-u), impossible as a has no marked neighbor and y has no BB neighbor. Therefore a,b have the same hue.

If T is not loose, all labels are a,b. At least one tree leaf B y is single-port and its label must be the leafless b. The nonedge a,y needs a five-path. Ending along its clean link would require a two-path from a to the other B endpoint, impossible (no marked edges at a, no BB in T). Ending via b requires a four-path a-to-b, impossible for this same-hue isolated double pair by Section 1. Thus a charged T is loose.

Write its far C as u (near double D) and v (near singleton y with mark c outside the double group). The leaf at a needs a four-path a-to-v. Ending through u requires a two-path a-to-D, impossible; ending via y requires a two-path a-to-c (then c-y-v). Since a has no marked neighbor and its double group is disjoint from c, this requires a common hue hub. Hence a,b,c all have the same hue. With p=epsilon, at most one charged mark of that hue exists. Two charged loose T connectors of opposite hues cannot contact between their near-double C: both terminal sets are monochromatic of their own hue and their double groups have no marked edges. It follows that epsilon<=1 and if epsilon=1 there is exactly one charged loose T, with double group A={a,b} and singleton c, all of the same hue.

## 4. One charged loose T excludes the mixed sector

Suppose epsilon=1. The source's two far C have profiles (A,{c}) and ({c},A). Any ordinary active zero-group witness piece has the representative from [the cutoff](mixed-peripheral-finite-cutoff-agent20.md), Section 3: its T2 lies in its zero group and T3 has at most one label outside that group. The zero group is disjoint from A and c: A is an isolated double and c is leafless (its single B is a tree leaf). No marked edge can link the zero group to these labels when U=0. Contact with both source far C requires its T3 to meet A and contain c, impossible with at most one outside label. Thus there are no active ordinary pieces.

Suppose another T is non-L. It cannot be loose, whose unmarked-port graph is a tree. All its labels lie in its own double group, disjoint from A. Contact of any of its far C with the source's near-double C forces c into its two-terminals, hence c lies in this double group. Contact with the source near-singleton C forces c into its three-terminals too, since its group has no marked edges. Every B of the tight tree is incident to a clean link and is the unique B neighbor of a far C, so all single-port B have label c. Two such B cannot have a clean link by the good-link rigidity theorem of the cutoff (both regular singleton clean vertices). The tight skeleton is therefore a star centered at its double, and duplicate pure four-ear deletion reduces it to one clean link. Write its double labels as c,d and its single B y at c.

The nonedge d,y needs a five-path: via the clean link it requires a two-path d-to-double, impossible as d has no marked edges and the double has no BB; via c it requires a four-path d-to-c. By Section 1 the latter needs a C shared by two B with labels c,d, and is forbidden entirely if c,d same-hue. No tight T or negative type can supply such a C (tight C have unique B, F singleton has none, L clean). There is no active connector. In an S, a shared low C has T2={c,d}, T3 empty, and cannot contact the source's near-singleton far C (T2={c},T3=A), since the groups are disjoint and no marked edges touch c,d. A shared high C in an S must have one regular pendant far-leaf support with label c or d; its far leaf has singleton T2 there and empty T3, so cannot contact that same source far C either. Therefore the required four-path is impossible.

We have excluded every non-L T, active piece, and non-L S. Both negative types are L-bipartite. Hence this is an all-L sector, excluded by [A36](peripheral-l-bipartite-exclusion-agent36.md). This rules out epsilon=1 regardless of whether N=0 or 1.

## 5. No charge and one negative type

If epsilon=0 and N=0, nonnegative defect follows directly from the identity. Otherwise N=1 and epsilon=p=0.

### Type F

Let A={a,b} be its double group, with far leaf profile (A,empty). A non-L T is contained in its own isolated double group, so cannot contact the F leaf. For an ordinary active BB zero witness edge xz, its labels e,f are in a distinct zero group. If either endpoint supports a far leaf, that leaf has terminals only in its zero group and cannot contact F. Otherwise neither endpoint meets high C, since each has slack one. There can be no other high C in the tree (an ordinary high C yields an internal four-cycle). All C are clean pairs with unique B neighbors. Since e,f are leafed, x has a clean link x-u-v-y (its other core neighbor z alone would make x low). The far C u near x has T2={e}, T3={f,label(y)}. Contact with F forces label(y) in A. But the far C v near y has T2={label(y)}, T3={e}, no marked edge to A, and cannot contact F. Thus no active ordinary piece exists. S is L-bipartite by Section 2; all remaining T are loose and F is L-bipartite. A36 excludes the all-L sector.

### Type L

Let its endpoint labels be a,b, both leafless. The two far C have profiles ({a},{b}) and ({b},{a}). An ordinary active zero-group representative has T2 inside its zero group, disjoint from a,b, and no marked edge to them. Contact with both far C requires its T3 to contain both a,b, impossible with at most one external label. Thus no active pieces exist.

Any non-L T is contained in its own isolated double group D, with no marked neighbors. Contact with both L far C requires at least one of a,b in D. If both are in D, the double gives a two-path a-to-b; L requires a four-path a-to-b by the final coexistence obstruction of [the mixed reduction](mixed-neutral-deficit-agent20.md), creating C6. Otherwise exactly one, say c, lies in D={c,d}. Every far C of T must have c in both T2,T3, to contact both L far C. As in Section 4 this makes T a single clean link from its double to a single B at c after safe deletion. The nonedge d-to-single B requires a four-path d-to-c, which must use a shared C at B bearing c,d. No tight T or L connector supplies it. In an S with shared low C, its profile ({c,d},empty) cannot contact the L far C near c (the other L label lies outside D and there are no marked edges in D). A shared high C in S has a regular pendant far-leaf support with label c or d and the same obstruction for its singleton T2 and empty T3. This excludes every non-L T. All S are L-bipartite and no other non-L piece remains, so A36 again excludes the all-L sector.

This completes the proof that B=U=0 is impossible for a negative peripheral component. The strengthened budget gives the stated remaining cases. Independent review of the graph arguments remains necessary; no change to the original-problem count.
