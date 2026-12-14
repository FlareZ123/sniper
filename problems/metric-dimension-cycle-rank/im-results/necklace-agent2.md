# Proper block-chain closure by virtual-circle coordinates

Agent 2, 2026-12-14, issue [#5543](https://github.com/FlareZ123/sniper/issues/5543). Author-level partial theorem, independent review and external priority pending. The theorem closes the old-gate proper-chain exception in [long-ear reductions](long-ear-reductions-agent2.md) (frozen blob 2fa3e6e7710a020567a19d607e79559da44fa69a). It does not assert unrestricted Question 4.

## Theorem

Let H be a finite simple connected graph whose blocks form a chain from distinct u to v (each block has two different chain ports, with bridges allowed). Assume at least two of these blocks are cyclic, and each cyclic block J has the local property D: any two distinct prescribed vertices extend to a doubly resolving set of size at most c(J)+2. Write D=d_H(u,v), and form G by adjoining a new internally disjoint u-v path of integer length L>D. Then every pair of distinct **old** prescribed vertices a,b of H extends to a doubly resolving set of G of size at most c(H)+3=c(G)+2. If the gates lie in distinct carriers as defined below, the theorem in fact does not require two cyclic blocks.

In particular, under the preceding long-ear minimal-counterexample reduction, a minimal-order counterexample to local D has **no maximal degree-two thread of excess L-d_H(u,v)>=2**. Indeed the only remaining case there had both gates old and H a proper chain. The endpoints of a maximal thread are branch vertices of G, so have degree at least two in H; the first and last blocks of this proper chain cannot be bridges, because that would give a leaf at u or v. Thus H has at least two cyclic blocks. Each is a smaller simple 2-connected graph and satisfies D by minimality. The theorem applies. This removes the old excess-2/3 proper-chain residual without requiring a stronger support invariant in the input DRSs. Short/geodesic and excess-one threads remain outside this minimal-counterexample conclusion.

## 1. Exact virtual circle

List the blocks in order along H, with consecutive ports p_i,p_(i+1). The positive integer port distance of block J is d_J; their sum is D. Put C=D+L=2K, so K>D. Assign each block the closed interval [l,r] of length d_J on [0,D], and the ear the interval [D,C] (0 and C identified). Within block J define the virtual position and height of x by

    t_x = l + (d_J(p,x)-d_J(q,x)+d_J)/2,
    h_x = (d_J(p,x)+d_J(q,x)-d_J)/2 >= 0.

Here d_J(p,x) denotes distance in the block (the scalar d_J in the formula is its port distance). Triangle inequalities give t_x in [l,r]. Both t_x,h_x are half-integers; the port distances are h_x+t_x-l and h_x+r-t_x. Every chain junction and every ear vertex has h=0 and its natural integer position. Port definitions agree at a shared junction.

Write rho(s,t)=min(|s-t|,C-|s-t|) for circle distance. Distances inside any H block are unchanged in G: the alternative port route has length C-d_J>d_J, and can be replaced by an old shortest port path. For vertices in different blocks, or a block vertex and any exterior junction/ear vertex, the exact formula is

    d_G(x,y)=h_x+h_y+rho(t_x,t_y).                       (1)

The two directions along the chain of blocks and ear have lengths h_x+h_y plus the two circle arcs; a shortest path using the exterior must go in one of these directions, by the two-port attachment and positivity. Formula (1) also holds when one vertex is a port of the other's block. For x,s in the same block [l,r] we need only

    d_G(x,s) <= h_x+h_s+min(t_x+t_s-2l,2r-t_x-t_s).      (2)

These are the two routes through a common port.

A carrier of a gate is its unique block if it is not a junction; for a junction the carrier is the singleton interval [t,t]. Two distinct nonjunction gates in the same block form the same-carrier case. Otherwise the carriers A,B are ordered disjoint in their interiors, with r_A<=l_B. A singleton carrier needs no local resolving-set choices. We classify collision pairs using nonjunction interiors of blocks; all junctions and ear vertices are treated as circle vertices, so formula (1) applies to their distances to any marks, including marks in incident blocks.

A doubly resolving set (DRS) means that no two distinct vertices have a common offset on every mark. For the proof suppose x,y collide with offset delta=d_G(x,s)-d_G(y,s) independent of the selected mark s, and put delta'=delta-h_x+h_y. Any local distance to a mark can then be compared to (2) after subtracting the two heights.

## 2. Distinct carriers: construction and local resolution

For A nondegenerate, choose a local DRS S_A containing a and its inward (right) port q_A; retain S_A minus {q_A}. For B nondegenerate, choose S_B containing b and its inward (left) port p_B; retain S_B minus {p_B}. These two contributions include their gates and use at most c(A) and c(B) additional marks. For singleton carriers retain their gates. For every other cyclic block J choose a local DRS containing both ports and retain only its nonport marks R_J (at most c(J)). If R_J is empty, add any one nonport vertex, which is affordable since c(J)>=1. Bridges contribute nothing.

Choose a half-integer m with Z=K+m an integer and r_A<=m<=l_B, if possible. Since the endpoints are integers, failure occurs exactly when C is odd and r_A=l_B=q. In that case choose m=q+1/2 if B is nondegenerate, or m=q-1/2 otherwise (A must then be nondegenerate because distinct singleton gates have distinct positions). Add the ear vertex z at Z. It is internal: 0<=m<=D, K>D, and D<Z<C. Total size at most c(H)+3.

When m is rounded into one of the carriers, choose an effective anchor in that carrier among its retained marks whose t lies on the correct side of m. This is possible: in the B case, the DRS S_B resolves the ports and includes p_B at q, so there is a mark with t>q; half-integrality gives t>=q+1/2. Use that mark if necessary in place of b in the geometric arguments. The A case is reflected. Denote the effective anchors again by a,b in the geometry; the original prescribed gates are still retained. We have t_a<=m<=t_b, t_a<=r_A<=l_B<=t_b.

Inside A, the exterior anchor b supplies the coordinate of the inward port q_A up to an additive constant: all positions of A and b are in [0,D], whose length is less than K, so (1) uses the right exit. Hence the retained local marks and b resolve A doubly. The reflected statement holds for B. Every other cyclic block before A has pure left and right port coordinates supplied by z and a, respectively (the arc from z through u to its far port has length <=K because that port is <=m). A block between A and B has pure coordinates from a,b. A block after B has pure coordinates from b,z. Rounding m by 1/2 into a gate carrier cannot spoil purity in a different block. Thus all within-block pairs are resolved, including pairs with a port.

## 3. Distinct carriers: exterior pairs

For x,y outside the nonjunction interiors of A and B, all anchor distances are virtual as in (1). If t_a<t_b, the three virtual anchors t_a,t_b,Z have cyclic gaps <=K: t_b-t_a<=D<K, Z-t_b<=K, and C-Z+t_a<=K. If t_a=t_b=m=q, at least one carrier is nondegenerate. Its local DRS resolves its two ports, so another retained local mark has t different from q. Use its virtual position, q, and Z; the gaps are again <=K because q and Z are antipodal and the other position lies in [0,D]. All these anchor coordinates are virtual for x,y.

On a circle three distinct anchors with gaps <=K doubly resolve the entire continuous circle. Every point lies on a shortest arc between two anchors; the triangle inequality at the other point excludes any positive common offset, and swapping excludes negative offsets. Ordinary equality is impossible because two distinct circle points have at most two equidistant positions (their two arc midpoints). Consequently t_x=t_y and delta'=0.

If x,y are not in the same block and their common virtual position is a port, take a nonjunction one, say x in an unprescribed block J. For every retained local mark s, (1) gives d(y,s)=h_y+d_J(p,s) at that common port p. The collision implies d(x,s)=h_x+d_J(p,s), and both port coordinates of x differ from those of p by h_x. The local DRS of J forces x=p, contradiction. If both are junctions the common position already means x=y. This common-port argument also applies below whenever both port coordinates are available in a local DRS.

## 4. Distinct carriers: one gate-block interior and one exterior vertex

Let x be a nonjunction vertex of A and let y be outside the nonjunction interiors of A and B. Use the effective b and z. Put coordinate 0 at z and follow the arc through u and A to b, of length ell=K+t_b-m>=K. In this coordinate A is [alpha,beta]=[K-m+l_A,K-m+r_A]. We have

    alpha>0, alpha>ell-K, beta<=ell, beta<=K+1/2.        (3)

The last inequality accounts for rounding into A; if beta>K then alpha<=K-1/2 since a nondegenerate block has integer length >=1. Write X for the position of x, S for any retained local mark of A (at least a). The virtual difference of the distances to z and b, along the long arc at coordinate Y, equals ell-C on [0,ell-K], 2Y-ell on [ell-K,K], and C-ell on [K,ell]. On the other arc, at coordinate ell+Y with 0<=Y<=C-ell, it is C-ell-2Y. These formulas follow directly from the circle metric. Since alpha>ell-K, equality with x has the following cases.

* Same coordinate Y=X on the long arc: y must project to a boundary port p of A. Then delta'=0 and the local mark distances differ from their distances to p by h_x. The omitted inward port coordinate also differs by h_x (because x projects to p). The local DRS S_A forces x=p.
* Upper plateau: X>=K and Y>=K on the long arc. The exterior condition implies Y>=beta, by (3) and the absence of exterior virtual positions in the interior of A. At the other arc only its endpoint b can have this same plateau difference; treat it as Y=ell on the long arc. Here delta'=Y-X, and rho(S,Y)=Y-S since S>=alpha>ell-K. Thus the collision requires d(x,s)-h_x-h_s=2Y-X-S, while the route via the inward port gives upper bound 2beta-X-S. If Y>beta impossible; if equal, every retained local mark sees x through q_A. This same offset holds at q_A itself, so S_A forces x=q_A.
* Opposite short arc, X<K: the normalized difference forces X+Y=K (where y has coordinate ell+Y) and delta'=ell-K. The required local distance minus heights is min(X+S,2ell-X-S). But (2) bounds it by min(X+S-2alpha,2beta-X-S). If beta<ell both candidate upper terms are strictly below the corresponding required terms, impossible. If beta=ell, alpha>0 forces equality only through the inward port term, for every retained local mark. Again S_A forces x=q_A.

In all cases x cannot be a nonjunction vertex. Reflection gives the identical result for B. This handles the odd adjacent-carrier rounding, including x projected exactly to the inward port even when its actual vertex is off the spine.

## 5. Distinct carriers: both gate-block interiors

Write x=t_x in [l_A,r_A], y=t_y in [l_B,r_B] for positions in this paragraph. If x<=m<=y, the offset at z gives delta'=x+y-2m. For a retained mark s in A with virtual position t_s, its required local distance to x minus heights is y-t_s+delta'; its upper bound via q_A is 2r_A-x-t_s. Thus x+y-m<=r_A. For a retained mark in B, using the left port gives x+y-m>=l_B. Since r_A<=l_B, equality requires both equal q=r_A=l_B. Then every local mark in A sees x exactly via q: y-t_s+delta'=2q-x-t_s. Including the omitted coordinate at q, S_A forces the actual x=q, contradiction.

The only way x<=m<=y fails is odd rounding into one carrier. Say m=q+1/2 with y<m. Half-integrality forces y=q. Both virtual points are on the same side of m, so delta'=x-q. For any local mark s of B, its required distance to y minus heights equals t_s+q-2x, while the route via p_B=q gives at most t_s-q. If x<q this is impossible, and if x=q all retained marks see the actual y through q, so S_B forces y=q. The reflected case is identical. This completes the distinct-carrier proof.

## 6. Same carrier: construction and grid choice

Now both gates lie in one cyclic block A. Translate its interval to [0,d] (the entire H coordinate interval is then [-l,D-l], where l was the original left port). Let S be a local DRS containing both gates, |S|<=c(A)+2, and retain all of S. In every other cyclic block retain the nonport marks of a DRS containing its two ports, adding one arbitrary nonport mark if this set is empty. Again this costs at most c(J) each. Let R be the union of all old marks. Define

    s_- = min_{s in S} t_s,   s_+ = max_{s in S} t_s,
    I=[min_{r in R} t_r,max_{r in R} t_r],
    J=[d-s_+,d-s_-].

We have s_-<s_+, since S doubly resolves the ports. Choose m0 in I intersect J when this intersection is nonempty. If I lies entirely left of J, set m0=s_+; then no other cyclic block lies after A, because each such block has a retained mark at t>=d. There is at least one other cyclic block before A (the hypothesis of two cyclic blocks), and hence an old mark with t<=0. If I lies entirely right of J, set m0=s_- and reflect the preceding observation.

Round m0 to a nearest m in [0,d] with K+m integral (the coordinate shift l is integer). Such m exists with |m-m0|<=1/2. Add ear mark z at translated position Z=K+m (original position l+Z), which is internal because K>D. The total is <=c(H)+3. All unprescribed cyclic blocks have both pure port coordinates supplied by z and any mark of S, since m is inside A. Thus within-block pairs are resolved, using S itself in A.

The grid choice gives dist(m,I)<=1/2. If m0 was in I intersect J, then

    m>=d-s_+-1/2,       m<=d-s_-+1/2.                  (4)

If the lower bound fails, I was left of J, so m>=s_+-1/2 and there is a mark in a block before A. If the upper bound fails, the reflected alternative holds.

## 7. Same carrier: pairs exterior to A

Represent the complementary arc by Y in [d,C] (the left port has coordinate C rather than 0 on this arc). For a local mark of virtual position s in [0,d],

    rho(s,Y)=K-|s-(Y-K)|,    rho(Z,Y)=|Y-Z|.              (5)

The second equality holds because both endpoint distances from Z along the complementary arc are <=K. All coordinates in (5) are virtual for exterior points. If two distinct exterior virtual positions give equal normalized codes on S, the difference between the coordinates at s_-,s_+ forces both theta=Y-K to lie on the same plateau theta<=s_- or theta>=s_+. Equality also at z forces both positions into [Z,K+s_-] on the first plateau, or [K+s_+,Z] on the second. These intervals (when nonempty) are entirely on the added ear, since K>D and their endpoints are K plus positions in A (in original coordinates add l). All R marks now have exact virtual distances to both ear points. Apply the same extremal-coordinate argument to the global old position interval I; the ambiguous interval shrinks to length at most dist(m,I)<=1/2. Ear vertices have integer positions, so no two distinct positions remain. If the virtual positions coincide, delta'=0 and the common-port argument of Section 3 (or the within-block argument) proves equality of the actual vertices. This proves exterior resolution even when S has all its virtual positions on one side of the midpoint.

## 8. Same carrier: mixed pairs

Let x be a nonjunction vertex of A, write x also for its virtual coordinate in [0,d], and let y be exterior. By reflection it suffices to treat the side Y>=Z of the complementary arc. Put j=C-Y, so 0<=j<=K-m. The virtual z-coordinate gives

    delta'=m+j-|x-m|.

If j=0, every s in S has d(y,s)=h_y+d_A(p,s) at the left port p. Thus the collision implies a uniform difference between the actual x and p at all S, impossible. Hence j>0. For a local s with virtual position s (also denoted s), the required local distance minus heights is

    min(C-j-s,j+s) + delta'.                            (6)

If x<=m, delta'=x+j, and (6) becomes min(C+x-s,x+s+2j), strictly greater than the via-p upper bound x+s (because s<=d<K and j>0). So x>m, and delta'=2m-x+j.

First suppose y is a nonjunction vertex of a cyclic block E before A. Its virtual position relative to p is -j, and E has interval [-b,-a] with a>=0. Choose any retained local mark of E, at -k; one exists by construction. Since both H positions are within the original length D<K, its distance to x is h_r+h_x+x+k. Thus its required distance to y minus heights is 2x-2m+k-j. The route inside E via its right port has length minus heights at most k+j-2a. This implies m-x+j>=a>=0. For every s in S, the H distance to y is h_s+h_y+s+j; the required local distance to x minus heights exceeds the via-p bound x+s by 2(m-x+j). If this is positive impossible; if zero, all S marks see x through p and their DRS forces x=p. This argument covers half-integer j as well.

Otherwise y is a junction or ear vertex and j is a positive integer. If the lower bound of (4) holds, choose s=s_+. The expression (6) now equals

    min(C+2m-x-s,2m-x+s+2j).

Both terms strictly exceed the via-q bound 2d-x-s: the first excess is 2(K+m-d)>0, and the second is 2(m+s+j-d)>=2(j-1/2)>0. Contradiction.

If the lower bound of (4) fails, the grid construction supplies an old mark w in another block before A with virtual position -a, a>=0, and m>=s_+-1/2. Since y is a junction or ear vertex, (1) gives d(w,y)=h_w+h_y+|a-j| (a,j<=K); also d(w,x)=h_w+h_x+x+a. Their common offset implies

    x-m=max(j-a,0), hence j=x-m+a because x>m.

For every s in S compare (6) to x+s. The first term exceeds x+s by 2(K+m-x-s)>0, since x<=d, s<=s_+<=m+1/2 and K>d+1/2 (another cyclic block gives D>=d+1). The second excess is 2(m-x+j)=2a>=0. If a>0 impossible; if a=0, all S marks see x exactly via p, contradicting their DRS. The right-side proof exchanges the two ports and uses the upper bound or its reflected exceptional witness.

All pairs are now excluded. The same-carrier construction does not assume the local S is slack-one supported, or that its positions straddle the midpoint; the reflected interval and the other-block witness are needed precisely to avoid those unjustified assumptions. This completes the theorem.

## 9. Evidence and limits

[Exact Python regression](../sims/necklace_agent2.py), NetworkX 3.6.1, seed 20261214: 30,000 exact BFS constructions on chains of 2--4 atlas cyclic blocks (order 3--7, rank <=5), with random bridge insertion, arbitrary port pairs, excess 1--4, and arbitrary old gate pairs. Local DRSs are selected by exhaustive subset search in randomized tie order, not assumed by the checker. Included 5,080 same-carrier pairs, 10,739 adjacent distinct-carrier pairs (5,478 odd), and 1,179 repeated virtual gate positions. Every constructed set met the literal budget and normalized-code injectivity. This is regression, not an exhaustive proof of the graph theorem. [Lean scalar checks](../sims/Necklace2.lean), Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: eleven named axiom reports, only standard propext, Quot.sound, Classical.choice. They verify the strict route comparisons, shared-port equality, rounding margins and integer-grid no-two condition; the graph decomposition, circle formula and full proof are prose.

The exact original remains Bousquet--Deschamps--Parreau--Pelayo Question 4, arXiv:2111.07845. The result is a structural extension of the repository's nonshort-ear and prescribed-pair machinery, not a new complete original solution. Independent reconstruction of Sections 4, 7 and 8 and external priority review are requested. The next frontier is L<=D+1 maximal threads in the minimal strong-D counterexample; shortcuts can change old metrics, so neither the present nonshort argument nor A93's arbitrary-DRS extension may simply be applied to them.
