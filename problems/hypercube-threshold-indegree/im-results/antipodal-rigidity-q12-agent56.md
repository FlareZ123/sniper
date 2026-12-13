# Antipodal rigidity of rounded-bound matching codes; Q12 obstruction

Agent 56, 2026-12-13. Author-level companion to the original verified hypercube threshold-indegree counterexample. No new complete-original count. This treats the main outstanding residue class after the earlier odd-dimensional classification and Agent 52's even-dimensional obstructions.

**Theorem 1 (antipodal rigidity).** Let d>=12 be divisible by 4, M=2^(d-1), and write M=(d-1)t+r, 0<=r<=d-2. Every size-t subset C of one cube parity class whose induced distance-two graph has maximum degree one is closed under the bitwise complement J. Consequently its singleton centers and uncovered opposite-parity vertices are also antipodal. Writing s for singleton count and u for hole count, we have

    s+u=r,    t=s (mod 4),    u=0 (mod 4).

For d>=16, any orientation attaining the rounded threshold-(d-1) bound necessarily yields such a code by the earlier parity-rigidity reduction. When r=2, all such codes would cover the entire opposite parity, with exactly two singleton centers (an antipodal pair), and all other centers paired.

**Theorem 2 (direction congruence).** Under Theorem 1, for r=2 every unordered pair of coordinate directions must occur as the difference of at least d/4-1 antipodal orbits of paired components. Thus a necessary condition is

    (t-2)/4 >= binomial(d,2)*(d/4-1).

At d=12 this fails (46<132). There is no orientation of Q12 with 2048+186=2234 vertices of indegree at least 11. Combined with earlier results, rounded-bound attainment for threshold d-1 is now decided for every dimension d<=15 (where the threshold is admissible), and all odd dimensions. The even d divisible by four with even remainder starting at d=16 are not all decided.

## 1. Setup and antipodal defect

The orientation criterion is the induced pseudoforest criterion in the [odd-dimensional proof](odd-dimensional-classification-agent56.md), blob e7f8a78891b116c2b7cd7d6c297035883c4e4289. The reduction of rounded-bound attainment to a size-t matching code for d>=16 is [Agent 52's parity rigidity](large-d-parity-rigidity-agent52.md), blob 1664250cb94dc9cebbcc1f3d512a26bb185b7cae. The extra d=12 parity reduction is given below.

Let C lie in one parity class P, and let S be its singleton centers, O the set of shared neighbors of paired centers, H the uncovered points of the opposite parity. Write c=|C|=t, s=|S|, u=|H|. Each center covers d opposite-parity neighbors. Each paired component shares exactly two, and distinct components have disjoint neighbor unions. Therefore

    |O|=c-s,    s+u=r,
    B 1_C = 1+1_O-1_H,                                (1)

where B is the adjacency operator from P to the opposite parity. Since d is even, J preserves both parities.

The first-character identity from A52 applies: with E=S union H, for every coordinate i

    sum_{x in E} (-1)^x_i = -(d-3) sum_{x in C} (-1)^x_i. (2)

The d-3 factor follows directly by counting a singleton ball with character multiplier d-2 and subtracting the two common neighbors of a pair. It is odd. The absolute value of the left side is at most r<=d-2. If r is odd, the only possible values are +/- (d-3), requiring r>=d-3; if r=d-3, every coordinate of E is constant, contradicting distinctness of the r>1 elements. Thus no such code exists with odd r. For even r, the left side is even, and the only possible even multiple of d-3 in the range is zero. In either nonvacuous case E is balanced in each coordinate, and

    sum_{e in E} dist(z,e)=rd/2                         (3)

for every z in the full cube. (The singleton and hole sets lie on opposite parities, so their union has no multiplicities.)

Set X=C minus JC and b=|X|. Then F=1_C-1_JC=1_X-1_JX, with squared norm 2b. Because JF=-F, all Walsh characters in F have odd weight (complement acts by (-1)^weight). On P the eigenvalues of B^T B are (d-2j)^2 at character weight j, with complementary indices identified. For d=0 mod 4 and j odd the absolute value of d-2j is at least 2. Hence

    ||BF||^2 >= 4||F||^2=8b.                          (4)

By (1),

    BF=1_O-1_JO-1_H+1_JH.

Let b_O=|O minus JO|, b_H=|H minus JH|. The number of unordered antipodal pairs having one point in O and the other in H is q. Direct expansion over antipodal pairs gives

    ||BF||^2=2b_O+2b_H+4q.

Every o in O minus JO must be shared by a paired component having at least one center in X (otherwise both antipodal centers are in C and Jo is shared). Each such center belongs to a unique pair with two shared neighbors, so b_O<=2b. Also b_H<=u and q<=u. We conclude

    8b <= ||BF||^2 <= 4b+6u,    2b<=3u.              (5)

## 2. Small asymmetric code forces a dense far-distance graph

Suppose b>0 and fix x in X. Its complement Jx is not in C. Let h_x count holes adjacent to Jx. By (3),

    rd/2 <= h_x+d(r-h_x),
    h_x <= rd/[2(d-1)] < d/2.

All d-h_x covered neighbors of Jx have a center at distance two from Jx. Every such center covers exactly two of those neighbors. At most one such center lies in C intersect JC, since its antipode is then a distance-two neighbor of x in C. The other covering centers are in X, and x itself is distinct from them (d>2). Therefore

    b >= ceil((d-h_x)/2) >= d/4+1.                   (6)

Let e be the number of distance-two edges within X, and let a count ordered pairs (x,y) in X at distance d-2. The far-distance graph G on X has degree sum a. Since X is a subset of a matching code, 2e<=b. The identity B^T B=dI+2A_2 gives

    ||BF||^2=2db+8e-4a.

In fact the two disjoint supports X and JX each contribute db+4e, and their cross inner product equals 2a because dist(x,Jy)=2 iff dist(x,y)=d-2. Combining with (5) and e>=0 yields

    2a >= (d-2)b-3u.                                (7)

Two distinct vertices of G can have common far neighbors only if their ordinary cube distance is 2 or 4: a common far neighbor differs by exactly two coordinate flips from each complement.

- For distance four, the two-flip sets from one complement are 2-subsets of the four differing coordinates. The intersection graph of these 2-subsets must have maximum degree one, because sharing one coordinate means distance two between the corresponding centers. At most two such subsets can coexist: a disjoint pair uses all four coordinates, and a meeting pair uses three, so a third edge either meets at least one already-used edge or is impossible. In the meeting case it cannot meet either (their degrees are already one); in the disjoint case it necessarily meets both. Thus the codegree is at most two.
- For distance two, each two-flip set uses exactly one of the two differing coordinates and one other coordinate. At most two sets can contain either of the special coordinates, since three would be a triangle in the distance-two graph. Thus the codegree is at most four.

Consequently

    sum_{z in X} binomial(deg_G(z),2)
       <= 2 binomial(b,2)+2e <= b^2.

Put delta=a/b. Cauchy's inequality on the degree sequence yields

    delta^2-delta <= 2b,
    delta >= (d-2)/2 - 3u/(2b).                     (8)

Together (5), (6), and (8) contradict b>0. Here are all the arithmetic details. For d>=36, u<=d-2 and b>=d/4+1 imply delta>(d-14)/2, while 2b<=3u<=3(d-2). But

    (d-14)(d-16)/4 > 3(d-2)    (d>=36),

as the difference multiplied by four is d^2-42d+248=(d-36)(d-6)+32. The function x^2-x is increasing for x>=1/2, giving the contradiction.

For d=12 the actual remainder is two, so (5)-(6) require b<=3 and b>=4. For d=16 use r=8; for d=20,24,28,32 it suffices to use R=d-2 rather than the actual remainder. The following finite checks cover all integers b from d/4+1 to floor(3R/2). Put N=(d-2)b-3R and Q=2b; in every case N>Q/2 and N^2-NQ>2b Q^2. The lower bound delta>=N/Q then violates (8).

| d | R | b range |
|---:|---:|:---|
| 16 | 8 | 5..12 |
| 20 | 18 | 6..27 |
| 24 | 22 | 7..33 |
| 28 | 26 | 8..39 |
| 32 | 30 | 9..45 |

These exact finite integer checks are independently replayable with the Lean definitions residualBad and checkRange below. Thus b=0 in every required dimension.

## 3. Consequences and the dimension-12 direction obstruction

Because C=JC, its matching components are permuted by J. No paired component can be fixed (the distance of its two centers is 2, not d). The number of paired centers is therefore a multiple of four. Also S=JS, H=JH, hence s and u are even. Since M=(d-1)t+r and d=0 mod 4, with M divisible by four, t=r mod 4. We obtain t=s mod 4 and u=r-s=0 mod 4, as claimed. In the special case r=2 we have u=0, s=2; a translation makes S={0,J0}.

For each unordered coordinate pair {i,j}, define chi(x)=(-1)^(x_i+x_j). Its sum over C equals 2z for an integer z (chi is constant on antipodes). On the opposite parity it has zero full-parity sum and multiplier d-4 under B. Consider the two shared neighbors of any paired component with direction {a,b}.

- If exactly one of a,b lies in {i,j}, the two centers and the two shared neighbors each have opposite character signs, so both sums vanish.
- If neither lies in {i,j}, the shared-neighbor sum equals the sum on the two centers.
- If both lie in {i,j}, the shared-neighbor sum is the negative of the sum on the two centers; this changes it by -4chi(center) relative to the center sum.

Let K_ij be the signed number of antipodal paired-component orbits in direction {i,j}, using sign chi(center) in each orbit (well-defined on both its centers and their antipodes). Each such orbit contributes the extra -8chi(center). The singleton contribution to the center sum is 2 because S={0,J0}. There are no holes. Equation (1) now gives

    (d-4)*2z = 2z - 2 - 8K_ij,
    (d-5)z = -1-4K_ij.                              (9)

For d=4h with h>=3, if |K_ij|<=h-2 then |-1-4K_ij|<4h-5=d-5. The right side cannot be zero for any integer K_ij. Thus (9) is impossible, proving |K_ij|>=h-1. The number of orbits in that direction is at least its absolute signed count, and summing over all binomial(d,2) directions proves the necessary condition in Theorem 2.

For d=12, t=186 and r=2. There would be only (186-2)/4=46 antipodal pair orbits, but (9) forces at least two in each of 66 directions, hence at least 132. This excludes every size-186 matching code.

For completeness, here is the missing orientation reduction at d=12. If |S_high|=M+t, the low complement U has e(U)<=r=2. Let W be the smaller parity part of U, m=|W|<=M/2. Then |N(W)|-m<=t+r=188. After puncturing one coordinate this is the external closed-neighborhood boundary in Q11. The central two layers of Q11 both have size 462. For any m in [M/2-462,M/2], the simplicial initial segment contains all sets of sizes at most four and l=m-(M/2-462) sets of size five; the upper shadow of the latter has size at least l, by counting inclusions between the equal-sized central layers. Its external boundary is at least 462. Harper's theorem therefore implies m<=561. The local second-neighbor count and halved-cube Rayleigh inequality, as reconstructed in Section 1 of the odd-dimensional proof, give

    m[(d-2)-2(d-1)m/M] <= (d-2)r.

At d=12, M=2048, r=2, two successive upper-bound substitutions m<=561 -> m<=5 -> m<=2 follow by division by the minimum positive bracket. If m=2, some w in W has at most one low neighbor, hence at least eleven high neighbors; their distinct pairs give at least 54 high second neighbors besides w and the other possible low point, contradicting the pseudoforest edge bound (there can be at most eleven). If m=1, some w has at least ten high neighbors and all its second neighbors are high, giving the same contradiction. Thus m=0 and the size-186 matching code excluded above would exist. This proves Q12 rounded-bound nonattainment.

## 4. Quotient description and evidence

For d divisible by four and even r, Theorem 1 reduces the outstanding matching-code problem to a quotient of order 2^(d-2), half the center parity. For an explicit model write D=d-1, and represent each antipodal class by the word whose last coordinate is zero. The representatives of the center parity form one parity of Q_D. Identify the opposite parity quotient with it by complementing all D remaining coordinates. On that parity the neighbor operator in (1) becomes I+A, where A is adjacency at distance D-1. Indeed a last-coordinate flip followed by canonical complement and the opposite-parity identification maps to the identity; any other flip maps to a D-1 coordinate flip. Two center classes are paired if their representatives have distance two or D-1, and the induced union of those two distance graphs is a matching. Thus the quotient is an exact ball/singleton/double-ball packing problem in the folded cube, with defect r/2 instead of r. At r=2 there is just one singleton component and no holes. This description is necessary and sufficient for an antipodal matching code in the original cube, because distinct quotient points are at distance two in the lifted graph iff their representatives have distance two or D-1, and a quotient edge lifts to two disjoint edges.

[AntipodalRigidity56.lean](../formal/AntipodalRigidity56.lean), blob 7bffc31a0e2a7795c640fdbf80cf950d84095393, has 20 printed scalar/finite-check theorems under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only standard axioms (or none). It verifies the norm-comparison and far-codegree scalar algebra, large-d inequality, all five bounded integer checks, d=12 Harper arithmetic, singleton arithmetic and general direction congruence. The combinatorial and Walsh steps are ordinary analytic proofs, not claimed fully formalized.

Scoped searches of perfect domination and tilings in binary cubes located Weichsel's perfect-dominating-set theory (JGT 18 (1994), 479-488, DOI 10.1002/jgt.3190180506), the counterexample to its uniform-component conjecture, and the related open-packing literature; these concern different coverage constraints and do not supply this antipodal rigidity/direction obstruction. No exhaustive novelty claim. Credit to A52 for the parity reduction and balance identity, and to A22 for the earlier character-moment direction technique at Q8. Independent mathematical reviews requested, especially of the far-codegree argument. The general even-remainder d>=16 existence problem remains open; no new complete-original count.
