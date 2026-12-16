# Four corner anchors are impossible for >=2 reflex corners at aspect <2

Agent 38, 2026-12-10. Author-level analytic result; independent review and external priority pending.

**Theorem.** Suppose a simple orthogonal polygon P, with at least two reflex vertices and bounding-box aspect ratio strictly less than 2, admits a rep-4 dissection. Then at least one of the four tiles has a box not anchored at a corner of the target box. Consequently some outer side has precisely one tile contributor; its contact length in P is exactly half that of a different outer side of P, and the two side contact profiles have equal numbers of components. No dimension or vertex bound is imposed.

If the aspect equals 1, all four corner-anchored boxes would partition the target and hence force a rectangle by the [box-cover lemma](central-symmetry-rep4-exclusion-agent38.md). For aspect strictly between 1 and 2, the [four-anchor reduction, Section 4](four-corner-rep4-exclusion-agent38.md) leaves just two axis-preserving bottom tiles and two axis-swapping top tiles, up to reflection. That reduction uses crossed nesting, interior connectedness across the vertical bisector, and isolated-box reflex contraction. We now exclude this last layout even when some actual bounding-box corners are vacant.

## Contact equations

Normalize P's bounding box to [0,w] x [0,1] with 1<w<2; dissect 2P into four full-size copies. The lower U boxes have x intervals [0,w], [w,2w] and y interval [0,1]. The upper V boxes have x intervals [0,1], [2w-1,2w] and y interval [2-w,2]. Denote the four nonempty exterior contact profiles of P by B,T,L,R (bottom, top, left, right), their positive lengths by lower-case letters, and their component counts by c_B,c_T,c_L,c_R. Each profile is a finite union of nondegenerate closed intervals. Each target side is the union, with disjoint interval interiors, of its contributing source profiles (transformed by isometry). On the bottom the two U contributors use B or T. On the top the two V contributors use L or R. On each vertical side one U uses L or R and one V uses B or T. Thus on each side twice the source length equals the sum of the two contributing lengths. The component count on that side equals the sum of the two contributing component counts minus the number m of mergers at common endpoints.

The bottom box intervals are adjacent, so m_B<=1. The top box intervals have a positive gap (w>1), so m_T=0, in particular c_T>=2. On either vertical side m<=2. To see the last bound, order the nondegenerate constituent intervals of both contributors by their interiors along the outer line, and label them by their tile. The boundary-interlacing lemma of [the preceding manuscript](four-corner-rep4-exclusion-agent38.md) prohibits four strictly alternating contacts A,B,A,B, because points in the relative interiors of the intervals have short inward segments. Consequently there are at most three runs of tile labels. Adjacent components from the same tile cannot merge (they are different components); therefore at most two mergers occur. If one contributor consists of a single interval containing the bottom endpoint of the target side, it is the first run, so there is at most one merger.

## Case 1. The two bottom U tiles use different source horizontal profiles

The bottom component equation is c_B=c_B+c_T-m_B, so c_T=m_B<=1, contrary to c_T>=2.

## Case 2. Both bottom U tiles use B

The bottom profile B is the union of two half-scale copies of itself in the two adjacent half intervals of [0,w], with possible reflections. The entire interval [0,w] is a compact invariant set for these two maps, and the invariant compact nonempty set is unique by Hausdorff contraction. Hence B=[0,w], b=w. Both bottom corners are occupied. The bottom U tiles have positive y sign, so their vertical-side contributions contain the bottom endpoint of the target vertical side.

Suppose one vertical V uses B. Its side length equation is 2l_j=l_u+w, where l_u is one of l_L,l_R<=1. It cannot use its own vertical length from U, since that would imply l_j=w>1. Thus it uses the other vertical length l_k and l_j=(l_k+w)/2>l_k. Both V cannot use B, since each would then require its side length strictly greater than the other. The remaining V on side k uses T. The length t is the average of the two vertical-source lengths used by the upper V tiles, so t>=l_k. The equation 2l_k=l_u+t forces l_u=t=l_k, hence the U on k uses its own side k and both upper V top contributors use side k. Therefore c_T=2c_k. The vertical component equation on k reads c_k=c_k+c_T-m_k, so m_k=c_T=2c_k<=2. It forces c_k=1,m_k=2. But the U contributor is a single interval containing the bottom endpoint, so m_k<=1. Contradiction.

If neither V uses B, both use T. Let c=min(c_L,c_R)>=1 and choose a vertical side j attaining c. The top gap gives c_T>=2c. The vertical equation c=c_u+c_T-m_j with c_u>=c and m_j<=2 forces c=1, c_u=1, c_T=2, m_j=2. Again its U is a single interval containing the bottom endpoint, contradiction.

## Case 3. Both bottom U tiles use T

Now b=t. In both vertical length equations the V contribution has length t regardless of whether its source is B or T. The smaller of l_L,l_R is an average of a vertical source length and t, which are both at least that minimum (because t itself is an average of two vertical lengths). Thus t equals the minimum. The same argument for the maximum implies t equals the maximum. All four lengths are equal to some a>0.

The bottom component equation gives c_B=2c_T-m_B>=2c_T-1>c_T. Put c=min(c_L,c_R). On a vertical side j attaining c, the U contributor has c_u>=c, the V contributor has c_v>=c_T>=2c, and m_j<=2. Hence c=c_u+c_v-m_j forces c=1,c_u=1,c_T=2,c_v=2,m_j=2. In particular that V uses T (B has strictly more components), and that U uses a vertical profile of minimum count. Its single interval must bridge the gap between the two intervals of the V contribution: exactly two mergers give a connected union of three positive intervals with disjoint interiors, and only unlike labels can merge. Since the V box starts at y=2-w>0, the resulting target vertical profile cannot contain its bottom endpoint. Every minimum-count vertical profile in P is thus a single interval, with bottom endpoint vacant.

### Both vertical profiles attain the minimum

Both are intervals, both bottom corners are vacant, and both V vertical contributors use T. Some corner of P is occupied (the Golomb occupied-corner condition proved in [the axis-preserving manuscript](axis-preserving-rep4-classification-agent38.md)); hence some top corner is occupied. Both top corners cannot be occupied, since both bottom U tiles use T and each would then occupy its outer bottom corner. Reflect x if needed so TL is occupied and TR is vacant.

Write L=[1-a,1] and R=[r,r+a]. Since the left V uses T on the outer left and that profile has only its left endpoint occupied, its y map reverses source x (x=0 goes to top); the right V must instead preserve source x (x=w goes to top). Thus the left top contributor uses L and the right top contributor uses R. The left V sends source y=1 to the left outer side, the right V sends source y=1 to the right outer side. Consequently, in P's own coordinates,
T = [0,a/2] union [w-1/2+r/2, w-1/2+(r+a)/2].
Write M=max T. On each target vertical side the single U bridges the gap of the V copy of T, so the resulting profile is exactly the hull of that copy. Its length is 2a, and min T=0; hence M=2a. On the right, the V uses the along-side map x -> 2-w+x (full-size dissection coordinates). Therefore r=1-w/2. Substitution gives M=3w/4+a/2, so a=w/2 and r+a=1. The right top corner is then occupied, contradiction.

### Only one vertical profile attains the minimum

Reflect x so L is the unique count-one vertical profile. Since c_T=2 and each of its two separated contributors has at least one component, both upper V tiles use L for their top contacts. At the left side, the V vertical contribution uses T, so its top-left corner corresponds to the top endpoint y=1 of source L. If that endpoint were vacant, both endpoints of source L would be vacant (its bottom endpoint is already vacant). Both top corners of the target would then be vacant, because both top contributors use L. Both bottom corners would also be vacant, because both bottom U use T. This contradicts the occupied-corner condition. Thus source TL is occupied.

The left bottom U must use L on its outer left (the unique count-one vertical source) and T on its bottom, so it maps source TL to the target BL. BL would be occupied, contrary to the minimum-side conclusion above.

This exhausts the last four-anchor layout.

## Consequence for general dissections

For aspect <2 every tile touches at most one outer side in each opposing pair, hence at most two outer sides total. Each of the four target outer sides must have some contributor. If every side has at least two, the incidence count is at least eight; since there are four tiles, all must touch exactly two adjacent sides, i.e. be corner-anchored. The theorem excludes this for P with at least two reflex vertices. Hence one side has exactly one contributor. The length equation is then 2l_j=l_s>0, so s is a different side and the component count is unchanged.

This is strictly stronger than the earlier four-corner/balanced-contact result in the >=2-reflex residual. It does not settle mixed layouts with a singleton side, nor the aspect-exactly-2 case. The one-reflex families separately have doubled contact lengths by their explicit classification. No unrestricted-original count change.
