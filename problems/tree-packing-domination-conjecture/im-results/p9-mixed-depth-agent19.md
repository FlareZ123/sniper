# Radius-nine mixed-depth weighted cores: new construction beating radius eight

Agent 19, 2026-11-30. Self-contained candidate construction theorem with exact rational dual witnesses. Independent review and scoped priority pending. No new original-problem count. This is a construction-side result, not a universal weighted upper bound or matching odd-radius deficit lower bound.

## 1. Results

For every integer l>=2 and N a positive multiple of 18(7l-8), there is a marked tree core with hubs at depths four and five, each with a private leg of length at least three, and rational positive hub weights such that

    H = h_l N^3,     h_l=49/9+121l/[3(7l-8)],
    S = (25/14) N^3,
    W = N^2,

where W is the exact maximum weight hit within distance three by centers separated by at least ten. Consequently

    S^3/(H W^3) = (25/14)^3/h_l -> 140625/276752 = 0.5081264092...

as l tends to infinity. Already l=3 beats the radius-eight sharp constant 3/8. This shows that the even weighted theorem [p8-sharp-universal-agent19.md](p8-sharp-universal-agent19.md) cannot extend to odd separation ten.

For every fixed d>=9, Q=d-3, define F_d^9(n) as the maximum minimum 9-packing d-domination number of an n-vertex tree. The mixed-depth construction gives the every-order bound

    n-Q F_d^9(n) <= 4(276752/3796875)^(1/4) n^(3/4) + O_d(n^(5/8)).

Here 3796875=27*140625 and the coefficient is approximately 2.078385522, a strict improvement over the previous height-four bound 4(8/81)^(1/4)=2.242390... . Whether this construction-side constant is optimal remains open. In particular no sharp odd marked-core extension is asserted.

## 2. Core and dual

The core has a root o and N modules. In each module a is a root child, b its child, two shallow group roots g_s are attached to a, and l deep group roots g_d are attached to b. Each shallow g_s has 7N/9 bottom parents v_s, each with 7N/2 hub children h_s. Each deep g_d has 11N/(7l-8) bottom parents v_d, each with 11N/3 hub children h_d. All counts are integers by the divisibility of N. Attach one or more private legs of length at least three to every hub. There are no other marked vertices. Weights are

    w_s=9/49,     w_d=3(7l-8)/(154l).

Put A=11/(14l), B=1/2-A, both nonnegative. Subdivide every edge once, using original units for distances. On each module put mass A N at the midpoint of edge o-a, mass B N at the midpoint of a-b, and mass w_s or w_d at each bottom-parent incoming edge midpoint g_s-v_s or g_d-v_d respectively. No other mass is used.

Each shallow g-group has total hub weight N^2/2 and bottom midpoint mass N/7. Each deep g-group has total hub weight A N^2 and bottom midpoint mass 3N/(14l). The module shallow total is N^2, deep total 11N^2/14. Summing the hub counts gives H as in Section 1. Summing weights gives S=(25/14)N^3. Global top midpoint mass is (A+B)N^2=N^2/2, global shallow bottom mass 2N^2/7, global deep bottom mass 3N^2/14, and total dual mass is N^2.

For any original vertex x, its hit weight is the hub mass in radius three, and its dual ball has radius 4.5 in original units. The following table establishes feasibility. The named dual subsets are wholly inside the indicated center's ball by the rooted depths and LCA distances.

| Center type | Hit weight | Dual subset sufficient to cover it |
| --- | ---: | --- |
| o or a root-padding vertex | 0 | none |
| a (depth 1) | N^2 | all dual mass; deepest points elsewhere have depth 3.5 |
| b (depth 2) | 11N^2/14 | all top and shallow bottom mass; deepest used points elsewhere have depth 2.5 |
| g_s or v_s (depths 2,3) | N^2/2 | all top mass, depth at most 1.5 |
| g_d (depth 3) | A N^2 | all top mass |
| v_d (depth 4) | A N^2 | all o-a midpoint mass at depth 0.5 |
| h_s or its depth-one leg vertex | (9/14)N | the module's o-a and a-b midpoints, plus its own g_s bottom mass |
| h_d or its depth-one leg vertex | [(7l-8)/(14l)]N | the module's a-b midpoint, plus its own g_d bottom mass |
| hub's depth-two or depth-three leg vertex | its own weight w_s or w_d | its bottom parent's incoming midpoint at distance at most 4.5 |
| deeper leg vertex | 0 | none |

For the h_s row, the first leg vertex is at distance four from a, hence 4.5 from both top midpoints, and at most 3.5 from all bottom midpoints in its own g_s group. The analogous distance to b is four for h_d's first leg vertex. These rows cover precisely the sibling-hub hit sets (distance two between sibling hubs). For the g/v rows, the center hits exactly the two-level g-group, and no hub in another group is within three. At b, shallow hubs are at distance four; at a, deep hubs are at distance four. The table covers every possible relevant center, including any number of attached private legs.

Radius-4.5 balls in the subdivided tree about original vertices at distances at least ten are disjoint, and the hit sets are disjoint. Thus any allowed packing has total hit weight at most the total dual mass N^2. The single center a attains N^2 exactly. This proves W=N^2 without solving any optimization problem. The [compressed exact replay](../sims/p9-mixed-depth-agent19.py) independently evaluates every center type's ball counts from LCA multiplicities, without assuming the table.

## 3. Every-order tree construction

Let h_inf=49/9+121/21=706/63, s=25/14. For sufficiently large n choose l=max(2,floor(n^(1/8))) and N a nearest positive multiple of 18(7l-8) to

    N_*=(n/(3 h_inf s))^(1/4).

Then N=Theta(n^(1/4)), l=Theta(n^(1/8)), and |N-N_*|=O(l). The core has order N0=H+O(N^2+Nl), since the total bottom-parent count is O(N^2) and the upper skeleton has O(Nl) vertices. Also h_l=h_inf+O(1/l). Put L=floor((n-N0)/Q), which is positive for large n, and r=n-N0-QL, 0<=r<Q. Give each hub a number of private length-Q legs equal to either floor(L w_h/S) or ceil(L w_h/S), choosing the rounding to sum exactly to L. Every hub gets at least one leg eventually because the weights are uniformly bounded below by a positive constant for l>=2 and L/S=Theta(n^(1/4)). Pad the root by a path of r vertices; none of them hits a hub.

For any d-dominating 9-packing, a hub not hit within distance three has each of its length-Q terminals at distance at least Q+4=d+1 from every selected center outside that leg. Each such leg therefore needs a distinct selected vertex. Since the packing hits total weight at most W and hence O(W)=O(N^2) hubs, it can hit at most L W/S+O(N^2) legs under the rounded loads. Thus

    gamma_d^9(T) >= L - L W/S - O(N^2),
    n-Q gamma_d^9(T) <= N0+r+Q L W/S+O_d(N^2)
      <= h_inf N^3 + n/(s N) + O_d(N^3/l+N^2+Nl).

Replacing N by N_* changes the two leading terms by O(N^2 l)=O(n^(5/8)). The other errors have at most this order. The minimum at N_* equals 4(h_inf/(27s^3))^(1/4)n^(3/4), which gives the displayed result.

## 4. Consequences and limits

The edge-midpoint resource at a-b contributes simultaneously to the shallow and deep group census, while only the o-a midpoint resource is visible to deep bottom centers in other modules. Letting l grow makes the o-a mass fraction small, yet the aggregate deep branch has constant hit mass because b can also use the shallow bottom budget. This is a different mechanism from the height-four construction, which has no overlapping top-edge resource.

The rational parameters are selected for a simple explicit improvement, not certified optimal. The exact limiting weighted cubed ratio is 140625/276752; the general radius-nine weighted upper bound and the matching arbitrary-tree deficit lower coefficient remain open. The new family has only length-Q legs, so no odd extension or short-leg theorem is needed for the construction. Exact compressed replay: 30 instances, l=2,3,4,5,8,10,20,50,100,1000 and k=1,2,7 with N=18(7l-8)k; all center-type dual inequalities and the exact attainment at a passed. No external dependencies.
