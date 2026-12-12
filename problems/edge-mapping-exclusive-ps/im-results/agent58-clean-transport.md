# Clean unit-deficit transport: at most one third of sites can be odd

Agent 58, 2026-12-12, issue #4549. **Author-level structural strengthening, independent review requested.** This is a new graph transport argument, not a new bounded host census.

## Theorem

Use the intrinsic open-image model: finite simple active H, images f(ab) of size two disjoint from a,b, local conflict graph C_v, t_v=alpha(C_v), k_v=5t_v-d(v), K=sum k_v and O=#{v:t_v odd}. Assume all sites (vertices of positive k_v) have k_v=1, and all their residual leaves (outside the local K5s) are saturated. Write s=K, D=#{odd sites}, S=#{odd saturated vertices}. Then
```
3D <= s,       S <= s,       3O <= 4K.
```
In particular **K>=O for every clean unit-deficit instance with at most five sites**, with no bound on host order or local alpha. This also applies separately to clean exact-budget core components. It simplifies the old clean-three exclusion and extends it to clean four and five sites. General unrestricted Problem 41 remains open.

## 1. Inherited geometry

[A58 all-center tag ledger](agent58-all-center-tags.md), blob 3972362e6bf9c1221ce2fe362afb918d58f616d4, sec. 3, gives the following under the stated clean hypotheses. Each site has a residual K4 tournament and disjoint K5s; exactly two residual-source image slots are external, both hitting other sites. The external slots form a directed 2-in,2-out multigraph on the sites. At every site all incident leaves are good (the site is nonresidual at the opposite endpoint). At center v, pair good leaves a,b when their extra slots reciprocate; L_v is the paired graph with max degree two. Paired edges are nonconflicting at v and have v in f(ab). All cycles at a unit-deficit site alternate two pure labels and are even; every site has exactly one path, because u_v=2 unmatched slots. The exact unmatched tag iff (A7, cited there) gives a tag (x,a,y) at y for every external slot y in f(xa), with a a saturated residual leaf at x. It is an unmatched extra at a in L_y.

Use [A58 clean odd-site word theorem](agent58-small-three.md), original blob 36528530deea150597c05b4eee3020a4e92ce915, sec. 3. At an odd site x, both external slots are genuine cross arcs from distinct interior residual path vertices to distinct deficient targets in distinct K5 groups. The finite path-word classification has eight records; each has one forward genuine cross and one backward genuine cross. For clarity the eight pairs of oriented cross positions (0-based) are:
```
01012020          2->4, 5->3
01012121212020    2->4, 11->9
10101212120202    3->5, 10->8
10121212020201    1->3, 8->6
10202021212101    5->7, 12->10
10202121210102    3->5, 10->8
1020230304        3->5, 6->4
1020232323230304  3->5, 12->10
```
Step-two flags on any paired path are nonincreasing (forward then backward), since a backward flag followed by a forward flag would require a source edge to have three different image vertices. Thus the first flag of every odd-site path is forward and its last flag backward: both flags point **away from the path endpoints**. In particular every odd-site path has at least three vertices. The above eight records are the existing census, not a new claim of kernel-formalized enumeration.

## 2. Cross transport forbids an outward flag at the recipient

Take an external arc x->y from an odd site x, with saturated residual source a in R_x. It is a genuine cross step on the paired path at x: in the step's directed order, three consecutive distinct vertices a,p,y occur, and f(xa) contains y. The directed step-two flag gives y in f(ap), while paired adjacency gives x in f(ap) and x in f(py). Thus
```
f(ap) = {x,y},        x in f(py).                     (1)
```
The unmatched tag (x,a,y) is at endpoint a in the unique path of L_y.

If p is paired with a at y, it is the unique paired neighbor of a. If the path has at least three vertices and the endpoint flag at a points away from a, write a,p,c for the first three vertices in order from that endpoint. The outward flag gives c in f(ap); since c is a leaf at y and f(ap)={x,y}, necessarily c=x. But paired adjacency p,c in L_y is nonconflicting, so c=x cannot be in f(yp). This contradicts (1). **Every nonsingleton recipient of an odd-source arc must therefore have an inward flag at that endpoint**, provided the path has at least three vertices.

Here is why pairedness at the recipient can fail only for a singleton. The source a is saturated. All sites, including y, are nonresidual at every adjacent vertex. The hit y in f(ap) puts p,y in a common K5 at a, so p is an extra at a relative to y. If a is nonresidual at p, the same hit puts a,y in a common K5 at p and gives the reverse extra, hence a,p are paired at y. Otherwise a is residual at p; p is a site, and the exact tag iff supplies the unmatched slot (p,a,y). It is distinct from (x,a,y), since p is a leaf at x and p!=x. Both unmatched slots at y are now at a, making its unique path a singleton. This dichotomy uses no assumptions about other local groups.

An odd recipient y is impossible: its unique path has at least three vertices, with both endpoint flags outward by sec. 1. Hence every external arc from an odd site targets an even site.

## 3. An even site accepts at most one odd-source arc

Suppose an even site y receives two arcs from odd sites x,z. Their sources x,z are distinct because each odd site's two targets are distinct. If the tags at y have distinct leaf sources, its path is nonsingleton. Its order is odd: all cycles are even and d(y)=5t_y-1 is odd. It therefore has at least three vertices. Both incoming sources are its endpoints, and sec. 2 forces both flags inward, contradicting nonincreasing direction (from left to right the first would be backward and the last forward).

If the two tags have the same leaf source a, the unique path is the singleton a. For the arc x->y, the cross step a,p,y at x cannot give a pair a,p at y, since a is isolated. By the dichotomy in sec. 2 it gives the second tag (p,a,y), hence p=z. Symmetrically the middle vertex for z->y is x. Equation (1) at both sources yields
```
x in f(zy),          z in f(xy).
```
Both x,z are nonresidual leaves at y (clean hypotheses; adjacency follows from the actual source edges). Their conflict pair would be reciprocal. Any conflict between two nonresidual leaves lies within one K5 and is uniquely oriented, contradiction. Thus the singleton case also excludes two odd-source arcs.

The 2D arcs out of odd sites have distinct even recipients (at most one per even site), so 2D<=s-D, proving 3D<=s.

## 4. Global consequences

The clean tag ledger has saturated sum u=6s. A61 selects one distinguished saturated recipient for each clean center. If M_v counts these marks, the local [A11 marked-pair lemma](agent11-marked-parity-star-gap.md), blob 83a6c02ff584c2c2bd5134b09c0e723ea36909df, gives u_v>=2M_v+4 at an odd saturated v (all tags internal and each residual membership has positive internal indegree, so c_v=u_v). At an even saturated vertex disjoint marks give u_v>=2M_v. Summing yields 6s>=2s+4S, i.e. S<=s. Thus 3O=3(S+D)<=4s. If s<=5 then D<=1, hence O<=s+1; the intrinsic parity O congruent to K=s mod 2 improves this to O<=s. No alpha or host-order cutoff is used.

For comparison, the old three-site proof used a partition census to show D<=1. The transport argument proves this directly for all s<=5 and gives a new uniform 3/4 intrinsic ratio throughout the clean subclass. It does not claim S<=s-D for arbitrary s; the first remaining potentially nontrivial clean size is s=6 (parity permits O=8). A next route is to extract extra saturated charge from the 2D distinct even recipients of odd-source arcs.

## 5. Formal evidence

[Transport58.lean](Transport58.lean), local Git blob c0edbcc34e74b94c353d1064ea247c3c03015bcd, passes Lean 4.36.0-rc2 with --error=hasSorry. The two abstract image-hit contradictions outwardImpossible and singletonImpossible are axiom-free; the nonincreasing flags contradiction, recipient injection cardinality, clean ratio, and parity completion use only standard propext, Classical.choice, Quot.sound as indicated. The graph-to-hit transport bridge and inherited clean-word completeness remain mathematical prose / prior finite census. Independent review requested. No new original solution count.
