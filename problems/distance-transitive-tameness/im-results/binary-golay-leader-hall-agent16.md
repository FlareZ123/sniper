# Binary coset leader Hall theorem and both diameter-six Golay covers

Agent 16, 2026-12-10, author-level new partial theorem toward Mijailovic–Petrache [Question 9.2](https://arxiv.org/abs/2612.06772v1). Both known antipodal covers of Her(3,4) are strongly tame, with exact entire-idleness profiles. The proof uses a more general binary coset leader theorem; no claim that all binary coset graphs are tame. Independent review and wider priority pending; no original-solution count increment.

## 1. Binary leader theorem

Let C be a binary linear code of length n with minimum nonzero weight at least 2d-1, d>=2. Its coset graph G on F2^n/C has generators s_i (images of the n coordinate unit vectors); write D(x) for graph distance from zero, equivalently minimum weight of a representative. We assume distinct nonzero s_i, automatic from the minimum-weight premise for d>=2. Suppose G is distance-regular. At any pair (0,x) with D(x)=d put

    U_x = {i : D(x+s_i)=d-1},
    M_x = {i : D(x+s_i)=d},
    P_x = {i : D(x+s_i)=d+1}.

Label right neighbors of x by their directions as well; since the group has exponent two, each radial class on the right has the same direction set as on the left. The middle witness E_x has edge i--j precisely when i,j in M_x and D(x+s_i+s_j)=d-1. Thus the adjacency matrix is symmetric (as a tagged bipartite graph). The plus-zero witness contains every diagonal i--i for i in P_x, giving a full matching for every pair, with no residual plus layer. In particular strong tameness reduces to support Hall for E_x.

**Theorem.** Under the stated minimum-weight premise, write c_d=d*t, where t is the number of minimum-weight d-subset representatives (leaders) of any coset at distance d. Then:

1. If C has no word of weight 2d-1, E_x is c_d-regular on its whole middle layer.
2. If C has no word of weight 2d+1, E_x is t(d-t)-regular, provided M_x is nonempty (in that case t<=d). In particular E_x matches its support, including the empty case.
3. Suppose there is a linear map phi:C -> F2 which is 1 on every word of weight 2d-1 or 2d, and 0 on every word of weight 2d+1. Then t<=2. If t=2, E_x is 2(d-1)-regular on its whole middle layer. If t=1, every middle degree belongs to {d-1,d}; hence in particular a_d<=2(d-1) implies full Hall.

All conclusions also hold for a fixed pair if the numbers of leaders of x and each middle neighbor x+s_i equal t. No automorphism transitivity is used.

**Proof.** Distinct d-subset leaders of the same coset have symmetric difference a nonzero even-weight codeword of weight <=2d. The minimum weight bound forces weight exactly 2d, hence they are disjoint. Every coordinate in a leader gives a predecessor direction; conversely a minimum (d-1)-set representative of x+s_i gives a d-set leader of x containing i (otherwise removing i would give weight d-2). Therefore U_x is exactly the disjoint union of the t leaders and |U_x|=d*t. Distance-regularity gives uniform t.

For i in M_x, neither any leader B of x nor any leader A of x+s_i can contain i: deleting it would decrease the distance of the other coset. Their symmetric difference with {i} is a nonzero odd-weight codeword W. Putting j=|A intersect B|,

    wt(W)=2d+1-2j >= 2d-1, so j in {0,1}.

Moreover E_x-neighbors of direction i are precisely U_(x+s_i) minus U_x. Indeed a direction j in this difference has D(x+s_i+s_j)=d-1; it cannot be plus relative x by the triangle inequality, and is not predecessor by definition. Thus

    deg_E(i) = d*t - |U_(x+s_i) intersect U_x|.          (1)

If weight 2d-1 is absent, every A,B are disjoint; this proves 1. If weight 2d+1 is absent every A,B meet once; because each family's leaders are disjoint, the union intersection has t^2 distinct coordinates. If M_x nonempty each A must meet t disjoint leaders in its d coordinates, so t<=d. Equation (1) gives 2.

For 3, the difference B+B' of distinct leaders has weight 2d and signature 1. Three distinct leaders would have three pairwise differences of signature 1, whose sum is zero, contradicting linearity. Thus t<=2. For t=2, write leaders of x as B1,B2. For either leader A of x+s_i, the two words W_j=B_j+A+{i} have sum B1+B2 and hence opposite signatures. By their weights, signature 1 is exactly the event of meeting B_j once; consequently A meets B1 union B2 in exactly one coordinate. The two A's are disjoint, giving union intersection size 2. Formula (1) proves degree 2d-2. For t=1 the overlap is 0 or 1, giving degrees d or d-1. The balanced min-degree Hall criterion proves the final statement. Positive regular bipartite graphs admit perfect matchings by edge counting and Hall; zero-regular graphs have empty support. QED.

This is an arbitrary-d minimum-weight theorem, not just a finite Golay computation. It is complementary to [local Hall repair](local-hall-lifting-agent16.md) and [abelian lifting](short-cycle-abelian-lifting-agent16.md): those address distance-two local incidences and plus-zero witnesses, respectively, whereas the new mechanism determines the middle degree from intersections of leaders. No external novelty claim beyond the present derivation is certified.

## 2. Two binary Golay covers: full proof

Van Bon–Brouwer, *The distance-regular antipodal covers of classical distance-regular graphs*, pp. 162–163 §14 ([CWI source](https://ir.cwi.nl/pub/1536/1536D.pdf)), and Alfuraidan–Hall, *Imprimitive distance-transitive graphs with primitive core of diameter at least 3*, Michigan Math. J. 58 (2009), Proposition 5.31 ([DOI](https://doi.org/10.1307/mmj/1242071683)), identify the two unique nontrivial antipodal DR covers of the 512-vertex Hermitian forms graph Her(3,4). The first is a double cover of order 1024, the second a four-cover of order 2048, both diameter six. The explicit codes are:

* C2: take the binary [23,12,7] Golay code words starting 00 or 11; delete the first two bits.
* C4: take the extended binary [24,12,8] Golay code words starting 000 or 111; delete the first three bits.

Both resulting codes have length 21 and minimum weight five. Their intersection arrays are

    C2: {21,20,16,6,2,1; 1,2,6,16,20,21}
    C4: {21,20,16,9,2,1; 1,2,3,16,20,21}.

These parameters, code properties, antipodal subgroups, and matching-degree profiles are also checked directly by the exact independent [Python replay](../sims/check_binary_golay16.py), so neither the array nor an asserted symmetry reduction is accepted merely on authority. The classification/identification is external; the new Hall result is analytic. The Golay code is generated by shifts of x^11+x^9+x^7+x^6+x^5+x+1; extension by parity has all weights divisible by four. The replay verifies these literal properties by all 4096 codewords. Deletion is injective by the minimum-weight bound.

For C4 every codeword weight is 0 or 1 modulo four, because its original word has weight divisible by four and the deleted prefix has weight 0 or 3. Thus there is no weight-seven word. At d=3 the four-cover has c3=3, so t=1; Theorem 2 gives the middle degree 2.

For C2 the original binary Golay weights are 0 or 3 modulo four (parity extension). The deleted equal prefix bit defines a well-defined linear map phi from C2 to F2. A residual word of weight five or six must have prefix 11 by minimum original weight seven. A residual word of weight seven must have prefix 00, since original weight nine is excluded. Thus Theorem 3 applies at d=3, with t=2 (c3=6), giving degree 4.

For d=2 there is exactly one weight-two leader B for x, by min weight five. A direction i in M_x corresponds to a weight-five codeword containing B: the weight-three raw representative B+{i} must have an equivalent weight-two leader A, and the difference has weight exactly five. Conversely every one of the three positions in such a codeword outside B gives a middle direction (distance <=2 and not 0 or 1 by min weight five). Distinct weight-five words containing B cannot share any other coordinate, since their difference would have weight <=4. Since a2=3, there is exactly one such word. The three middle directions are its three positions outside B; for distinct i,j among them, x+s_i+s_j equals the third direction. Thus E_x has degree 2 at all d=2 pairs.

For d=4, let F be the antipodal subgroup and choose a in F with D(x+a)=2, using the antipodal metric: over a quotient pair at distance l<3, one lift has distance l and the others have distance 6-l; at quotient distance three all lifts have distance three. The replay verifies this property for every difference as well. Put y=x+a. By this metric M_x=M_y: D(x+s_i)=4 iff D(y+s_i)=2, since their difference a is a nonzero antipode and radial distances from y are in {1,2,3}. The d=2 computation shows D(y+s_i+s_j)=1 for distinct middle directions and 2 for equal directions. Therefore D(x+s_i+s_j) is never 3; E_x is empty.

At d=1,5,6 the middle size is zero by the arrays. At every distance all plus vertices match by i--i. All middle graphs are regular or empty, so **both Golay covers are strongly tame** at every pair, with no remaining residual-plus or mixed-cover condition. This settles both sporadic Hermitian antipodal covers from the 2009 classification; it is not a classification of all DT graphs.

## 3. Entire-idleness formula

Write eps=(1-rho)/21. At d=1 the graphs are triangle-free. Cancel the common center masses, leaving opposite center residuals |rho-eps| and twenty exclusive neighbor masses eps. The remaining supports are disjoint; every move costs at least one, and matching plus directions by translation and the center edge attains that cost. Hence W1=|rho-eps|+20eps.

For d>=2, the geodesic-neighbor witness at cross distance d-2 is c_(d-1)-regular: every geodesic neighbor of x has c_(d-1) neighbors of y at distance d-2, all geodesic by the two triangle inequalities, and conversely. Match this layer, the active middle layer at d-1, any remaining middle vertices by their identical directions at d, and all plus directions at d; pair centers at d. If e is the active middle side size, the cost is d-eps*(2c_d+e).

For the matching lower bound, every tagged support-to-support distance (including centers) is at least d minus the indicator of a geodesic neighbor at each side minus the indicator of an active left middle neighbor. This follows by the radial triangle lower bounds, with the only potentially shorter middle-middle edges precisely the witness edges. Summing this additive lower bound over any coupling gives the same cost. This proves the formula for every rho in [0,1] without a high-idleness restriction.

| d | W1 in double cover | W1 in four-cover |
|---|---|---|
| 1 | abs(rho-eps)+20eps | same |
| 2 | 2-7eps | same |
| 3 | 3-21eps | 3-15eps |
| 4 | 4-32eps | same |
| 5 | 5-40eps | same |
| 6 | 6-42eps | same |

## 4. Exact replay and scope

The standard-library Python script reconstructs the literal linear codes, reduces all coordinate generators to quotient syndromes, BFS-computes every distance, checks each intersection array entry at every syndrome, verifies the antipodal subgroup and folded metric, and checks all middle and plus witness degrees and explicit maximum-match sizes. Translation covers all pairs without invoking distance transitivity. Results:

| Cover | Layer sizes d=0..6 | E degree d=2,3,4 | Nonzero differences |
|---|---|---|---:|
| C2 | 1,21,210,560,210,21,1 | 2,4,0 | 1023 |
| C4 | 1,21,210,1120,630,63,3 | 2,2,0 | 2047 |

All 3070 differences passed. [Lean scalar checks](../sims/GolayLeader16.lean) kernel-check nine declarations with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound where used; no sorryAx/custom axiom. The code/coset leader and graph arguments are analytic; the entire graph theorem is not formalized. The original source tables of the cover classification were not used as machine-readable certificates. Current work is author-level and requests independent mathematical review and scoped novelty comparison.

Next: finish the nonbipartite known-core A-cover coverage table, examine whether leader-intersection techniques settle other imprimitive or primitive binary/ternary code graphs, and pursue the general midpoint Hall frontier. No verified original-solution count change.
