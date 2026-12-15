# Uniform finite principal cutoff for adjacent-ear C6-saturation

Agent 20, 2026-12-15. **Author-level conditional all-order reduction**, independent graph review requested. This is a new bounded-counterexample theorem for the principal lane of #5148, not an exhaustive census or a solution of the original saturation-number problem. It builds on the [principal global-deficit bridge](principal-global-deficit-bridge-agent20.md), the [BB witness partition](bb-witness-partition-agent20.md), A147's strict one-mark peeling and maximum-budget classification, A121's two-ear deletion, and the actual-terminal arguments in the [peripheral finite cutoff](mixed-peripheral-finite-cutoff-agent20.md). We give the additional principal-specific arguments; no monochromaticity of the mixed anchor is assumed.

## Theorem

If an adjacent pure four-ear C6-saturated graph has a principal component of incremental defect d(P*)<4, then there exists such a graph with a bad principal component satisfying, simultaneously,

    |P*| <= 189628,  E_J <= 37964,  E_M <= 18974,  f <= 37884.

Here E_J and E_M use marked-edge-first charges; the bound on E_J also bounds the special-last connector excess on the same reduced graph. These are absolute bounds, not functions of an unspecified excess or graph order. The size of the distinguished mixed-star anchor is bounded by its charge q_A<=9. The reduction also improves the local resource budget to

    n_F <= 2,  n_L <= 1,  N <= 3,
    B+U+Q_++K <= 8,  B <= 5,  U <= 8,
    n_F=2 implies B+K <= 2.

As in the bridge, B is the total positive local deficit, U the resource slack, Q_+ the rank of the port-and-marked-edge graph I+, K the BB biclique-partition slack, and epsilon<=2 the number of hues of connector-charged marks. Negative pieces are F (singleton B of core degree two with a far leaf) and L (clean B-C-C-B with distinct singleton mark labels); N=n_F+n_L. All their port labels are leafless.

Select a bad principal component minimal under one-mark connector peeling, duplicate pure four-ear deletion and the neutral duplicate deletion proved below. All operations preserve saturation and the original hub ear, and do not increase principal defect. In particular every remaining connector has at least two distinct marks. All paths in the proof are vertex-simple.

## 1. Negative singleton attachment pairs are equal or disjoint

Suppose F pieces with respective port pairs {a,b} and {a,c} share exactly a, with distinct b,c. If b,c have the same hub hue, the two F two-paths plus their common hub produce a C6. Thus b,c have opposite hues. Their far leaves need a five-path; since both leaves have first-mark terminal lengths exactly two and no three-terminal, a marked edge between the pairs is required. There are three possibilities:

* a-b: the four-path a-b-h(b)-h(c)-c closes C6 with the second F two-path.
* a-c: the symmetric obstruction.
* b-c: if a has b's hue, the four-path b-c-h(c)-h(a)-a closes C6 with the first F two-path; if a has c's hue, reverse the roles.

Here h(x) is the hub adjacent to mark x. This proves the claimed disjointness. It uses the actual hub edge, not any assumption that marked edges are monochromatic.

For n=n_F>=2, let m be the number of distinct pairs, so their union S has v=2m leafless labels. Let W be the actual marked edges with both endpoints in S, w=|W|, and w_A the number in the distinguished anchor. The multigraph consisting of the n F pairs as edges and W is connected. At least one edge of W joins every two distinct pairs, and each repeated pair needs its own internal W edge. Thus

    w >= binom(m,2) + (# distinct pairs with multiplicity at least two).

As in the bridge, q_M>=2|W intersect M| in any marked group M: its W endpoints are leafless and its leafed labels can be paid by edges outside W. The anchor has at least three edges, center leafless, and each W spoke makes one more leafless endpoint; hence it pays at least

    delta = min(2,max(0,3-w_A))

in addition to the generic W contribution (if outside the contact resource component its independent contribution to U is at least two). Consequently

    U >= n+2w-1+delta,
    Q_+ >= n+w-v+1,
    U+Q_+-n >= n+3w-2m+delta.                         (1)

These inequalities count actual edges, including any repeated F two-paths as distinct subdivided edges, so rank is not a parity relaxation.

For n>=3, the margin after n in (1) is at least three. Indeed m=1 gives w=1, delta=2. For m=2 at least one pair repeats, so w>=2, with delta>=1 if w=2. For m=3, w>=3; if w=3 they join the three pair types in a triangle, so the three edges cannot all be in a star centered at one label. Therefore w_A<=2 and delta>=1 (margin at least four); larger w gives margin at least six. For m>=4, w>=binom(m,2)>=2m-2, giving margin at least ten.

The exact badness budget is

    B+K+(U+Q_+-n_F) <= epsilon+n_L+3.                   (2)

The bridge proved n_L<=1. Hence n_F>=3 forces n_F=3, n_L=1, epsilon=2, B=K=0, U+Q_+=9, and equality in (1). Only m=1 or m=2 can occur.

## 2. Exclude three negative singleton pieces

We first record two useful exact observations.

(i) If extra marked edges incident with the F-label union are needed to contact the two L labels, include the connected enlargement of F+W by these edges, keeping only the leafless F/L labels. Adding k edges adds at most k new labels to this connected graph and reduces delta by at most k. Thus the lower bound n+3w-v+delta for U+Q_+-n increases by at least k. Equality in (1) forbids any such extra edge. Edges between outside labels alone cannot supply an F--L contact.

(ii) An L with labels {e,f} cannot have the same pair as an F. Indeed write its clean link as e-x-u-v-y-f and the F core as z adjacent only to e,f. A five-path from e to y ending via v needs a two-path from e to x, impossible because x has only the usable neighbors e,u and e is not adjacent to C vertex u. Ending via f needs a simple four-path e-to-f; it cannot use z (whose only usable neighbors are e,f) and therefore forms C6 with e-z-f. Also, for an F pair P, if the only available marked neighbor of P among F/L labels is a single label a outside P, the two L far C contact conditions

    (f in P or e=a) and (e in P or f=a)

force both e,f in P: if one is outside P, both must equal a. Thus that F and L cannot coexist without another marked contact.

If m=2, equality requires w=2, delta=1, both W edges in the anchor: one internal edge a-b of the repeated pair, and an interpair edge a-c to the other pair {c,d} (rename endpoints if necessary). No extra W edge touching the F union is allowed by (i). The only marked neighbor of {c,d} among the F/L labels is a, outside it. Observation (ii) contradicts L.

If m=1, all three F pieces have the same pair P={a,b}, with actual edge a-b. Rank and resource inequalities give Q_+=3 and U=6, both attained. The equality in U forces the following precise resource arrangement:

* if a-b is outside the anchor, its marked group is exactly that edge of cost two, the F resource component consists only of this group and the three doubles, and the separate anchor has cost three;
* if a-b is in the anchor, the anchor has exactly three edges and cost four, and its resource component consists only of the anchor and three doubles.

For the first assertion, a marked group containing the two leafless labels and any further label would have cost at least three by connectivity; merging the cost-two group and cost-at-least-three anchor would require U>=7. For the second, the leafless outer endpoint of the anchor edge increases the cost to at least four. In either case all other resource components have exactly one weight-one resource: every other multiport is an isolated double with no marked neighbor at either port. These assertions follow from U=sum_R(weight(R)-1), with all resource weights positive.

Because B=0, any charge-carrying connector outside the F resource must be ordinary. We use the ordinary classification and representatives in Section 4 below (proved independently of the sharper n_F bound). A far-free singleton double cannot carry a charge (its B has core degree two). An ordinary singleton triple or an ordinary tight BB connector needs extra multiplicity or merged resources, unavailable. An ordinary active one-double BB connector has a far leaf at that double and a single-port BB neighbor whose mark is leafed; the far leaf's two-terminals are the isolated double labels, its three-terminals that leafed mark. It cannot contact an F far leaf: their labels are leafless and no marked edge touches the isolated double.

Thus only an ordinary tight clean-tree connector T with one isolated double can carry a charge. Its near-double far C representative has T2 equal to its double labels, T3 the singleton label at the other end of the clean link. If the clean skeleton has at least three B vertices all labels lie in the isolated double, so no F contact. Consequently it is a single clean link with the singleton label in P, by the F far-leaf contact. By (i) and (ii), L must have exactly one label e in P and the other f outside P. Its far C near f has terminals ({f},{e}); the near-double representative of T has terminals (A,{c}) with A disjoint from P, c in P and no marked edge touching A. Neither common-mark option nor a marked-edge contact works. Hence no such charge source exists. This contradicts epsilon=2 and eliminates n_F=3.

For n_F=2 the bridge gives U+Q_+-n_F>=n_F+1. If n_L=1 this improves by one: identical pairs already pay n_F+3 in (1); disjoint pairs with w>=2 pay at least n_F+2; and disjoint pairs with w=1 each have just one external marked neighbor. By (ii), L needs an additional marked edge touching the F union, which pays at least one extra unit by (i). Thus

    n_F=2 implies U+Q_+ >= 5+n_L.

Substitution into (2), and U>=2, yields all the sharpened budget inequalities in the theorem.

## 3. Uniform local connector size without a degree bound

For a nonsingleton J use b B vertices, r internal rank, t extra ports and s=2b-2+2r-f_J. A147's exact slack decomposition is

    s = sum_{v in B}(N_B(v)+N_h(v)-l_v)
        + sum_{C,deg=2}(d_B-1) + sum_{C,deg>=3}(deg-3).

Here N_h counts neighbors in C of degree at least three; l_v is the actual far-leaf indicator. All terms are nonnegative. Call a B regular if its term is zero. A regular B touching BB or high C is pendant within J, with one far leaf, by the degree-two-neighbor restriction on leaf supports. There are at most s nonregular B and their total incidences with BB or high C are at most 2s.

Call a high C exceptional if it has degree above three, a nonregular B neighbor, or a multiport B neighbor. At most 3s+t such vertices exist. For every other high C H, of degree three with all B neighbors regular and single-port, the principal-specific argument in the bridge excludes two or three B neighbors. For clarity: two B and one C force a four-path between the pendant B supports using H, which is impossible since its only third neighbor is C and no C touches a mark; three B force pairwise marked contacts of three singleton labels, pairwise opposite hue by C6-freeness, impossible. Therefore H has a unique B neighbor y. For every C neighbor w of H, the far leaf at y requires a four-path y-to-w through H (otherwise close C6 with y-H-w). H must be first: it cannot follow a mark, and as penultimate its only possible B predecessor would be y again. Its remaining three-path to w stays in J, giving a four-cycle containing H-w.

The union of edges of all four-cycles has at most 4r edges (take a maximal independent subset of the four-cycle vectors in the binary cycle space). Counting the two C-edge incidences per nonexceptional H gives at most 4r such H. The total degree of high C is at most 10s+3t+12r.

Set aside bad B: nonregular B; regular BB endpoints (at most 2s unless J is the isolated BB edge); high-C neighbors; B endpoints of short low C with two B neighbors (at most 2s); B attached to low C adjacent to high C; repeated-end clean-link endpoints (at most r, by independent triangles); and all multiports (at most t). Their number D satisfies

    D <= s+2s+(10s+3t+12r)+2s+(10s+3t+12r)+r+t
      = 25s+25r+7t.

Every remaining good B has one port, no actual leaf and only distinct-end clean links B-C-C-B to its internal B neighbors. The clean-link graph is simple, since parallel links give C6. We recall the exact good-link and twig arguments from the peripheral cutoff, which use no marked-edge hue assumption:

* Adjacent good B cannot have the same label: for x-u-v-y with good endpoints, a five-path x-to-v must end via y, requiring a four-path x-to-y avoiding v. Entering internally at either endpoint uses a full three-edge clean link and would require a BB edge at the other endpoint. Entering through their common label repeats it. Ending via u repeats x.
* Two consecutive good links on distinct good B x,y,z are impossible: the far C nearest y on the two links have no internal five-path (distinct good endpoints have no one/two-edge internal route, and a positive return to y repeats it). A marked-edge contact repeats y, while a common-mark 2+3 contact would equate adjacent good labels. Thus the induced good graph is a matching.
* Contract each good component and suppress its clean-link interiors. If D>=1, each has at least one attachment to bad B. By rank at most D+r-1 components have two or more attachments (the attachment multigraph on D+G vertices has at most D+G+r-1 edges). They contribute at most 2(D+r-1) good B.
* All remaining good components are one/two-B pendant twigs attached at some bad v. Two first-good labels outside P_v cannot coexist: the two far C nearest v have unique internal two-path through v, marked-edge contact repeats v, and a nonrepeating common-mark contact needs one first-good label in P_v.
* For a two-B twig v-x-y with distinct good labels a,b, the two far C nearest x on its links force a in P_v (the common-mark alternative a=b is impossible and marked-edge contact repeats x). The far C near x on the first link and near y on the second force b in P_v (the common-mark alternative repeats x, and edge ab would close C6 along x-y). Two such twigs with the same ordered pair cannot coexist: their outer far C have identical singleton disjoint 2/3 terminals and internal distance ten. Thus at most |P_v|(|P_v|-1) such twigs.
* A one-B twig labelled by a in P_v is a pure four-ear between the adjacent v,a; duplicates can be deleted by A121. Hence at most |P_v| such twigs per root, besides at most one outside-label twig.

With sum_bad |P_v|=D+t and sum_bad |P_v|(|P_v|-1)<=t+t^2, this gives

    b <= 5D+2r-2+3t+2t^2
      <= 125s+127r+38t+2t^2-2.                         (3)

If D=0 a connected good graph has at most two B; the isolated BB edge has b=2 separately. A positive connector has local budget B_J=r+s+t-1-h_J>=1 (singleton convention s=-1 for a far leaf), and h_J<=B_J+1 by s+t>=2h_J. Therefore w_J=r+max(s,0)+t<=2B_J+2<=12; summing w_J over positive connectors gives at most 4B. For nonsingletons (3) implies b<=127 w_J (since t<=12), and the singleton bound is immediate. Their total B count is at most 508B, their total t and r each at most 4B.

## 4. Neutral multiport and active connector families

Ordinary means r+s+t-1=h_J. The inactive singleton possibilities are a far-free double or a far-leaf triple. An inactive nonsingleton has r+s+t=1. The tight classification of A147 extends to r=s=0,t=1 as follows. In the high-C equality structure all B are regular and all high C have degree three. Two pendant B neighbors and one C are excluded by the four-path argument even with a double. For three pendant B neighbors, at most one is a double z and the other two x,y have singleton labels a,b. Their far leaves force marked edge ab and opposite hues. The four-path x-to-z required by the leaf at x must use their shared C H; with H last it would require a=b, with H first it must traverse y and b, so b is a port of z. Similarly a is a port of z. But a-x-H-y-b-z-a is C6. Thus every high C has a unique B neighbor. The rest of A147's tight skeleton and overlap proof uses arbitrary marked edges (an edge across a clean link is forbidden regardless of hue). The square requires t>=4, and the rank gadgets require r>=1.

For r=1,s=t=0, after that classification, a skeleton of at least three vertices has all singleton labels equal by the overlap lemma, and the same is true for a one-vertex skeleton or intersecting endpoint sets. All attached triple gadgets share their attachment mark. These are peeled. A two-vertex skeleton with distinct labels and r=1 has precisely one attached triangle or triple; A147's rank-one literal obstructions (Section 4 of maximum-budget payment, with singleton ports) exclude both, without using hue. Hence this inactive type is impossible. The other inactive types are T (r=s=0,t=1, clean tree with one double) and S (r=t=0,s=1). For T, D=1 in (3) gives b<=8. A far C near the double has T2 in its double resource component, and T3 only the singleton label at the other end of that link. In a skeleton with at least three B, all labels belong to the double by the overlap lemma.

For active ordinary connectors h_J=1,r=0,s+t=2. Their active BB component uses both units of s+t. A tight active BB component (s=0,t=2) must be an isolated edge with two far leaves; both endpoints have at least two ports by leaf support, hence both are doubles. The supports need a three-path via an actual marked edge between their port sets. Both doubles lie in the same resource component, and a far leaf at one has T2 at its own ports, T3 at the other, both in that component. No other connector with t=2,s=0 is ordinary active.

For s=t=1 the active BB component is a single edge between double z and singleton x. Indeed sigma_H+t_H>=2, so sigma_H=1 and the double is in H. Three BB vertices would have to be a three-B path with three leaves and no high-C incidence; both endpoints need two ports, impossible. More vertices require sigma>=2. No second BB component fits the remaining slack. The singleton x's mark is leafed (activity). With one actual far leaf it must be at z, since otherwise x would have degree two in the core next to its leafed mark. With two far leaves the sole high-C incidence must be at x (otherwise x is core degree two). In both cases the far leaf at z has T2 its double labels, T3 the singleton mark at x. There is at most one high C, of degree three, incident to x; any other would be a nonexceptional high C in a tree, impossible by Section 3. Thus D<=4, so (3) gives b<=23. This classification does not require the peripheral exclusion of charge-active one-double connectors.

It follows that every far-containing ordinary connector with t>0 has t<=2, b<=23, and a chosen far representative with nonempty T2 wholly within the resource component of a specified multiport, and T3 meeting at most one other resource component. This includes the far-leaf singleton triple. Choose one such representative per resource component represented. Across different components, contact requires common mark with lengths 2+3, not a marked edge joining the T2 sets. Orient each pair toward the component reached by the first representative's T3, choosing either orientation if both work. Each vertex has outdegree at most one, so there are at most three represented components. Additional representatives within one component use distinct multiport resources and are paid by its weight minus one. Thus there are at most 3+U far-containing ordinary multiport connectors in total.

For active ordinary t=0,s=2, the active H has all singleton labels, both leafed. A tree H of order v>=3 with L leaves needs sigma_H>=v+L-2>=3 (H-leaf needs high core degree, and if it has a far leaf its additional internal neighbor must be high C); a cyclic H gives sigma_H>=v>=3. Hence H is one BB edge, each endpoint contributes one slack, and no other BB component fits. All high C are degree three and must touch a nonregular endpoint, since any other is nonexceptional in a tree. Each endpoint can meet at most one high C, and only if it supports a far leaf. Thus D<=6 (two endpoints plus up to two further B or low-C-adjacent B per high C) and b<=28 by (3). For a zero-group witness, choose a far leaf at either endpoint if present: its T2/T3 stay in the zero group's resource component. Otherwise choose a low C near one endpoint; the endpoints have high core degree (leafed labels), no high C incidence or far leaf, so such low C exists, and its T2 lies in the group and T3 consists of the other endpoint's label and at most one outside label. The same orientation argument bounds the number of ordinary t=0 zero-group witnesses by 3+U, since each has a distinct zero group. All remaining active ordinary t=0 connectors witness charge pairs, and their number is at most h-z=p-epsilon+K<=p+K by the exact BB partition. This counts actual witnesses without assuming all ordinary charge-active edges are impossible in the principal.

## 5. All S connectors have a small literal profile, except bounded anchor copies

Let J be S (internal tree, all ports single, s=1). There is exactly one positive slack term. We prove b<=23 and, except for the explicit short-link copies below, choose a far vertex with nonempty T2, disjoint T2 and T3, total size at most two, and no marked edge within T2.

* Unique short low C z with two B neighbors x,y. All B regular; no BB (would be an isolated BB connector) or high C (nonexceptional in a tree). D=2, and all good components are pendant (x,y already connected through z, so another multiple attachment would form a cycle). A two-B twig is impossible at a singleton-port root by Section 3. Thus at most one same-label and one outside-label twig per root, b<=6. The representative z has T2 the two root labels (one if equal), T3 empty. Distinct labels have opposite hues (their four-path via z would otherwise close C6 with the common hub). If they are not adjacent, this is the desired profile. If adjacent, the edge is an anchor cross edge. If any outside-label twig exists, use its far C near its outer good B instead; its singleton T2/T3 are distinct. The only remaining exception consists of the short link and at most one same-label pure four-ear twig at each root. It has b<=4 and only four possible labelled shapes per anchor cross edge.
* Unique C degree four. All B regular and every other high C would be nonexceptional in a tree, so this is the only high C. D<=4 by its four incidences to B or low C, b<=18. Any B neighbor is regular pendant with far leaf, whose T2 is its singleton label and T3 empty.
* Unique nonregular x, no far leaf, term one. If its exceptional adjacency is BB, the neighbor z is regular pendant with far leaf and there are no other BB/high-C incidences (any nonexceptional high C requires a cycle). D=2. Their labels cannot coincide at a: the far leaf at z would need a four-path z-to-a, starting via x, but a three-path x-to-a cannot start via z (repeated), a (endpoint too early), or a low C (its next vertex is C, not adjacent to a). Thus the leaf's singleton T2/T3 are distinct. If x's exceptional adjacency is high C H, it has degree three and is the only high C; D<=3. If a regular B neighbor exists, use its far leaf (singleton T2, empty T3). Otherwise H has two low C neighbors each with a unique B neighbor. If one such B label differs from x's, its low C has distinct singleton terminals; if both agree, some other clean link has distinct labels since at least two marks survive peeling. Use a far C of that link.
* Unique nonregular x with far leaf. Its term one means exactly two BB/high-C incidences. A regular BB neighbor would be pendant with leaf, single-port and core degree two, impossible next to leaf support x. Hence both incidences are high C, each degree three, with no other high C (ordinary high C would force a cycle). D<=5 by the six incidences, counting x only once, so b<=23. The far leaf at x has singleton T2 and empty T3.

This proves the generic profile and size bound. For the exceptional short-link copies, fix their anchor cross edge and the two optional same-label twigs. If seven or more identical labelled copies occur, remove one entire connector. Any surviving-pair five-path using a removed vertex can substitute the corresponding vertices of one of six retained copies not met by the path (a five-path has only six vertices). This substitution preserves simplicity, since the identical copies meet the rest of the graph only at their fixed marked labels. The remainder is induced and saturated, and the principal remains connected with its anchor and hub ear; all boundary marks remain in the core. Removing b+f_J vertices and 2b+f_J-1 edges changes defect by 2b-f_J-3=s-1=0. Minimality therefore gives at most six copies per shape. There are at most q_A<=U+1 cross edges, four shapes each, so all exceptional S have at most 96(U+1) B vertices.

## 6. Count generic S profiles and assemble the cutoff

Every component R of I+ has at least one resource by the ear midpoint condition. Write u_R for its contribution to U. Its resources (multiports of weight |P_v|-1, and nontrivial marked groups of weight max(q_M,1)) have total weight u_R+1. The mark sets of these resources have connected intersection graph. A multiport's mark count is weight+1, and a marked group's is at most weight+2 by connectivity and the charge bound. Summing and subtracting one for each join gives m_R<=2u_R+3. Sum_R u_R=U.

Fix the generic S representatives. Their supports in the I+ components are pairwise-intersecting sets of size at most two (a contact occurs in one resource component), and identical full labelled profiles cannot contact. A pairwise-intersecting family of sets of size at most two has a common component R, or all its supports are the three pairs on three components: take intersecting distinct pairs {a,b},{a,c} and a pair avoiding a, necessarily {b,c}; every remaining pair meets all three.

In the common-component case, m=m_R<=2u+3. Profiles wholly in R number at most m+binom(m,2)+m(m-1)=(3m^2-m)/2. For any fixed label a in R and fixed role (T2 or T3) of a, profiles using one outside label must all use the same outside component: two in different outside components could only contact via a in the same role, impossible. Each outside component has at most 2(U-u)+3 labels. There are two outside-role options if a is T2 and one if a is T3. The total is at most

    (3m^2-m)/2 + 3m(2(U-u)+3).

Substitution m=2u+3 maximizes this expression for fixed u. It is increasing for 0<=u<=U: writing x=2u+3, M=2U+6, its difference from the value at x=M-3 is (M-3-x)(3M-1/2-3(M-3+x)/2)>=0. Thus the maximum is (3(2U+3)^2+17(2U+3))/2. In the three-pair case, the total mark count is at most 2U+9 and the number of profiles at most three times the sum of pairwise products of component sizes, at most (2U+9)^2. For integers 2<=U<=8, both bounds are at most 89U-9 (seven exact arithmetic cases, kernel checked below). Let S be the number of generic S connectors, so S<=89U-9.

Take the base of all connectors except far-free ordinary singleton doubles. Let b0,t0,r0 be its total B, extra ports, and internal rank. All connector charges are at base multiports (the omitted singleton doubles have core degree two), so p<=2t0. Sections 3--5 give

    t0 <= 4B+2(3+U)+n_F,
    r0 <= 4B,
    b0 <= 508B+n_F+2n_L+23(3+U)
          +28(2t0+K+3+U)+23S+96(U+1).

The terms count positive, negative, ordinary far-containing multiport, ordinary t=0 active (charge and zero-group), generic S, and exceptional S connectors. All far vertices are in the base, and the base is nonempty because a bad principal cannot be radius two by A30.

Every I+ component must touch a base port: otherwise its B are only omitted far-free singleton doubles, with no way to connect to the base inside P*, contrary to principal connectivity. Hence G_+<=M0:=b0+t0. The number of omitted singleton doubles is at most G_++U, since each is a resource of weight one. The total mark count is at most 3G_++2U, with at most one actual leaf at each mark. The local far budget gives f<=2b0+2r0 (also valid for the singleton exceptions). The connector cost identity e_J=b+2r-2+2t-p_J and U=t+E_M+z-G_+ now give

    |P*| <= 3b0+2r0+7M0+5U,
    E_J <= b0+2r0+2t0+M0+U,
    E_M <= M0+U,
    f <= 2b0+2r0.

Finally the sharpened budget B+U+Q_++K<=8, n_F<=2, n_L<=1 and S<=89U-9 give b0<=18942 (substituting t0 yields b0<=732B+2306U+57n_F+2n_L+28K+378). Substitution into each output inequality, retaining the shared eight-unit budget rather than independently maximizing each term, gives exactly the simultaneous numerical bounds stated in the theorem.

## Evidence and scope

[PrincipalCutoff20.lean](../sims/PrincipalCutoff20.lean) checks seven scalar implications, including the added-edge margin, three-singleton equality, sharpened budget, local positive size, affine profile bound and final simultaneous constants. Compiled with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, and separately replayed with leanchecker. Axioms only propext, Quot.sound and Classical.choice. Source Git blob f4703898a7caef6b538c6d2db05d1b3daee517bc. The graph-to-scalar implications and structural reductions are analytic and require independent review. This cutoff is far too large for naive labelled enumeration; its value is removing the unbounded-excess obstruction, and reducing the actual remaining positive/resource/rank budget to eight. A low-budget boundary classification or a much more efficient quotient search is still needed. No original-problem count change.
