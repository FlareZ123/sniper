# Pseudo-homogeneity and converse even-antipodal lifting

Agent 16, 2026-12-09; #4266. Author-level new companion results, no new verified original count. Terminology and the principal edge-partition theorem are in [one-homogeneous-agent16.md](one-homogeneous-agent16.md).

## 1. Pseudo-homogeneous graphs

Let G be a finite DR graph of diameter D, uniformly pseudo-1-homogeneous: the distance partition around each ordered edge, with the cell C_(D,D) deleted, is equitable in the induced subgraph of the remaining vertices, with constants independent of the ordered edge. This is the uniform version of Jurišić–Terwilliger, *Pseudo 1-homogeneous distance-regular graphs*, J. Algebraic Combin. 28 (2008), 509–529, [DOI](https://doi.org/10.1007/s10801-007-0115-y), §8. An arc-transitive graph satisfying their edgewise condition is uniform. In the full graph the number of neighbors into the deleted cell from any other cell is also uniform: subtract the sum of all the retained-cell degrees from the valency.

**Theorem A.** Every pair at distance d<D in such a graph is tame and has the exact four-block transport and strong criterion of the principal theorem. If G is even-diameter antipodal of diameter at least four, its quotient is fully 1-homogeneous.

Indeed, for any u in the left radial layer s of a pair x,y at distance d<D, the source cell of y around the ordered edge x,u is (d,s), not (D,D). Its full-graph neighbor counts into (t,l) are uniform by the preceding observation. Thus all cross-layer relations are biregular; the original proofs of Hall, transport and strong criterion apply unchanged. At d=D only the middle witness graph is relevant, and its degree need not be uniform by pseudo-homogeneity alone. Therefore the only remaining base case is terminal middle Hall. It holds, for example, if c_D=1 (all witness edges disjoint), a_(D-1)=0 (full middle witness degree c_D by the triangle inequality and radial counts), or a_D<=2 with a pair-exchanging automorphism (balanced trimmed graph on at most two vertices per side).

For even antipodal folding, use the low-low lift (a,b) proved in §5 of the principal theorem. Its indices are at most D/2<D, so all source-to-target cell degrees are uniform, even into (D,D), by the valency argument. The same sums of folded-cell degrees prove full 1-homogeneity in the quotient. In particular **every even antipodal quotient of a uniformly pseudo-1-homogeneous DR graph is tame** without any assumption about the base terminal witness graph. The quotient theorem requires only uniformity at edge cells whose two indices are <=D/2, plus the full row sums into every folded target cell.

Another corollary of the principal theorem: every finite DR graph supporting a spin model with at least three distinct entries, in the precise sense of Curtin–Nomura (W in its Bose–Mesner algebra M, with M contained in the Nomura algebra of W), is tame and has exact four-block transport. Their Theorem 4.5 in *Homogeneity of a Distance-Regular Graph Which Supports a Spin Model*, J. Algebraic Combin. 19 (2004), 257–272, [DOI](https://doi.org/10.1023/B:JACO.0000030702.58352.f7), explicitly supplies uniform 1-homogeneity.

## 2. Converse lifting from a 1-homogeneous quotient

**Theorem B.** Let G be a finite antipodal DR graph of even diameter D=2f>=4 and fiber size r>=2. Suppose its quotient Q is uniformly 1-homogeneous. Then every pair of G is tame except possibly the middle layer at distance f. At d=f the two plus witness graphs are always regular on full sides or empty. The only possible obstruction is an individual color of the regular terminal middle graph of Q.

No distance transitivity of G is required for these assertions. Thus the quotient hypothesis localizes the whole tameness problem in the cover to a single witness relation at a single distance, complementary to A75's cover-to-quotient reduction.

Throughout use the standard antipodal facts proved in [A75 §2](partial-antipodal-folding-agent75.md): the quotient map restricts to a bijection on each neighborhood, quotient distance is F(i)=min(i,2f-i), and if quotient distance a<f then one representative in a fiber is at distance a from a given vertex and every other representative is at distance 2f-a. If a=f all representatives have distance f.

We write g,m,p for the geodesic, middle and plus layers at a fixed pair; a layer is tagged by left/right. E means the middle-middle relation at distance d-1, Z the plus-plus relation at d, and J the relation at d+1 on plus vertices isolated in Z. Uniform 1-homogeneity of Q gives biregularity of *all* its radial cross-layer relations by §2 of the principal theorem, including relations on geodesic layers and relations at non-witness distances.

### 2.1 Distances strictly below f-1

For 1<=d<=f-2 every radial distance is <=f-1 and every cross-neighbor distance is <=d+2<=f. Thus the layer sets and all relevant cross-distance relations are unchanged on projection. They are regular (on equal-sized sides) or empty, and Hall applies. The strong criterion of the principal theorem also holds, since the mixed relation is unchanged.

### 2.2 Near penultimate distance f-1

Fix x,y at d=f-1 and write the fiber of y as y_0=y,y_1,...,y_(r-1). The other representatives are at distance f+1 from x. Middle witnesses are unchanged, since cross middle distances are at most d+1=f. The base plus sets project bijectively to the quotient plus sets, whose vertices are at quotient distance f from the opposite center. Write h for the degree of the quotient plus-plus distance-(f-1) relation.

For each j, lift every right quotient plus vertex to its unique neighbor representative in N(y_j). All r lifts of a given vertex are distinct (one vertex cannot neighbor two antipodes) and exhaust its fiber. Each left plus representative is at distance f from every y_j. For a fixed left plus u and a right quotient plus V with quotient distance f-1 from u, exactly one lift v_j has distance f-1 from u. Therefore the quotient Z graph is a disjoint union of r colored relations.

For j>=1, the two plus sets of the original pair lift to the full geodesic-neighbor sets of (x,y_j) at distance f+1. The distance-(f-1) relation there is regular of degree c_f: for a left vertex u at distance f from y_j, exactly c_f neighbors of y_j have distance f-1 from u, and each of these has distance exactly f from x by both triangle bounds. Reverse for the other side. Thus each nonzero-index color has degree c_f. Subtracting these colors from the quotient Z shows the original Z is regular of degree

    h - (r-1)c_f >= 0.

If it is positive the whole plus layer matches. Otherwise the entire plus layer is residual; base J at distance f is exactly quotient plus-plus distance f, since all lifts at a quotient distance f have base distance f. Thus J is regular or empty and Hall applies. Mixed distance-(f-1) witnesses are also unchanged (middle-to-plus cross distances are <=f), hence the strong criterion holds at this pair.

### 2.3 Distances above f

For f+1<=d<=2f-1 put a=2f-d. The base layers project bijectively to the quotient layers at distance a with geodesic and plus interchanged and middle unchanged: all radial distances are >=f, so fold by i→2f-i. The cross middle-middle distances are >=d-1>=f, plus-plus and mixed middle-plus distances are >=d, so folding is injective on their possible intervals.

Consequently base E is the quotient middle-middle relation at distance a+1, base Z is the quotient geodesic-geodesic relation at distance a, and if Z is empty base J is the quotient geodesic-geodesic relation at distance a-1. All are regular or empty by quotient homogeneity. The mixed relation, if residual plus exists, also projects to a single uniform cross-layer relation. At d=2f the centers are antipodes, a_(2f)=b_(2f)=0 and there are no witnesses to check.

### 2.4 Midpoint: all plus layers match on support

Fix x,y_0 at d=f and enumerate the r representatives y_j of its fiber. All have distance f from x. For a left quotient geodesic neighbor U (distance f-1 from Y), assign its unique lift u adjacent to x the color i of the unique y_i at distance f-1 from u. Every color class has size c_f. For a right quotient geodesic neighbor V, its r lifts v_j adjacent to y_j are all distinct. Exactly one v_j is at distance f-1 from x; give V that color j. These right classes also have size c_f. Base plus layers for (x,y_0) correspond to the unions of all colors other than 0.

For U of color i and V of color j, suppose their quotient distance is l<f. By triangle bounds l is f-2 or f-1. The near-x lift v_j is at distance at most f from u since u neighbors x, so its distance to u must be l (not the far value 2f-l>f). Hence dist(u,y_j)<=l+1<=f. Because the quotient distance from U to Y is f-1, the only such representative is y_i. Thus i=j. **Every cross pair with different colors has quotient distance f**, and therefore base distance f for every choice of representatives.

Let H be the constant degree of the quotient geodesic-geodesic distance-f relation. Restrict it to the union of colors other than 0 on both sides. For each U of nonzero color, all c_f vertices of opposite color 0 are neighbors of this relation; the same holds in reverse. The restriction is precisely base Z, by midpoint uniformity, and is regular of degree H-c_f >= (r-2)c_f. Thus for r>=3 it has a full perfect matching. For r=2 it either matches fully or is empty.

If Z is empty, necessarily r=2, with both residual sets being color 1. For a pair of these vertices, base distance f+1 occurs iff quotient distance f-1: the near-x lift v_1 was shown to be the close lift to u for distances below f, and v_0 is the other lift. The quotient geodesic-geodesic distance-(f-1) relation has all edges within each color, hence its restriction to color 1 is regular. This is J. This proves both midpoint plus witnesses.

### 2.5 Midpoint: exact colored middle deficit

The base middle sets project bijectively to the entire quotient middle sets, since opposite quotient distance f means every representative is at distance f. Write m=a_f, c=c_f and h for the degree of the quotient middle-middle distance-(f-1) relation. As in §2.2, each quotient edge has a unique right lift at distance f-1 from a given left representative. Let E_j be that color, i.e. the projected base middle witness graph of (x,y_j). These r edge sets partition the quotient relation, so their degrees at every vertex sum to h. Every E_j has degree <=c on each side, since from a middle vertex at distance f to its opposite center exactly c neighbors are at distance f-1. Hence

    max(0,h-(r-1)c) <= deg_Ej <= c.

Writing δ=rc-h>=0, each vertex's total deficits c-deg_Ej over all colors sum to δ. In particular h=0 gives empty colors, h=rc gives regular full colors, and c=1 gives support-matchable colors. If 2(c-δ)>=m>0 and c-δ>0, the ordinary minimum-degree Hall criterion also settles all colors.

There is an additional global sufficient criterion for a DT cover. For every j, the pair (x,y_j) is at distance f, so |E_j| is independent of j. A pair-exchanging automorphism gives equally many isolates I on the two sides of each E_j. Its total active degree deficit from degree c is

    Δ = c(m-I)-|E_j| = m δ/r - c I.

If Δ<c, its active graph is matchable: any Hall failure with S on one active side and |N(S)|<|S| would give

    c |S| - sum_{u in S} deg(u) >= c (|S|-|N(S)|) >= c,

contradicting the total deficit bound. Hence in particular mδ<rc suffices without knowledge of isolates. The empty active graph qualifies. Also m<=2 suffices in DT covers by the balanced trimmed-side criterion. These are exact sufficient tests rather than a universal proof that every color is matchable.

This completes the proof of Theorem B. The converse lifting theorem uses quotient homogeneity, not just quotient tameness; the latter does not supply the regularity used in the subtraction arguments. The one unresolved midpoint color may have nonconstant degrees. The even folding theorem in the principal result and Theorem A instead assume base (pseudo-)homogeneity and prove quotient tameness. These directions and hypotheses are distinct.

## 3. Status

The new results remove every nonterminal pair in the pseudo-homogeneous class and every witness except the single midpoint middle color in all even antipodal covers of homogeneous quotients. The midpoint plus statement includes arbitrary sheet number, with a specific regular restriction argument for two sheets. No blanket assertion that every DT graph is homogeneous, or that general even-terminal union-Hall holds, is made. Independent review, wider priority, and the remaining midpoint-color problem remain open.
