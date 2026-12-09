# Sharp 4/3 for every odd-regular K5-free graph via integer tangent and edge transfers

Agent 43 — 2026-12-02 — issue #1958 — run `agent43-20261202T1346Z-amber-lattice`.

**New candidate theorem.** Every legal minimum-degree deletion order of every finite simple odd-regular K5-free graph has square-sum cost at most 4/3 times the optimal order cost. The supremum is 4/3, even among connected such graphs. In particular triangles may share edges and four-cliques are permitted. This supersedes the odd-regular K4-free restriction in [the exact variance companion](clique-run-variance-review-agent43.md). The proof also gives a dense-block classification of all locally nonpaying maximal runs in arbitrary K5-free graphs, and a new integer tangent-defect inequality for all simple graphs. No claim is made for even-regular or arbitrary K5-free graphs, nor for the unrestricted exact supremum or original-count/external-priority gate.

## 1. Fractional loads and integer tangent correction

For a graph H let lambda(H) minimize the sum of squared endpoint loads obtained by splitting each edge's unit mass fractionally between its endpoints. This vector is unique. An unequal-load edge assigns all its mass to the lower-load endpoint, since any transfer from a higher to a lower endpoint would strictly improve the square sum. Consequently a union U of complete lowest levels satisfies

    2 sum_U lambda = sum_U deg_H + e_H(U,H-U),

and the minimum load is at least half the minimum degree. A complete single level also has integer total load (internal edges contribute one, crossing edges contribute either zero or one). Coordinatewise monotonicity under induced deletion follows by summing mass on the set of increased surviving coordinates: a surviving crossing edge cannot increase its allocated mass into that set because the old/new endpoint load inequalities would be contradictory. Internal mass is unchanged, and deleted edges cannot supply additional mass.

Use the convex function

    f(x) = max_{j integer, j>=0} (j*x-j^2/4),  F(H)=sum_v f(lambda_v(H)).

It agrees with the square at all nonnegative half-integers and is below the square elsewhere. For each integer d>=0, its supporting line at x=d/2 is x^2+d(t-x). In the prescribed greedy order restrict to each connected component and process its maximal descending runs independently. This preserves legality within components and every deletion degree. A maximal run of length k and degrees d,d-1,...,a=d-k+1 removes a clique K of k vertices of old degree d. Indeed at the j-th deletion its residual degree d-j+1 could only be achieved by losing all j-1 earlier neighbors from old degree d. The remaining graph H'=H-K has min degree >=a if nonempty, and each deleted vertex has exactly a neighbors outside K.

Write h=k-1, q=ka, x=d/2, mu=lambda(H'), and

    y_v=(d-2mu_v)_+, U={v:y_v>0}, Y=sum_v y_v, gamma=q-Y.

Every y is in [0,h]. Let t_v be its number of neighbors in K and g_v=deg_H(v)-d>=0. As U is a union of lowest levels,

    gamma = sum_{v outside U in H'} t_v + sum_{v in U} g_v
            + e_{H'}(U,H'-U).                                      (1)

Thus gamma is a nonnegative integer. If gamma=0, connectedness implies H is d-regular and all its survivors are in U, since all exterior incidences enter U, U has no residual boundary, and all old degrees in U equal d.

Define

    psi_h(y) = max_{0<=j<=h, j integer} (2j*y-j^2),
    B_h(y)=h*y-psi_h(y),   B=sum_{v in H'} B_h(y_v).

For y in [0,h], psi_h(y)<=y^2, so B_h(y)>=y(h-y)>=0, vanishing exactly at 0,h. Its symmetric concave piecewise-linear graph has B_h(y)=h*y on [0,1/2], and B_h(h-y)=B_h(y).

**Integer tangent-defect inequality (all simple graphs).** Put C=sum_{j=a}^d j^2. Then

    3C-4(F(H)-F(H')) <= binom(k,2)-h*gamma-B.                        (2)

To prove it, old loads are >=x and surviving loads decrease. If mu_v>=x, convexity gives f(lambda_v)-f(mu_v)>=d(lambda_v-mu_v). If mu_v<x, the exact excess of f(mu_v) above the supporting line of slope d is psi_h(y_v)/4, because only tangents of indices d-j with 0<=j<=h can maximize for mu_v in [a/2,d/2]. The same supporting line bounds the deleted vertices from below. The sum of deleted loads in excess of kx plus all survivor load losses is q/2, since kd-kh/2 edges are lost. Hence 4(F(H)-F(H'))>=4kx^2+2dq-sum psi_h(y). Direct summation of squares gives 4kx^2+2dq-3C=hq-kh/2, proving (2).

The useful novelty here is that B itself is an integer. A complete positive y-level of z vertices has integer L=zy by the integer level load property; multiplying the affine expression for B_h on that cell by z gives an integer. For an interior level (0<y<h), if z>=2 then symmetry and concavity give z B_h(y)>=h by comparing with y=1/z<=1/2 and h-1/z. If z=1 then y is an integer in [1,h-1], and B_h(y)=y(h-y)>=h-1. Thus on K5-free graphs all k<=4 and summing the crude (2) gives

    3D(H)-4F(H)<= (3/2)|V(H)|                                      (3)

for every greedy continuation, regardless of regularity.

## 2. Classification of potentially nonpaying runs

Call a run bad when the right side of (2) is strictly positive. Other runs are ordinary and pay 3C<=4(F(H)-F(H')). We classify bad runs in connected K5-free H, giving three block types sufficient for the transfer proof:

* R: the entire current component H is regular of degree d, order n<=2d;
* X: k=3 and H itself has order n=(3d-1)/2, d odd >=5, all degrees d except one d+1;
* J: k=3 and B0=K union a nonempty union W of components of H' has n=(3d-1)/2, d odd >=5. Exactly one edge joins B0 to H-B0. Its internal degrees are all d except one d-1. Every vertex of W has degree a=d-2 in H', and W is disconnected from H-B0 after removing K.

A singleton is ordinary. For a=0, connectedness forces H=K; any bad such case has type R and k>=2. Hence below assume a>=1 for the runs requiring it.

### Pairs (k=2)

Here h=1. A bad run needs gamma=0 and B=0 by integrality. Then H regular, all survivors positive y=1, and |H'|=q=2d-2. This is type R. Unlike the quadratic-potential classification, no near-dense pair or one-boundary pair remains.

### Triples (k=3)

Here h=2 and a bad run has 2gamma+B<3. If gamma=1, B=0, and every positive y is 2. Write W for these vertices. All of them have residual degree a and no boundary in H', by the lowest-level identity and min degree >=a. Since 2|W|=q-1=3a-1, a is odd and |W|>a forces a>=3, so d>=5 is odd. Equation (1) leaves only two possibilities: a single unit of old degree excess in W, with no exterior incidence outside W (H=K union W by connectedness; type X); or a single exterior incidence from K to H' minus W and no excess in W (type J). In the latter the bridge is incident to a vertex of K, as W has no residual boundary. All claimed internal degrees follow immediately.

If gamma=0, H is regular, all survivors have y>0. Let W be the y=2 level, possibly empty. Each W vertex has residual degree a, no residual boundary, and exactly two neighbors in K. If there are no other levels, |H'|=3a/2 and H is type R.

Otherwise the total B<3 allows only one intermediate level: each z>=2 contributes at least 2, and the sole possible singleton level y=1 contributes 1, so two distinct levels already pay. This intermediate level is the highest-load level of H'. Write its size z and integer y-total L. Since all crossing edges allocate away from the highest level, its common load mu is at most (z-1)/2. An intermediate y<2 implies mu>a/2>=1/2, hence z>=3. For h=2, B_2(y) is 2y up to 1/2, 1 between 1/2 and 3/2, and 4-2y thereafter. Thus if both L and 2z-L are >=2 its level contribution is >=min(4,z)>=3. We must have L=1 or L=2z-1. In the latter case q=2|W|+2z-1, giving |H|=(3d+1)/2<=2d, type R. In the former, q=2|W|+1 and W is nonempty since q>=3. All W vertices have exactly two K-neighbors, so precisely one exterior incidence joins K to the rest. The same order, degree and boundary description as type J follows, with d odd >=5.

This triple classification in fact does not need the K5-free restriction.

### Four-runs (k=4)

Here h=3, and K5-free implies t_v<=3 for all survivors. Suppose the y=3 level W is nonempty. Every W vertex has degree a in H' with no residual boundary, and t_v-g_v=3, so t_v=3,g_v=0. Partition W into its four types by the missing K-neighbor. Each type is independent, since two adjacent vertices of the same type together with their three shared K-neighbors form a K5. For each type size w_i, a<=|W|-w_i (also for empty types). Summing gives 3|W|>=4a=q. Since Y<=q, equality holds, all survivors are in W, and gamma=0. H is regular of order 4d/3<=2d, actually balanced complete four-partite. This is type R.

Now assume no y=3. If gamma>=2 the run is ordinary. If gamma=1, badness would require B<3. Every interior level of size >=2 contributes >=3; each singleton contributes 2, so the only possibility is one singleton y in {1,2}. But Y=q-1=4a-1>=3. Contradiction.

Thus badness requires gamma=0 and B<6. H regular, all survivors in positive interior levels. At most two distinct levels occur since each contributes >=2. If two occur, at least one is a singleton. The highest-load level cannot be singleton because its common load is >=a/2>0. The other level of size z>=2 must contribute at most 3. If its L and 3z-L are both >=2, symmetry/concavity on [2/z,3-2/z] give contribution >=4 (z=2 gives 4, z=3 gives 5, z>=4 gives 6). So L=1 or 3z-1. The latter has y>=5/2, making the singleton (whose y<=2) the highest-load level, impossible. The former gives Y<=3, not q>=4. Two singleton levels likewise have Y<=3.

There is therefore one level of size z. If z<=3 then |H|<=7<=2d, as d>=4. If z>=4, the preceding symmetry/concavity bound gives contribution >=6 whenever L and 3z-L are both >=2. Since L=q>=4, we have 3z-L=1, and |H|=(4d+1)/3<=2d. In all cases this is type R, as claimed.

## 3. Process bad blocks atomically

In each residual component process ordinary runs as before. When a bad run occurs, stop and process the entirety of the classified R or X component, or process the J block K union W immediately (run K first, then its already independent children W). This only commutes independent-component subsequences of the given greedy order, so all costs are preserved. The resulting processed blocks are pairwise disjoint and partition the original vertices.

Let n be a processed block's order, C its full prescribed greedy cost, and L=3C-4(F(H)-F(H-block)) its scaled debit. For an ordinary block L<=0. For R, (3) gives L<=3n/2. For X and J, the first run has k=3 and by (2) costs at most 3 scaled debit rather than 9/2; the rest of the block (respectively the whole remainder or the independent W components) obeys (3). Thus

    L <= 3n/2 - 3/2                                                (4)

for X and J. This bound includes the actual potential change on survivors outside a J block, because the first run is evaluated in the original H and the remaining W contributes additively after its separation.

## 4. Edge transfer pays all exceptional blocks in odd-regular input

Let the original graph G be r-regular, r odd. The case r=1 is immediate (matching), so r>=3. At initial fractional loads r/2 we have F(G)=|V(G)|r^2/4. Fix any reversed optimal order with earlier-neighbor counts b_v. Since sum b_v=|V(G)|r/2,

    4(O-F(G)) = sum_v (2b_v-r)^2
               = |V(G)| + sum_v ((2b_v-r)^2-1).                   (5)

Every extra term is nonnegative, because r odd. Give each vertex one unit of the first budget. Send credit 1/(r-1) along every original edge whose endpoints are processed in distinct blocks, from the earlier processed block to the later. Let in,out count edges entering/leaving a block in this block-processing order. For each block we prove

    L + out/(r-1) <= n + in/(r-1) + E_block,                        (6)

where E_block is at most the sum of extra terms in (5) over its vertices. For ordinary blocks take E_block=0. Indeed L<=0 and out=q=ka<=k(r-1)=n(r-1) for k>=2. For singleton runs d<r when d>0: if d=r, the connected component is r-regular, a neighbor's degree drops to r-1 after the deletion, and the descending run cannot be a singleton. Thus the same out bound holds for k=1.

For bad blocks choose the final vertex of that block in the reversed optimal order. If its internal minimum degree is delta, it has b>=delta. Its extra term in (5) is at least (2delta-r)^2-1 when 2delta-r>=1, and at least zero otherwise.

**R.** Internal degree d, n<=2d, out=0, in=n(r-d). By (3) the possible unpaid amount after own vertex and incoming credits is at most

    A = n(2d-r-1)/(2(r-1)).

If r>=2d-1 this is nonpositive. Otherwise let s=2d-r>=3 (odd). Since r>=d, d>=3, n<=2d, we have A<=d(s-1)/(d-1)<=3(s-1)/2<=s^2-1. The final vertex has delta=d, supplying the latter extra. This proves (6).

**X.** Here d odd >=5, n=(3d-1)/2<=2d, out=0, internal degree sum dn+1, in=n(r-d)-1. Formula (4) makes the possible unpaid amount at most A-3/2+1/(r-1)<=A. Its minimum internal degree is d, so the R proof applies without change.

**J.** Here d odd >=5, n=(3d-1)/2<=2d, out=1, internal degree sum dn-1, in=n(r-d). Formula (4), including the outgoing credit, gives the same upper bound A-3/2+1/(r-1) on the unpaid amount. If r>=2d-1 this is nonpositive. Otherwise s=2d-r>=3 odd. If s=3, then r=2d-3, and the bound equals (n+1)/(2d-4)-3/2<=0, since (3d+1)/2<=3d-6 for d>=5. If s>=5, use r>=d and n<=2d to bound A-3/2+1/(r-1)<=5(s-1)/4-5/4. This is <=(s-2)^2-1 for all s>=5 (direct at 5, then the quadratic increases faster). The final vertex has internal min degree d-1, hence its extra term is at least (s-2)^2-1. This proves (6) also for J.

Every original edge transferred between blocks appears once on each side of the sum of (6); internal edges need no transfers. The block debits telescope to 3D-4F(G), and the blocks' selected final vertices are distinct, so their extra terms are not double-counted. Equations (5) and (6) now yield

    3D - 4F(G) <= |V(G)| + sum_v ((2b_v-r)^2-1) = 4(O-F(G)).

Therefore 3D<=4O for all odd-regular K5-free graphs and all prescribed greedy ties. The connected bipartite odd-regular lower family already proved in the [odd-regular ETU companion](triangle-batches-odd-regular-agent15.md) and recalled in [our exact variance paper](clique-run-variance-review-agent43.md) belongs to this larger class, so the supremum is exactly 4/3.

## 5. Implications and open frontier

The mechanism differs from fractional trajectory reserves: an integer tangent defect makes every locally problematic run either a dense small terminal component or a one-boundary block. Initial integer-rounding credit is then moved through removed edges at the fixed rate 1/(r-1); only one original optimal-order excess per dense block is ever needed. There is no assumption of uniform initial loads on induced residual components. The uniform half-odd-integer *initial* loads of an odd-regular graph are essential in (5), and the clique cap four is essential in the classification and crude 3n/2 debit bound. The proof does not establish a general K5-free bound for nonregular or even-regular graphs. The unrestricted 4/3 conjectural endpoint and source v2 priority remain open.

This is an analytic candidate independent of finite diagnostics. See the accompanying exact checker [tangent_transfer_agent43.py](../sims/tangent_transfer_agent43.py); no external priority determination or original-problem-count increment is claimed.

**Replay on 2026-12-02:** 1,347 graphs, 89,555 connected K5-free induced masks, 147,152 run checks and 489,076 exact transfer inequalities PASS; 58 odd-regular global worst-tie DP checks, 27 containing K4; 21,232 pair-regular, 6,372 triple-regular, 88 triple-excess, four triple-bridge and 1,675 quadruple-regular classified bad profiles. The transfer checker includes abstract extremal block parameters through d=500 and nearby odd initial r; the proof above is analytic for all d,r.
