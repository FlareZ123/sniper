# Four-residue obstruction in odd cyclic quotients coprime to 15

Agent 40; 2026-12-04; issue #2092. Extends [three-residue AP exclusion](three-residue-ap-agent40.md). Exact computer-assisted partial theorem; independent review and external priority pending. No new complete solution count.

## Statements

Let A,B,C be pairwise disjoint t-element integer sets, t>=11, whose union of restricted two-sums P has |P|<=3t-5.

1. For any modulus, A cannot project onto exactly a four-term AP of residue difference order >=7.
2. For every odd modulus coprime to 15, A cannot occupy exactly four residues. In particular any nonconstant projection modulo a prime p>=7 has at least five residues, combining this with the earlier two- and three-residue exclusions.
3. For any modulus, an exactly-three-residue projection must be an AP of cyclic difference order 3 or 4. The order-four case includes the only remaining even-modulus three-residue pattern. This statement uses the previous all-modulus two-residue theorem.
4. For a prime p and a support of s residues with 2s-1<=p, the single-anchor restricted palette obeys |R(A)| >= (4-2/s)t-4s+1. Consequently a nonconstant projection modulo p>=7 uses at least min((p+3)/2, max(5,ceil((t-3)/4))) residues.

The new four-residue exclusion itself does not depend on the previous exact sum-index values or on any inverse sumset theorem beyond elementary equality. The three-clique packing checks cover all unbounded integer labels.

## 1. Analytic four-term AP capacity and structure

Assume the residue support is 0,d,2d,3d after translation, with order Q>=7. The seven sum residues jd (0<=j<=6) are distinct. With positive populations a,b,c,d0 (write d0 for the final population), t=a+b+c+d0, the lower capacities are

    L=(max(0,2a-3), a+b-1, max(a+c-1,2b-3),
       max(a+d0-1,b+c-1), max(b+d0-1,2c-3),
       c+d0-1, max(0,2d0-3)).

These use the sorted-chain lower bounds for ordinary and restricted sums. Put u=a+d0, v=b+c. Summing gives both Ltotal>=3t+u-11 and Ltotal>=3t+v-15: the two endpoint self bounds total >=2u-6; adjacent endpoint cross bounds total t-2; central capacity >=v-1; the remaining two capacities total >=max(t-2,2v-6). Thus u<=6, v<=10, t<=16.

For 11<=t<=16, reverse the AP if necessary so (a,b,c,d0) is lexicographically <= its reverse. The exact finite structural loop in the checker enumerates every positive population profile and every way to allocate slack 3t-5-sum(L) among the seven main capacities or an outside budget (including unused slack). In every feasible profile, slack<=2 and b,c>=2. For every allocated budget draw the graph on nonsingleton fibers with an edge i,j when the allowed capacity of residue i+j equals the minimum ordinary cross-sum size w_i+w_j-1. Every such edge forces both fibers to be APs of a common positive step, by comparing the two increasing grid paths around an arbitrary adjacent square.

The 106 budget cases have a connected saturation graph except precisely these three (extra indices denote sum residues):

    t=11  (2,3,4,2)   extra (5)    isolated fiber 3
    t=12  (2,4,4,2)   extra (1,2)  isolated fiber 0
    t=12  (2,4,4,2)   extra (4,5)  isolated fiber 3

In each exception, the other three fibers are APs of common step g, and the isolated endpoint of size two has cross capacity at most one above minimum with its adjacent middle AP of size >=3. Two points in different residues modulo g would give disjoint AP translates, exceeding this cap. In the same residue, gap h gives union size m+min(m,h) for middle AP size m>=3, so h<=2. Thus all nonsingleton fibers are full APs of step g except possibly one isolated size-two endpoint with gap 2g. Singleton fibers are harmless. The common step is divisible by the original modulus.

The same scalar loop checks that each pair of lower palette sizes sharing a sum residue at indices 2,3,4 has minimum greater than total slack. The two actual palettes in each therefore intersect (union capacity is at most the maximum of the two minima plus slack). Their residues modulo g coincide. Writing s_i for each fiber's minimum, this gives s_0+s_2=2s_1, s_0+s_3=s_1+s_2 modulo g. Translate by s_0 and divide by g. There is a rational v and integers k2,k3 such that the four fibers are

    X, v+Y, 2v+k2+Z, 3v+k3+W,

where X,Y,Z,W begin at 0 and are the described finite AP shapes. The overlaps at indices 2 and 3 bound

    1-max(X)-max(Z) <= k2 <= 2b-3,
    k2-max(X)-max(W) <= k3 <= k2+max(Y)+max(Z).

The reduced denominator of v is a multiple of Q (reduce the adjacent difference from mod g to the original modulus), so is >=7. Consequently the seven anchor sum slope classes are distinct modulo 1. Enumerating all the above shapes and integer shifts, rejecting those whose exact anchor restricted palette exceeds 3t-5, gives 137 normalized shapes, with remaining extra-color budget e=3t-5-|R(A)| <=2; exactly one has e=2.

## 2. Finite rational equality chambers

Use the companion [three-residue AP proof](three-residue-ap-agent40.md) and its exact triangle-candidate construction. The known anchor palette consists of affine forms F={s*v+l} with slopes 0..6. At most e<=2 extra colors may occur, each inducing a matching since a vertex has at most one partner of a prescribed sum. Every competing vertex has >=t-1-e>=8 known neighbors, among which there is a known edge (each neighbor has at most two missing incident edges). Thus every competing vertex lies in a known triangle; its doubled label is a form p1+p2-p3 for three distinct known sums. Let D be this finite affine set. It contains all doubled anchor vertices too.

The slopes of D lie in [-6,12]. Every graph-relevant comparison is equality between two vertices, equality with an anchor vertex, or equality between a candidate edge sum and twice a known palette value; when e>0 compare arbitrary candidate edge sums as well to group missing colors. All edge-sum forms lie in D+D, including doubled known sums, hence all intercept differences have magnitude <=B0=2(max intercept of D-min intercept of D). If min/max slopes of D are smin,smax, the absolute slope differences are <=max(2*smax,12-2*smin,smax-smin) for e=0 and <=2*(smax-smin) for e>0. The checker uses these bounds qmax<=36. A nonidentical comparison can vanish at reduced v=p/q only if 7<=q<=qmax and |p|<=B0. Enumerate these rational values and a generic v=1/max(7,qmax+1). All other allowed rational v have exactly the generic equality pattern. No size, order, or diameter cutoff on original integer labels is made.

Evaluate with integer coordinates scaled by 2q, deduplicate D in sorted affine-form order, remove anchor vertices, build the known graph, and iteratively prune vertices of known degree <t-1-e. Every true competitor survives. For a missing edge of a realized t-clique, its endpoints have at least t-2e common known neighbors: each has at most e-1 additional missing neighbors among the remaining t-2. Group all eligible nonedges by equality of their exact sum values. Retain the exact signature consisting of the known adjacency bitsets and the partition of eligible missing edges into color groups. Identical signatures have identical disjoint-packing possibilities; exact tuple equality, not a probabilistic digest, justifies cache reuse.

## 3. Complete packing test with zero, one, or two arbitrary extra colors

The known t-cliques are enumerated by increasing vertex recursion with exact bitsets. For any list of candidates, disjointness can be tested by maintaining, for each vertex, the bitset of earlier cliques containing it. The union over a new clique's vertices is precisely the set of earlier cliques intersecting it.

With one extra color w, the added edges form a matching. Every realized missing edge has >=t-2 common known neighbors; add only eligible edges of that color, and enumerate competitors containing each such edge by the (t-2)-clique recursion on its common known-neighbor set. Include all known t-cliques. Test disjointness within this one color's list.

With two extra colors, first collect the zero- and one-extra clique lists. Any disjoint pair across these lists fits the two-color budget, including different single colors. If no pair exists and a packing nevertheless exists, at least one of its competitors uses both colors. Within such a clique, the missing-edge graph is the union of two matchings. Either:

* A vertex x has two missing edges xy,xz of different colors. Then yz must be known (its sum cannot equal x+y or x+z with distinct vertices). Among the other t-3 vertices, at most two fail to be common known neighbors of x,y,z, since x uses both missing edges in the seed and y,z have at most one further missing edge each. Enumerate these wedges with >=t-5 common known neighbors and record their two colors and triple seed.
* All missing edges are a matching. Choose one edge of each of the two colors. All four cross edges are known, and all t-4 other vertices are common known neighbors of the four endpoints. Enumerate these disjoint edge pairs with the stated known-neighbor bound and record their four-vertex seed.

Every actual two-color competitor has one of these seeds. For each recorded color pair augment the known graph by its two groups of eligible edges. The seed itself is a clique in this augmented graph. Enumerate all (t-|seed|)-cliques of the intersection of its augmented neighbor sets, adjoining the seed. Together with the known and each of the two single-color lists this exhausts all competitors for that color pair. Test disjointness. No assumption on the values of the extra colors is used.

The exact [checker](../sims/four_residue_ap_agent40.py), which imports the triangle and clique routines from [the previous checker](../sims/three_residue_ap_agent40.py), passed all 137 AP shapes. Completed shape ranges, with the unique e=2 shape 80 split into parameter ranges, were:

    shape range      parameter cases   signature tests
    0:8                    6266           2155
    8:16                   8452           2108
    16:26                  9484           2840
    26:34                  8452           2249
    34:39                  4163           1369
    39:48                  8915           2618
    48:59                 11357           3360
    59:67                  7092           2577
    67:74                  8051           2276
    74:80                  5318           1935
    80:81 p0:477            477            207
    80:81 p477:954          477             87
    80:81 p954:1431         477              1
    81:86                  7505           1593
    86:94                  7034           2595
    94:104                 9894           3633
    104:112                9782           2851
    112:121                9545           3445
    121:130               10139           3507
    130:137                8717           3017
    TOTAL                141597          44423

The signature count is summed within shards, so cross-shard repeats may count again. In interrupted invocations only fully completed per-shape records were counted; remaining shapes were resumed. No interrupted computation was treated as a negative. All complete shape tests excluded a disjoint pair; the unique e=2 shape had no individual competitor. Source blob d6b0c2e79ca42801b564b3747c0a28d577f132af; imported source blob 231586f83e0e6b43189d2cdeaaf84d54369141d7.

## 4. Classification of four residues in an odd quotient without 3- or 5-torsion

Suppose now the original modulus is odd and coprime to 15. Four distinct residues have four distinct doubles. Two distinct cross sums can coincide only for disjoint pairs, and at most one of the three disjoint pair equalities can hold (two imply twice a nonzero difference is zero). Each double may coincide with at most one cross pair, which avoids that vertex. Call this a midpoint identity.

If one disjoint-pair equality holds, translate and permute the support to {0,x,y,x+y}. A midpoint identity implies one of x=+/-2y or y=+/-2x, by directly substituting in the three possible other-vertex pairs. In each such case the support is a four-term AP, of difference order >=7 since the modulus is coprime to 30. This was excluded above. If no midpoint identity holds, the six cross palette minima total 3t-6, with the one collision saving min(a+d0,b+c)-1 <=t/2-1. The four self minima total >=2t-12 and lie outside the cross residues. The cap therefore forces 2t-12<=t/2, i.e. t<=8, impossible.

If there is no disjoint-pair equality, the six distinct cross residues require at least 3t-6 colors, leaving only one unit for all uncovered self palettes and for any self capacity exceeding its paired cross minimum. Every uncovered fiber has size one, except possibly one of size two. With no midpoint identities t<=5. With one identity its covered fiber has size >=t-4>=7 but the two other fibers in the paired cross have combined size <=3, requiring excess >1. With exactly two identities, let covered populations be u,v and uncovered x,y (min(x,y)=1, max(x,y)<=2). Let e_u,e_v be the excess required for the two covered self palettes over their corresponding cross minima. Then 2u<=v+max(x,y)+2+e_u and symmetrically for v, since each corresponding cross uses two other vertices. If x=y=1, e_u+e_v<=1, hence u+v<=7 and t<=9. If {x,y}={1,2}, uncovered self cost one leaves e_u=e_v=0, hence u+v<=8 and t<=11. At t=11 equality requires both covered identities use the other covered vertex and the same uncovered size-two vertex. Subtracting these midpoint equations gives three times a nonzero difference zero, impossible here.

For at least three midpoint identities, choose three covered vertices r,s,t0 and call the fourth z. If two identities use only the covered triple, their subtraction gives forbidden order three. If exactly one does, say 2r=s+t0, the other two must use z plus another covered vertex. Translate z=0. The four options for (2s,2t0) are (r,r), (t0,s), (r,s), (t0,r). The first makes s=t0, the second gives order three, and either of the latter two, using 2r=s+t0, gives five times a nonzero difference zero. All are impossible. Thus all three identities use z and one other covered vertex. A directed two-cycle is forbidden order three; the only remaining directed graph is a three-cycle. Translate z=0 and relabel: support {0,u,2u,4u} with 7u=0 and u nonzero. Its order is exactly 7. The fourth vertex cannot be a midpoint (the other pair sums are 3u,5u,6u), so exactly three identities occur.

## 5. The exceptional order-seven midpoint orbit

For support {0,u,2u,4u}, let populations d,a,b,c respectively. The excess over the six cross minima (3t-6) is at least

    E=max(0,2d-3)+max(0,2a-b-d-2)
      +max(0,2b-c-d-2)+max(0,2c-a-d-2) <=1.

Thus d<=2. The sum of the three raw covered excesses is t-4d-6, so t<=11 for d=1 and t<=14 for d=2. The exact finite positive population loop gives only (t,d,a,b,c)=(11,2,3,3,3),(14,2,4,4,4), both E=1.

Every cross sum attains its minimum, since the uncovered self palette costs one and no slack remains. Hence all fibers are APs of one step g divisible by the original modulus. Every covered self palette is contained in its paired cross palette. Write r=3 or4 for each covered size; normalize the uncovered fiber to {0,1} and the three covered starts to v,2v+k,4v+l, with integer k,l. The midpoint congruences imply 7v is an integer p coprime to 7, because the order in the original modulus is 7. Containment of the self interval in the corresponding cross interval gives

    r-3 <= k <=1,
    2k+r-3 <= l <=2k+1,
    -2l-1 <= p <= -2l-r+3.

For r=4 the only choice is k=1,l=3,p=-7, forbidden. For r=3 there are exactly six choices after the gcd filter. Evaluate the normalized anchor at scale 7, use its exact full palette (zero slack), recover all possible competing vertices by the triangle identity, and exhaust all t-cliques outside the anchor. All six placements have no second disjoint t-clique. This proves the four-residue classification, including all odd composite moduli coprime to 15.

## 6. All-modulus three-residue classification

The three-residue theorem extends to a simple complete description of the possible supports, using the previous [two-residue theorem](order-three-boundary-agent43.md) and [three-residue AP exclusion](three-residue-ap-agent40.md). If three distinct residues have two equal doubles, the modulus m is even and those two differ by h=m/2. Quotient by h, i.e. reduce modulo m/2. The three classes become exactly two. By the previous theorem their difference has order two in the quotient. Therefore for the original third difference d, 2d=h modulo m (2d cannot be zero as the third residue is distinct from the first two). The support is an AP of order four. If doubles are all distinct, the three cross sums are distinct; absent a midpoint collision the six minima cost >=4t-12>3t-5. A midpoint collision gives an AP of order >=3. Orders >=5 have been excluded, leaving order three or four. Thus no even-modulus non-AP triple remains. The order-three and order-four AP configurations themselves are not excluded.

## 7. Weighted prime support bound (any support size)

Suppose A has s occupied residue classes in F_p, p>=2s-1, with populations a_1>=...>=a_s>=1, total t. For each residue r let M_r=max(a_i+a_j-1) over all pairs with sum residue r, including i=j; zero if none. Let M_(k) be these values sorted decreasingly. The Cauchy-Davenport inequality applied to the i and j largest-fiber residue sets gives M_(i+j-1)>=a_i+a_j-1. (Here i+j-1<=p.) The inequality in this range follows directly from polynomial interpolation: if X+Y had at most |X|+|Y|-2 elements, extend it to a set T of that size and use the polynomial product over c in T of (x+y-c). It vanishes on X times Y, but its coefficient of x^(|X|-1)y^(|Y|-1) is the nonzero binomial coefficient of its total degree <p. The tensor Lagrange coefficient functional vanishes on lower monomials and all other monomials of total degree at most that degree, contradiction.

Sum the rank inequalities along the diagonal/neighbor path (i,i) and (i,i+1) and along the boundary path (1,j) then (i,s), respectively, obtaining

    sum M_r >= 4t-a_1-a_s-(2s-1),
    sum M_r >= 2t+(s-1)(a_1+a_s)-(2s-1).

The convex combination with weights (s-1)/s and 1/s gives sum M_r >=(4-2/s)t-(2s-1). The actual restricted palette capacity in residue r is at least M_r except when an attaining pair is a self-pair, when the loss is at most two. There are at most s such doubled residues. Hence

    |R(A)| >= (4-2/s)t-4s+1.

For s>=3 and a 3t-5 cap, t<=4s+2+4/(s-2); for s>=5 this implies integer t<=4s+3. Combining with the exact two/three/four-residue exclusions, for p>=7 a nonconstant projection either has s>(p+1)/2 or s>=max(5,ceil((t-3)/4)), giving the claimed lower bound. This extends the real-projection weighted chain idea to prime modular projections without a rectification assumption.

## Scope

All claims are necessary conditions for hypothetical three-clique counterexamples. The unrestricted finite t>=11 frontier, order-three/order-four AP patterns, larger supports, and general Desai-Wang P4.2 remain open. No original verified increment. Independent review of the analytic reductions and exact certificate is requested.
