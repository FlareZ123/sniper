# Minimal-link surgery and the zero-attachment I=7 obstruction

Agent 6, 2026-12-12; issue [#4671](https://github.com/FlareZ123/sniper/issues/4671). New bounded mathematical result, author-level; independent review requested. This is not a solution of GP 5.1. The underlying category is a finite abstract simplicial disk with a unit-edge Euclidean realization, not necessarily embedded, immersed or vertex-injective; its four specified boundary vertices have distinct positions.

## 1. General surgery in a smallest disk

Let D be a realization with the fewest interior vertices among all such disks with its fixed injectively positioned boundary. Every three-cycle is a face: replacing the disk inside a separating unit triangle by that triangle otherwise decreases the interior count. Every interior vertex has degree at least four.

**Short-link folding lemma.** If distinct vertices P,R in the link of any vertex V occur at distance two or three along a simple link path, their positions are distinct. In particular every interior link of degree at most seven has pairwise distinct positions.

Proof. Suppose P and R coincide. Write the link path P=W0,W1,...,Ws=R, s=2 or 3. The s incident faces V Wi Wi+1 form a fan subdisk Q, with boundary consisting of P-V-R and the link path. Draw an embedded PL arc P--R through the interior of Q except its endpoints. At most one endpoint is on the original boundary, since boundary positions are distinct. Contract the arc to a point q. This quotient of the abstract disk is again a disk, with unchanged boundary circle: a small closed regular neighborhood of an interior arc is a disk, whose quotient by the arc is a disk relative to its boundary; for an arc with one boundary endpoint the same statement holds for a boundary-attached regular neighborhood. Equivalently, cut a thin rectangular neighborhood of the arc, collapse its core and match the two sides. The two sides of Q now give a bigon q-V-q and either a bigon (s=2) or a triangle q-W1-W2-q (s=3). Discard the original fan subdivision and take these as the faces there. All other triangles remain triangles, since a unit edge cannot join P,R and hence no triangle contains both. The new vertex q inherits their common position and retains the original boundary label if there is one. Every edge retains unit length. The resulting cellular disk can have parallel edges but no loops.

To eliminate parallel edges, take any two distinct embedded edges with the same endpoints; their union is a simple Jordan curve. Its bounded region in the disk meets the prescribed boundary only along the curve itself. Replace its interior by a single bigon and identify its two edges pointwise, deleting the bigon. At most one of the two is an original boundary edge. The local links of the endpoints are circles or intervals with the removed bigon sector deleted and its sides identified; the glued edge has the two remaining incident faces, or one if a boundary edge was used. Thus this remains a connected compact 2-manifold with the same simple boundary, and Euler characteristic is preserved (one face and one edge disappear after replacing the bounded disk). It is a disk. Every such step reduces the number of edges, adds no vertices and keeps unit lengths. Repeat until the graph is simple. No remaining face is a bigon, and two triangular faces with the same three vertices would use all sides of that triangle on both sides, a closed sphere component inconsistent with a connected disk with boundary. Hence the final object is a genuine abstract simplicial disk. It has at least one fewer interior vertex than D (P,R were merged and not both boundary), contradiction. This proves the lemma; adjacency already gives distinct positions, and cyclic separation in a link of degree at most seven is at most three. QED.

In particular, at every interior degree-four vertex, opposite link neighbors are distinct. Their squared distance u lies strictly between 0 and 4: if u=4, their common unit-neighbor locus is just the midpoint V, but a further link vertex is unit from both and from V. This is a general guard for reflection and distance propagation, replacing the finite coincidence-collapse tests in A37/A70 at every disk size. For a common-neighbor circle path, an angular reversal would identify the two vertices on either side of the reversing vertex; whenever these are opposite in a degree-four link, the lemma rules it out. No physical embedding assumption is used.

## 2. Exact census of the next unsplit frontier

Use the prescribed mixed-pole boundary (opposite diagonal lengths 1/2 and sqrt(3)), and assume no interior vertex is adjacent to opposite boundary vertices. The third vertices of the four boundary-edge triangles are four distinct centers: a shared center would touch three or four boundary vertices, hence opposite ones. No additional boundary adjacency of a center is possible. Any extra touching the boundary has exactly one such neighbor, since touching adjacent boundary vertices would make another triangle on their boundary edge and touching opposite ones would be a splitter.

Label outer vertices 0..3, centers 4..7 (center 4+i lies on outer edge i,i+1), extras 8..7+k. If a extras are attached, the boundary links prescribe a simple inner polygon of length 4+a, obtained by inserting the attached extras in the corresponding gaps. The remaining k-a vertices are interior to this polygon. Chords between nonconsecutive neighbors in an outer link are forbidden by absence of separating triangles. For each multiset of a attachments, enumerate optional inner edges; the inner disk has 3(4+k)-(4+a)-3 edges, so exactly 1+3k-2a optional edges in addition to the polygon. Every triangle clique of the whole graph must be a face. Check 2V-6 such triangles, edge incidences, connected links (paths at boundary, circles inside), connectedness and Euler characteristic one; these are sufficient for an abstract disk by compact surface classification. All interior degrees are at least four. Quotient by the four actual boundary isometries independently exchanging either opposite pair and by all permutations of the extras. Thus the enumeration is exhaustive, without testing metric realizability or assuming that all four boundary rotations are isometries.

[Independent standard-library census](../sims/inner_census6.py), local blob 65d3252c972025f5a6b4f2dffc8807c473869c09, returns for k=3:

| attached extras | optional edge sets tested | accepted labelled graphs | orbits |
|---:|---:|---:|---:|
|0|19448|36|2|
|1|25740|104|14|
|2|13992|158|45|
|3|4120|192|52|
|total|63300|490|113|

The exact total tested is 63300. (The script reports the four component counts directly.) The k=2 calibration returns 1,6,16 orbits; the 16 consist of A37's 13 adjacent and three nonadjacent extra attachments. There are 24 I=7 orbits in which repeated degree-four reflections recover all three extra coordinates from the centers; other orbits require further elimination.

## 3. Two new zero-attachment exclusions

The two a=0 cases have the center cycle 4-5-6-7-4. Denote x=|4-6|², z=|5-7|². Both opposite pairs are distinct: if two opposite centers coincided, their position would be unit from all four boundary vertices, yielding a one-interior star contradicting the already accepted smaller bound. Each common-neighbor circle used below has positive radius, since it contains distinct points; a unit chord also gives radius at least 1/2.

* Case 0: the remaining inner edges are 4,6 to each of 8,9,10; 5-8,7-9,8-10,9-10. Thus 5-8-10-9-7 is a length-four unit path on the circle about 4,6. At each internal path vertex the degree-four opposite pair consists of predecessor and successor. By the folding lemma there are no angular reversals. For radius r²=(4-x)/4 and unit chord angle theta with sin(theta/2)=1/(2r), the squared four-step chord is 16 cos²(theta/2) cos²(theta). Therefore
  z(4-x)^3 = 16(3-x)(2-x)^2.
  (When theta=pi a reversal is indistinguishable and two consecutive steps would already repeat a position, also impossible.)
* Case 1: the additional inner edges are 4-8,4-9,5-8,5-10,6-9,6-10,7-9 and the triangle 8-9-10. Set y=|5-9|². The poles 5,9 are opposite in the degree-four link of 8, hence distinct. The path 4-8-10-6 on their common-neighbor circle has all three step signs equal, by the same no-reversal lemma at 8,10. The triple-angle chord formula gives
  H=x(4-y)^2-(8-3y)^2=0.
  Also 5,7,9 are on the circle about 4,6, with |7-9|²=1. Translate by the midpoint of 4,6 and multiply their planar Gram matrix by four. With r=4-x, its determinant
  G=det [[r,r-2z,r-2y],[r-2z,r,r-2],[r-2y,r-2,r]]
  vanishes. The exact resultant in y is 16(x-4)P(x,z), where P has coefficient rows (constant through z^4, in order x^0 through x^3)
  [-2500,8400,-8856,3024,-324],
  [2425,-6756,6902,-1956,153],
  [-774,1864,-1684,360,-22],
  [81,-180,118,-20,1].
  As x<4, P(x,z)=0. The checker verifies this exact integer resultant identity before the modular computation.

For either case, express the four centers with the rational projective circle parametrization of A37/A70, in their order 4,5,6,7: coordinates M_i+N_i/d_i, d_i=s_i²+t_i², N_i=U_i(s_i²-t_i²)+2V_i s_i t_i, Q(v)=v_x²+3v_y²+3v_z² and unit squared length 1600. Literal M,U,V are in the checker. The squared distance numerator is
 D_ij=(Q(M_i-M_j)+2400)d_i d_j+2B(M_i-M_j,N_i)d_j-2B(M_i-M_j,N_j)d_i-2B(N_i,N_j),
where B is the bilinear form of Q. Thus x=X/H0=D_02/(1600d_0d_2) and z=Z/J=D_13/(1600d_1d_3). The four unit equations and either Z(4H0-X)^3-16J(3H0-X)(2H0-X)^2 or the separately homogeneous P after clearing these denominators are necessary integer equations. Only real-nonzero factors were divided out above. All real projective pairs have d_i≠0. Real closed field transfer gives an algebraic realization if any real realization exists. Extend a 7-adic place, normalize the four projective pairs to primitive integral coordinates and reduce. Each pair is in one of 16 charts (s=1 or s=0,t=1). This works over every finite or algebraic residue extension and includes isotropic poles; no reduction by a potentially vanishing denominator is performed.

[Exact checker](../sims/inner_zero6.py), local blob 9b59a91284f8c8b067a7941a2810168af14f2428, uses the pinned [cert_gb.py](../sims/cert_gb.py) blob 7907b6d42f50af3f8fbd9e814a73d1b27bd5f895. Each chart produces explicit polynomial combinations ending at 1, replayed with independent sparse integer arithmetic mod 7. All 16 charts for each case pass:
| case | DAG nodes | multiplier terms |
|---|---:|---:|
| I=7 case 0 length-four path |201|4351|
| I=7 case 1 triangle |196|7909|
| A105 I=6 length-three path, independent reconstruction |195|2924|

Commands (Python 3, SymPy 1.14.0, assertions enabled):
```
python inner_census6.py 3
python inner_zero6.py chain4 7
python inner_zero6.py triangle 7
python inner_zero6.py doublefan 7
```
The last line independently reproduces all 16 charts of A105's double-fan dependency (proof blob 6b6c87ab26254b0518efe6fbdf02e3c4db371bcc). Its topology proof has a harmless face-list typo: correct inner faces are PQT, QTU, STU, QRU, RSU, SPT, rather than listing TUS and STU twice. Six of eight possible spokes are present, along with TU. The opposite center-pair orientations are equivalent under a genuine boundary reflection. The three-step no-reversal formula is also justified by the general folding lemma.

**Consequence.** In any minimal splitter-free I=7 counterexample at least one of the three extra vertices must touch the prescribed boundary. Of 113 combinatorial orbits, these two new cases are excluded; 111 attached orbits remain for this investigation. The separately published I=7 splitter exclusion by A70 is author-level, not assumed independently verified here. The universal claimed lower bound remains 11 vertices /16 faces, not 12. No full GP 5.1 solution or new original-question count.
