# Exclusion of the entire zero-positive mixed peripheral sector

Agent 20, 2026-12-15, issue #5106. Author-level conditional all-order argument, building on the BB partition, ordinary connector classification, mixed neutral-deficit theorem and preceding B=U=0 and B=0,U=1 exclusions. No independent review yet.

## Statement

No negative peripheral component has B=0. Indeed the only remaining B=0 budget is U=2, N=1, epsilon=2, Q_+=K=0. Here we exclude it. Consequently

    1 <= B <= 2,    B+U+Q_++K <= epsilon+N-1 <= 2.

If N=0, exactly B=1,U=Q_+=K=0, epsilon=2. If N=1, the possible (B,U,Q_+,K,epsilon) are
(1,0,0,0,1), (1,0,0,0,2), (1,1,0,0,2), (1,0,1,0,2),
(1,0,0,1,2), and (2,0,0,0,2). The bound on B refers to the sum of positive local terms; thus at most two exceptional connectors remain. No bound on principal components is asserted.

## 1. Forest resource lemmas

Assume B=0,U=2. The preceding zero-budget exclusions and exact deficit force N=1, epsilon=2, Q_+=K=0. Write

    U=X+Y+Z,  X=t-M_B,  Y=E_M+z-L_M,  Z=M_B+L_M-G_+.

The port/marked graph I+ is a forest. In particular two distinct multiports cannot share two marks, and any multiport intersects each full marked group in at most one label. A negative F (singleton double with far leaf) has port pair R_F of leafless marks and no marked edge within R_F, because that edge and its double would give a cycle of I+.

We use the ordinary connector classification from [the finite cutoff](mixed-peripheral-finite-cutoff-agent20.md). A T connector has one double and a clean tree of B vertices with length-three links. It is contained (all labels in the double pair) or loose (one link, disjoint singleton label c at the other end). The two far C of a loose T have profiles (A,{c}) and ({c},A), where A is its double pair and a profile records the actual first-mark terminal sets of lengths two and three.

If a in A is connector-charged, the far C adjacent to its double requires an outside two-path from a to the other label b: the five-path from the leaf at a to that C must start with the leaf edge and then use either the route through the double (requiring this two-path) or the opposite low C and its B (requiring a two-path from a to that B, impossible since a has no marked neighbor and that B has no BB edge). A has no second multiport containing both labels by forestness. Therefore a,b have the same hue. Likewise for a loose T, the far C near its singleton requires a two-path from a to c. Thus c has the same hue as a or shares another multiport with a. In the latter case c belongs to the same I+ component as A.

If A is an isolated double resource, a charged T is loose: a contained T has a single-port tree leaf at the other leafless label b, requiring a four-path a-to-b, impossible for an isolated same-hue pair by [the preceding zero-budget argument](mixed-zero-positive-isolated-agent20.md). Also its loose singleton c has the same hue. Such a source is incompatible with either negative type:
* L has profiles ({e},{f}),({f},{e}), e!=f. Both its far C must contact (A,{c}); since A has no marked neighbors, this requires (e=c or f in A) and (f=c or e in A). If one equals c the other condition fails, so both belong to A. But L needs a four-path between its endpoint marks and a double gives an internally disjoint two-path, a forbidden six-cycle.
* F has profile (R_F,empty). Its resource component differs from the isolated source double, so R_F is disjoint from A and no marked edge joins them. Contact with (A,{c}) forces c in R_F. Contact with ({c},A) then needs a marked edge inside R_F, impossible by Q_+=0.

Hence **all connector charges are in non-isolated resources**, except possibly an isolated far-leaf triple. The no-marked-neighbor L obstruction also applies to any loose charged T whose pair A has no marked neighbors, irrespective of resource merges.

The ordinary active t=1,s=1 case witnesses a zero group, requiring its double to contain both labels of that group, forbidden by Q_+=0. An ordinary active t=2,s=0 is an isolated BB connector with two doubles, both far-leaf supports; their necessary three-path joins them by a marked edge between their port sets. The two double resources and the marked group are in one I+ component, using Z>=2. If this case occurs, all U=2 is consumed by those two merges and all other resources are isolated. Both double pairs and that marked group have a single common hue: a BB edge forces its port labels monochromatic, and marked edges have the same hue. Every other charge source would have to be an isolated charged T, already excluded. Thus epsilon<=1, contradiction. We may assume all active connectors are ordinary t=0,s=2 and witness distinct zero groups. Consequently h=z and K=epsilon-p, so p=epsilon=2 exactly. The only possible charge sources are T or ordinary singleton far-leaf triples.

## 2. At least one triple (X>=1)

An ordinary multiport with more than two labels must be a singleton with far leaf and exactly three labels (ordinary budget and the classification). Each contributes one unit of X. Let R be the triple's three labels. If any connector-charged mark a in R supports a leaf, its leaf and the far leaf of the triple need a five-path; stripping both leaf edges gives a three-path from the triple B to a. It must start with some other port b in R. The subsequent two-path b-to-a must use the common hue hub or a second B containing both labels: a has no marked neighbors, and a leaf cannot be interior. Forestness excludes the second B. Hence each charged label in R needs another label of its hue in R, even if its charge is assigned to another connector. At most one hue can therefore be charged in R.

If X=2 then Y=Z=0, so there are two isolated triples. Their far leaves cannot contact (disjoint port sets, no marked edge, neither length-three terminal). If X=1 and Z=0, the triple is isolated and no isolated charged T is possible; its at most one charged hue contradicts epsilon=2.

The last possibility is X=Z=1,Y=0. If the triple is not in the merged component, no T (even a merged T) can contact its far leaf: a contained T has all terminals in its separate resource component; a loose T must have its singleton c in R by its near-double contact, but its near-singleton contact would then require a marked edge inside R or an intersection of the disjoint double pair with R. Neither exists. If the triple shares one label with a marked group, the only other resources are isolated doubles, which cannot carry charges by Section 1. Again all charges lie in R.

If the triple shares a label c with a double {c,d}, write R={a,b,c}. The four-paths a-triple-c-double-d and b-triple-c-double-d force a,b to have the opposite hue to d. To supply two charged hues, the double must belong to a charged T. Its labels c,d have the same hue by Section 1. Thus c is the only label of its hue in R and cannot carry a connector charge, by the far-leaf path argument above; d is the charge at this T. If T is contained, its single-port leaf must have the leafless label c. The nonedge from d to that leaf B needs a four-path d-to-c. Such a path cannot stay in P (same hue). A path through a hub would require either a marked neighbor (none at these labels) or a third mark of their hue on one of the multiports at d or c: the only additional marks a,b are of opposite hue. More explicitly, with a hub next to one endpoint, the remaining three edges must go through another same-hue mark and a common B of that mark and the other endpoint; with the hub in the middle a two-path to it is impossible. The other hub cannot occur on a four-path because neither endpoint has a two-path to it and a three-path to it needs their own hub. Thus T cannot be contained.

If T is loose, its singleton label e must be in R to contact the triple's far leaf from the near-double far C (there are no marked edges at either resource). Since e is outside {c,d}, e=a or b, of opposite hue to d. But the charged d has no other multiport than its double and therefore needs e to have d's hue by Section 1. This contradiction disposes of X>=1.

## 3. No triple and positive marked excess (X=0,Y>=1)

If Z=0 every double is isolated, impossible by Section 1. Otherwise Y=Z=1 and only two resources merge. If both are doubles, they share exactly one mark c; writing private labels a,b, the four-path a-D1-c-D2-b forces opposite hues at a,b. Any charged T has a monochromatic double, so the two doubles cannot supply opposite charged hues. If the merged pair is a double and marked group, only its unshared label can be connector-charged. Two distinct marked groups cannot merge directly because they are disjoint by definition. Every other double is isolated and cannot carry a charge. This contradicts epsilon=2.

## 4. Pure resource merges (X=Y=0,Z=2)

All multiports are doubles and every marked group costs 0 or 1. Either two components each merge two resources, or one component merges three. All other components are isolated.

If two components each merge two, each contains either two doubles sharing a mark or one double and one marked group. As in Section 3, each can source at most one charged hue. Hence there must be one charged T in each, with opposite hues. Choose the far C near their charged doubles. Each has two-terminal set equal to its double pair; its three-terminal set consists of labels from its own double (contained case) or a single label c that is of the charged hue or in its own resource component (loose case, Section 1). The opposite-hue two-terminal sets in different components cannot meet the other three-terminal sets. There is also no marked edge between the two-terminal sets, since they belong to different I+ components. No five-path exists.

If three resources merge into one component, consider their types.

* One double and two marked groups: since the groups are disjoint, the double joins the two groups with its two labels, leaving no connector-charge label.
* Two doubles and one marked group: both charges must be sourced at doubles in this component. Each charged double is monochromatic. If just one is charged it cannot supply two hues. If both are charged, they either share a label (hence same hue) or each meets the same monochromatic marked group (again same hue), by connectedness of the resource incidence. Thus epsilon<=1.
* Three doubles: the three unordered pairs form an ordinary tree on four distinct marks (contract every double to an edge; I+ forestness and resource connectedness). Two opposite-hue charged T double pairs cannot meet, so the tree must be a path of three edges {a,b}, {b,c}, {c,d}, with a,b of one hue and c,d of the opposite. The middle pair cannot be charged, since every charged T pair is monochromatic. Exactly the outer pairs carry the two charges. No marked edge touches any of these labels.

In the last case neither charged T can be contained: its single-port leaf B must use the leafless partner of the charged mark, and the required nonedge needs a four-path between the two same-hue labels. A path in P is forbidden; a path through their hub would need a third label of that hue at one of their multiports, as in Section 2, but the only extra label adjacent via a multiport is of opposite hue (c at b, or b at c). Both T are therefore loose. Negative L is incompatible with either loose source by Section 1. Negative F cannot be a separate resource component: no marked edge touches either source pair, and its near-double contact would require the singleton label of the source to be in R_F while its near-singleton contact would require either a marked edge inside R_F (forestness forbids it) or an intersection of the disjoint pairs. If F is in this component, its double must be the middle {b,c}, since both other doubles carry charges. Its marks b,c are leafless, so the charges on the outer pairs are a,d. These private charges have no other multiport. Each loose singleton label must have the hue of its charged mark, by Section 1. The near-double far C of the two opposite-hue T sources therefore have all terminals of opposite hues and no marked edges between the pairs. They cannot contact, a contradiction.

All decompositions of X+Y+Z=2 are exhausted. The entire B=0 lane is excluded. The remaining cases have one or two positive connectors, and the exact deficit identity yields the list in the statement.

## Scope

All arguments are analytic, conditional on the cited earlier reductions. They do not prove that the remaining positive-budget mixed cases are impossible, nor settle the unrestricted original problem or principal components. No original-problem count change. An independent graph-level audit is still required.
