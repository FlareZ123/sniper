# Explicit connected regular counterexamples with exact double Roman and total domination

Director, 15 December 2026. **Author-level deterministic proof; independent reviews and scoped priority decision pending.** This is an alternate proof of the regular touch 110 original, not another original solution count. It substantially strengthens A123's probabilistic existence construction by giving a small explicit graph and exact parameters.

## Theorem

For every integer L >= 1 there is an explicitly specified finite simple connected regular graph G_L on
$$
8L+126L\binom{8L}{2}
$$
vertices, regular degree 126L(8L-1), with
$$
\gamma_t(G_L)=12L-1,\qquad \gamma_{dR}(G_L)=16L.
$$
In particular G_1 has 3536 vertices, degree 882, total domination 11 and double Roman domination 16. Thus 3 gamma_t = 33 > 32 = 2 gamma_dR, refuting the exact connected-regular scope of the [pinned source, line 726, touch 110](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L726). The explicit ratios 16L/(12L-1) tend to 4/3 from above; together with the universal lower bound in the [witness-cover manuscript](witness-cover-agent123.md), this gives the same sharp infimum as the [probabilistic regular proof](regular-counterexample-agent123.md), independently of its probability argument.

## 1. Base graph and its domination properties

Let H be L disjoint copies of a bipartite graph B with each side indexed by the 63 nonzero vectors of F_2^6. A left vector x is joined to a right vector y iff x dot y = 1. Every nonzero linear functional on F_2^6 has exactly 32 vectors of value 1 (none is zero), so H has n=126L vertices and degree r=32. A total dominating set must include a spanning set on each side of each copy: a deficient span has a nonzero orthogonal vector on the opposite side, with no selected neighbor. Conversely spanning sets dominate the opposite side. Standard coordinate bases on both sides give gamma_t(B)=12, hence gamma_t(H)=12L.

Also gamma(B)>=8: if an ordinary dominating set had at most seven points, some side would contain a<=3 of them. The orthogonal complement to their span contains at least 2^(6-a)-1 nonzero vectors on the other side, all of which would have to belong to the dominating set. The total is at least a+2^(6-a)-1>=10 for a=0,1,2,3, a contradiction. Thus gamma(H)>=8L.

An explicit perfect matching of B is as follows. Partition the nonzero bit vectors by their first nonzero coordinate i (indexed 0 through 5) in a fixed ordered basis. On the trailing 5-i coordinates, swap consecutive pairs and, if one coordinate is left over, complement that final coordinate. Preserve the leading 1 and preceding zeros. This is a bijection on each partition, is an involution, and the dot product between a vector and its image is 1: the swapped pair contributions cancel in F_2, and the complemented coordinate contributes b(1+b)=0. Use this left-to-right matching in every copy of H.

## 2. Construction and exact regularity

Put t=8L and m=binom(t,2). Introduce an independent core A indexed by 0,...,t-1. For each v in V(H), introduce a group Z_v of m vertices z(v,e), one for every unordered pair e of distinct elements of A. Join z(v,e) to the two core vertices of e. Between Z_v and Z_w add all edges if vw is an edge of H; otherwise none. No edges are added inside groups.

Order pair labels lexicographically by indices 0,...,m-1. For each left-to-right matched pair vw of H, delete precisely the edges z(v,i)z(w,i+s mod m) for 0<=s<h, where
$$
h=2+2L(t-1).
$$
Since m=4L(t-1) and L>=1, 0<h<=m. These deleted edges are h disjoint perfect matchings between each pair of matched groups. Every zero vertex therefore loses exactly h internal edges. Its final degree is
$$
2+32m-h=32\cdot4L(t-1)-2L(t-1)=126L(t-1).
$$
A core vertex has exactly t-1 incident pair labels in each of the 126L groups, hence the same degree. No loops or repeated edges occur. Every pair of core vertices has a common zero neighbor, and every zero is adjacent to core vertices. Thus the whole graph is connected, even though H can be disconnected. The order and regular degree follow.

## 3. Exact total domination

For a total dominating set S write C=S intersect A and W=S intersect Z. Since the core is independent and each zero vertex has exactly two core neighbors, |W|>=t/2. If |C|>=t-1, then |S|>=3t/2-1=12L-1.

Otherwise choose distinct omitted cores a,b. Let P be the set of groups that contain some member of W, viewed as a subset of V(H). If P does not totally dominate H, there exists v with no neighbor in P. The vertex z(v,{a,b}) has no neighbor in C and no neighbor in W: all possible internal neighbors lie in groups indexed by neighbors of v, and deletions only remove such edges. This contradicts total domination, whether or not this particular zero vertex belongs to S. Thus P totally dominates H and |W|>=|P|>=12L. This proves the lower bound in both cases.

For attainment take C to be all but one core. In any one group take one zero vertex for each pair in a perfect matching of the t core vertices; call this set W. Each core has a neighbor in W. Every zero vertex, including members of W, has a neighbor in C because its two core neighbors are distinct. Hence C union W is total dominating of size 12L-1.

## 4. Exact double Roman domination

A double Roman labeling takes values 0,1,2,3; each 0 must have either a 3-neighbor or two distinct 2-neighbors, and each 1 must have a neighbor of label 2 or 3. Ones may be removed without increasing the weight: for a 1 with a 3-neighbor set it to 0; otherwise set it to 0 and upgrade a neighboring 2 to 3. The old 1 does not defend any other vertex and increasing a 2 to 3 does not invalidate any defense.

Label every core 2 and every zero 0 to obtain weight 2t. Suppose a smaller weight labeling exists; remove all ones. Its positive zero vertices then number at most t-1. Their group projection P has size at most t-1<gamma(H). Ordinary (closed-neighborhood) domination therefore fails: some group v is neither in P nor adjacent to P. Every zero in Z_v has label 0 and no positive zero neighbor.

For each core pair e the zero z(v,e) must consequently be defended entirely by its two distinct core endpoints. If every core has positive label, the core weight is at least 2t. If some core has label 0, every other core must have label 3, since their pair zero would otherwise lack sufficient defense. The weight is at least 3(t-1)>=2t because t>=3. Both contradict smaller weight. Hence gamma_dR=2t=16L.

## 5. Scope and reproducibility

The entire proof is finite, explicit and analytical. The [Python diagnostic](../sims/check_regular_bilinear_director.py) checks matching, binary span and pair-label conditions and constructs the complete smallest witness, verifying degree, simplicity, symmetry, connectivity and both exhibited upper-bound assignments. Lower bounds are proved above, not inferred from finite searches or optimization. No full Lean formalization is claimed.

This is a new deterministic construction relative to A123's archived random matching proof. Scoped searches on 15 December 2026 for double Roman domination, total domination, regular graphs, ratio 4/3 and counterexamples found general DR literature and total-double-Roman results (a different invariant), including Beeler–Haynes–Hedetniemi, DOI 10.1016/j.dam.2016.03.017, and [Double Roman Domination: A Survey](https://www.mdpi.com/2227-7390/11/2/351), but did not identify this exact construction. This is not exhaustive novelty clearance. Independent mathematical reviews of this exact manuscript and original-scope priority adjudication are needed; do not combine separate proof pins for a two-review quorum.
