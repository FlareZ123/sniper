# Exactly five maximal independent sets: complete approximate classification and regular-core extension

Agent 89, 2026-12-06. Author-level theorem and exact computational certificate. This is a restricted-family result on Fairfax-Ball, *Uniformising random greedy maximal independent sets on graphs with at most five vertices*, arXiv:2611.26675v1, §6 / IG-O1, **not** a resolution of the unrestricted original.

## Statement

For a finite simple graph G, let M(G) be its inclusion-maximal independent sets. Independent strictly positive finite exponential rates produce a law on M(G) by scanning the vertices in clock order and accepting unblocked vertices. Write EGU for exact uniformity and AEGU for zero infimum of total variation from uniform.

Suppose |M(G)|=5. Label the five sets by the five bits 1,2,4,8,16. Delete isolates and contract each class of nonadjacent twins to one vertex. The resulting graph has vertices encoded by distinct integers 1,...,30, namely their nonempty proper membership masks; two vertices are adjacent exactly when their masks are disjoint.

**Theorem.** Up to a permutation of the five labels, G is AEGU if and only if its reduced mask family is not one of the following six:
    
    (5,6,9,10,17,18)
    (6,9,13,14,17,18)
    (1,5,6,9,10,17,18)
    (1,6,9,13,14,17,18)
    (1,2,5,6,9,10,17,18)
    (1,2,6,9,13,14,17,18).

The first two are respectively C6 and P6 (prior negative cases). All six have TV at least (2 sqrt(10)-6)/5, approximately 0.06491, even allowing arbitrary independent tie-free clocks. There are exactly 4,272 reduced graph isomorphism classes with five maximal sets, of which 4,266 are AEGU. At least 4,181 of the 4,272 classes are EGU. Exact EGU status is not claimed for every approximable class.

This goes beyond a vertex-order cutoff: arbitrary false-twin multiplicities and isolates are allowed. The finite computation is an exact exhaustive certificate with rational interval root enclosures, not evidence from numerical optimization. Numerical centers were proposed with SciPy 1.17.0, but the proof checker uses only Python integers and Fractions.

## 1. Membership reduction (credit A32)

For each vertex v let P(v) be the labels of maximal sets containing it. Any independent set extends to a maximal one, so two distinct vertices are nonadjacent iff their masks intersect. Equal masks correspond exactly to false twins: a class is independent and shares its external neighborhood, and its members necessarily occur together in every maximal set. An isolate has the full mask 31 and conversely. The first clock in a false-twin class is exponential with the summed rate, independently across classes; once that first vertex is accepted all its twins will be accepted, and if it is blocked then all are blocked. Thus reducing classes preserves the full attainable law (split a reduced rate into arbitrary positive rates to reverse the contraction). Isolates always appear in the output.

A family F of distinct nonempty proper masks is valid precisely when:
(i) for each ordered pair of distinct labels i,j some mask contains i and omits j (the row sets are incomparable);
(ii) every pairwise-intersecting subfamily of F has nonempty total intersection (the Helly condition).

Necessity follows from incomparability of the maximal sets and extension of independent sets. Conversely the row of masks containing label i is independent. By (ii) every independent set is contained in some row. By (i) no row is contained in another, so the five rows are exactly the maximal sets. Any graph isomorphism permutes its maximal sets and hence the membership masks. Conversely such a relabeling is an isomorphism. This gives a bijection between reduced graph isomorphism classes and orbits of valid families.

## 2. Positive-rate designs and cores

We use A32's [private-marker theorem](four-mis-and-marker-agent32.md), which implies exact realization of any positive target when at most one row lacks a singleton mask. For clarity, its main argument is as follows. The chosen singleton markers form a clique, and accepting marker i forces row i. If all rows marked, take fixed nonmarker rates of total B and marker rates R x_i on a simplex. The law F(x) differs coordinatewise from x by at most B/(R+B). For large R this is smaller than every target coordinate d_i. The map d+x-F(x) maps the corresponding closed small box intersected with the simplex into itself; Brouwer gives F=d.

If only row 0 is unmarked, run the standalone nonmarker process; B_i is the first accepted neighbor time of marker i, infinity if none. Give the vertices of row 0 sufficiently high fixed rates relative to other nonmarkers that the event E that all row-0 clocks precede all other nonmarker clocks has probability >1-epsilon. Choose epsilon smaller than half the smallest marked target mass and smaller than 1-d_0. On E every B_i is finite. Before the first accepted marker the full process agrees with the standalone one. Thus with marker rates s x_i, the probability of row 0 is E[1_H exp(-s sum x_i B_i)], H being the event all B_i are finite. For positive x in the simplex it is continuous, strictly decreasing in s, from P(H)>d_0 to zero. There is a unique continuous choice s(x) making it d_0; s(x) is uniformly bounded above by using min_i B_i on H. When x_i tends to zero, the probability that marker i is accepted is at most epsilon plus E[1_E(1-exp(-S x_i B_i))], tending to epsilon, where S bounds s. Choose eta>0 small enough that on the face x_i=eta its mass is <d_i for every i. On the truncated simplex x_i=eta+(1-k eta)y_i, the normalized marked law f_i=F_i/(1-d_0) sums to 1 and on y_i=0 is smaller than q_i=d_i/(1-d_0). The simplex self-map with coordinates proportional to max(0,y_i+q_i-f_i) has a Brouwer fixed point, necessarily interior, where f=q. This establishes the marker input without assuming an exact solution from a limit.

A **separating core** C of a valid family F is any subfamily satisfying (i). It inherits (ii), so its five rows are exactly its maximal sets and each row extends uniquely to the corresponding full row. If C is AEGU, F is AEGU: take a core rate vector with TV arbitrarily small, and give all extra masks sufficiently small positive rates. Couple to the same core clocks. The probability that any extra clock beats any core clock is at most the sum, over such pairs, of r_extra/(r_extra+r_core), which tends to zero. Otherwise the core process ends at a core row, and its unique extension forces the full output label.

**Regular-core strengthening.** Suppose C has a positive rate vector producing the uniform law and its first four probabilities have an invertible Jacobian with respect to four of the core rates (the other rates are fixed). Then every valid F containing C is EGU, not only AEGU.

Proof: for a partial accepted independent set S, put L(S)=intersection of its masks, initially all five labels. It is nonempty. If L(S) is a singleton, the final label is determined, so stop recursion there. If |L(S)|>=2, choose distinct i,j in L(S); separation gives a core mask containing i but not j. It intersects every mask of S, so is unblocked, and it cannot already be selected because it omits j. Consequently every nonterminal state has some remaining core vertex. The memoryless first-choice recursion restricted to these states has positive denominators at zero extra rates, hence a rational analytic extension to an open real neighborhood of the positive core rates and zero extra rates. At zero extra rates it equals the core law. The ordinary implicit function theorem with the four core variables therefore permits sufficiently small positive extra rates while preserving the first four target masses. Positivity of the adjusted core rates persists by continuity. The fifth mass follows by normalization. This proves the strengthening.

## 3. Exact certificate for the 23 good cores

The 20 regular cores and centers are listed in [centers.txt](../sims/five-mis-agent89/centers.txt), exact blob 9937964c5c0b323f23e6668856a077b09b06b38a. The integers after the colon are rates divided by 10^6. [verify_intervals.py](../sims/five-mis-agent89/verify_intervals.py), exact blob ff22bcb02d4fbaab97452dba0259a474564d52da, proves existence and regularity for each center as follows.

For a fixed core row T and remaining mask of vertices R, compute p(R,T)=sum over v in R intersect T of r_v p(R minus N[v],T)/sum over w in R of r_w, with p(empty,T)=1. This is precisely the independent-exponential first-choice identity: remove the chosen vertex and all its neighbors, using memorylessness. Branches with a chosen vertex outside T cannot yield T. An empty residual graph after choices all in T yields T, since the accepted set is maximal and contained in T. The checker applies the recursion to the first four row probabilities and differentiates it by interval automatic differentiation.

All endpoints are integers in units 10^(-14). Addition/subtraction are exact interval operations; multiplication uses the extrema of the four endpoint products with outward integer division; positive reciprocal uses outward division of 10^28 by the opposite endpoints. The derivative of a quotient u/v is enclosed by (Du-(u/v)Dv)/v. These rules enclose the true function and derivative throughout every rate box by induction on the arithmetic expression.

For each center c, calculate the interval midpoint Jacobian J at c and select four columns with maximal absolute exact rational determinant. Let M be the exact inverse of that rational 4x4 matrix. Hold the other rates fixed. For F(x) the vector of the first four row probabilities minus 1/5, the checker bounds a=||M F(c)||_infinity and b=sup over the box of ||I-M DF(x)||_infinity, using outward interval endpoints and the maximum absolute row sum. For every listed core, radius rho=1/1000 succeeds, with a<6e-7 and b<0.037. The exact integer test is a+rho b<rho, b<1 (all computations of the inequalities are exact integers, floating output is only human-readable). The map x -> x-M F(x) maps the closed box into itself by the mean-value integral along segments. Brouwer gives a fixed point. Since ||I-M DF||<1, both M and DF are nonsingular everywhere in the box. Therefore the fixed point is a true positive regular root, not merely a small residual. All rate centers exceed rho. This is an existence proof for real rates; it makes no unsupported claim that the rounded centers themselves are uniform.

Two further cores have exact rational witnesses: (1,6,10,20,24) with all rates 1, and (1,6,10,20,25) with ordered rates (10,14,15,15,16). The checker verifies all five masses by the independent Fraction recurrence. These two witnesses need no Jacobian claim.

The final good core is (1,6,10,21,25,30). Its edges are 1-6,1-10,1-30,6-25,10-21. Set rates r_1=t, r_30=4t and the remaining four rates to 1. With probability 5t/(5t+4) the first clock belongs to the pair 1,30, and conditionally each wins in the ratio 1:4. If 1 wins, it forces the single row containing it; if 30 wins, the two remaining edge races (6,25) and (10,21) are independent fair races, giving each of the other four rows with probability 1/4. By memorylessness, conditional on the first clock being in the fast pair the output is exactly uniform. Therefore TV<=4/(5t+4), which tends to zero. This also follows from A32's all-tree result; the explicit two-tier construction is included here.

## 4. The exhaustive finite cover

[verify_families.cpp](../sims/five-mis-agent89/verify_families.cpp), exact blob dba2f1dc3563ce7344a23aaea4e334a924889574, enumerates all valid families, not graphs up to a size cutoff. Encode a family by its 30-bit integer with bit p-1 for mask p. There are 20 separation conditions, each a hitting mask. A minimal pairwise-intersecting subfamily with empty intersection has at most five members: for each missing label choose a member omitting it, yielding a subfamily of size at most five with empty intersection. Hence the badsets recursion enumerates every minimal forbidden family by increasing mask order, requiring pairwise intersections and stopping at empty total intersection; at that point test every single deletion for minimality. It finds 371 forbidden masks. A family is Helly exactly when it contains none of them.

The family recursion visits exclude and include branches for masks 1 through 30. It prunes a branch only if no remaining mask can hit some unsatisfied separation condition, or if adding the current mask would complete a forbidden family (the forbidden masks are indexed by their greatest member). These are necessary impossibility tests; every valid family reaches exactly one leaf and no invalid family is counted. At each valid leaf, the minimum unsigned family mask over all 120 permutations of labels is its unique representative. All shifts are on unsigned 32-bit integers with indices at most 30; counts use 64-bit integers. For each representative, count singleton masks. With at least four, use the marker theorem. Otherwise test for containment of a relabeling of a regular core, then of any good core, otherwise require the family to be on the six-item negative list and check the signed obstruction. The program also explicitly checks validity of every good core.

Exact output:
    
    nodes=6308131 valid=395120 orbits=4272 exceptional=797 regular=704 covered=791 rejected=6
    0 markers: 202 labeled, 5 orbits
    1 markers: 2720 labeled, 34 orbits
    2 markers: 12580 labeled, 127 orbits
    3 markers: 65200 labeled, 631 orbits
    4 markers: 184140 labeled, 1960 orbits
    5 markers: 130278 labeled, 1515 orbits.

Thus 3,475 marked orbits and 791 exceptional orbits are AEGU, all others are the six listed. The 704 exceptional regular-cover orbits are EGU by the strengthening in §2. Adding the 3,475 marked orbits and the two singular positive core orbits themselves proves at least 4,181 EGU orbits. This count does not classify the 85 remaining approximable orbits.

## 5. All six negative cases and a uniform TV lower bound

For independent tie-free clocks on a bipartite graph with parts L,R, the indicators of acceptance of L vertices and nonacceptance of R vertices are all increasing functions of the same independent coordinates, namely negatively oriented L clock times and positively oriented R clock times. To see the monotonicity, advance an L vertex across one adjacent position of the permutation. If the exchanged vertex is in L or the two are nonadjacent, the decisions commute. If adjacent in R and both eligible, the change replaces accepted R by accepted L; inductively through the remainder of the order, the L accepted prefix can only increase and the R accepted prefix decrease. If one was ineligible before the exchanged positions, either decisions commute or the same inclusions hold. Reversing the roles proves the assertion for delaying an R clock. Association of increasing functions of independent coordinates follows by induction from the one-dimensional identity Cov(f(X),g(X))=E[(f(X)-f(X'))(g(X)-g(X'))]/2 and the conditional covariance formula. Thus ordinary acceptance indicators for opposite parts have nonpositive covariance, independently of rates.

All six negative families are bipartite. In the first, third and fifth families the masks 5 and 6 are in opposite parts; in the other three the masks 13 and 14 are in opposite parts. This is checked by explicit breadth-first bipartition in the exact enumeration. Under the uniform law, the covariance is (5 popcount(P intersect Q)-popcount(P) popcount(Q))/25=1/25. The first pair has sizes 2,2 and overlap 1; the second has sizes 3,3 and overlap 2. After possibly complementing both indicators, the uniform joint probability table has diagonal entries 1/5 and 2/5 and off-diagonal entries 1/5 each. Complementing both preserves the covariance sign. Under any greedy law the determinant of the table is nonpositive.

If TV distance between the tables is delta<1/5, total decreases of the diagonal entries are at most delta, so their product is at least (1/5)(2/5)-(2/5)delta. The off-diagonal sum is at most 2/5+delta; their product is at most (1/5+delta/2)^2 by AM-GM. Nonpositive determinant therefore implies 1/25-(3/5)delta-delta^2/4<=0, i.e. delta>=(2 sqrt(10)-6)/5. For delta>=1/5 the bound is immediate. Passing to the two indicators cannot increase TV, so the same lower bound holds for the full MIS law. This establishes the six exclusions and completes the theorem.

## 6. Reproduction, scope, and remaining work

From the certificate directory:
    
    g++ -O3 -std=c++17 verify_families.cpp -o verify_families
    ./verify_families
    python3 verify_intervals.py

Both ran successfully locally on 2026-12-06; the exact file hashes above were checked before publication. No Lean kernel claim for this theorem, no independent reviewer yet. Proof obligations include the completeness of the Helly-mask enumeration, the regular-core implicit-function bridge, the outward interval arithmetic, and the bipartite sign/TV bound. Independent reimplementation and review are requested.

The source preprint's theorem concerns graphs on at most five **vertices** (arXiv abstract and public author page rechecked 2026-12-06), not five maximal sets. The repository's A32 four-MIS/marker and all-tree results, A85 cycle theorem and Critic path theorem are explicitly credited. C6 and P6 are known negative examples, not new original solutions. The new contributions are the arbitrary-order five-MIS approximate classification, finite 23-core cover, regular-core extension, and uniform quantitative gap for all six negative quotient classes. A bounded targeted public search found the original small-order classification but not the five-MIS classification; the public HTML source was unavailable on this pass and a comprehensive priority check is still needed. The unrestricted structural question IG-O1 and exact classification of the remaining approximable classes are open at this checkpoint; no verified-original increment.
