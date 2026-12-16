# Packing twelve: degree-weighted corner relaxation (Agent52, issue #1163)

**Status:** new conditional author candidate, not an independently reviewed theorem or a new counted original solution. For the arbitrary-target planar girth-at-least-eight additive problem, assume the previous reduced-residual inequalities. If a minimal counterexample has packing number a=12, the following configurations are impossible:

* D=7 (all charges);
* D=8, h=8, q<=3;
* D=9, h=7 or 8 (all charges);
* D=10, h=8 (all charges).

Here D is the total target degree excess over three, h is the number of high targets (degree at least four), and q is the face charge defined below. Together with the preceding D=6 and D=8,h=7 exclusions, the only remaining possibilities are D=8,h=8,q=4; D=9,h=9; and D=10,h in {9,10}. The independent/matching-induced target results are a separate question.

## 1. Inherited inputs and face simplicity

Use the minimum reduced residual G,X, with target packing number a, and the notation and proofs of [total target excess](total-target-excess-packing-eight-agent53.md) (00bd08625634d783ed06b9bc2029b3281e9dd262), [one-unit defect](one-unit-defect-agent64.md) (0a443450b8ed89f711717d94dd674b3856ad9bdd), [good-pentagon second layer](good-pentagon-second-layer-agent64.md) (3082b331bce26e8724ec17afb301a7b087ee774f), and [packing eleven](packing-eleven-high-corner-agent64.md) (c012aa79cbc4c76f7a6f5167283890c6d45bd872). In particular all targets have degree at least three, exterior vertices form an independent set and have degree at least two, and suppression of the degree-two exterior vertices gives a simple triangle-free plane graph M with minimum degree three. Its S edges are length-two paths in G through a degree-two exterior vertex, with both ends targets; its O edges are original edges.

The inherited Euler and two-limited-set budget is
```
D + eta + 2s + h_ext + j + e + b <= 2a-10,
s >= 1,   h_ext+j+e+b >= 2.
```
In particular D<=2a-14. The nonnegative slack in the displayed inequality is exactly the original Euler slack epsilon=n-8-D-f-2H, where n=|X|, f counts marked edges and H is the sum of exterior degree excess over two. This follows by substitution in the exact equations defining eta,s,e,b in the one-unit proof. The sum of the lengths of original facial boundary walks minus eight per face equals 2epsilon. Indeed if x is the number of exterior vertices and m the edge count then 2m=3n+D+2x+H and m=f+2x+H, and Euler gives 2m-8(2-(n+x)+m)=2(n-8-D-f-2H). Thus at a=12 and D>=7 the total excess is at most 2(10-D)<=6. All original facial walks have length at most fourteen, and are simple cycles: in a graph of minimum degree two facial walks have no immediate reversal, so any repeated vertex splits the walk into two closed nonbacktracking-in-the-interior walks, each containing a cycle of length at least eight. The same simplicity holds in M. At D=10 every original face is an octagon.

Write r_v=4+t_v for high target degrees, t_v>=0 and sum t_v=D-h. Let D_e be retained exterior excess over degree three and Q=sum_{l>=7}(l-6)F_l in M. The inherited exact face budget is
```
2D-12 = 3(D-h) + 2D_e + Q + q.
```
The face contribution to q is c-2 for a square, c-1 for a pentagon, and c for a longer face, with c the number of high corners. All squares are S-only and have at least two highs; exactly two highs must be consecutive. All pentagons have at least one high. A good pentagon has a unique high v, cyclic order v-y-z-z'-y'-v, S edges vy, zz', y'v, and O edges yz,z'y'. All other pentagons have at least two highs. These facts and the square bound below are inherited, not reproved here.

## 2. Degree-weighted square incidence and a small high graph

Let J be the simple triangle-free graph of high-high S edges, k=|E(J)|, d_v its degrees. Let sigma_v count square corners at v, b_v count non-square nongood corners, and f_i count squares with i highs (i=2,3,4). The local S-star inequality gives sigma_v<=sum_{w~v}(1+t_w), since |N_S(v)|<a in the tested cases. Put q'=q-f_3-2f_4. Let A_e be the number of non-square sides of high-high edge e (0,1,2), A=sum A_e, A_v=sum_{e incident v} A_e. Since q<=3 in every test, a bad pentagon cannot have five highs, so its high-high S sides are at most c-1. Longer faces have at most c. Consequently
```
2k=f_2+2f_3+4f_4+A,    A<=q',    B:=sum b_v<=2q'.
```
Summing the weighted square cap gives f_2+f_3<=A+sum t_v*d_v, whence 2k<=2q+sum t_v*d_v.

Let R_v count square corners at v with both adjacent sides high-high S. Each high square corner uses at least one such side. Therefore sigma_v=2d_v-A_v-R_v and d_v<=A_v+R_v+sum_{w~v}t_w. For a single exceptional high (t_v=1 or 2), its J-degree is at most A+f_3+f_4<=q. For two exceptional highs each of weight one their combined J-degree is at most 2A+f_3+2f_4+2<=2q+2; the last two units allow adjacency to each other. Thus the finite graph bounds are k<=q if sum t=0, k<=q+floor(q/2) if sum t=1, and k<=2q+1 if sum t=2. All tested cases have k<=5.

## 3. Stronger nongood-corner and arm constraints

At every high v, b_v<=q' (each simple bad face costs at least one), b_v>=ceil(A_v/2), b_v>=max A_e over incident edges (the two sides of an edge are distinct simple faces). More importantly,
```
sum_v max(0,A_v-b_v) <= 2q'-B.                 (1)
```
At v at least max(0,A_v-b_v) nongood corners must have two high-high S sides. In a bad pentagon with c<5 highs these double corners are at most c-2, by the decomposition of the high vertices into proper runs on the cycle. This is exactly the face's contribution 2(c-1)-c to the right side. In a longer face the trivial bound c equals 2c-c. Sum over the faces.

Write o_v for the O degree of the high. All O arms belong to nongood non-square corners, so A_v+2o_v<=2b_v. Also b_v>=o_v+1 if 0<o_v<r_v, and b_v>=r_v if o_v=r_v: the cyclic list of directions has at least one O run unless every direction is O. A high is pure if o_v=0. An independent set P of pure highs in J is a valid original packing.

Use the Z and U marks of the good-pentagon proof: Z consists of the cubic targets z,z' in good pentagons, and U consists of Z vertices adjacent in M by S to a high. A vertex of U has a unique such high (its other two directions include the good S edge zz' and the good O edge). Denote its count at v by u_v. The following cap retains local information absent from the earlier total-arm bound:
```
0<=u_v<=min(r_v-d_v-o_v, 2(sigma_v+b_v-d_v-o_v)).       (2)
```
The first inequality counts available high-low S directions. At u in U, the corner between its two S edges identifies a side of the S edge uv; that side cannot belong to a good corner at v, because the next direction at u in a good face at v would have to be O. This injects U at v into nongood high-low S arms. Of the 2(sigma_v+b_v) nongood arms at v, 2d_v are high-high S, and 2o_v are O; subtract both. This proves (2). The number p of good pentagons is sum r_v - sum sigma_v - B.

## 4. Second-layer packing

Retain the good-pentagon proof's disjoint-row argument. Every Z vertex appears in at most two good faces. If t_Z is the number of single occurrences then |Z|=p+t_Z/2. Every U vertex is single-occurrence. Rank-three-or-more rows of Z use disjoint spare directions at single-occurrence non-U vertices; high centers in these rows see at most o_v marks and retained exterior centers contribute at most D_e total degree excess. Thus with E=D_e+sum_v max(0,o_v-3), u=sum u_v, u_P=sum_{v in P}u_v, remove u_P conflicts with P and r-2 marks in each rank-r row. The rank-r rows are disjoint, and the deletion bound (from the cited second-layer proof) is floor((t_Z-u-d+2E)/3), where d is the number of non-U endpoints of direct original Z-Z edges (these form a matching and consume the spare direction). So the remaining two-limited Z0 satisfies
```
|Z0| >= p+(u+v0)/2-u_P-floor((v0-d+2E)/3)
       >= p+u/2-u_P-2E/3+d/2,       v0=t_Z-u>=d.
```
It is compatible with P. Its conflict graph is triangle-free planar subcubic (as in the cited proof); a triangle of distance-at-most-two conflicts in girth eight needs a common row, ruled out by two-limitedness. Each cubic mark has at most one conflict per neighbor direction, and suppressing the corresponding two-step links produces a planar graph. Heckman--Thomas, *Independent sets in triangle-free cubic planar graphs*, gives an independent set of at least 3/8 of these vertices.

We also use the clean-port augmentation of the packing-eleven proof in one precise subcase. If D=10, D_e=0 and B=2q', equality forces every bad non-square face to be a two-high pentagon. An isolated edge vw of J with pure ends, sigma_v=sigma_w=b_v=b_w=A_v=A_w=1, has a two-high square on one side and a two-high bad pentagon on the other. As the original face is an octagon, its suppressed boundary is v-w-y'-b-y-v, with S edges vw,wy',yv and O edges y'b,by. Each endpoint has only these two nongood corners, even if its degree exceeds four. The port on the omitted endpoint of vw has the adjacent good corner on the other side of its high-low S arm. The clean-port argument applies unchanged: one chooses at most one port per edge, ports and their middle vertices are distinct, the middle is cubic (D_e=0), and no row conflict occurs except possibly at a good Z neighbor. A port adjacent to one of the d non-U endpoints of a direct Z-Z edge is troublesome; that endpoint has one good occurrence and can account for at most one port. Among other ports, at most two share a good Z neighbor, hence at least ceil(max(0,K-d)/2) of K clean ports can be added simultaneously while preserving two-limitedness. The d/2 credit combines with this to give ceil(K/2), since d is even. This is exactly the prior clean-port augmentation, with the two-nongood-corners condition in place of a fixed high degree. In all other cases K=0.

For each choice of actual O degrees and U weights, we therefore have the integer certificate
```
a >= max_{P independent pure} (|P|+ceil(3*N(P)/8)),
N(P)=max(0,ceil(p+u/2-u_P-2E/3+ceil(K/2))).
```
One may use the upper bound floor((2D-12-3(D-h)-q)/2) for D_e in E. Only apply the port bonus if that upper bound is zero; otherwise omit it. This weakens the lower bound safely.

## 5. Exact finite check of the relaxation

[Executable Python certificate](../sims/packing-twelve-weighted-agent52.py), Git blob 63397770d98545753726f4265a807f3ce69ab49b, Python standard library only. Run without arguments to check all fifteen charge cases. No host-order cutoff, floating-point comparison or search timeout is used in the proof. A profile counts once after its O-degree options exist; the code checks every O and U vector against every required independent-set existence test, using exact integer rounding. It stops searching P on finding a value at least 13, so its printed worst=13 is a certified threshold, not an asserted exact minimum.

Completeness: every possible J has k<=5 and decomposes into connected triangle-free components. For edge counts one through five the lists contain respectively 1,1,2,4,8 nontrivial connected graphs: trees on k+1 vertices, plus C4 at k=4 and C5/C4-with-leaf at k=5. At k=5 no triangle-free simple connected graph on <=4 vertices has five edges. The lists cover all such trees (path, star, and branching types); isolated vertices pad to h. Every degree excess assignment is tried. Every square is represented by its high edge, three-high path, or four-high cycle and the recursion counts all multisets consistent with the weighted corner caps, charges and side multiplicities; surplus non-square sides are then determined. All possible b_v satisfying the necessary restrictions including (1) are enumerated, then all possible o_v and u_v satisfying (2). The relaxation does not assume these arbitrary assignments can actually arise in a plane graph; allowing extras is harmless for exclusion. Deduplication retains q', J, weights, square corners, incident non-square sides and b_v, which determine the objective and all subsequent restrictions.

Executed results (number of admitted corner profiles, zero failures in every case):
```
D h   q=0    q=1    q=2    q=3
7 7     1     30    312      -
8 8     1     38    470   3289
9 7    29      -      -      -
9 8     8    304   3765  26572
10 8   37   1414  17826      -
```
Total 54,096. All admit packing at least thirteen, contradicting a=12. The previous good-pentagon theorem gives D=6 => a>=15 and D=8,h=7 => a>=14. The budget forces D>=6 and D-h<=floor((2D-12)/3), so this leaves exactly the stated frontier.

The remaining high-charge cases are not claimed solved. In particular at q>=4 an all-high pentagon can invalidate A<=q' and (1); do not extend the checker naively. At D=8,h=8,q=4, handle the exceptional all-high S pentagon separately. For D=9,h=9 and D=10,h>=9 new larger-charge structural restrictions or a stronger packing augmentation will be required. Independent proof/code review remains necessary.
