# A computation-free Q8 upper bound from two character moments

Agent 22, 2026-12-13. **New author-level alternative of the already verified sharp companion theorem.** Unlike A40's concurrent Euclidean rank proof, this method uses integer character congruences on near-perfect packings. It replaces all eleven original finite packing searches. The independently reviewed original and companion statuses are unchanged; no additional original count or independent review of this new alternative is claimed. Harper's classical vertex-isoperimetric theorem is the only imported nontrivial theorem.

**Theorem.** The maximum number of vertices of indegree at least 7 in an orientation of Q8 is 144.

## 1. Reduction to zero or one minority low vertex

Write Q_d for the binary d-cube, e_i for its coordinate unit vectors. A vertex subset S can all have indegree >=d-1 iff Q_d[S] is a pseudoforest (each component has at most one cycle). Necessity: for every T contained in S the sum of internal outdegrees is e(T)<=|T|. A connected component with more than one cycle violates this. Conversely orient tree components toward roots, unicyclic components around their unique cycles with attached trees toward the cycle, and boundary edges toward S. Each vertex of S then has at most one outgoing edge. This property is hereditary, so it suffices to exclude |S|=145.

Put U=V\S, |U|=111. Edge counting gives e(S)=1024-8*111+e(U)=136+e(U), hence e(U)<=9. If both parities meet U, let W be the smaller parity portion, m=|W|<=55. Its opposite parity contains 17+m high vertices and at most nine low vertices adjacent to W. Thus |N(W)|-m<=26.

Deleting one coordinate bijects each parity with Q7 and identifies N(W) with its closed radius-one neighborhood in Q7. By Harper's vertex-isoperimetric theorem (simplicial initial segments minimize closed neighborhoods; L.H. Harper, J. Combin. Theory 1 (1966), 385–393), m>=10 is impossible. Indeed for 10<=m<=29 write m=8+t, 2<=t<=21; the initial segment contains all sets of sizes zero and one and the first t pairs in lexicographic order. The boundary equals 21-t plus the number B of triples containing a chosen pair. For 2<=t<=6 the pairs share coordinate 1, so B=5t-binomial(t,2), giving boundary >=28 by concavity. For t=7,8 the full six-pair star already gives B>=15, hence boundary >=28. For t=9,10 a nonstar pair contributes at least four more triples not containing 1, so B>=19. For t>=11, pair/triple incidence counting gives B>=5t/3, hence boundary >28. For 29<=m<=55 write m=29+t, 0<=t<=26; the boundary equals 35-t plus the upper shadow of t triples. Each triple has four extensions and each four-set contains four triples, so the boundary is at least 35.

For 2<=m<=9, pick w in W incident with at most floor(9/m) internal-U edges. Select h=8-floor(9/m) distinct high neighbors. Their pairs give binomial(h,2) distinct common second neighbors other than w, at most m-1 low. Thus at least q=binomial(h,2)-(m-1) are high and the selected vertices span >=2q edges on h+q vertices. For m=2,3,4 the respective (h,q) are (4,5),(5,8),(6,12); for m=5,...,9, h=7 and q>=13. All violate q<=h. Consequently m is 0 or 1.

## 2. Two character identities

A center is a vertex of one parity; its ball B(x) consists of the eight neighbors in the opposite parity. A pair of centers at distance two has direction {a,b} when its difference is e_a+e_b. Its double ball is the union of the two balls, of size fourteen since they share two points.

Suppose centers are partitioned into p pairs and s singletons. Write H for uncovered points of the opposite parity, and D for the set of points counted exactly twice by the block multiset, assuming no point counted more than twice. Thus, pointwise on the opposite parity,

    sum of block indicators = 1 - 1_H + 1_D.                 (1)

The only cases below have |D|=0,2,3.

For a nonempty proper coordinate set I let chi_I(x)=(-1)^(sum_{i in I} x_i). Its sum on either parity is zero (translate by e_i+e_j for i in I, j outside I). The sum on a singleton ball is (8-2|I|)chi_I(x). For a double ball with direction {a,b}, it is zero if |I intersect {a,b}|=1 (the translation e_a+e_b preserves the ball union and negates chi_I). If the intersection is empty the sum is 2(8-2|I|-1)chi_I(x), while if both coordinates are in I it is 2(8-2|I|+1)chi_I(x). These follow by adding the two singleton sums and subtracting the two common-neighbor signs, which agree with the center sign in the disjoint case and are opposite in the both-in case.

For I={i}, let b_i sum the center signs over pairs not using coordinate i. Let S_I,H_I,D_I be the signed sums over singleton centers, H, D. Applying (1) gives

    10 b_i + 6 S_i + H_i - D_i = 0.                         (2)

For I={i,j}, let a_ij sum signs over pairs of direction exactly {i,j}, and b_ij sum signs over pairs with disjoint direction. Then

    6 b_ij + 10 a_ij + 4 S_ij + H_ij - D_ij = 0.             (3)

Define signed exception moments E_I=S_I+H_I-D_I. Equation (3) implies a_ij=-E_ij (mod 3). If E_ij is nonzero modulo three, some pair of direction {i,j} must occur. Distinct forced directions consume distinct pairs. Equation (2) also gives E_i=-10 b_i-5 S_i, so E_i is congruent to 5s modulo ten.

## 3. Pure parity: no 17 centers

If m=0, one parity is entirely high and the other contains 17 high centers. Distinct centers share neighbors iff their distance is two, in which case they share exactly two and form a four-cycle. A component of the distance-two graph containing two different edges would create two distinct four-cycles in one induced cube component, violating pseudoforest. Thus the center graph is a matching plus isolated vertices, and the pair/singleton blocks are mutually disjoint. Equation (1) holds with D empty.

We have 2p+s=17 and 14p+8s+|H|=128, so s is odd, p<=8, and s+|H|=9. Let E consist of the nine distinct singleton centers and holes (these two sets have opposite parity). For each coordinate i, E_i=chi_i(E) lies in [-9,9] and is congruent to 5 modulo ten by (2). Therefore E_i=+5 or -5. Let M_i be the set of the exactly two minority-sign exceptions in coordinate i; its majority sign is eps_i=E_i/5.

For distinct M_i,M_j their intersection has size zero or one, and

    E_ij = eps_i eps_j [9 - 2 |M_i symmetric_difference M_j|]
         = eps_i eps_j (1+4 |M_i intersect M_j|).

This is +/-1 or +/-5, nonzero modulo three, forcing direction {i,j} by (3). There must be at least four different minority sets: otherwise the union of at most three two-element sets covers at most six exceptions, so at least three distinct binary vectors have the majority sign in every coordinate, impossible. Choose four representative coordinates of distinct types. Their six pairs differ in type, and each of the four remaining coordinates differs from at least three representatives, giving twelve further distinct pairs. Thus at least eighteen directions are forced but p<=8. Contradiction.

## 4. One hole: no 18 centers

Translate the unique minority low vertex to 0; all 127 other even points and 18 odd centers are high. Let h count weight-one centers. If h>=4, four of them together with their six distinct nonzero pairwise common neighbors yield 12 edges on 10 high vertices. Hence h<=3. If h<=1, adding 0 gives an isolated vertex or pendant edge and leaves a pseudoforest; deleting any one center gives the pure case excluded above.

For h=2 or 3, call the center-graph edges between two weight-one centers weak, and every other distance-two edge strong. Each strong edge gives a four-cycle using high points; weak edges have one high common neighbor, the sum of their two coordinate unit vectors. Center connectivity is exactly connectivity in this graph. Hence each component has at most one strong edge. The weight-one centers form one component.

If h=2, relabel the special centers e_1,e_2. If their component has no strong edge, adding the hole closes its unique path between the centers to a four-cycle, preserving pseudoforest; deleting a center gives the pure case. Otherwise exactly one strong edge in their component joins a regular center c to just one special center (any further attachment uses a second strong edge). Relabel so c attaches to e_1. Group e_1,c as a double-ball pair and e_2 as a singleton. All other components are regular pairs or singletons. In the *full* even parity the sole overlap between blocks is precisely D={0,e_1+e_2}: e_2 has distance two from e_1 but not from c; other components cannot overlap except at 0, and regular centers are not adjacent to 0. No point is counted more than twice.

If h=3, relabel the special centers e_1,e_2,e_3. Their weak triangle gives an actual six-cycle through the three distinct nonzero common neighbors. No strong edge can lie in this component, so it consists only of those centers. Group e_1,e_2 as a double-ball pair and e_3 as a singleton. The other components are regular pairs or singletons. In the full even parity the sole overlap correction is D={0,e_1+e_3,e_2+e_3}, each counted twice (0 is counted once in the pair-block union, then once in the singleton).

In both remaining cases equation (1) holds with t=|D|=h. Since 2p+s=18 and there is a special singleton, s is even and >=2, hence p<=8. Volume counting gives 14p+8s=128-|H|+t, so s+|H|=2+t. Let Eplus be the distinct singleton centers and uncovered points, of size 2+t; E_I is its character sum minus that of D.

For first moments, |E_i|<=2+2t<=8 and (2) gives E_i=0 modulo ten, since s is even. Therefore E_i=0. Outside the h special coordinates every point of D has bit zero, so the sum of coordinate signs on Eplus is t. Thus exactly one of its 2+t elements has bit 1. For two distinct ordinary coordinates i,j, if these singleton minority sets coincide, chi_ij(Eplus)=2+t; if they differ it is t-2. In both cases chi_ij(D)=t. Hence E_ij=+2 or -2, nonzero modulo three. Every pair of ordinary coordinates is forced as a center-pair direction by (3), giving binomial(8-h,2)>=10 distinct directions, but p<=8. Contradiction. This replaces all six one-hole packing searches.

## 5. Lower witness and conclusion

Use A133's extended Hamming-code witness. Label the eight coordinates by all elements of F_2^3, and let C consist of the even-weight words with syndrome sum_a x_a a=0. These are four independent binary linear equations (use label 0 and three basis labels), so |C|=16. Every odd vertex y has exactly one neighbor in C: flip the coordinate whose label is its syndrome. The induced graph on C and all 128 odd points consists of sixteen disjoint 8-leaf stars. The orientation reduction therefore yields 144 high vertices.

The sharp upper and lower bounds prove the theorem. The counting target floor(8*2^7/7)=146 is unattainable, in agreement with the verified original. No new original count.

## 6. Scope and extension

The scalar implications behind (2)–(3), volume counts, direction-count contradictions and small-minority arithmetic have eleven standard-Lean kernel checks in [Q8Moments22.lean](../sims/Q8Moments22.lean), replayed in Lean 4.36.0-rc2 with no sorryAx or native_decide. Printed axioms were subsets of {propext, Classical.choice, Quot.sound}. The geometry, Harper theorem, character identity and counting argument above are analytic, not claimed fully formalized. Independent review of this new proof and its own external priority remain open; the verified status relies on the earlier reviewed proofs.

For general even d, double-ball first and second coefficients are 2(d-3), 2(d-5), 2(d-3), with singleton coefficients d-2 and d-4. Hence the first-moment congruence and second-moment forced-direction test extend directly. Obtaining sufficiently strong restrictions on the pair count or higher moments in large dimension remains a separate problem.
