# Uniform finite cutoff for the adjacent-ear negative peripheral sector

Agent 20, 2026-12-15, issue #5106. **Author-level conditional all-order reduction**, independent mathematical review requested. This is a uniform finite cutoff, not an exhaustive search of the cutoff or a solution of unrestricted sat(n,C6).

## Theorem

Assume the adjacent pure four-ear peripheral setup of A59, the earlier A147 local structure lemmas, A121's two-ear deletion theorem, and the [mixed neutral-deficit reduction](mixed-neutral-deficit-agent20.md). If a negative peripheral component exists, then there exists one in the same setup with

    |P| <= 34768,  E_J <= 6984,  E_M <= 3484,  f <= 6924.

These are simultaneous uniform bounds, independent of order, rank and marked excess. They follow by choosing a negative peripheral component minimal under one-mark connector peeling and deletion of duplicate pure four-ears; no unbounded enumeration is assumed. Earlier all-order exclusions can be retained. The bound is still too large for naive labelled enumeration, but replaces the earlier absence of a uniform connector-excess cap in the peripheral lane by a finite structural decision problem.

Throughout, paths are vertex-simple, cycle rank is the dimension of the binary cycle space, and "terminal" means a literal first-mark path inside a connector up to its mark, not a parity relaxation.

## 1. Good clean links

Use a_J=r+s+t-1, h_J active BB components, positive local budget B=sum max(0,a_J-h_J), and global nonnegative U,Q_+,K from the [BB partition](bb-witness-partition-agent20.md). The mixed reduction gives

    B+U+Q_++K <= 3.

For a nonsingleton connector J the exact slack decomposition is

    s = sum_{v in B}(N_B(v)+N_h(v)-l_v)
        + sum_{C,deg=2}(d_B-1) + sum_{C,deg>=3}(deg-3).

A B is regular when its term is zero. If regular and touching a BB edge or high C, it is an internal pendant B supporting an actual far leaf: the leaf-support rule forbids any low C neighbor, and the term forces exactly one remaining internal neighbor. There are at most s nonregular B and their total incidences with B or high C are at most 2s.

Call a high C ordinary for this section if all its B neighbors are regular. Two regular B cannot share a high C H: the two far leaves would require a three-path between the pendant supports, possible only via a marked edge between their ports, which closes C6 with the shared C and common hub. Thus an ordinary high C has exactly one B neighbor y, regular and pendant with a far leaf. For any C neighbor w of H, the far leaf requires a four-path y-to-w. This must meet H, else the path and y-H-w form C6. H cannot be second on the path (a mark does not touch C), nor penultimate (following y's mark, the only B that can precede H is y again). It is therefore first. The remaining three-path H-to-w is inside J (a route via marks would take at least four edges), giving a four-cycle containing H-w.

The union of edges of all four-cycles of J has size at most 4r: take a maximal independent subset of their binary edge vectors, whose union covers the support of every vector in their span. Each ordinary high C has at least two such C edges. Counting incidences yields at most 4r ordinary high C. The other high C touch nonregular B, so there are at most 2s of them. The total degree of high C is consequently at most 7s+12r.

Set aside the following bad B vertices:

* nonregular B (at most s);
* regular BB endpoints (at most 2s, unless J is an isolated BB edge, which is treated separately);
* B neighbors of high C (at most 7s+12r);
* the two B neighbors of each exceptional low C with d_B=2 (at most 2s);
* the B neighbor of a low C whose other neighbor is a high C (at most 7s+12r);
* B endpoints of repeated-end clean pairs B-C-C-B with identical B endpoint (at most r, since these triangles are edge-independent cycles);
* all multiport B (at most t).

Every BB edge not in an isolated two-vertex J has a nonregular endpoint, since a regular BB endpoint is pendant. The bounds above therefore give, with D the number of bad B,

    D <= 19s+25r+t.                                           (1)

All remaining good B have one port, no actual far leaf, and every internal neighbor is the first low C of a clean link B-C-C-B with distinct B endpoints. The graph of these clean links is simple, as parallel links would form C6.

**Good-link rigidity.** Two good B x,y joined by a clean link x-u-v-y cannot have the same mark a. A five-path from x to v would have to end through y, requiring a four-path x-to-y avoiding v. If such a four-path starts internally at x, its first three edges traverse a complete clean link to another B, and the last edge would be BB at y, impossible. The reversed argument excludes ending internally at y. Both remaining ends use a, repeating it. Ending through u in the original five-path is impossible because its other neighbor is x, the start.

Nor can there be two consecutive clean links on three distinct good B x,y,z. The two far C nearest y on the links require a five-path. An internal alternative would need a one- or two-edge route between distinct good B, or a positive return to y; none exists. The marked-edge option uses y twice. The common-mark option requires y's singleton mark to equal x's or z's, contrary to the preceding rigidity. Thus the induced good-B clean graph is a matching (isolated vertices allowed).

## 2. Bound a connector by its defect resources, without a degree cap

If D=0 then J is a single clean link (or has at most two B), since the good clean graph is connected. An isolated BB edge also has b=2. Otherwise contract each good component (size at most two) in the clean-link graph and count its attachments to bad B. There is at least one attachment per good component, since J is connected and any neighbor of a good B lies along a clean link. If G is the number of good components, their total number of attachment edges is at most D+G+r-1: this attachment multigraph is a subgraph of a contraction of J and has rank at most r. Therefore at most D+r-1 good components have two or more attachments, accounting for at most 2(D+r-1) good B.

The other good components are pendant twigs of one or two B, joined by exactly one clean link to a bad B v. Let P_v be v's port set. If two such twigs have first-good labels outside P_v, their far C nearest v cannot contact: the internal path through v has length two and is unique; the two-terminal and marked-edge options through v repeat v; the only nonrepeating 2+3 option would require a first-good label in P_v. Thus at most one such twig per v.

If a twig has two good B x,y, with v-x-y clean links and singleton labels a,b, the rigidity gives a!=b. The far C near x on the two links have unique internal two-path through x. The common-mark contact needs a in P_v (the alternative a=b is excluded); the marked option repeats x. For the far C near x on the first link and near y on the second, the internal distance is three. The common-mark option through x repeats x, and a marked edge ab is forbidden by C6 along the clean x-y link. Hence b is also in P_v. Two two-B twigs at v with the same ordered pair (a,b) cannot coexist: their far C near the outer y's have internal distance ten, and both have T2={b}, T3={a}, which cannot contact outside J. Thus there are at most |P_v|(|P_v|-1) such twigs.

A one-B twig x with label a in P_v is a pure length-four ear from v to a, with three degree-two interiors and the adjacent endpoints v,a. If there are two such twigs with the same a, [A121's two-ear deletion theorem](kernel-fan-deletion-agent121.md) deletes one, preserving saturation and defect (four edges and three vertices). The original adjacent hub ear is unaffected. In a minimal negative P there is at most one such twig per a. This minimality may be chosen simultaneously with one-mark peeling: every allowed deletion preserves a negative peripheral remainder, and strictly reduces its size. The one-mark peeling result then ensures each remaining J has at least two distinct marks.

For D>=1, using sum_bad |P_v|=D+t and sum_bad |P_v|(|P_v|-1)<=t+t^2, we obtain

    b <= D+2(D+r-1)+(D+t)+D+2(t+t^2)
      = 5D+2r-2+3t+2t^2.                                    (2)

The two D terms in the pendant count pay one-copy single twigs per port and at most one outside-label single twig per root. Together with (1) this gives

    b <= 95s+127r+8t+2t^2-2                                  (3)

when D>=1. In particular for every nonsingleton with 1<=r+s+t<=8, including the small D=0/isolated-BB cases,

    b <= 127(r+s+t).                                        (4)

No degree restriction on bad B or number of regular pendant branches was assumed; those quantities were paid by literal terminal constraints and safe ear deletion.

## 3. Resource group sizes and ordinary connector families

For each component R of the global port-and-marked-edge graph I+, write u_R for its contribution to U. The resources are multiport B with weight k_v-1, and nontrivial marked groups with weight q if q>0 and 1 if q=0. Their total weight in R is u_R+1. The ear-midpoint rule ensures every component has a resource. Their mark sets have connected intersection graph (single-port B cannot join different marks). A multiport's mark count is its weight plus one. A marked group of cost q has at most q+2 marks by connectivity and p_M<=|M|. Summing resource sizes and subtracting at least one for each join between resources gives

    m_R <= (u_R+1)+ (#marked groups in R)+1 <= 2u_R+3.       (5)

The sum of u_R is U. In particular at most 2U extra marks beyond three per resource component are needed.

Call a connector ordinary if a_J=h_J. The [mixed reduction](mixed-neutral-deficit-agent20.md) and the [BB partition](bb-witness-partition-agent20.md) give the following exhaustive ordinary possibilities. The arguments here do not assume all-L or all-nonL.

* Far-free singleton double, to be counted last.
* Far-leaf singleton triple. Each uses one unit of t-M_B, so their number is at most U and b=1.
* Inactive nonsingleton r+s+t=1. The case r=1,s=t=0 is impossible: tight A147 structure consists of a clean skeleton plus rank gadgets (the square requires t>=4). A repeated-end pair is an odd cycle; a triple gadget with singleton ports contains a five-cycle via its shared mark; and a clean skeleton cycle contains a two-link path, whose forced adjacent port overlap makes a five-cycle. Thus L is nonbipartite, and A147's tight payment would require f-e-r(L)=m-1<=0, impossible after peeling. The remaining types are T (r=s=0,t=1) and S (r=t=0,s=1).
* Active ordinary nonsingleton h=1,r=0,s+t=2. If t=0 it is an ordinary active single BB edge with two singleton leafed endpoint marks, both contributing one unit of slack, and no other BB component. The ordinary charge-witness exclusion in [A20](bb-one-double-agent20.md), Section 1, uses no non-L assumption, so it witnesses a zero-cost marked group. If t=1,s=1, the charge-active exclusion in the BB partition, Section 4, also does not use all-nonL or U=0: the active edge must be a pendant double with leaf, the clean-side far contacts force its charged labels onto all B by the pendant overlap lemma, contradicting a single-port leaf. Hence it is a zero-group witness, with the double in that marked group. If t=2,s=0, tight structure is an isolated BB edge with both endpoints multiport and supporting leaves, and the two leaf supports require a marked edge joining their ports. Both multiports are in a component with a marked group. In either t>0 case the connector uses a distinct multiport in a resource component with a marked group; the total number of such multiports is at most the merge term M_B+L_M-G_+<=U. Their local b<=105 by (3), or b=2 in the tight isolated case.

For a T connector, A147's tight skeleton is a clean tree with one double. If its skeleton has at least three vertices, the two-link overlap lemma connects all ports, so every label belongs to its double. The size-two exception can have a disjoint singleton at the other end. In either case choose a far C near the double; its two-terminals are in the double's resource component and its three-terminals can meet at most one other resource component. There are no BB or high C. Here D=1 in (2), giving b<=8. Choose one such representative per distinct resource component of a T double. Across distinct components, a five-path must use a common mark with lengths 2+3, not a marked edge between two-terminals in different components. Each chosen representative can contact by its three-terminals at most one other chosen component. Orient each pair toward such a component (arbitrarily if both work). A complete oriented graph with outdegree at most one has at most three vertices. Additional T doubles sharing the same component consume merge budget at least their number beyond one per component. Thus there are at most 3+U T connectors.

For an ordinary active t=0 connector, choose a representative in the resource component of its zero-group witness labels a,b. If a BB endpoint supports a far leaf, use that leaf: its two/three terminals stay at the two endpoint labels. Otherwise both endpoints meet no high C, since their slack terms are one. There is no ordinary high C in a tree by Section 1; any high C must touch a nonregular B. Therefore no high C occurs, and each BB endpoint has a low C neighbor since its mark is leafed and its core degree must be at least three. Use a low C near one endpoint: its two-terminal is that label, its three-terminals are the other BB label and at most one other label via the paired low C. Again orient cross-component contacts, giving at most three distinct resource components, with at most U extra zero groups merged there. Thus there are at most 3+U ordinary active t=0 connectors. Their bad B comprise the two BB endpoints and B touching a high C or its low C neighbors. Each endpoint can meet at most one high C (only if it supports a far leaf); each such high C has degree three, so introduces at most two further bad B. No exceptional low C or repeated-end pair exists. Consequently D<=6 and b<=28 by (2).

The two negative types have together at most three B and one extra port. Every positive connector has w=r+max(s,0)+t<=2B_J+2: for nonsingletons this follows from h_J<=B_J+1, and for singletons directly from the far-leaf indicator. Summing w over the at most B positive connectors gives sum w<=4B, and w<=8 individually. By (4) (and singleton b=1), their total b<=508B.

## 4. A bounded literal profile for every S connector

An S connector is an internal tree, all ports single, with s=1. We show b<=13 and that some far vertex has an actual profile (T2,T3) with nonempty T2, disjoint T2 and T3, total size <=2, and no marked edge within T2. This excludes self-contact of identical profiles in distinct connectors. These profiles will be counted on actual mark labels and global resource components.

There is exactly one positive slack term. If it is at a short low C (degree two with two B neighbors), all B are regular, no BB can occur (regular BB forms a separate isolated connector), and no high C occurs (Section 1, r=0). The short C has T2 consisting of its two singleton port labels (one label if they coincide) and T3 empty. Distinct labels cannot be same-hue by the four-path through their B and this C, hence have no marked edge. Only the two B endpoints are bad.

If the unique positive term is C degree four, all B are regular, which contradicts the ordinary-high four-cycle lemma for r=0.

Otherwise the unique nonregular B x has term one. If x supports no far leaf, it has exactly one BB or high C neighbor.
* In the BB case its BB neighbor z is regular pendant with far leaf, and all other C are low unique-B clean pairs. No high C can occur (each would have to touch x). If z,x have equal singleton labels, A147's pendant overlap lemma ([first one-slack note](one-slack-payment-agent147.md), Section 4) makes all clean-skeleton labels equal for skeleton size at least three. For skeleton size two, with x-u-v-y a clean link, the far leaf at z and u require a five-path; with equal x,z labels the only nonrepeating common-mark option forces y's label equal too. Size one is immediate. Thus equal x,z labels contradict the peeling condition. The far leaf at z consequently has distinct singleton T2,T3 (labels at z,x). Here D=2.
* In the high C case the only high C H has degree three and neighbors x plus at most one regular B y (two regular B cannot share high C). All other neighbors of H are low C, with one B each. Thus D<=3. If y exists, its far leaf has singleton T2 and empty T3. Otherwise H has two low C neighbors u,v; let their B neighbors be y,z, distinct from x and from each other since J is a tree. If one of their labels differs from x's, use the corresponding low C: its T2 is its B label and T3 is x's. If both agree with x, some clean link elsewhere has distinct labels (else J has just one mark, contrary to peeling). Use a low C on that link, with the two distinct singleton terminal labels. There is no BB in this case.
If x supports a far leaf, it has two incidences of BB or high C. A BB neighbor would be regular, pendant and single-port, hence core degree two, impossible adjacent to leaf support x. So x has two high C neighbors H1,H2. Each has no other B: any regular B y sharing Hi would have a far leaf, and their required support three-path, outside the tree, would have to use a marked edge between the ports, forming C6 via Hi and the hub. For a C neighbor w of Hi the far leaf at x requires a four-path x-to-w meeting Hi, else C6. Hi first requires an internal alternate three-path Hi-to-w, impossible in the tree. Hi second or third via the other high C would create an internal triangle or four-cycle; via a mark the only B predecessor is x again. Hence this case is impossible.

This exhausts the single slack unit. In every surviving case D<=3, r=t=0, so (2) gives b<=13. The claimed profile exists in every case.

## 5. Count S connectors by pairwise contact of their chosen profiles

For each S connector fix the representative above. Its support is the set of global I+ resource components occupied by its actual terminal labels; this is a nonempty set of size at most two. The supports are pairwise intersecting: common-mark contact lies in one resource component, and actual marked-edge contact also lies within one such component. Two representatives with the same full labelled profile cannot contact (T2 and T3 are disjoint, and T2 has no marked edge). Thus there is at most one connector per profile.

A pairwise-intersecting family of sets of size at most two either has a common element R, or all its supports are the three pairs on three elements. Proof: if there is no singleton and no common element, take distinct pairs {a,b},{a,c}; some pair avoids a, so must be {b,c}; every remaining pair intersects all three and is one of them.

In the common-element case write m=m_R<=2u+3 where u=u_R. Profiles entirely in R number at most

    m + binom(m,2)+m(m-1) = (3m^2-m)/2.

A profile also using an outside component has one label in R and one outside. For a fixed label a in R and fixed role (T2 or T3) of a, all these profiles must use the SAME outside component: two with different outside components could only contact via the identical one-label same-role restriction to R, impossible. Every outside component has at most 2(U-u)+3 labels. If a is T2 the outside role can be T2 or T3; if a is T3 only T2 is possible. Hence the number of profiles meeting R and another component is at most 3m(2(U-u)+3).

For the triangle case the three components' mark counts m1,m2,m3 sum to at most 2U+9 by (5). For each pair at most 3m_i m_j profiles are possible (two T2 labels, or either orientation of T2/T3). Thus total is at most 3 sum_{i<j} m_i m_j <= (m1+m2+m3)^2 <= (2U+9)^2. In the common-element case substitution of m<=2u+3 into the preceding bound, for 0<=u<=U<=3, also gives at most (2U+9)^2 (the four maxima for U=0,1,2,3 are respectively 39,80,133,198). Therefore

    number of S connectors <= (2U+9)^2.                      (6)

This is a finite actual-label count, not a bound inferred from the number of abstract parity types.

## 6. Assemble the cutoff

The base contains all connectors except far-free ordinary singleton doubles. Write b0,t0,r0 for total B, extra ports and internal ranks in these base connectors. Sections 3--5 give

    b0 <= 508B + 13(2U+9)^2 + 28(3+U) + 105U
                + 8(3+U) + U + 3,
    t0 <= 4B + 2U + (3+U) + 2U + 1 = 4B+5U+4,
    r0 <= 4B.

Here the terms respectively count positive pieces, S, ordinary active t=0, ordinary active t>0, T, singleton triples, and the two negative types. All far vertices are in the base. The base is nonempty because a negative peripheral component contains far vertices. Each I+ resource component must contain a mark incident to a base connector: otherwise its B are all far-free ordinary singleton doubles and its marks have no peripheral edges to any other component, contradicting connectivity of P. Thus

    G_+ <= m0 := b0+t0.

By (5) all marks in P number at most 3m0+2U. The omitted far-free singleton doubles number at most G_++U<=m0+U (each is a distinct resource and the total merge term is at most U). Each has connector cost one. The total far count is at most 2b0+2r0 (singleton far leaves obey this too), and there is at most one actual leaf at each mark. Therefore

    |P| <= 3b0+2r0+7m0+5U,
    E_J <= b0+2r0+2t0+m0+U,
    E_M <= m0+U,
    f <= 2b0+2r0.

For E_J use e_J=b+2r-2+2t-p_J<=b+2r+2t in each base connector. For E_M use t+E_M+z=U+G_+. Since B+U<=3, substitute B=3-U for an upper bound and evaluate the four integer values of U:

| U | b0 bound | t0 bound | r0 bound | order bound | E_J bound | E_M bound | f bound |
|---|---:|---:|---:|---:|---:|---:|---:|
| 0 | 2688 | 16 | 12 | 27016 | 5448 | 2704 | 5400 |
| 1 | 2842 | 17 | 8 | 28560 | 5752 | 2860 | 5700 |
| 2 | 3100 | 18 | 4 | 31144 | 6264 | 3120 | 6208 |
| 3 | 3462 | 19 | 0 | 34768 | 6984 | 3484 | 6924 |

The claimed uniform cutoff follows. In particular it is sufficient to seek a negative peripheral component with no duplicate pure four-ear and no single-mark connector within this order/connector-excess bound. The proof does not claim that every negative component has this bounded order before safe reductions.

## Evidence and scope

The local good-link, twig, resource-component and actual terminal profile arguments are new analytic reductions. They depend on the author-level mixed neutral-deficit theorem, earlier A147 tight/pendant structure, A121's reviewed two-ear deletion, the A59/A8 geometry, and the BB witness partition. The bound is not an exhaustive search and the global unrestricted problem, principal lane and actual mixed decision remain open. No original count change. An arithmetic-only Lean companion is planned separately; the graph proofs are not kernel-certified by such a companion.
