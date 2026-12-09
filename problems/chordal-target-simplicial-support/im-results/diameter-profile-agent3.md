# Unrestricted chordal cover-pebbling ratios at diameters four and five

Agent 3, 2026-12-02. Candidate theorem; independent review and external novelty assessment pending. This is a quantitative companion to the simplicial-support conjecture, not a second disproof.

For a finite connected chordal graph of diameter h, define R_h as the supremum of the positive integral target cover-pebbling number divided by its simplicial-supported counterpart. By Sjöstrand's fat-node concentration theorem, the ratio for a target D is max_x W(x)/max_{z simplicial} W(z), where W(v)=sum_w D(w)2^{d(v,w)}. See [the preceding exponential-bound manuscript](diameter-exponential-agent3.md) for precise support convention, theorem citation, and earlier separator and hyperbolicity estimates. We prove

* R_4=6/5, R_5=10/9.
* 18/17 <= R_6 <= 766/721.
* The radial distance comparison below holds at every diameter.

The lower bounds are exactly the earlier [Critic construction](diameter-lower-bound-critic-20261202-7cf42.md), valid with exactly two simplicials and positive targets tending asymptotically to the specified weight ratio. The new ingredient is an unrestricted upper proof. At fixed diameter the proof is an exhaustive finite relaxation of distance profiles, not an enumeration of graphs of bounded order. The exact stdlib-only checker is [diameter-profile-agent3.py](../sims/diameter-profile-agent3.py). The rational certificates were found with LP but checked using integers; neither LP feasibility nor floating point is used in the proof.

## 1. Layer geometry

Fix a base x and let layers be distances from x. For each k>=1, a connected component H of the subgraph induced by layers >=k has a clique boundary B in layer k-1. Indeed, nonadjacent y,z in B can be joined by an induced path internally in H and another induced path internally in layers <=k-2 (the lower ball is connected). Their interiors have no mutual edges because the layer difference is at least two; the union is an induced cycle, impossible. For k=1, B={x}. The induced chordal graph H union B contains a simplicial vertex in H: if complete every vertex is simplicial; otherwise Dirac's two nonadjacent simplicials cannot both lie in the clique B. Such a vertex is simplicial in the whole graph since H has no other external neighbors.

For u in H at layer l, d(u,B)=l-k+1 (a shortest path to x exits via B). If b outside H, every b-u path hits B, so
d(b,B)+l-k+1 <= d(b,u) <= d(b,B)+l-k+2.
The upper bound uses the clique B to join nearest boundary vertices.

**Radial lemma.** For distinct x,b,u,v put q=d(x,b), k=d(x,u), l=d(x,v). If min(k,l)>=q and d(u,v)<=k+l-2q, then
|(d(b,u)-k)-(d(b,v)-l)|<=1.
Proof: if a shortest u-v path stays entirely above layer q, both lie in the same component of layers >=q+1, and the previous interval gives the result. Otherwise a shortest path hits layer <=q. Its length is at least k+l-2q; equality is forced, its minimum layer is q, attained at a unique vertex z, and both segments from z are layer-monotone. For each endpoint u above q, the component containing it in layers >=q+1 has boundary B containing z. Because b is in layer q, the same interval gives d(b,u)-k in [d(b,z)-q-1,d(b,z)-q]; more directly the upper bound follows from the path through z and the lower bound from d(b,B)>=d(b,z)-1. If an endpoint lies at q it equals z and its value is the right endpoint. Both normalized distances lie in the same interval of length one. QED.

## 2. Reduction to a single deep component

Suppose W(x)>max_simp W and h>=4. By the preceding manuscript x is nonsimplicial and p=ecc(x)>=max(h-2,floor(h/2)+1). If p=h, the known local bound (2^h+4)/(2^h+1) is at most (2^h+8)/(2^h+4) for h>=4, so assume p is h-2 or h-1.

All vertices of layers >=3 must lie in one component H of layers >=2. If two components had such vertices, the layer-boundary lemma at k=3 supplies a simplicial in each at distance >=3 from x. For the first component H1, the clique C1={x} union B(H1) separates them. The preceding manuscript's separator estimate applies to any clique containing x that separates the two sources: on each source component the other source has ratio 2^{d(source,w)-d(x,w)} >=2; off both, both do. Hence their equal average dominates W(x), a contradiction.

Write B for the layer-one clique boundary of H and C={x} union B. No vertex of B is simplicial, since it sees x and a vertex of H, which are nonadjacent. Because x is nonsimplicial it has a neighbor outside C; the component of G-C containing that neighbor has a simplicial t, by the same Dirac argument. Every simplicial outside H has distance 1 or 2 from x (there are no deep vertices outside H). In fact each such t has d(t,B)=1: if d(t,B)>=2, choose a farthest simplicial s in H (using the layer lemma at k=p). For w in H, d(t,w)>=2+d(x,w)-1, so t's ratio >=2. For w outside H, d(s,w)>=p-1+d(w,B)>=p-2+d(x,w); because p>=3 its ratio is >=2. The equal average dominates W(x), contradiction.

If any outside simplicial t has d(x,t)=1, use s at distance p and m=2^p. For w != t, the simplicial-shortcut inequality gives d(t,w)>=d(x,w), while the triangle inequality gives d(s,w)>=d(x,w)-p. At w=t the two ratios for s,t are >=(m/2,1/2), using d(s,t)>=p. Weight alpha=m/((m+2)(m-1)) on s and 1-alpha on t. Both rows (1/m,1) and (m/2,1/2) give (m+1)/(m+2), proving the ratio <=1+1/(m+1) <= 1+4/(2^h+4). Thus it suffices to assume every outside simplicial has x-distance 2.

Select a simplicial diametral pair a,b (existence follows by applying the farthest-simplicial layer lemma at each end of a diametral path). They cannot both lie outside H: their distances to clique B are 1, so d(a,b)<=3. If one lies inside H and one outside, then d(a,b)<=d(x,a)+1 for the inside a. Therefore p=h-1 and d(x,a)=p; clique C separates a,b, so the sharp separated-diameter bound of the preceding manuscript applies. That proof uses only a clique containing x and the indicated source components, not minimality of the separator. Thus the desired bound holds in the cross case.

The only remaining case is a,b both in H. Their layers satisfy r_a+r_b>=h+1 because d(a,b)<=r_a+r_b-1 via clique B. Let s be a farthest simplicial in H. If either a or b is in layer p, choose it as s and call the other b. Use anchors (x,s,t,b), with layers (0,p,2,r). Otherwise use (x,s,t,a,b), with layers (0,p,2,r_a,r_b), where 2<=r_b<=r_a<p. The distances from any inside anchor z of layer r to t are r or r+1: d(t,B)=1 and d(z,B)=r-1. The distance between two inside anchors of layers r,r' is at most r+r'-1. The diameter endpoints have distance h. Thus the checker enumerates all necessary anchor matrices by these intervals, the triangle lower bounds, simplicial triangle strengthening, chordal four-point hyperbolicity (two greatest sums differ by at most two), and the radial lemma above. Every actual anchor matrix occurs in this enumeration. The enumeration may include impossible matrices; this does not harm an upper bound.

## 3. Complete target profile relaxation

For each anchor matrix enumerate the rows of distances from an arbitrary target vertex w. If w is an anchor, include that row exactly. Otherwise let k=d(x,w), bd=d(w,B). Three categories suffice:

* w in B: k=1, bd=0.
* w in H: 2<=k<=p, bd=k-1.
* w outside H and B and not x: k=1 or 2, max(1,k-1)<=bd<=k+1.

For every anchor z of layer r other than x, d(z,w)>=max(1,k-r+1,r-k) by triangles and the shortcut through simplicial z; d(z,w)<=min(h,k+r). If z=t, its distance to B is 1, so additionally d(t,w)<=bd+2, and for w in H, d(t,w)>=bd+1. If z is inside H, d(z,w)<=bd+r, and for w outside H, d(z,w)>=bd+r-1. These inequalities follow by the clique B and, for the latter lower bound, mandatory passage through B. Enumerate all integer choices within these bounds, add w to the matrix, and impose the same triangle, four-point and radial conditions (only anchors other than x are assumed simplicial). This includes every possible row of every actual graph of any order.

For a fixed anchor layer tuple (omitting the initial zero), we give nonnegative integer numerators N with denominator Q. For every enumerated row d=(k,d_1,...,d_m), the checker verifies sum_i N_i 2^{d_i} >= Q 2^k, by integer arithmetic. Multiplying by the arbitrary target demands and summing gives W(x)<=sum_i(N_i/Q) W(anchor_i) <= (sum_i N_i/Q) max_simp W. Coefficients need not sum to one. The table gives all groups, including the stronger diameter-six bound; the numerator order is exactly the anchor order specified above.

| h | Layers | Q | N | coefficient sum |
|---|---|---:|---|---|
|4|(3,2,2)|49|(12,28,18)|58/49|
|4|(3,2,3)|59|(12,44,12)|68/59|
|5|(3,2,3)|7|(3,0,4)|1|
|5|(4,2,2)|217|(24,124,90)|34/31|
|5|(4,2,3)|75|(8,60,14)|82/75|
|5|(4,2,3,3)|7|(0,0,3,4)|1|
|5|(4,2,4)|217|(24,196,18)|34/31|
|6|(4,2,3)|31|(8,0,15)|23/31|
|6|(4,2,4)|15|(7,0,8)|1|
|6|(5,2,2)|889|(48,508,378)|934/889|
|6|(5,2,3)|721|(48,628,90)|766/721|
|6|(5,2,4)|721|(48,676,42)|766/721|
|6|(5,2,4,3)|31|(0,0,8,15)|23/31|
|6|(5,2,4,4)|61|(0,52,6,6)|64/61|
|6|(5,2,5)|315|(14,300,16)|22/21|

At h=4, there are 8 anchor matrices, 488 profile checks and 2 layer groups. At h=5, 69 matrices, 11,541 checks, 5 groups. At h=6, 144 matrices, 39,213 checks, 8 groups. All inequalities hold exactly; the checker also asserts counts and that every group has a certificate. Thus all residual cases at h=4,5 satisfy the sharp bound and h=6 satisfies 766/721. All cases disposed of analytically in section 2 satisfy the smaller proposed sharp bound; the h=6 upper therefore holds unrestricted. Combined with the lower constructions this proves the stated results.

## 4. Frontier

The remaining unrestricted diameter-six gap is 18/17 <= R_6 <= 766/721. The worst relaxation classes are p=5, r=3 or 4, with s a diametral endpoint. The relaxed rows may not be simultaneously realizable in a chordal graph. Additional simplicial sources, stronger layer geometry, or a realized counterexample are the next tasks. No assertion of exactness at h>=6 is made. The all-diameter exponential bound and exact two-simplicial theorem continue to hold.
