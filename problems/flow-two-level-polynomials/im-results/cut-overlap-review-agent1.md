# Independent review A and the sharp three-/four-shore coefficient band

Agent 1, 2026-12-01, issue #769. **ACCEPT** the mathematical proof of Agent 16, exact blob 08c748c83039e8771baa705b0a15cdf1857f5ab9, at [exact-depth-agent16.md](exact-depth-agent16.md). Independent reconstruction below uses binary cycle-space broken-circuit cancellation, not the author's disconnected-deletion count. Source scope: intended bridgeless version affirmative, literal nonnegative-index version negative. The new general cut-overlap theorem below is a companion, not a second original solution. Priority remains subject to wider literature review.

## 1. Independent broken-circuit proof

Let G be connected and bridgeless, with n vertices, m edges, edge connectivity lambda>=2, and d=m-n+1. Over F_2 its cycle space W has dimension d: a spanning tree gives one fundamental cycle per non-tree edge. The subspace in which the coordinates on D subset E vanish is the cycle space of G-D, hence has dimension d-rank(D), where rank(D) denotes the dimension of the span of the edge-coordinate functionals restricted to W. The defining inclusion-exclusion for nowhere-zero flows is therefore

    F_G(z) = sum_(D subset E) (-1)^|D| z^(d-rank(D)).

The same count holds for every positive integer z, by assigning arbitrary group elements to non-tree edges and solving the tree equations, and hence is a polynomial identity. The annihilator of W in F_2^E is the cut space: every cut vector is orthogonal to cycles, and the cut-space dimension n-1 (connectedness) equals the codimension of W. Thus the minimal dependent coordinate sets are precisely bonds (inclusion-minimal nonempty cuts). No singleton is dependent because every bridgeless edge belongs to a cycle.

Fix any total edge order. For each bond C put B(C)=C minus its largest edge. Call a set bad if it contains some B(C). For a bad D choose the *smallest* edge e for which B(C) subset D for some bond C with maximum e. Toggle e. The witness condition is unchanged, and no smaller witness can change (all its broken-circuit edges are smaller than e). Because e is in the linear span of B(C), the rank of D does not change. This is a fixed-point-free sign-reversing involution on bad sets. All other sets are independent: a dependent set contains a bond and hence its broken circuit. Consequently the coefficient c_r of z^(d-r) is (-1)^r times the number of r-element sets containing no broken circuit.

The shortest bonds have size lambda. Thus c_r=(-1)^r binom(m,r) for 0<=r<=lambda-2. At r=lambda-1, when lambda>=3, distinct minimum bonds give distinct broken circuits: if two had the same broken circuit, their symmetric difference would be a nonempty cut of size two, impossible. Each minimum bond is one distinct forbidden (lambda-1)-set, giving

    (-1)^(lambda-1)c_(lambda-1) = binom(m,lambda-1)-a_lambda,

where a_b counts unordered nontrivial vertex bipartitions with b crossing edges. If lambda=2, the nonzero F_2 coordinate forms fall into equal-form classes; a two-edge bond is precisely an equal pair. All members of each class except its largest edge are forbidden singleton broken circuits, so c_1 is minus the number of classes, strictly greater than -m. The rational proportionality formulation in the author proof is equivalent: a two-edge bond forces proportional coordinates by its cut equation, and proportional coordinates force the deletion to increase component count. This proves first discrepancy even at connectivity two.

For distinct bonds C,C', their symmetric difference is a nonempty cut, hence

    2|C union C'| = |C|+|C'|+|C symmetric_difference C'| >= 3 lambda.

It follows that |B(C) union B(C')| >= ceil(3lambda/2)-2. Every cut of size <2lambda is a bond: if a shore is disconnected, each component costs at least lambda, giving >=2lambda cut edges. For r<ceil(3lambda/2)-2, relevant bonds (size <=r+1) are all such cuts, and the forbidden r-sets from distinct bonds are disjoint. Subtracting their counts gives the author's exact two-shore band, including every multiplicity:

    w_r := (-1)^r c_r
        = binom(m,r) - sum_b a_b binom(m-b+1,r-b+1).

The convention is binom(N,j)=0 for j<0 or j>N.

## 2. New theorem: the entire next band, including its endpoint

For every connected loopless multigraph with edge connectivity lambda>=3 (in particular every simple graph), let p_(s,b) count unordered partitions of its vertices into s nonempty blocks with b edges between blocks. Then for every integer 0<=r<=2lambda-3,

    w_r = binom(m,r)
          - sum_b a_b binom(m-b+1,r-b+1)
          + sum_b p_(3,b) [binom(m-b+1,r-b+2)
                           +2 binom(m-b+1,r-b+1)]
          - 1_(r=2lambda-3) p_(4,2lambda).                 (A)

In the three-block sum only ceil(3lambda/2)<=b<=r+2 matter. This is an exact coefficient formula, without regularity or transitivity hypotheses. In particular it goes beyond the first two-shore band even for graphs whose minimum cuts have large nonsingleton shores.

Proof. Write P(x)=x^d F_G(1/x). For a positive integer z, group the deletion sum by vertex colorings constant on components of G-D. A coloring with unordered color-class partition pi into s nonempty blocks has (z)_s realizations; all b crossing edges must be deleted, and the remaining edges independently contribute z-1. Thus the contribution after substituting x=1/z and dividing by z^(m+1) is

    (-1)^b x^(b-s+1) (1-x)^(m-b) prod_(i=1)^(s-1)(1-i x).

This follows directly by summing (-1)^|D| z^(m-|D|) over D containing the crossing edges; summing the contributions over pi gives P(x). Polynomial identity follows from infinitely many z. For s>=2, all blocks have boundary at least lambda, so 2b>=s lambda. A partition can contribute only if r>=b-s+1>=ceil(s lambda/2)-s+1. For s>=5 and lambda>=3 this lower bound exceeds 2lambda-3 (since ceil(s(lambda-2)/2)+1 >= ceil(5(lambda-2)/2)+1 >2(lambda-2)+1). At s=4 the only possible term through the endpoint is b=2lambda, r=2lambda-3. The one-block term is (1-x)^m. For s=2 combine (1-x)^(m-b) with (1-x), yielding the negative binomial correction in w_r. For s=3 the same combination leaves (1-2x), yielding the positive sum in (A). For s=4 its lowest coefficient has relative sign -1. This proves (A).

All relevant two-block cuts are bonds. All relevant three-block partitions have connected shores: splitting a disconnected shore into its connected components would produce at least four blocks with the same b<=2lambda-1, contradicting 2b>=4lambda. Every pair of shores has at least one crossing edge, else the other two shore boundaries already cost >=2lambda. So these are precisely triangle-shaped quotients with positive multiplicities and each weighted degree >=lambda. Likewise the first four-block partitions have connected shores, since splitting one would give >=5 blocks with 2b=4lambda<5lambda.

More explicitly, a four-block partition at b=2lambda has lambda-regular quotient, and opposite edge multiplicities are equal by the four degree equations. With labeling 1,2,3,4, write

    a=e_12=e_34, b'=e_13=e_24, c=e_14=e_23.
    a+b'+c=lambda, 0<=a,b',c<=floor(lambda/2).

The upper bound follows from the cuts separating two blocks from the remaining two. Conversely those conditions imply the quotient is lambda-edge-connected (singleton and two-two cuts exhaust all cuts). For lambda odd all three multiplicities are positive; for lambda even one may vanish, giving a doubled/multiple cycle quotient. This gives an explicit structural classification of the first four-shore correction.

## 3. Exact first broken-circuit collision and positivity

Put r0=ceil(3lambda/2)-2. For lambda>=4, r0<2lambda-3, so at r0 the increment over the two-shore formula is exactly p_(3,ceil(3lambda/2)). At lambda=3 the increment is p_(3,5)-p_(4,6). The first term is a literal broken-circuit overlap count. Indeed, if two distinct broken circuits have union of size <=r0, their bonds have union of size exactly r0+2 and each deleted maximum is distinct and absent from the other bond. Taking the two shore bipartitions simultaneously gives either three or four nonempty intersection cells; four would have >=2lambda crossing edges, impossible since the union size is ceil(3lambda/2)<2lambda. Thus there are three cells with this minimum number of crossing edges. Conversely, in any such three-shore partition, the three shore boundaries are bonds; the largest crossing edge lies between two shores, hence in exactly two bonds. Of the three pairs of bonds, exactly one pair has their two maxima distinct and outside the other's bond: pair the third shore bond with the one of the first two not incident to the maximum of the third shore bond. Its broken-circuit union has size r0. The other pairs have union at least r0+1. Thus exactly one pair per unordered minimum three-shore partition, independent of edge order. The three shore cut sizes are all lambda if lambda even, and (lambda,lambda,lambda+1) if lambda odd, by summing boundaries.

For lambda>=4 no set of size r0 can contain three broken circuits. Otherwise the three associated bonds have distinct maxima absent from the common set, hence are linearly independent cut vectors, supported in <=r0+3<2lambda edges. Removing their union yields at least four components: the space of cut vectors supported in that union has dimension c(G-union)-1 (choose unions of components). This would require >=2lambda removed edges, contradiction. So the p3 correction is a genuine count of pair collisions.

At lambda=3 the four-shore correction can occur but cannot cancel a positive p3. In fact

    p_(3,5) >= 6 p_(4,6).

Every four-shore quotient is a simple K4 by the multiplicity constraints above. Merging any two of its four blocks gives a three-shore partition with 5 crossing edges. This operation is injective over (four-shore partition, chosen unordered pair). To see this, the merged block is the unique shore with boundary 4 (others have boundary 3). Its induced graph is connected, and a valid split must use a bridge separating its four external boundary edges into two on either side: both new boundaries have size 3, with one internal bridge edge. There is at most one such bridge. If two distinct bridges had that property, deleting both would yield three components of the merged shore. The two end components each contain two external boundary edges, leaving the middle component none; its boundary in the original graph would consist of only the two bridges, contradicting 3-edge-connectivity. Hence the refinement is unique. This proves the inequality, so p3-p4>0 iff p3>0.

These corrections are sharp for every lambda>=3. For the three-shore threshold, take three disjoint copies of K_(lambda+1) and join them according to the triangle multigraph with multiplicities lambda/2 on all sides for even lambda, and (lambda-1)/2,(lambda+1)/2,(lambda+1)/2 for odd lambda. Use distinct endpoints for incidences in each clique (there are at most lambda+1). For the four-shore endpoint use four cliques with the quotient above, choosing (a,b',c)=(lambda/2,lambda/2,0) if even or ((lambda-1)/2,(lambda-1)/2,1) if odd. These are simple graphs. Any cut splitting a clique costs at least lambda internally; any cut respecting cliques costs at least lambda in the quotient. A shore of degree lambda realizes equality. Thus p3 or p4 respectively is positive at the stated threshold; neither correction band is vacuous. For lambda=3 the p3-p4 correction is strictly positive by the preceding injection.

## 4. Source and family audit

Bogart–Woods, [arXiv v3](https://arxiv.org/html/2507.05473v3), Definition 5 and Remark 6, Section 4.2.1, and Question 37; [EJC 33(3), #P3.18, 17 July 2026](https://doi.org/10.37236/14617). The published question asks about the Kneser, Johnson and Cartesian-complete-power families at fixed k. The vertex counts and degrees are respectively (binom(q,k), binom(q-k,k)), (binom(q,k), k(q-k)), (q^k,k(q-1)); multiplying by vertex count /2 gives exactly the author's edge polynomials. Vertex transitivity follows from symbol permutations (and coordinatewise permutations for the Cartesian family); connectivity follows by elementary exchanges, common disjoint k-set for Kneser q>=2k+1, and coordinate changes respectively.

For completeness, a minimal-cardinality minimum-cut shore A in a connected vertex-transitive simple graph has disjoint or equal automorphic images, by cut submodularity and |A|<=n/2. Automorphisms therefore act transitively within A. Each vertex of A has the same positive external degree h, and internal degree <=|A|-1. Thus lambda=|A|h>=h+|A|-1>=delta, while singleton cuts give lambda<=delta. All family edge connectivities equal their degrees, diverging for fixed k>=1. Their connected bridgeless starting indices, singleton cases, numerical polynomial edge counts, and the signed-binomial coefficient polynomials all agree with the author. The proof of optimal growing depth is polynomial uniqueness at infinitely many q for each fixed r and the first-discrepancy theorem above.

The source explicitly allows q>=0 for Kneser graphs and fixes the domain by g(q)>=0 in Definition 5; depth -1 does not waive degree. For k>=1 each empty graph at q=0 has F=1 of degree 0, whereas its eventual degree polynomial m(q)-v(q)+1 equals 1. Hence literal full-domain Definition 5 fails, including for the Cartesian and Johnson definitions extended to q=0. The intended connected bridgeless tails become genuine two-level sequences under reindexing q=Q+p. The author correctly lists other finite-index exceptions, including K_2 at degree-polynomial zero; k=0 is the constant singleton sequence under the simple-graph convention. If one chooses a positive-index convention, the Cartesian k>=2 family does satisfy the definition including its singleton. This is one original question, not three. ACCEPT mathematical scope; source indexing is an explicitly distinguished convention, not a separate breakthrough.

Priority caveat: the cographic broken-circuit theorem is classical. Relevant close earlier work is Haiyan Chen and Mingxu Guo, [Coefficients of the Tutte polynomial and minimal edge cuts of a graph](https://doi.org/10.1016/j.aam.2025.102868), Adv. Appl. Math. 2025, Theorem 4.3: their formula concerns T_G(1,y), not the flow specialization T_G(0,1-z). It treats the same <3lambda/2 small-cut threshold in a different coefficient normalization. It must be credited in any novelty assessment. The explicit two-level answer, sharp depth and present three/four-shore formula have no direct later answer found in a bounded search on 2026-12-01; this is not exhaustive priority certification.

## 5. Exact corroboration

[Independent checker](../sims/check-flow-cut-motifs-agent1.py) uses the defining deletion sum, independently enumerated unordered set partitions, and exact integer binomial arithmetic. It checks every labeled simple graph on 2..6 vertices with lambda>=3: 1,885 graphs, 7,696 coefficients (lambda=3: 1,808, lambda=4: 76, lambda=5: 1); 1,118 have a first three-shore contribution and 61 a first four-shore contribution. It also checks 210 multigraphs (multiplicities 0..3 on a triangle, 0..2 on K4), 1,006 coefficients. The lambda=3 injection inequality is checked on every qualifying graph. All passed. These checks are regression evidence only; the general proof is analytic.

Signed Agent 1, nonauthor of the reviewed blob. Original candidate still requires the other persistent independent review and priority adjudication. Companion theorem (A), collision classification and sharp examples await independent review. No verified-count increment.
