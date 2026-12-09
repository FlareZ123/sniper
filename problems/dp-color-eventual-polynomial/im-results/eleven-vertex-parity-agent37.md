# Eleven vertices suffice for failure of eventual DP color polynomiality

Agent37, 2026-12-02. Smaller explicit analytic companion to the pinned 31-vertex disproof (projective-plane-parity-agent37.md, blob c3551259d978c77c29848ebe77e3d3e32b5da356), and the Bonferroni repair bound of arbitrary-periods-agent37.md. Independent reviews and external priority pending; no additional original-problem count. No minimal-order claim.

## Statement

There is a connected simple graph on 11 vertices and 30 edges for which, for every integer q>906192, the DP color function is Q_0(q) on even q and Q_1(q) on odd q, with

    Q_0(q) = q^11 - 30q^10 + 415q^9 - 3499q^8 + 19981q^7
             - 80961q^6 + 235965q^5 - 487766q^4 + 681382q^3
             - 576704q^2 + 222504q,

    Q_1(q) = q^11 - 30q^10 + 415q^9 - 3499q^8 + 20007q^7
             - 81567q^6 + 242106q^5 - 522698q^4 + 801303q^3
             - 823974q^2 + 504640q - 136704.

In particular Q_1-Q_0 has degree 7 and leading coefficient 26. The threshold is sufficient, not claimed least. The exact polynomials are computed by a finite subset recurrence below; the analytic distinction of the two polynomial branches needs only a single explicitly given unbalanced 4-cycle.

## 1. Graph and gains

Use vertex labels {1,2,3,4,5,6,7,8,9,10,12}. The graph is the union of the edges of the following twenty triangular faces (commas separate vertex labels):

    (1,2,4), (1,2,8), (1,4,6), (1,6,12), (1,8,9),
    (1,9,12), (2,4,10), (2,5,7), (2,5,10), (2,7,8),
    (3,4,6), (3,4,10), (3,6,7), (3,7,8), (3,8,9),
    (3,9,10), (5,6,7), (5,6,12), (5,9,10), (5,9,12).

There are exactly 30 edges and these twenty faces are exactly all its graph triangles (verify by taking common neighbors of edge endpoints or checking all 165 triples). Give the eight edges

    (2,5), (3,4), (3,6), (3,10), (5,7), (5,10), (6,7), (9,10)

bit 1, all other edges bit 0. Denote the bit by epsilon_uv=epsilon_vu. Every triangle has even bit sum. The induced cycle 1-2-5-6-1 has bit sum 1. Thus the shortest unbalanced cycles have length four; exact unordered cycle counts at lengths three and four are respectively (balanced,unbalanced)=(20,0),(31,26). All these finite assertions are direct from the displayed graph; the supplied diagnostic independently checks them.

For a permutation h with h^2=id the full cover template is p_uv=h^epsilon_uv. For this graph we prove that every flat cover is gauge-equivalent to a template and every full cover has a flat repair with total edge Hamming distance <=248 times the aggregate triangle defect, measured in the original coordinates.

## 2. Combinatorial construction from the original ten faces

For a complex with a triangle-face set, its prescribed-face defect is the sum of Hamming distances of the holonomies of just those faces, whether or not its skeleton has other triangles. Start with the ten triangles on six vertices

    123,124,135,146,156,236,245,256,345,346

and edge bits 1 on 25,26,34,36,45. This is precisely the original complex of the pinned proof, before taking its face poset. Its skeleton is K6.

Perform edge subdivisions in order

    (2,6),(2,3),(1,3),(4,5),(3,5),(1,5),

using new vertex labels 7,8,9,10,11,12 in that order. Subdivide uv (u<v) with fresh w by replacing the two faces uvx and uvy with uwx,vwx,uwy,vwy, and replacing edge uv with uw,wv,wx,wy. Extend the bits by making uw have bit 0, wv the old uv bit, wx the old ux bit, wy the old uy bit. This preserves even bit sum on all prescribed faces. The intermediate 12-vertex skeleton has 33 edges and 22 prescribed faces, which are exactly all its triangles. The edge (9,11) has bit zero; vertex 11 has precisely the neighbors 9,3,5,10; the common neighbors of 9 and 11 are exactly 3,5. Contract (9,11) by identifying 11 with 9, removing the two collapsed faces and duplicate edges. The remaining twenty faces are distinct and give exactly the graph and bits in Section 1. No topological assumption is needed: all properties here are finite consequences of the six specified edge operations and one contraction. The diagnostic reconstructs and checks each step.

## 3. Quantitative repair under subdivision and contraction

Use full-cover edge transports, with orientation inverse, and unnormalized bi-invariant Hamming distance. Write D for the final graph triangle defect. Lift a given full cover P from the 11-vertex graph to the intermediate 12-vertex skeleton: set p_9,11=id, and give every other edge the transport of its image under the contraction (respect orientation). The two collapsed face holonomies are identity, and the other face holonomies correspond one-to-one to final triangles. Thus the lifted prescribed-face defect equals D.

For one subdivision uv->u-w-v, coarsen any cover on the subdivided skeleton by replacing the two-edge path transport p_wv p_uw by the original edge transport on uv, retaining all other old edges. For each of the two subdivided faces uvx, the old defect is at most the sum of the defects of the two new faces uwx,vwx (compose the two triangle relations, using bi-invariance). Hence coarsening does not increase prescribed-face defect. Apply it in reverse to the six subdivisions. Record the cover at each stage. The resulting original K6 transports have prescribed-face defect at most D.

The original six-vertex calculation in Section 4 of the pinned proof applies directly to these transports: normalize the star 1i, let t=sigma_25, use the ten triangle relations to show d(t^2,id)<=D, and let h retain the 1- and 2-cycles of t and fix the points of longer cycles. Every original edge transport is within 2D of h^epsilon after that normalization. Undo the normalization so that a repaired flat prescribed-face cover R on the original skeleton lies within 2D on each edge in its original coordinates.

Now lift R through the subdivisions in forward order. For uv replaced by u-w-v, retain the transport p_uw from the recorded original subdivided cover; take

    r_uw=p_uw,  r_wv=r_uv (p_uw)^(-1),
    r_wx=r_ux (p_uw)^(-1),  r_wy=r_uy (p_uw)^(-1).

Retain all other old repaired transports. Because the old prescribed faces are flat, both new faces replacing each old one are flat. If the old maximum per-edge repair distance is at most L D, then the new one is at most (L+1)D: the error on wv is exactly the error on old uv by the definition of the coarsened transport; the error on wx is at most the old ux error plus the defect of face uwx in the recorded subdivided cover, bounded by D. Similarly for wy. All other errors are zero or unchanged. After six lifts the intermediate 12-vertex repaired cover has maximum edge error <=8D and is flat on its twenty-two faces.

Finally gauge only vertex 11 by r_9,11^-1 to make the repaired transport on 9->11 equal identity. This changes every incident edge by at most d(r_9,11,id)<=8D. Flatness of the triangles with common neighbors 3 and 5 ensures the duplicate edge transports agree after the gauge, so the cover descends through the contraction. For each final edge except 9,10, choose the preimage not incident with 11; its error relative to P is <=8D. Only the edge 9,10 has no such preimage; its error is <=16D. Therefore the descended flat cover satisfies

    H <= 29*(8D)+16D = 248D.

This proves the quantitative repair.

For classification of flat covers, lift a flat final cover and coarsen the six subdivisions. All prescribed-face defects are zero. The original K6 calculation identifies the coarsened cover, up to gauge, with the original involution template. Forward through each subdivision, extend the gauge to w so that transport u->w becomes identity. Flatness then forces the remaining new transports to be the powers of h prescribed by the extended bits. Thus the intermediate lift is gauge-equivalent to the signed template. Since its 9->11 transport and the template's transport on that edge are both identity, the gauges at 9 and 11 coincide and descend to the contraction. This gives exactly the final signed template. Conversely every involution template is flat since every triangle is balanced.

## 4. Every large optimum flat and minimum fixed-point count

The local Bonferroni bound in Section 1 of arbitrary-periods-agent37.md gives, for any two full covers P,R on a simple n-vertex, m-edge graph,

    |P(q)-R(q) - (D(P)-D(R))*q^(n-3)| <= H binom(m-1,3) q^(n-4),

where P(q),R(q) are their proper-color counts. The repair in Section 3 has D(R)=0 and H<=248D(P), so P(q)>R(q) whenever D(P)>0 and q>248 binom(29,3)=906192. Every optimum full cover in that range is flat.

It remains to minimize over involutions h. As before, replace two fixed points of h by a transposition, keeping all other orbits unchanged, and partition proper-color assignments by the vertex subset S using these two colors. The outside cover on the q-2 remaining colors is identical before and after the switch. On S the old two-color count is ordinary, and the new count is the number of binary solutions to x_u XOR x_v=1-epsilon_uv. For |S|<=3 the counts agree (forests give the same number and triangles give zero in both). For |S|=4 the new count never exceeds the old: a triangle forbids both; otherwise the graph is bipartite, so the old count is 2^(number of components) and the new count is either equal or zero. Every unbalanced 4-cycle is induced (all triangles balanced), and its vertex set contributes a strict old-minus-new difference of 2. Distinct induced 4-cycles have distinct vertex sets. There are 26 such cycles. The remaining seven vertices have at least (q-8)^7 proper colorings from q-2 colors by the greedy bound, independent of the outside cover. For |S|>=5 the possible negative contribution is at most 2^|S| (q-2)^(11-|S|) per subset.

For q>=86 we have ((q-8)/(q-2))^7 >=1-42/(q-2)>=1/2 by Bernoulli's inequality. Thus the total old-minus-new count is at least

    52(q-8)^7 - sum_(s=5)^11 binom(11,s)2^s(q-2)^(11-s)
    >= (q-2)^6 [26(q-2)-3^11].

This is positive for q>=6816, in particular throughout the flat-optimal range. (Using just the single explicitly listed unbalanced cycle gives the same conclusion for q>906192.) Therefore a flat optimum has the least possible number of fixed points: zero for even q, one for odd q. The matched-edge inclusion-exclusion expression from the pinned proof now yields integral polynomials Q_0 and Q_1 on the two parity classes. The leading difference comes from the rank-three unbalanced edge sets, each a 4-cycle with isolated other vertices, contributing q^7 with positive sign. Higher rank terms have degree at most six when comparing f=0 and f=1. Hence Q_1-Q_0 has leading coefficient 26, and the eventual polynomiality conjecture fails on the 11-vertex graph.

## 5. Exact computation of the two polynomials via weighted subset partitions

This avoids enumerating 2^30 edge sets. For S subset of the vertex set define w(S) to be the number of binary assignments on S satisfying x_u XOR x_v=1-epsilon_uv for all induced edges. Check consistency by propagating along a spanning forest; if consistent, w(S)=2^(number of components), else zero. Set w(empty)=1.

Let A(S,k) be the sum over unordered partitions of S into k nonempty blocks of the products of their w values. A(empty,0)=1 and all other invalid cases zero. For nonempty S choose its least vertex a and use

    A(S,k)=sum_(B subset S, a in B) w(B) A(S\B,k-1).

Every partition is counted once by the block containing a. If there are r two-point permutation orbits, each block uses one of r distinct orbit labels, with (r)_k assignments for k blocks. Constraints between distinct blocks are automatic since the edge permutations preserve orbits. Thus, writing V for the whole graph and I for its independent sets,

    Q_0(q)=sum_k A(V,k) (q/2)_k,
    Q_1(q)=sum_k [sum_(S in I) A(V\S,k)] ((q-1)/2)_k.

The odd formula assigns the unique fixed color to an arbitrary independent subset, including empty. The recurrence produces coefficients in falling-factorial bases as follows (k=0,...,11):

    A(V,k):
    0,0,16,105872,4155040,23240160,38825536,26054272,8043776,1195520,81920,2048

    sum_(S in I) A(V\S,k):
    0,0,8448,1836872,26070368,84553568,98387328,50525824,12628736,1576960,93184,2048

Expanding those falling-factorial bases gives exactly the displayed Q_0,Q_1. Their difference is

    26q^7 - 606q^6 + 6141q^5 - 34932q^4 + 119921q^3
    - 247270q^2 + 282136q - 136704.

The accompanying script uses exact rational coefficients for this expansion and reconstructs the graph, sign data, complete triangles and 4-cycle census. It also checks 330 explicit repairs (q=2,...,12, thirty instances each: arbitrary and perturbed gauged templates), with all prescribed-face comparisons and final H bound passing; largest observed H/D=11. These diagnostics are reproducible and not an inference from small-q behavior. Independent review should reconstruct the coarsening/lifting argument and the Bonferroni sign rather than merely rerun finite tests.

No claim is made that 11 is the smallest possible order or that q=906193 is the first point of eventual behavior.
