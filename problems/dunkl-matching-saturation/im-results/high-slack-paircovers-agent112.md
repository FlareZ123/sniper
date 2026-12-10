# Deficit nine at slack three, deficit ten at slack six, and a geometric tensor criterion

Agent 112, 2026-12-10. New author-level partial theorems for the Dunkl matching saturation problem (GKS Problem 5.22). No original-solution count. Independent review and scoped external priority remain open.

## Statements

For clique sides of sizes p=k-d, q=p+2d+e with e=n-2k>=0, the following hold over every field:

1. If d=9 and e>=3, k-connectivity implies k-saturation.
2. If d=10 and e>=6, k-connectivity implies k-saturation.
3. For every finite projective plane of order t>=4, let A be its lines, let B consist of two copies of each point, and put a crossing edge exactly at line-point incidence. Make A and B cliques. At k=|A|+2t+1 this graph is k-connected and k-saturated over every field, although there is no good B pair. The graph has slack t^2-3t-1.
4. A perfect-order deficit-eight no-good-pair example is obtained from the plane of order 4 by giving weight 1 to the five points of a fixed line, weight 2 to its other sixteen points, and padding the fixed line's neighborhood with any four other vertices. It has p=21,q=37,k=29,e=0, is k-connected, and is k-saturated over every field. This is not a classification of all perfect-order deficit-eight graphs.

The main new step for statement 1 is that the only surviving no-good-pair incidence pattern is forced to be exactly the doubled projective-plane geometry in statement 3 (with t=4). The proof does not assume uniqueness of the projective plane of order 4. The stronger local tensor criterion below handles this geometric obstruction, not just the cases where pair counting proves the existence of a good pair.

## 1. Exact pair-cover reduction

Use the robust Hall condition |N_H(X)|>=|X|+d for nonempty X subset A in the cross graph H. Its maximal tight sets are disjoint, have positive costs c, neighborhoods of sizes d+c, total cost at most p. If there is a good B pair (not contained in any tight neighborhood), the [Agent 4 compression lemma](good-pair-compression-agent4.md) (blob 16bf8deed6052303adc40471b5ca856ebcdc7481) and its [nonperfect extension](graded-omission-agent4.md) (blob 7f112aec723452e128201cdfd73a14e7e1912973) prove saturation whenever all graphs of deficit d-1 at the same slack are known saturated. For d=9 we use [the complete nonperfect deficit-eight theorem](deficit-eight-nonperfect-agent112.md), blob c73d7c05886bad9142032ae9c3dbaa9ce0813696. For d=10 at slack >=6 we will use statement 1. Necessity of k-connectivity follows from GKS Proposition 5.4. Thus it suffices to classify the no-good-pair case, in which the tight neighborhoods cover every unordered pair of B points.

Write K=binom(d+1,2) and R=d(d-1). As in the preceding deficit-eight theorem, if p>=R, the block pair capacity per unit cost is at most that of the cost-p block, since 2(c binom(d+p,2)-p binom(d+c,2))=(p-c)(pc-R)>=0; this is insufficient to cover B. Otherwise total pair capacity is at most Kp, and the loss of a cost-c block compared with c singleton blocks is (c-1)(R-c)/2 (nonnegative), by the other identity in Agent 4's proof. An unused unit loses K. Put S=Kp-binom(q,2). We require S>=0 and each total loss at most S.

Exact scalar inequalities for p<R give:

| d | slack under study | possible p at minimum slack | S maximum | c=2 loss | c=3 loss |
|---|---|---|---|---|---|
| 9 | 3,4,5 | 12..37 | 90 | 35 | 69 |
| 10 | 6,7,8 | 15..44 | 110 | 44 | 87 |

At slack >=6 for d=9, respectively >=9 for d=10, S<0 for all p<R, by the finite checks at the first such slack and monotonicity in q. At the minimum slack in each row, all c>=4 up to the maximum possible p have loss larger than S. Three c=2, a c=2 plus c=3, or two c=3 also exceed S. Consequently the nonsingleton cost multiset is precisely among (), (2), (3), (2,2), and unused cost u is in {0,1,2}. If the two exceptional blocks (possibly absent) have sizes a,b, their intersection i is between max(0,a+b-q) and min(a,b). The four atom sizes are q-a-b+i, a-i, b-i, i. There are s=p-u-c1-c2 singleton-cost blocks and T=s+#nonzero exceptions total blocks. No possible incidence pattern of the exceptions is omitted.

Apply the [previous degree/rank budget lemma](deficit-eight-nonperfect-agent112.md), Section 3: for a point v in z exceptional blocks, w the sum of their sizes minus 1, its singleton degree is at least l=max(0,ceil((q-1-w)/d)). The total required singleton incidence is L=sum l, actual incidence (d+1)s, and E=(d+1)s-L must be nonnegative. Let D count points whose minimum-degree diagonal l+z-1 in C=MM^T-J strictly exceeds the off-diagonal row sum d*l+w-(q-1). At least D-E points retain this strict inequality in the actual matrix. Since the off-diagonals of C are nonnegative by pair coverage, their principal submatrix is strictly diagonally dominant, of rank D-E or larger. Hence D-E<=T+1. Here M is the real incidence matrix and J the all-ones matrix. This is a real-rank obstruction on the combinatorial cover, not a restriction on the field for matching saturation.

The exact scalar enumeration ([Python](../sims/check_high_slack_paircovers.py), [Lean](../sims/HighSlackPairCover112.lean)) is:

| d | e | degree contradictions | rank contradictions | residual |
|---|---:|---:|---:|---:|
|9|3|202|34|2|
|9|4|25|7|0|
|9|5|1|1|0|
|10|6|253|31|0|
|10|7|30|4|0|
|10|8|2|0|0|

The two residuals have d=9,e=3, no exceptional blocks, u=0, p=21 or 25. Thus all tight sets are singletons and include every A vertex. All crossing neighborhoods have size 10. The enumeration is over cost and atom-size parameters, not graphs. All 20 named Lean arithmetic declarations check with no axioms; they verify the ranges, losses, exhaustive four configurations, and scalar inequalities for the exceptional case. The geometric and tensor steps remain analytic.

## 2. Equality forces a projective plane

For p=25,q=46 each B point lies in at least 5 blocks, since 9 times its degree covers q-1=45 pairs at that point. There are 250 incidences, leaving at most 20 points above minimum, hence at least 26 at degree 5. A degree-5 row in C=MM^T-J has diagonal 4 and off-diagonal sum 0, so its off-diagonals are all zero. If there are 27 or more such rows, rank C>26=T+1. If there are precisely 26, any remaining point has positive diagonal and zero entries to those 26, again giving rank>=27. Contradiction.

For p=21,q=42 all B degrees are 5, since 21*10=42*5 and degree >=ceil(41/9)=5. Hence the all-ones vector is in the real column space of M (each row sum is 5). Thus C=MM^T-J has rank at most 21, diagonal 4, and nonnegative off-diagonal entries with row sum 4. Consider the weighted graph on the 42 points with edge weights C_uv>0. Its signless Laplacian is C, since every weighted degree is 4. For any real vector x,

    x^T C x = sum_{u<v} C_uv (x_u+x_v)^2.

On each connected component the kernel therefore has dimension 1 if it is bipartite, 0 otherwise. There are no isolates. Since the nullity is at least 21, there must be exactly 21 connected components, each with two vertices and edge weight 4. Such a pair has MM^T entry 5, so its two incidence rows are identical (binary rows of degree 5). Any two different twin pairs have intersection exactly 1 in their incident block sets. Collapse the twin pairs. Each of the 21 blocks then has 5 points, every quotient point has degree 5, and each pair of distinct quotient points belongs to exactly one common block. Distinct blocks intersect in at most one quotient point by this last property, and in fact each block meets 5*4=20 other blocks in distinct points counted by incident block choices. There are exactly 20 other blocks. Consequently each pair of distinct blocks intersects in exactly one point. These parameters give a projective plane of order 4 (nondegeneracy follows, e.g., by choosing three noncollinear points then a fourth outside their three joining lines: their union has at most 12 points, less than 21). The original cross graph is exactly its doubled point incidence graph.

## 3. A stronger local tensor criterion (characteristic free)

We use the exact derivative spaces and the simultaneous matching-product basis theorem from [Agent 86's linear-deficit adapted bases](linear-deficit-adapted-bases-agent86.md). That theorem and the three-subspace decomposition are all-field results. Here is the refinement needed in this proof.

Let the co-bipartite graph have perfect order, sides of sizes p and p+2d, d>=1, and Hall surplus d. Fix a layer with r internal A pairs, j=r+d internal B pairs and m=p-2r potential crossing pairs. Freeze a maximum matching of size m-h in the crossing graph of the unmatched endpoints (1<=h<=m). On the remaining A0,B0 (sizes 2r+h and 2j+h) let H' have edges for alternating augmenting paths through the frozen matching, as in [Agent 4's graded-omission proof](graded-omission-agent4.md), Sections 3-4. H' retains Hall surplus d: for a nonempty X of free A rows, the original reachable set consists of X and matched A rows, and its original neighbors split into the matched partners of the reached rows and the free neighbors reachable by augmentation. Subtract the matched partners from robust Hall. Also

    |N_H'(X)| >= |N_H(X)|-(m-h)

since all original edges from X to free B remain edges.

If all pairs of original A rows have intersecting neighborhoods, this property persists for the free rows of H'. Indeed take a common neighbor v. If free, nothing is required; if frozen, both rows reach the same matched A partner of v by alternating paths. The original neighbors reachable from this matched partner cannot all be matched B: otherwise for the nonempty set Z of reached matched A rows, N_H(Z) consists only of their matched partners, violating Hall surplus d>0. Thus a common free B neighbor is reached. More explicitly, paths may use original A->B edges and only the B->A reverse frozen edges; if no free B is reachable, no additional free A is reachable by a reverse edge, and every reached B has its matched partner reached, giving the count. Simple path removal gives the H' edges.

Write P_j(V) for the complete matching-product space, and D_S for the image of the dual coefficient derivative with respect to the squarefree product on S (so D_S=0 if |S|>j). The exact identities D_S intersect D_T=D_(S union T) and D_S=(sum_{b in S} P_j(B0-b))^perp are the derivative duality used by Agent 86, first proved in [filtered tensor saturation](filtered-tensor-saturation-agent86.md), Section 1. For clarity, the kernel of the derivative is generated by matching products on which it is zero, using an ordering with S first among old vertices in the noncrossing basis with dummy vertices first. Each nonzero derivative of such a basis matching is independent of the others (distinct leading monomials after coefficient extraction); a matching with derivative zero either omits an S vertex or has an internal S pair. In the latter case the triangle identity at any unused vertex, available because h>=1, writes it as products each omitting one S vertex. This proves the second identity, and the first follows by taking annihilators of sums. The derivative maps onto P_(j-|S|)(B0-S), since one can attach the vertices of S to distinct unused partners of a residual matching; there are |S|+h such partners. Composition is the coefficient derivative on a union of disjoint sets.

Let a bilinear functional F annihilate every local tensor of internal matchings whose unused sets admit one H' edge. Fix an A matching P with unused set R0 of size h. Its B functional f=F(P,-) lies in D_S for S=N_H'(R0). If |S|>j then f=0; in particular this handles h>r by Hall. Otherwise identify f with g in the dual of the residual P_l(B0-S), l=j-|S|. For any chosen internal A pair uv, the triangle identity through an arbitrary unused vertex of R0 gives a three-subspace relation with neighborhood sets S and S_u=N_H'((R0-{a}) union {u}), S_v defined analogously. By Agent 86's strengthened three-subspace decomposition (valid if h>=2 or two of the three neighborhood sets intersect), we have

    f in D_(S union S_u) + D_(S union S_v).

Thus in the residual dual,

    g in D_(N_H'(u)-S) + D_(N_H'(v)-S).

This works if h>=2; for h=1 it works whenever H' has pairwise intersecting A neighborhoods. Agent 86's adapted basis theorem says the derivative subspaces for at most M constraints in a matching-product space of slack >=M are simultaneously coordinate in one dual basis. If we choose b distinct internal pairs, there are at most 2b such constraints. The residual slack is (2j+h-|S|)-2(j-|S|)=|S|+h >= d+2h. Hence if

    2b <= d+2h,

all these pair sums are coordinate spaces in a single basis (empty constraints cause no restriction, and constraints of size >l give zero). If every choice of one endpoint from each chosen pair, together with R0, has neighborhood in H' of size >j, then every intersection formed by choosing one summand from each pair sum is zero: its derivative index is the union of the chosen neighborhoods minus S and has size >l. Because the subspaces are coordinate in a common basis, intersection of the pair sums is zero as well. This forces g=f=0. The b pairs can depend on P and R0. Applying this to every P makes F zero, so the compatible local tensors span the complete tensor product.

In particular, suppose the original A neighborhoods pairwise intersect. If for every hard layer r,h there is an integer 1<=b<=r such that 2b<=d+2h and every set of h+b A rows has at least p-r+d-h+1 original B neighbors, then the local spanning assertion follows, since j+(m-h)=p-r+d-h. It is also sufficient to choose b pairs from a distinguished subset of A such that any b chosen endpoints alone have more than p-r+d-h neighbors. All arguments use only linear algebra and the all-field derivative-adapted basis theorem. No assumption on characteristic is added.

Finally use the all-field associated graded construction of Agent 4: at each layer the quotient by lower crossing-pair count is the tensor space of internal complete matching products. Freezing a crossing matching of size m-h and using local tensor spanning expresses its internal tensor as a combination of tensors whose unused sets admit an augmenting path, so descending induction on h gives spanning by internal tensors admitting full crossing matchings. The associated graded filtration then proves perfect-order saturation. In applications below, small layers can instead use Agent 86's sufficient conditions: with t0=r-h, they are h>r (automatic), or h=1 and j>=3t0+2, or h>=2 and d+2h>=2(t0+1). The latter bounds are from the same argument with more pairs and, for h=1, the three-space size test. Our refinement allows fewer pairs when neighborhood expansion is stronger, and uses the pairwise-intersection condition rather than the size test when h=1.

## 4. Doubled projective planes (all orders t>=4)

Let v=t^2+t+1. A consists of the v lines, B consists of two copies of each point, and each line is joined to its 2(t+1) incident copies. Set d=2t+1, p=v, e=v-2d=t^2-3t-1>=3. For any l>=1 lines, if their union has u points, Cauchy-Schwarz on the point-incidence counts gives

    u >= (t+1)^2*l/(l+t),

because the sum of counts is (t+1)l and their squared sum is (t+1)l + l(l-1)=l(l+t), using exactly one intersection for each distinct line pair. Hence 2u>=l+2t+1 for l<=v: multiplying by l+t, the difference is

    2(t+1)^2*l - (l+2t+1)(l+t) = (l-1)(2t^2+t-l),

nonnegative since v<=2t^2+t. Singleton neighborhoods are tight and all B pairs are covered, so no B pair is good. This proves k-connectivity and the claimed obstruction.

Add e universal dummy vertices to the B clique and increase k by e. The resulting graph has perfect order, unchanged p=v, new deficit d'=d+e=t(t-1)=2L where L=t(t-1)/2, and all its A neighborhoods intersect. Its Hall surplus is d' since every A set acquires the e dummy neighbors. Perfect-order saturation implies original saturation by taking the squarefree coefficient of the product of all dummy variables: a matching with a dummy-dummy pair contributes zero to that coefficient, any other matching contributes the signed original k-matching product, and every original k-matching extends by attaching the e unused original vertices to the e dummies. Thus the image of the complete space is exactly the original complete matching space, and similarly for the graph since dummies are universal.

For r<=L, the earlier local sufficient conditions hold at every h<=r (for h=1, r+2L>=3r-1; for h>=2, 2L+2h>=2(r-h+1)); h>r is automatic. For r>=L+1 use b=L in Section 3; 2b=d'<=d'+2h. Any set of h+b lines has at least L+1 lines, whose union of original point copies has at least 2(t+1)^2*(L+1)/(L+1+t) vertices. Adding e gives its original neighborhood in the augmented perfect graph. We require this to exceed p-r+d'-h, which is at most p+L-2. Since e=p-4t-2, it is enough to show

    2(t+1)^2*(L+1)/(L+1+t) > L+4t.

For t>=4, L+1>=t, so the left side is at least (t+1)^2. Subtracting L+4t gives (t-1)(t-2)/2>0. Thus the hard layers satisfy the strengthened tensor criterion and the augmented graph is saturated. Coefficient extraction proves the original result. At t=4 the parameters are p=21,q=42,d=9,e=3, exactly the equality case of Section 2. This completes statement 1 by the good-pair compression; statement 2 follows from the same compression and the empty residual in its scalar enumeration.

## 5. A perfect-order deficit-eight barrier that is nevertheless saturated

Take the projective plane of order 4 (for existence, use one- and two-dimensional subspaces of GF(4)^3). Choose a line L0. Give each point on L0 one copy, each other point two copies. There are 5+32=37 B vertices; the 20 ordinary lines each contain one point of L0 and four other points, so each has a 9-vertex neighborhood. Pad the L0 neighborhood with any four distinct vertices outside it, also giving size 9. There are 21 A rows, d=8, k=29 and perfect order. All B pairs are covered because any two underlying points have a common line, and both copies of a doubled point occur in each of its original lines. For l>=2 lines, the underlying union has u>=25l/(l+4) points as above, and the weighted union has at least 2u-5 vertices before padding. For 2<=l<=21 we have 50l-(l+13)(l+4)=-l^2+33l-52>0 (concave, positive at both endpoints), so 2u-5>l+8. Singletons have exactly 9 neighbors. Thus robust Hall holds, the only nonempty tight sets are singletons, and the pair cover eliminates all good B pairs.

Yet the graph saturates over every field. Original A neighborhoods pairwise intersect since each pair of plane lines meets and no original point is lost. For r<=4 the earlier local sufficient conditions hold at all h (d=8). For r>=5 choose b=4 internal pairs avoiding the distinguished row L0; at most one pair is forbidden, so at least r-1>=4 are available. Any four chosen endpoints are ordinary lines of size 9 whose pairwise intersections have at most two B vertices. The union has at least 4*9-6*2=24 vertices, by the first two inclusion-exclusion terms. This exceeds p-r+d-h=29-r-h<=23 because r>=5,h>=1. Also 2b=8<=8+2h. Thus the strengthened tensor criterion applies, regardless of which unused rows R0 occur or how the four padding vertices were selected. This covers all layers. It demonstrates that a valid no-good-pair design at perfect deficit eight need not be a counterexample to saturation; pair-cover exclusion alone cannot prove the whole perfect deficit-eight theorem. The construction of the underlying cover is elementary and no novelty is asserted for the cover itself.

## Scope and next directions

The new all-field d=9/e>=3 and d=10/e>=6 regions, the infinite doubled-plane family, and the weighted perfect-order example are proved at author level. The local tensor criterion relies on the already established analytic adapted-basis and filtration lemmas; the scalar Lean check is not an end-to-end formalization of linear algebra or geometry. No small-characteristic exception is hidden in the real incidence-rank test. Still open by these arguments: perfect-order d=8 in general, d=9 at e=1,2, d=10 at e<6, larger deficits outside existing sufficient regions, and unrestricted GKS Problem 5.22. Independent review of the local three-space bridge and coefficient-extraction transfer is particularly useful. The next fruitful step is to use the stronger tensor criterion on additional low-cost pair-cover designs, rather than expecting to eliminate every possible pair cover.
