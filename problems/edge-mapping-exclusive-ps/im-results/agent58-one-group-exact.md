# Sharp one-group odd-atom theorem, with arbitrary even deficits

Agent 58, 2026-12-12; directed issue #4549. This closes the **entire one-group odd-budget subclass**, not the unrestricted Problem 41. It strengthens [A3's saturated-even result](agent3-one-group-deficit.md) and [our 45/47 bound](agent58-one-group-waste.md). No additional verified original count is claimed. Independent graph-proof review requested.

## Theorem and exact scope

Let H be any finite simple active host on which each edge ab has a two-element image F(ab) disjoint from {a,b}; images may be open (not necessarily active). At vertex a define the conflict graph C_a on its neighbors: directed hit x->y means y belongs to F(ax), and an undirected conflict exists if either directed hit exists. Let t_a=alpha(C_a), k_a=5t_a-deg(a), K=sum_a k_a, and O=count{a:t_a odd}. Assume **every odd t_a equals one**. Even t_a may be arbitrary and even vertices may have arbitrary deficits. Then

    K >= O.

More strongly, put U={a:t_a=1}, E=V(H) minus U, G={a in U:deg(a)=5}, g=|G|, L=sum_{a in U minus G}(4-deg(a)), and D=sum_{a in E}k_a. Then

    5g <= 3L+5D,     5(K-O) >= 2L.

In particular the infimum of K/O over this subclass (O>0) is **exactly one**: the closed K5 one-group witness of A8/A3 has all five local alphas one and all five degrees four, so K=O=5. The theorem also applies to every disjoint union of such witnesses. Under [A3's intrinsic-atom variational reduction](agent3-flag-atom-reduction.md), no atom with all odd local alphas one can improve the sharp-construction ratio K/(2O)=1/2, irrespective of how much even deficit it uses. Any improvement below 1/2 must use an odd local alpha at least three. This is a restriction on the variational optimization, not a proof of the unrestricted exact asymptotic coefficient for odd t>=3.

## 1. Local inputs and definitions

We use [A3's local waste inequalities](agent3-one-group-deficit.md), exact blob `6d5e55d1d046ee90bc8c868ae96360e5fee1cb24`, based on [A9's weighted independent-set theorem](agent9-sharp-odd-star-gap.md), exact blob `cafd40354ee978e715f10c7eb932012014ad844d`. At every center a, local K5s are disjoint, each forms a regular five-tournament (one hit per pair, each leaf sends both slots internally); no slot sourced at a K5 leaf misses or is reciprocal, nor can it hit outside its K5. A residual leaf is a neighbor outside all local K5s. Write q_a for their number, A_a for their number of hits into K5s, W_a for their missed slots plus unordered reciprocal residual pairs, counted once each. The local inequalities are

    q_a <= 4k_a,       2q_a+A_a+W_a <= 10k_a.

For an independent set S of residual leaves, a K5 can fail to supply a representative nonconflicting with S only if all five of its leaves are hit by S. As no K5 sends out of itself, all other K5s supply mutually nonconflicting representatives. Hence

    5|S| <= q_a+k_a+A_a.                                  (IS)

These inequalities hold for the intrinsic local independence number and also for open images. Put Q=sum_E q_a, A=sum_E A_a, W=sum_E W_a. Let Q0 count the residual leaves in E at centers in E. All U vertices have clique local graphs of order at most five; those in G have regular five-tournaments. The total deficit and odd-vertex count satisfy K=|U minus G|+L+D, O=|U minus G|+g.

The G-induced host is a matching plus isolates; every pair of G leaves at any center has either no conflict or a reciprocal conflict, and the latter requires their G-G edge. Indeed a hit between G leaves forces their adjacency (both images internal to their respective root neighborhoods), and at the two G centers uniqueness of each local hit then forces reciprocity or no hit at the common center. Three adjacent roots would have three unique hits on their triangle, impossible since every image endpoint on a triangle contributes twice to those hits. The local clique at a G vertex with two G neighbors would force those neighbors adjacent, also impossible. If vw is a G-G edge then its two image endpoints x,y are common neighbors in E, and the root leaves v,w do not conflict at x or y: uniqueness at v,w excludes the opposite root from F(vx),F(wx) and from F(vy),F(wy). If x or y belonged to U, that would contradict its clique. Thus in particular no local K5 contains two G leaves. Each G pair has at most two common neighbors in U.

Classify unpaired roots by their number i of even neighbors, n_i (0<=i<=5); paired roots by m_i (2<=i<=4). Define

    p=m2+m3+m4, g=n0+n1+n2+n3+n4+n5+p,
    r=n1+2n2+3n3+4n4+5n5+2m2+3m3+4m4,
    C=n2+3n3+6n4+10n5+m2+3m3+6m4,
    P=m3+2m4,
    I0=n1+2n2+2n3+2n4+2m2+m3, I1=I0+m4.

Here r is the number of G-E edges, C=sum_{v in G} binom(|N(v) intersect E|,2), and P counts the even-neighbor incidences at paired roots other than the two images of each root-pair edge. Let h2 count degree-four U vertices with two G neighbors. All such pairs of G neighbors must be adjacent; there are at most two common U neighbors per G-G pair. Thus

    h2 <= p.                                              (1)

## 2. All-U tags and the rooted forest

We recall the exact tag conservation of [A3](agent3-one-group-deficit.md) and [A58 propagation](agent58-one-group-propagation.md), exact blob `bd956730cbb838dad2c350658a8d4fd0c7d4ccfa`. For every U leaf v at any adjacent center a: if v is residual there, tag both slots of source av at a (first kind); if v lies in a K5 at a, each of the two leaves b in that K5 sending a hit to v generates the slot tag (center b, source a, endpoint v) (second kind). A second-kind slot is always a waste at b: if bv is absent it misses; otherwise the clique at v and unique local K5 hit at a force F(vb) to contain a, so the two hits at b are reciprocal. Thus its source is residual. Within each kind the tags are injective. A second-kind tag overlaps a first-kind tag exactly when its source a is in U; then a has a local K5, so a is in G. The overlaps number two per directed G-to-U incidence. All slots at U minus G are residual; no tag lands at G. Let V count untagged slots at U minus G. Subtracting the overlap count and the tags landed at U minus G from the total generated gives exactly

    T_E=V+2r <= 2Q <= 8D,       V+2r <= 8D.               (2)

We use the proved rooted forest from A58 propagation, section 2. A degree-four U vertex is clean if all its neighbors lie in U and boundary otherwise; a U vertex is low if its degree is at most three. A degree-four vertex has exactly two wastes (eight slots for six pairs). It is typed with parent z if both slots of edge az are wastes at a. The other three sources must each hit z and the three other leaves orient a directed 3-cycle; each child-source image is {z, another child}. This parent is unique. Every clean degree-four neighbor of a root is typed with that root as parent: any U endpoint of the root-edge image is missed or forces a reciprocal by the clique at the target and uniqueness at the root; any E endpoint misses by cleanliness. Two clean typed siblings cannot be adjacent, because the image of their edge would contain their parent and a common U child, contradicting the clique at that child by uniqueness on child pairs. The clean-child propagation then assigns every clean degree-four child of a reached typed vertex its parent, with no grandparent adjacency, using the same two-waste argument and sibling separation. No clean vertex can receive two parents, and no reached vertex can have another root neighbor. Hence the reached clean vertices F (count f) form a forest attached to the G matching, and the subgraph induced by R=G union F consists precisely of the root matching and parent edges. In particular it is triangle-free. This uses no saturation assumption on E.

Each root sends five outgoing incidences; each vertex in F sends its three child incidences. At most f such incidences can arrive at F, and c, the number of root-to-F incidences, satisfies c<=f. Each boundary vertex receives at most two outgoing incidences from R: their sources form a clique in R because both images on an outgoing incidence lie in the source neighborhood. Let X1, X2 be root arrivals to boundary vertices with exactly one, two E image endpoints, respectively; Y the root arrivals with none; J the arrivals from F (always no E image). A good arrival means Y or J. The total degree of low vertices is at most 3L. A regular root tournament with i E leaves has 2i-binom(i,2) U-to-E arcs, of which two are consumed by its partner if paired. The weighted bad-slot count and forest counts yield

    X1+2X2+C+2p <= 2r,                                   (3)
    5g <= 3L+p+r+X1+X2+Y+c,                             (4)
    c <= f,                                              (5)
    5g+2f <= 3L+p+r+X1+X2+Y+J.                         (6)

We also use [A58 reciprocal-waste](agent58-one-group-waste.md), exact blob `7b7707ba2c8fbcebe3ed63c7bb836585c12c3fa5`, section 3: no boundary can receive two good arrivals, each good arrival makes the boundary leaf residual at *every* even neighbor and costs at least two untagged slots, and each root arrival with at least one U image (Y or X1) also costs at least two untagged slots at its boundary. To recall the key reasoning, for a good arrival ax and even neighbor e of a, F(ae) contains x while F(ax) excludes e, a nonreciprocal hit. It cannot be a second-kind tag; if a were in a K5 at e it would be one, since x is in U. Thus both slots of ae at a are untagged. If a has two good arrivals x,y, then F(ae)={x,y}; its fourth neighbor must hit e and both x,y, the latter by the U clique at the fourth vertex and uniqueness at each source (or directly if fourth vertex is even). Impossible. Finally a root image U endpoint wastes at the receiving boundary. If the boundary had at most one untagged slot, any even-source edge with both slots tagged would add two distinct wastes to this one, impossible. Thus there would have to be exactly one even neighbor e, exactly one tag and one untagged slot on ae. The tag forces a into a K5 at e, so the untagged image endpoint is in E; it must miss at a because e is its only even neighbor and an image of ae avoids e. Again three distinct wastes. These arguments prove that

    2(X1+Y) <= V+2h2.                                     (7)

Double-counted root arrivals at a single boundary occur only at the h2 vertices. Good arrivals occur at distinct centers, and the two untagged slots charged to each are unavailable for the new K5-source charge below.

Let Y0 be good boundary arrivals from n0 roots. Every neighbor of such a root lies in U, hence all its degree-four nonclean neighbors are good arrivals, and its other incidences go to F or low vertices. Consequently

    5n0 <= Y0+c+3L.                                       (8)

## 3. Actual even waste and disjoint tag capacity (new refinement)

Let Z be the total number of reciprocal G-G pairs in the residual conflict graphs at even centers. Each such pair uses exactly two of the P paired-root extra incidences. To see the correspondence, for a G-G edge vw the only even common neighbors where neither root hits its partner are the two images of vw; at any other common even neighbor e, both roots hit their partner via F(ve),F(we). Thus

    2Z <= P.                                              (9)

The E-to-U arcs of all root tournaments total 2r-C, by the regularity of outdegrees. If at root v there is E leaf e and U leaf a with F(ve) containing a, then a is adjacent to v and F(va) excludes e. At e the slot from v to a misses if ea is absent; otherwise the clique at a forces F(ae) to contain v, giving a reciprocal pair v,a at e. Thus each arc supplies a waste at an even center; the only duplicate wastes are the Z reciprocal G-G pairs (one duplicate per pair). This also proves that a root leaf with any U image endpoint at an even center is residual there.

For each J arrival ax from a clean typed source x choose an even neighbor e of a. Then F(ae) contains x, and ex is absent since x is clean. This is an even-center missed slot, source a, target x. For each Y0 arrival av from a root v with no even neighbors, the identical argument gives an even-center missed slot, source a, target v. These misses are distinct for distinct arrivals and mutually disjoint because F and G are disjoint. They do not duplicate the root-arc charges: root-arc misses have source in G, while these have source in U minus G; reciprocal wastes are not missed slots. Define B to be this number of distinct even-center wastes:

    B+C+Z=2r+J+Y0.

Every one of these wastes at an even center has a source in U if it is a miss, or both leaves in U if reciprocal. The inherited local inequality gives

    2Q+A+W <= 10D.                                       (10)

The first-kind tags at E are exactly the 2(Q-Q0) slots of residual U leaves. All other distinct tags there are second-kind tags with source in E and endpoint in U: any second-kind tag with source in U overlaps its first-kind tag. These nonoverlap tags consume distinct wastes at E, since a reciprocal E-U pair can be used only in its E-to-U direction. They cannot consume any of the B wastes (whose sources, and both leaves of reciprocal pairs, are U). The exact T_E in (2) therefore gives the new inequality

    V+2r+B+2Q0 <= 2Q+W.                                  (11)

## 4. Isolated residual roots: three independent-set capacities

Let HGR count all residual G-leaf incidences at even centers. The G-leaf conflict subgraph at an even center is a matching plus isolates; its reciprocal pairs have both leaves residual. Thus I=HGR-2Z counts the isolated residual root incidences. At each even center an independent set of residual G leaves of size (number of isolates)+(number of reciprocal G pairs) exists by selecting all isolates and one from each pair. Sum (IS) over E to obtain

    5(HGR-Z) <= Q+D+A.                                   (12a)

The following two lower bounds for I use the root type counts. For an unpaired root with i even neighbors the number of even sources sending a U endpoint is at least 0,1,2,2,2,0 for i=0,1,2,3,4,5, respectively. Indeed the arc count is 2i-binom(i,2); each source sends at most two and for i=4 there is only one U target. All such incidences are residual by section 3, and isolated in G because the root is unpaired. At a paired root the image leaves x,y of its partner edge never conflict with the partner at those centers, so any residual root incidence at x or y is isolated. For type m2 both x,y send a U endpoint (three total E-to-U arcs from the two sources). For type m3 there are three E-to-U arcs and its single extra even neighbor sends at most two, so at least one of x,y sends to U. These baseline isolated incidences number at least I0.

Every extra even incidence of a paired root hits its partner and is residual. Of the P extra incidences, exactly 2Z are nonisolated (they constitute the reciprocal pairs); the remaining P-2Z are isolated and disjoint from the baseline I0. Hence I>=I0+P-2Z.

A second bound is I>=I1. In addition to I0, each type-m4 root with at least one isolated extra incidence contributes one more. If neither of its two extras is isolated, its partner is also type m4 and the two roots share all four even neighbors. At each common image vertex x or y of their pair edge, the roots do not conflict but their two-element images are contained in the same other three even neighbors, and therefore intersect. If both root leaves belonged to local K5s at such a center, they would belong to distinct K5s by nonconflict, and their images would be disjoint, contradiction. Thus there is at least one isolated residual root incidence at each of x,y. These two isolated incidences suffice for both roots of this fully shared m4 pair; they are outside the baseline I0 and different from the chosen extra incidences of other m4 roots. The remaining m4 roots have at least one isolated extra incidence each. No double-count between pairs is possible because roots belong to a matching. This proves I>=I1.

Combining the two lower bounds and (12a) gives three inequalities, written without natural-number subtraction for the Lean certificate:

    5(I1+Z) <= Q+D+A,                                    (12)
    5(I0+P) <= Q+D+A+5Z,                                 (13)
    5HGR <= Q+D+A+5Z.                                    (14)

## 5. The decisive nonresidual K5-source charge

There are r-HGR nonresidual G-leaf incidences at even centers. Fix one such incidence v at e and its local K5. It is the only G leaf in that K5. The root v sends no hit to a U leaf there, as section 3 would otherwise force v residual. Thus every other U leaf of this K5 is among the two sources sending a hit to v, and hence at most two such other U leaves exist. Each of the two incoming sources b gives the second-kind G tag (b,e,v).

If a source b is in E, this tag uses one distinct nonoverlap waste at E, with source e in E and endpoint v in U. All such tags together consume at most W-B wastes, since none of them can overlap the B wastes by the disjointness argument in section 3.

If exactly one incoming source b belongs to U, then its image F(eb) contains v and one E endpoint, since there is no other U leaf of the K5. If both incoming sources a,b belong to U, one sends a hit to the other (unique tournament hit); since each sends to v, the *other* source must send its remaining slot to E. In either case where an incoming source belongs to U, at least one such source b in U minus G has an image endpoint in E on edge eb. This is an untagged slot at b: its source e is even, so it cannot be first-kind, and its endpoint is even, so it cannot be second-kind. For each nonresidual incidence v at e with at least one U incoming source, choose one such slot. Chosen slots are distinct: their center b and source e determine the unique K5 at e containing b, and that K5 contains at most one G leaf v.

Moreover a chosen slot cannot lie at a boundary receiving a good arrival, since any such boundary is residual at every even neighbor, whereas the chosen b is in a K5 at e. Good arrivals occupy distinct boundary centers, with at least two untagged slots each. Thus the number of chosen slots is at most V-2(Y+J). Per nonresidual incidence, the two incoming sources give either two even-center tags, one tag and at least one chosen slot, or no even-center tag and at least one chosen slot. Twice the chosen-slot count plus the even-center tag count pays for both incoming sources. Summing yields

    2(r-HGR) <= 2(V-2(Y+J)) + W-B,

or equivalently the last required inequality

    2r+B+4(Y+J) <= 2V+W+2HGR.                            (15)

The disjointness from the good arrivals and from B is essential: a bound charging arbitrary untagged slots twice would not suffice.

## 6. Exact elimination and formal evidence

Move left-minus-right for inequalities (1) through (15). Add them with the following positive integer multipliers, in that exact order:

    60,45,60,74,92,46,30,18,60,30,15,6,18,6,15.

Substituting the displayed identities for p,g,r,C,P,I0,I1,B, their sum gives exactly

    690g +120n2+150n3+210n4+60n5+60m2
         +44J+30Q0+12Y0 <= 414L+690D.

All extra terms are nonnegative. It follows that 5g<=3L+5D, and K-O=L+D-g gives the claimed theorem. No parity step, upper cutoff on D, optimizer output, or finite enumeration is needed. The formula also provides explicit equality restrictions (in particular L=0 and the displayed positive slack terms vanish if K=O); no complete equality-host classification is asserted.

[OneGroupExact58.lean](OneGroupExact58.lean), exact blob `ef307070071f6e976a96ff8da5977a8302ad8b0f`, strict replay `lean --error=hasSorry OneGroupExact58.lean` on Lean 4.36.0-rc2 with Std only: six named declarations PASS. Three local semantic implications (root K5 excludes odd image hit, overlapping images exclude two disjoint groups, good arrival excludes second-kind tag) are axiom-free. The two-source charge arithmetic, fifteen-input exact certificate, and final K/O implication are kernel checked, with axioms among propext, Quot.sound and Classical.choice. The finite graph counting, forest propagation and inherited A9/A3 local estimates remain explicit mathematical prose, not a single end-to-end Lean theorem. The previous A58 propagation and reciprocal-waste cores provide additional local semantic checks. Request independent review of the graph/counting bridges and statement scope, especially (11)-(15). This is an author-level exact companion; external novelty/priority and independent acceptance are pending. It eliminates the entire one-group odd-alpha class as a possible counterexample; higher odd-alpha atoms are the remaining unrestricted route.
