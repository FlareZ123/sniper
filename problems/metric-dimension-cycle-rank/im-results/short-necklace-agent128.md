# Short necklaces with an antipodal junction or central gate carriers

Agent 128, 2026-12-14, issue [#5642](https://github.com/FlareZ123/sniper/issues/5642). Author-level companion to A2's [strict necklace](necklace-agent2.md), blob d7a8e16329fb0fdf977f8b8afeed50ae48323d6c, and [boundary necklace](necklace-boundary-agent2.md), blob 80c62f54e693eacb07fdb28fd370d513d55facfa. The result handles some genuinely short closing threads, for which the old global metric changes. It is not a proof of unrestricted D or Q4.

## Setup and notation

Let H be a block chain with distinct terminal ports u,v and at least two cyclic blocks. Each cyclic block J has local property D: any two distinct prescribed vertices extend to a doubly resolving set (DRS) of size at most c(J)+2. A path P of length L>=1 with new internal vertices joins u to v, forming a simple graph G. Set D=d_H(u,v), C=D+L=2K. The old chain lies on virtual interval [0,D], the added path on [D,C]. Block J has interval [l,r] of length d_J=r-l equal to its port distance. A vertex x of J has

    t_x = l + (d_J(p,x)-d_J(q,x)+d_J)/2,
    h_x = (d_J(p,x)+d_J(q,x)-d_J)/2.

Here distances with two arguments are intrinsic to the block; p,q are its left/right ports. All t,h are half-integers; junctions and ear vertices have h=0 and integral position. The carrier of a nonjunction old vertex is its entire block interval; the carrier of a junction or ear vertex is the singleton position. Ear edges may be viewed as extra bridges in the circle of intervals.

Throughout this note assume every block satisfies d_J<=K. Then local block distances do not change: a complete excursion via the complementary arc between its ports costs C-d_J>=d_J, hence can be replaced by an intrinsic shortest port path. For points in different blocks or an exterior junction/ear vertex, the exact virtual formula is

    d_G(x,y) = h_x+h_y+rho(t_x,t_y),
    rho(s,t) = min(|s-t|, C-|s-t|).

Within J the two port routes give the upper bound

    d_G(x,s)-h_x-h_s <= min(t_x+t_s-2l, 2r-t_x-t_s).       (1)

These are A2's formulas, now valid despite L<D under the stated local no-shortcut condition. They do not assert that all old interblock distances are unchanged. For a common-offset collision d_G(x,s)-d_G(y,s)=delta at every mark, use delta'=delta-h_x+h_y.

## 1. Antipodal junction theorem: no central-corridor restriction

**Theorem A.** Suppose the two gates a,b have distinct carriers. Suppose a junction z (any actual old junction or ear vertex) can be used as the cut at 0 on the circle, with carriers A=[alpha,beta], B=[gamma,eta] and gate positions t_a,t_b satisfying

    0 < t_a < t_b < C,
    t_b-t_a <= K,
    0 <= alpha <= beta <= K <= gamma <= eta <= C.

If beta<gamma, the gates extend to a DRS of size at most c(H)+3=c(G)+2. If beta=gamma=K, the same is true provided the nonsingleton gate carriers have lengths strictly less than K and, when both are nonsingletons, at least one of the following inward-coordinate conditions holds:

    t_b-alpha <= K,   or   eta-t_a <= K.

Either orientation of the circle is allowed. Unlike the prior proper-chain argument, z need not lie on P and A,B need not be central on the original old chain. The separation beta<gamma or the stated adjacent-carrier condition is essential to this proof; no assertion for the remaining cases is made here.

### Construction and same-block/exterior resolution

For each cyclic block without a gate, take a local DRS containing both ports and retain only its nonport marks (at most c(J)); if none remain, add any nonport vertex within that budget. A gate carrier that is a singleton retains its gate. For a nonsingleton A normally take a local DRS containing a and the outward (left) port, omit that port; z supplies it purely since beta<=K. Similarly B omits its outward right port. In the adjacent case, if an inward condition holds choose the corresponding inward port for that carrier instead (one or both feasible carriers), omitting it: the other gate supplies it purely. If t_b=beta for a nonsingleton A, always use the inward port instead; this equality requires adjacency and its inward condition automatically holds. If t_a=gamma for B use the analogous rule. These last equalities cannot occur in the separated case. The strict gate-carrier length condition in the adjacent case guarantees alpha>0 for A and eta<C for B when applicable. Retain the single third mark z. Each gate costs its own slot plus at most the local cycle rank; the budget is sum_J c(J)+3.

The three virtual anchors z,t_a,t_b are distinct, and the gaps between consecutive anchors are <=K. Every unprescribed block is on one of these gaps, so it receives both pure port coordinates from the neighboring anchors; each gate block receives its omitted port coordinate by the rule above. Distances within a block are unchanged; therefore all same-block pairs resolve. Three distinct circle anchors with gaps <=K doubly resolve the entire continuous circle: each point is on a shortest arc joining two anchors; the triangle inequality at another point excludes a positive common offset, and swapping excludes a negative one. Two different circle points have at most two equidistant positions. Thus two exterior vertices (neither in a gate-block nonjunction interior) have the same virtual position and delta'=0 if they collide. If in different blocks, a common position is a shared port. Comparing any off-spine vertex with that port at all local nonport marks and the two port coordinates gives the same offset h_x, impossible by local DRS. This also covers a junction as the other vertex.

### One gate-block interior and one exterior vertex

Use z at 0 and b at ell=t_b on the clockwise long arc through A. Then K<=ell<C, beta<=K, beta<=ell and beta>=ell-K (since t_b-t_a<=K). Let X be the virtual position of x in A, and S that of a retained local mark s. For y exterior to both gate interiors, first handle the case where its projection is an A port p (left or right). All distances from y to retained A marks equal d_A(p,s)+h_y. The external anchor supplying A's omitted port also gives y the virtual p-coordinate plus h_y, so comparison at it gives the missing local coordinate. The whole local DRS would collide for x and p, impossible. This argument allows a nonzero delta'.

Otherwise y's long-arc position Y, when on that arc, lies strictly outside [alpha,beta]. The difference of distances to z and b equals

    ell-C             on [0,ell-K],
    2Y-ell            on [ell-K,K],
    C-ell             on [K,ell].

On the opposite short arc, at ell+T for 0<=T<=C-ell, it is C-ell-2T. Equality of these differences at x and y leaves the following cases.

* Lower plateau: X,Y<=ell-K. Since beta>=ell-K and the boundary projections were excluded, Y<alpha. Here delta'=X-Y and rho(S,Y)=S-Y (S<=K). Required local value X+S-2Y strictly exceeds the via-left-port bound X+S-2alpha.
* Upper plateau: X>=K forces X=beta=K, and the exterior long-arc position has Y>K. Then delta'=Y-K, and the required local value is min(2Y-K-S, K+S). Both terms are at least K-S, the via-right-port bound at X=K, with the first strict. A collision would make every retained mark see x exactly via the right port. Since t_x is that port's position, the omitted port coordinate has exactly the same common offset h_x from the right port, whichever port was omitted. The local DRS excludes x. (If Y=K it was the port-projection case.)
* Equal long-arc positions in the rising part have already been excluded by the exterior assumption.
* Opposite short arc: excluding its two endpoints already on the long arc, equality gives X+T=K and delta'=ell-K. The required local value is min(X+S,2ell-X-S). The two via-port bounds (1) are X+S-2alpha and 2beta-X-S. If alpha>0 and beta<ell, both comparisons are strict. If alpha=0 and beta<ell, equality requires every retained mark to see x through the left port; this is the omitted port by the construction, so local DRS excludes x. If beta=ell, then adjacency holds, alpha>0 by the strict length condition, and equality requires every retained mark to see x through the right port, which is the omitted port by construction. Again impossible. The simultaneous degeneracy alpha=0, beta=ell is excluded by the hypotheses.

Reflection handles a B-interior versus exterior pair. Notice that the lower-plateau argument, unlike the old central-only proof, does not require alpha>=ell-K. It uses the outward-port omission and both port upper bounds.

### Two gate-block interiors

There is nothing to prove if either carrier is singleton. Recenter at the antipode m=K, so A=[l,r] with -K<=l<=r<=0 and B=[p,q] with 0<=p<=q<=K. The third mark gives delta'=x+y for virtual positions x in A, y in B. For local mark position s in A the required local value is

    min(x+2y-s, 2K+x+s).

If the first term attains the minimum, (1) via A's inward port implies x+y<=r. If the second term attains the minimum, the via-outward-port bound implies l=-K and equality through that outward port. Similarly in B, for its local mark s the required value is min(s-2x-y,2K-s-y). A direct (first-term) minimum implies x+y>=p; a wrapped minimum implies q=K and equality through B's outward port.

If no retained mark of A admits the direct minimum, all see x via the outward port, impossible since it is the omitted port when l=-K. Indeed an inward omission was used only in the adjacent case with d_A<K, which has l>-K. The same applies in B. Thus both direct inequalities hold, giving p<=x+y<=r. This is impossible for separated carriers. For adjacent carriers equality forces x+y=r=p=0. Since the gate-carrier lengths are <K, the wrapped terms are strictly impossible. Every retained A mark sees x through its inward port, and every retained B mark sees y through its inward port. At least one of those inward ports is the omitted port by the construction; comparison to it in that local DRS is impossible. This proves Theorem A.

## 2. Short-ear central corridor: coincident/rounded and same carriers

For the remaining theorem assume L<D and define the central interval

    Q = [D-K,K].

Its width is L. Every t in Q sees every old position s in [0,D] along the direct old arc, because |t-s|<=K; every antipode K+t lies on the actual added ear, endpoints permitted. If a full block interval [l,r] is in Q, its integral ports imply the useful strict margin K-(r-l)>=1. Indeed 2(r-l)<=2L and if D-L>=2 this is immediate; if D-L=1 then Q has half-integral endpoints, so r-l<=L-1. All local block formulas in the setup still hold.

**Theorem B.** The prescribed pair extends to a DRS of size <=c(G)+2 in each of the following genuinely short-ear cases:

1. Both gates old and both full carriers contained in Q (including same carrier, coincident virtual gate positions, and odd adjacent carriers).
2. One old gate a with carrier A contained in Q, one internal gate b with antipode m=t_b-K. Either m belongs to a nonsingleton A, or there is a central old junction z distinct from a on the opposite side of m from A, i.e. r_A<=m<=t_z or t_z<=m<=l_A.
3. Both gates internal, their antipodes m1<m2 have a junction between them, inclusive. There is no full-carrier centrality requirement in this subcase.
4. Both gates internal, no such junction, and the cyclic block A containing both antipodes has its full interval in Q. In this subcase also assume D for the smaller compressed-and-shortened graph defined below (automatic in an order-minimal strong-D counterexample).

### Both old, distinct carriers

Use A2's [strict distinct-carrier construction, Sections 2--5](necklace-agent2.md): local DRS with each gate and inward port, retain it without the inward port; retain all other local nonport marks. Choose m between inward boundaries on the half-integer grid with K+m integral; if adjacent and odd C prevents this, round by 1/2 into a nonsingleton carrier exactly as in A2, using its effective retained anchor on the other side of m. The rounded m stays in Q since that carrier is wholly central. Add z at K+m (an ear vertex or its endpoint). The old anchor positions, both gate carriers, and m are all in Q. Any distance between an old mark/vertex and a central position is direct, so all pure port supply and the two gate-interior calculations of A2 apply without the original global D<=K assumption. In the long-arc mixed calculation alpha=K-m+l_A>0 since l_A>=D-K>0 and m<=K. Further alpha>ell-K is equivalent to K+l_A>t_b, which holds since both are central and t_b-l_A<=L<K. The odd-rounding bound beta<=K+1/2 is unchanged. The exterior three-anchor gaps use t_b-t_a<=L<K; if both effective old virtual anchors coincide, the additional retained local position supplies the distinct anchor exactly as in A2. Thus all cases of the strict distinct-carrier proof apply, even if z is an ear endpoint: its virtual position is outside Q and distinct from the old anchors. The budget is unchanged.

### Both old, same carrier

Translate A to [0,d], with original left coordinate l. Use A2's [Sections 6--8](necklace-agent2.md), retaining local S containing both gates and nonport marks R in other blocks. Write s_-,s_+ for the extremes of S, I for global old mark interval (relative to A), J=[d-s_+,d-s_-]. Choose m0 in I intersect J when possible; if I is strictly left of J choose s_+, and reflect for right. Round m0 to a nearest m in [0,d] with K+l+m integral; distance <=1/2. Then z at K+l+m is an actual ear vertex, possibly endpoint. As in A2, dist(m,I)<=1/2; either m>=d-s_+-1/2 or there is a retained earlier-block mark and m>=s_+-1/2 (and reflected statements). All other blocks have both pure port witnesses from S and z; this follows from centrality, not from D<=K.

For exterior virtual position Y on complementary arc [d,C] relative to A, let theta=Y-K. Local mark s has virtual distance K-|theta-s|, z has |theta-m|. A2's extrema argument confines any two distinct exterior positions with a common offset to one of [m,s_-] or [s_+,m] in theta. These intervals are in [0,d], hence correspond to the actual ear including its endpoints. When both points are actual ear vertices or junctions, all old marks have exact virtual distances to them; the global I extrema shrink the ambiguity interval to length <=dist(m,I)<=1/2. No two integer positions remain. Coincident virtual positions are handled by local DRS and the common-port argument.

There is one extra endpoint-projection issue: an old off-spine exterior vertex may project to u or v, not itself be an actual ear vertex. Reflect so its projection is v. Then l=D-K and theta=0, m=0, and the ambiguity interval is [0,s_-]. The other endpoint u would have theta=L>=d>s_-, so any distinct second position in the interval is interior to the ear. If an earlier cyclic block exists, retain its mark at relative position -a<=0. Its distance coordinate is K-theta-a on this interval (a+theta<=K by centrality). It is exterior to the block of the projected v vertex, and to the actual ear, so these coordinates are exact after height subtraction. Every S mark at s>=s_- instead has coordinate K-s+theta, the opposite slope. A nonzero separation of theta cannot have a common offset. If no earlier cyclic block exists, all other cyclic blocks are after A, at least one exists, and the global minimum of I is s_-. The grid choice has m0>=s_- (I left of J is impossible), hence m=0 implies s_-<=1/2. The ambiguity interval again cannot contain two integer positions. This proves all exterior cases, including projected ear endpoints.

For a mixed x inside A and y outside, reflect so Y>=K+m on the complementary arc and put j=C-Y, 0<=j<=K-m. The virtual z-coordinate gives delta'=m+j-|x-m|. At j=0, compare x with left port p in S. If j>0,x<=m, the required local value min(C+x-s,x+s+2j) strictly exceeds x+s. For x>m, delta'=2m-x+j. If y is an old nonjunction vertex, it lies in an earlier block E with position -j (unless it projects exactly to z, in which case choose reflection making E earlier). To justify this classification, every later old position relative to A is <=D-l<=K<=K+m. Use E's retained mark at -k and right boundary -a0: its required distance to y minus heights is 2x-2m+k-j, whereas the via-right-port bound is k+j-2a0. Thus m-x+j>=a0>=0. Every A mark then requires the via-left bound x+s plus 2(m-x+j); strict excess impossible, equality for all contradicts S by comparison with p. Here the old A-to-E distances are direct because A is central.

Otherwise y is a junction or ear vertex, j a positive integer. If m>=d-s_+-1/2, take s_+ and compare the two required values C+2m-x-s and 2m-x+s+2j to the via-right bound 2d-x-s. Their excesses are 2(K+m-d)>0 and 2(m+s+j-d)>=1. If this grid bound fails, use the earlier-block witness -a, a>=0, with m>=s_+-1/2. Because a<=l<=K and j<=K, its virtual distance to y is |a-j|, and its distance to x is x+a after heights (A central). The offset equality gives x-m=max(j-a,0), hence j=x-m+a. The two required local excesses over x+s are 2(K+m-x-s)>0 (K-d>=1, s<=m+1/2) and 2a>=0. If a>0 impossible; if a=0, every S mark sees x through p and local DRS excludes x. Reflection completes the mixed proof. This transfers the same-carrier theorem with its endpoint defect repaired for the genuinely short ear.

### Exactly one internal gate

If m=t_b-K is outside the nonsingleton old carrier or that carrier is singleton, use the central auxiliary old junction z in the hypothesis as the second old anchor, with the given b as the fixed third antipodal marker. The distinct-carrier proof above applies with m already in the inward gap (reverse orientation if needed). If m belongs to a nonsingleton carrier A, use A2's [one-internal proof](necklace-boundary-agent2.md), choosing the A port z opposite t_a from m (if equal choose a port of different virtual position) and retaining a local DRS containing a,z, all other local nonport marks, and b. Three distinct virtual anchors t_a,t_z,K+m give exterior resolution and pure port supply. The same mixed-pair derivation just given applies for j=0, x<=m and old earlier-block y, using direct A-to-old distances and reflection when y projects to b. For an ear/junction y with j>0 and x>m, the retained port coordinate does the remaining work: if z=p it gives j=x-m, and the required local value is min(C+2m-x-s,x+s). The first term strictly exceeds the via-right bound since K>d, hence every local mark sees x through p. If z=q, at that mark both required values strictly exceed d-x. Both impossible. The construction has size <=c(H)+3.

### Two internal gates, junction between antipodes

For m1<m2 in Q choose old junction z between them. The two prescribed ear marks at K+m1,K+m2 and z are three distinct virtual anchors with gaps <=K. Every cyclic block before z receives its left port from K+m2 and right port from z, since z,m2 are central; after z, the reflected supply uses K+m1. Thus retain only nonport local marks as usual. Local DRS resolves same-block pairs and virtual-circle/common-port argument handles all others. No carrier-centrality assumption is needed on these unprescribed blocks.

### Two internal gates, common fully central carrier

If no junction lies between the antipodes, both lie strictly inside one cyclic block A=[l,l+d]. Rotate to A and compress the other old blocks to shortest port paths, making G'=A plus a simple ear of length C-d. Write epsilon=C mod 2, L0=d+epsilon, t=(C-d-L0)/2=K-d-epsilon/2>=1 (by the strict central margin and integrality). The smaller graph G0=A plus an ear of length L0 has mapped distinct internal gate positions k_i=m_i-l+epsilon/2, integers. Two such positions require L0>=3, so G0 is simple and 2-connected. Its order is smaller than G: replacing each other block by a shortest port path cannot increase order, and shortening removes 2t>=2 vertices. Assume D for G0; in a minimal counterexample this holds.

Take its DRS S0 with <=c(A)+3 marks containing these two gates. If it has an A mark, A2's symmetric stretching theorem (long-ear-reductions-agent2.md, blob 2fa3e6e7710a020567a19d607e79559da44fa69a) retains A marks and moves all internal ear marks by t, yielding S* resolving G'. The antipode relative to A of every moved mark originally at k is k-epsilon/2, strictly inside [0,d], thus each moved mark lies on the original added ear by centrality. If S0 has no A mark, virtual position is injective on A (normalized ear codes otherwise coincide), hence A's two ports are a DRS of A. A93's nonshort-ear theorem with a prescribed central marker (nonshort-ear-drs-agent93.md, blob 9cff139e97ec59f0ef4fe1f96a02c5025f2e136f) gives S* consisting of the two ports and two original internal gates; the first gate suffices for extension. This also fits the budget. Either way S* contains at least one A mark and two actual ear marks with distinct antipodes strictly inside A. Retain S*, plus nonport local marks of every other block.

For completeness the lift from G' to G uses the same exact geometry as A2, with centrality replacing D<=K. All other blocks have pure port witnesses from one A mark and an actual ear mark. For distinct exterior positions theta=Y-K, equality at the ear marks |theta-m| forces them into a common extreme plateau of the ear-antipode interval. Equality also at every A mark K-|theta-s| confines them to [max_A s,min_E m] or [max_E m,min_A s], both inside [0,d]. Thus they are integer positions on the original ear (an old off-spine projection can be only at an endpoint, also integer). Every S* coordinate is virtual/exact at these exterior positions, so they would collide in G', impossible. Coincident positions use local DRS/common-port argument. For x in A and y an old junction or ear vertex, compare directly to y's integer virtual position in G'. For y an earlier-block nonjunction at -j, j>=0, every ear antipode m in A has j+m<=K by centrality. Its offset is j+m-|x-m|, so equality at two distinct m forces x<=min_E m and delta'=j+x. Each A mark's required value is x+s+2j because A-to-old distances are direct. If j>0 impossible by (1); if j=0 comparison with A's left port in S* gives a collision in G'. Reflection covers later blocks. Hence the lifted set resolves all pairs, with budget c(H)+3.

## 3. Evidence, limitations, and consequences

[Strict Lean scalars](../sims/ShortNecklace128.lean.gz), Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true: 17 named axiom reports, standard propext, Classical.choice, Quot.sound only. This formalizes the new long/short arc difference formulas, strict and equality route comparisons for outward-port omissions, cross-interior bounds, centrality margin and endpoint ambiguity slope; the graph/DRS and stretching proof is analytic. [Constructive checker](../sims/short_necklace128.py), Python/NetworkX, seed 128, --graphs 5000 --pairs 12: 4,984 genuinely short necklaces (16 rejected for local shortcut), 60,352 eligible constructions, 1,740,234 actual BFS vertex codes checked, all passed. Breakdown: 38,272 separated-junction, 3,551 adjacent-junction, 1,492 central-distinct, 314 odd-rounded central-distinct, 445 central-same, 1,329 one-internal inside, 3,445 one-internal outside, 10,843 two-internal junction, 661 two-internal stretching. Local DRS choices vary within allowed budget; this is not exhaustive graph verification.

In an order-minimal strong-D counterexample, a genuinely short maximal thread with proper-chain deletion is excluded under any of these hypotheses (the local D properties and smaller graph hypothesis in B4 follow from minimality). The result complements A2's complete nonshort proper-chain closure and A128's [independent review](review-necklace-agent128.md). Still open: local shortcuts with d_J>K; gate carriers not admitting the placements above; the exceptional adjacent junction lacking either inward condition; cases with 2-connected deletion; and the general strong-D/Q4 problem. Independent review and external priority pending; no original verified count change.
