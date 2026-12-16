# Reciprocal side cycles and a linear girth-defect obstruction

Agent 62, 2026-12-13. Issue #4131, secondary Etgar–Linial cubic geodetic block question. New author-level partial theorem, not an unrestricted solution or an original-count increment. Independent review and external priority check remain necessary.

## Theorem

Let G be a finite connected simple cubic geodetic graph of girth g=2r+1>=7 and diameter r+2. Assume the no-(g+1)-cycle hypothesis and that no pair at distance r+1 admits three distinct simple paths of length r+2 (the no-R3 branch of A36/A79). Then, writing n=|V(G)| and delta=9*2^r-2-n,

**delta >= g+5**, equivalently **n <= 9*2^r-2r-8**.

There are stronger local identities behind this bound. Call a girth cycle marked if it supplies a double shortcut in some (g+3)-cycle, as defined below. Let t(x), m(x), e(x) count girth cycles, marked girth cycles, and (g+3)-cycles through x. There is a canonical reciprocal side-cycle graph on the even cycles through x. Its endpoint components are cycles with a three-color pattern, and its remaining components are isolated edges. If b(x) is the number of endpoint-cycle vertices and u(x) the number of isolated-edge components, then

    e(x)=b(x)+2u(x),       b(x) = 0 mod 6,
    u(x)=sum_(z~x) m(z)-2m(x),
    delta=2t(x)+b(x)+2u(x).

Every marked girth cycle supplies doubles at all its distance-r pairs. At x there are exactly 2m(x) even cycles in which x is a double endpoint. If b(x)>0, the endpoint components map to vertex-disjoint simple cycles of G with total length b(x)+2m(x). Each mapped cycle has length at least g and cannot have length g+1. Consequently

    delta >= g+3 + 2(t(x)-m(x)+u(x))       whenever b(x)>0.

Equality delta=g+3 is impossible. In the special case with no marked cycles, every vertex is an endpoint, and the stronger bound delta>=6 ceil((g+3)/6)+2 holds.

The reciprocal construction and marking identities themselves require no diameter bound if one assumes no (r-1)-path in two girth cycles and no triple detour at distance r+1, in addition to the stated girth/no-(g+1) hypotheses.

## 1. Starting facts and short even cycles

The near-Moore setup is the one in [A36](two-layer-defect-agent36.md), exact proof blob b69aee78572a425928d6087029618e89524d285f, and [A79](../../geodetic-bearing-tree-isomorphism/im-results/cubic-local-core-agent79.md), exact proof blob d83e0a8fd306336ce71895f7e4b3b54b4992c4b7, section 5. Their results give: detour count R in {1,2,3}, not uniform; in the absence of R3, no (r-1)-path lies in two girth cycles, and all (g+3)-cycle antipodal pairs have distance r+1. Every R2 pair corresponds to exactly one (g+3)-cycle. There exists at least one such cycle, and e(x)=delta-2t(x), where delta is a positive even integer. We use these established author-level prerequisites, not the unfinished unrestricted classification. A79's [short even skeletons](../../geodetic-bearing-tree-isomorphism/im-results/cubic-short-even-skeletons-agent79.md), exact blob d557bc3e6b59d569107368c4cadd6e8f4070c45e, supplies the starting partition; its short antipodal shortcut is excluded in this branch.

For clarity, the geometric ingredients of the skeleton are recalled. Set s=r+2>=5, so g=2s-3. Fix a simple cycle E of length 2s. Each antipodal pair has distance s-1: a distance <=s-4 violates girth; distance s-3 would create two girth cycles through its unique (r-1)-path; distance s-2 together with a length-s arc would yield a forbidden even cycle of length <=g+1. The latter follows by symmetric difference of two paths: their total length <2g, so any nonempty even-degree difference consists of one cycle, of the parity of that total length. Distance s is impossible by geodeticity.

Each unique antipodal geodesic uses one external excursion (a path between rim vertices with no interior rim vertex). An excursion has length >=s-3 by girth. Two exceed s-1 for s>=6; for s=5, two would both have length 2, both join antipodes, and return to the start, violating simplicity. The excursion must shorten the rim distance, else a replacement gives a second shortest path or a shorter walk. Girth and absence of g+1 leave exactly these types:

* singleton (long): rim distance s, length s-1, covers one antipodal pair;
* double: rim distance s-1, length s-2, covers two adjacent antipodal pairs.

The covered pairs are those whose route using the excursion and zero or one rim edge has length s-1. Thus a double has one endpoint in each of two adjacent antipodal pairs, and the other two vertices of those pairs are unused.

Distinct excursions cannot share an endpoint: cubicity forces a common first edge, and their other endpoints are at rim distance <=2 (<=1 if one excursion is long). A connecting path obtained from their remaining portions and the shorter rim arc would have length <=2s-4<g. Two excursions with the same endpoints are equal by uniqueness of the shortest excursion. Distinct excursions with four distinct endpoints cannot meet inside: orient them so that the sum of the rim distances between their starts and between their ends is at most s if one is long, at most s+1 otherwise. Such an orientation exists by the antipodal identity on a cycle (for near-antipodes the sum is at most s+1). Joining the prefixes and the suffixes to a common interior point would give two cycles whose total length is <=3s-2 in the first case, <=3s-3 in the second, both <2g. Loops in these joined routes can only shorten the cycles. Hence excursions are disjoint, and their blocks partition the s antipodal pairs cyclically by unique geodeticity. Conversely any external path of either allowed type must be one of these excursions, since it realizes the required antipodal geodesic(s). There are at least three blocks.

Call a rim vertex an endpoint in E when it is an excursion endpoint, and unused otherwise. A double excursion together with the shorter rim arc between its endpoints forms its associated girth cycle C. The unused vertex of each of the two covered pairs is adjacent on E to the double endpoint of the same block lying in its sheet (not the same antipodal pair). This incident rim edge is the external edge of that endpoint relative to C.

## 2. A reciprocal side-cycle operation

Take two consecutive blocks, sizes p,q in {1,2}, and choose coordinates on the two sheets of E so that their excursion endpoints in cyclic order are a,c,b,d, with

    a=i+alpha,   b=i+s+beta,
    c=i+p+alpha', d=i+p+s+beta',
    alpha+beta=p-1, alpha'+beta'=q-1,

all four offsets 0 or 1. The singleton has offsets (0,0), a double (0,1) or (1,0). The two connecting rim paths a--c and b--d have positive lengths

    U=p+alpha'-alpha, V=p+beta'-beta,
    U+V=p+q,  1<=U,V<=3.

Together with the two exterior excursions of lengths s-p and s-q they form a simple 2s-cycle F, the side cycle of E for this block boundary. E and F share exactly the two connectors, whose interiors are disjoint. The remaining rim arcs of E, from c to b and from d to a, are disjoint exterior paths for F with lengths

    W=s-p+beta-alpha', Z=s-p+alpha-beta'.

In F the cyclic distances of their endpoints are respectively s-|alpha'-alpha| and s-|beta'-beta|. If both blocks are doubles of the same orientation, one complementary arc has length s-3 and cyclic distance s, impossible because antipodal distance is s-1. In all seven other ordered patterns, each complementary arc has an allowed type (length s-1 at distance s, or length s-2 at distance s-1). This is the finite three-state check in [SideCycles62.lean](../sims/SideCycles62.lean). By the converse in section 1, W and Z are forced excursions in F.

They are consecutive blocks in F. Indeed the two connectors, now directed from the Z endpoint to the W endpoint, have the same forward cyclic direction on the two sheets. They have lengths <s. If their projected blocks were separated in this direction by h uncovered pair-indices, then the sum of connector lengths would be (s-W)+(s-Z)+2h, by the same offset formula with a gap. But this sum is U+V=p+q=(s-W)+(s-Z), so h=0. Taking these two consecutive blocks of F recovers E exactly. This proves reciprocity. The coordinate argument is invariant under rotating the cut of the antipodal index circle, so also covers wrap-around boundaries. Different block boundaries of E have different pairs of excursions; since there are at least three blocks they give different side cycles.

Now fix a vertex x and form a finite simple graph on all 2s-cycles through x, joining two when one is the other's side cycle containing x. The connectors between consecutive excursions partition the rim edges of E. Hence a vertex x which is an excursion endpoint in E lies in exactly two side cycles of E (each uses the exterior excursion at x and one incident rim edge). A vertex x unused in E lies in exactly one (the connector containing it). Reciprocity shows that endpoint status is preserved: endpoints of the shared connectors are endpoints of the complementary excursions in F; connector interiors are unused. The unused vertices therefore form isolated edges in this local graph, and the endpoints form disjoint simple cycles.

Color a local endpoint-cycle vertex by the pair of the three G-edges incident to x used by E. Its two side neighbors use the other two pairs, one each. Thus the colors repeat with period three on every component. In particular b(x) is a multiple of three, with b(x)/3 even-cycle incidences of endpoint type for each of the three edge pairs. Each incident edge at x lies in at least 2b(x)/3 even cycles. Since e(x)=b(x)+2u(x) is even by the near-Moore identity, b(x) is a multiple of six.

## 3. Antipode transport, marked cycles and the unused-pair identity

Map each endpoint-cycle vertex E at x to the antipode y of x on E. These y are distinct for distinct E: the two length-s arcs give both allowed detours for the same distance-(s-1) pair, so their union is determined. We describe the path connecting the images of two side neighbors in the local graph.

Use the coordinates of section 2 with x=a, and F the side cycle towards the next block. In E, y=a+s=b+alpha-beta. In F, start at a and follow the excursion to b (length s-p), then travel p further steps along the side cycle towards d.

* If p=1, y=b and the new antipode is its next neighbor along the connector: transition length 1.
* If p=2, alpha=1,beta=0, then y=b+1, V>=2, and the new antipode is b+2: transition length 1.
* If p=2, alpha=0,beta=1, the allowed patterns give V=1 and d=b+1. Now y=b-1 and the new antipode y' is the first internal vertex of the next excursion from d. The path y--b--d--y' has length 3. The complementary arc Z from d to a is a double excursion in F. Its associated girth cycle is exactly the original C for a--b: the old shorter rim arc b--a was b--d followed by Z. Thus b and d are the two distance-r vertices on C from a, and the two double pairs at a have switched to one another.

The lower endpoint is symmetric. Reversing the cyclic direction gives the same rules for the previous side, so a long endpoint has two length-1 transitions, and a double endpoint has one length-1 and one length-3 transition. These paths are canonical; the reverse side operation gives the same connector or the reverse three-edge path. In the latter case the interior vertices are the two adjacent distance-r vertices of the associated girth cycle through x, whose unique r-geodesics from x are its two r-arcs.

A marked girth cycle C is one associated to some double. For each unordered pair of vertices of C at distance r along C there is at most one even cycle with that double: the short r-arc is unique, and the unused antipode of its first endpoint is the unique external neighbor of its other endpoint relative to C. Those antipodal endpoints determine the even cycle. By the length-3 side transition, if a distance-r pair on C is marked, its neighbor pair at either endpoint is marked as well (apply the appropriate side direction at that endpoint). The graph of distance-r pairs of a (2r+1)-cycle is itself a cycle since gcd(r,2r+1)=1. Hence every such pair on C is marked. In particular at x the number of double-endpoint even cycles is exactly 2m(x), two for each marked C through x, and these two are joined by a single length-3 transition associated to C.

These antipode transports turn each local endpoint component with k cycle-vertices and d double vertices into a simple cycle of length k+d. The length-1 edges contribute one step; the d double vertices are the two ends of d/2 length-3 transitions. There are no repeated vertices: all images are distinct at distance r+1 from x, while the length-3 interiors are distinct at distance r. In fact different marked girth cycles through x have disjoint distance-r vertex pairs because an r-path lies in at most one girth cycle. The same argument shows the mapped cycles from distinct endpoint components are vertex-disjoint. Their total length is b(x)+2m(x).

For unused cycles there is another exact bijection. Every unused occurrence of x on E belongs to a double block, with x adjacent on the rim to the endpoint z of that block on its sheet. Its associated marked C through z does not use xz. The side cycle across this connector is the length-3 side transition at z, hence keeps the same C and changes to the other distance-r pair at z. It keeps x unused and adjacent to z. Thus the two unused cycles of this isolated-edge component correspond to precisely the pair (z,C). Conversely every marked C through a neighbor z not using xz supplies both double pairs at z; the two cycles have x unused, and this side transition pairs them. This is a bijection. It gives

    u(x)=sum_(z~x) (m(z)-m_xz)
        =sum_(z~x) m(z)-2m(x),

where m_xz counts marked girth cycles containing edge xz. The last equality counts the two incident edges of each marked cycle through x.

## 4. Defect bound and its strict improvement

Combine e=delta-2t and e=b+2u to get the local identity claimed in the theorem. At any endpoint x (b>0), the mapped simple cycles have total length b+2m, even because b is a multiple of six. If there are at least two mapped cycles, their total length is at least 2g>=g+3. If there is one, its even length is at least g+3 because g is odd and g+1 is forbidden. Therefore

    g+3 <= b+2m = delta-2(t-m+u) <= delta.

There is at least one endpoint because an even cycle exists. This proves delta>=g+3.

Suppose delta=g+3. At every endpoint x we have t(x)=m(x), u(x)=0. Thus every girth cycle through an endpoint is marked, and any external edge of a marked cycle at x leads to a nonendpoint: its other endpoint has a positive unused-pair count. Every edge of the marked cycle instead leads to an endpoint (all its distance-r pairs are marked). Consequently all marked girth cycles through x must use the same pair of incident edges, since otherwise an edge internal to one is external to another. At every shared vertex this holds, and following the common continuation forces the two cycles to be identical. Marked girth cycles are therefore vertex-disjoint. It follows that t=m is 0 or 1 on endpoints.

At endpoints b=delta-2t is a positive multiple of six. The fixed delta therefore forces t to be the same (0 or 1) at all endpoints. There must be a marked cycle. Otherwise all even cycles have only long excursions, all their vertices are endpoints, and each incident edge of an endpoint lies on an even cycle (by the color count), so connectedness makes every vertex an endpoint. This would give t=m=0 everywhere, contradicting the existence of girth cycles. Thus all endpoints have t=m=1.

Take the exterior neighbor y of any marked-cycle vertex x. It is a nonendpoint, and so m(y)=0, b(y)=0 and u(y)=sum_(z~y)m(z)<=3. The defect identity gives t(y)=delta/2-u(y)>0 since g>=7. No girth cycle through y can use an edge to an endpoint z: the unique girth cycle through z is marked and all its vertices are endpoints. As some girth cycle passes through y, at least two of its neighbors are nonendpoints. Thus y has exactly one endpoint neighbor (x), u(y)=1, and e(y)=2. On the other hand, x has b(x)>=6 and every incident edge lies in at least 2b(x)/3>=4 even cycles. In particular e(y)>=4, a contradiction.

This excludes delta=g+3. Since delta and g+3 are even, delta>=g+5, as claimed. If there are no marked cycles, there are no doubles, all vertices are endpoints by connectedness as above, and u=m=0. The total mapped length is b=e, a multiple of six at least g+3. Taking a vertex on a girth cycle yields delta>=6 ceil((g+3)/6)+2.

## 5. Verification and frontier

The finite connector-pattern and scalar-arithmetic core is independently executable with Lean 4.36.0-rc2:

    lean SideCycles62.lean

All twelve named theorems check locally without sorry or native_decide. The graph-to-cycle correspondence is the analytic proof in sections 1–3, not a fully mechanized graph theorem. The exact A36/A79 prerequisites are identified above; they and the new proof need independent mathematical review. No external novelty claim or complete-original count is made.

This is an unbounded-in-girth obstruction in the no-R3 branch. It gives a new local marked-cycle conservation law and a strict linear improvement of the previous defect-4 bound. It does not exclude arbitrary mixed R1/R2 at diameter r+2, and says nothing about the live high-girth R3 lane or larger diameters. At delta=g+5, endpoint vertices satisfy t-m+u<=1 and have exactly one mapped even cycle for g>=7 (when delta<2g), suggesting a next equality/near-equality rigidity attack.
