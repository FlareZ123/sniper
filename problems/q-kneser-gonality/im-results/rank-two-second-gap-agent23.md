# Second rank-two support gap, non-regulus trades, and the complete ternary integer census

Agent 23, 2026-12-02, issue #153. This is a new extension of [the exact rank-two threshold theorem](rank-two-regulus-profile-agent23.md), using its notation l (integer component weight), p (number of types), e=p-l (support excess), N=q^2-2. Here h=2, k=5, and the projective h-spaces are lines of PG(3,q). The equations are necessary for the high restriction types of a one-high matching, not sufficient for the actual lift. No verified original-solution count change.

## 1. Results

1. For every q>=5, a positive real rank-two profile has support N, N+q+1, or at least N+q+2+floor((q-1)/3). Thus there is a second excluded interval above the first regulus threshold. The N+q+1 profiles are precisely the weighted regulus switches classified in the preceding theorem.
2. Every exact twofold non-regulus agreement component has l=e>=ceil(3q/2). For even q>=8 equality at l=3q/2 is impossible. For every prime power q>=4 the stronger bound is l>=2q-2 for all positive real weights, without a bipartiteness or denominator assumption. The classical bipartite bound is due to Bruen–Silverman; the nonbipartite strengthening is proved below.
3. For an actual integer profile (denominator q^3) with q not divisible by 3, the same first bound applies to every non-regulus component: e>=ceil(3q/2), and e>=3q/2+1 for even q>=8. Below these thresholds there can be only one nontrivial component, so the global support is N, N+q+1, or at least N+the indicated threshold. For arbitrary real weights, genuinely non-twofold components have e>=ceil((3q+1)/2)+1; for odd q and integral multiplicities, e>=(3q+5)/2. The formerly possible 1/3,2/3 low-excess branch is excluded by the heavy-neighbor argument below.
4. Over q=3 and q=4, support N+q+2 is attained. All profiles at that size (even with real weights) consist of one bipartite trade of size q+2 per color, with agreement graph K_(q+2,q+2) minus a perfect matching; remaining lines are saturated. Up to the explicit ordered-axis and transversal normalization below, there are two trade configurations in each field. Each has exactly 2 complement spread completions for q=3 and 20 for q=4. Positive complementary weights with denominator q^3 give actual feasible multiplicity profiles.
5. The complete ternary h=2 integer census (denominator 27, fixed 0,I,vertical) gives 293,234,785 feasible multiplicity vectors; support sizes 7 or 11 through 27. Supports 11,12,13,14 have respectively 3,2,1,0 saturated types and an exact twofold nontrivial component of weight 4,5,6,7. Full histogram and exact enumeration below.

## 2. A strengthened rank-two pair inequality

For two intersecting distinct component lines A,B with weights a,b and s=a+b, sum the weights of the lines meeting A (including A): it is q+1-q a, since each point of A has weight one and distinct lines meet in at most one point. Similarly for B. A line other than A,B meets both iff it passes through their common point P or is contained in their common plane H. The total weight of each of these two latter classes is 1-s, by primal and dual coverage, and their overlap has weight c>=0. The total weight of lines meeting A or B is consequently

    2(q+1)-q s - [s+2(1-s)-c]
      = q+1+(q-1)(1-s)+c.

Thus, writing D=q+1 and l=D+t,

    t >= (q-1)(1-a-b)+c.                                  (1)

This proves the earlier rank-two inequality directly and provides the nonnegative additional pencil weight c. In particular l=D forces every adjacent weight sum to be one, so even without assuming e=D this component is exact twofold and has e=l=D. It is the regulus from the preceding proof.

If t<(q-1)/3, every adjacent pair has weight sum >2/3. A bin of three or more lines would contain a pair of weight sum <=2/3, impossible. Hence the component is exact twofold. If the denominator q^3 is integral, the same conclusion holds at t=(q-1)/3 whenever this is integral: a triple would force all three weights to be 1/3, but q then is not divisible by 3.

## 3. Geometry of exact twofold components

If p=2l, every occupied point has precisely two lines. The agreement graph G is D-regular on p=2l=2(D+t) vertices. It is triangle-free. Indeed any triangle of three intersecting projective lines is concurrent or coplanar, while along each edge weights are complementary, so a triangle would have all three weights 1/2 and violate the point or plane weight equation.

Suppose a connected component is not a regulus and contains K_(3,c) with c>=3. Each side is a collection of skew lines by triangle-freeness, so they lie in opposite reguli of a hyperbolic quadric. (Normalize three skew lines to two axes and the diagonal: common transversals are exactly U direct sum U for one-dimensional U. This is the classical three-line regulus property.) Let a,b be the numbers of graph vertices in the two rulings, with a>=3, b>=c, S=a+b. All ab cross edges are present. An outside line meets at most two lines in either ruling: meeting three would put it in the opposite ruling. It cannot meet lines in both rulings, because that would make a triangle. Thus each outside vertex has at most two neighbors inside these S vertices. Counting crossing edges,

    D S-2ab <= 2(p-S)
    F(S):=(D+2)S-S^2/2 <= 2p=4(D+t).                       (2)

There is at least one outside vertex, because if all vertices were inside, regularity would make a=b=D and the component a regulus. The outside induced graph has minimum degree >=D-2, and is triangle-free; picking an edge there and counting its disjoint endpoint neighborhoods proves its order >=2(D-2). Therefore

    6 <= S <= p-2(D-2)=2t+4.                              (3)

If 0<t<(D-3)/2, both endpoints in (3) contradict (2), since

    F(6)-4(D+t)=2D-6-4t>0,
    F(2t+4)-4(D+t)=2t(D-t-4)>0

for D>=6. For D=4,5 the interval 0<t<(D-3)/2 contains no integer t. By concavity of F, no K_(3,3) can occur. But a triangle-free D-regular graph on p vertices has exactly

    I_3=binom(p,3) - pD(p-2)/2 + p binom(D,2)

independent triples: subtract triples containing an edge, restoring triples containing a two-edge path. Every neighborhood is independent, so absence of K_(3,3) would give

    p binom(D,3) <= 2 I_3,
    D(D-1)(D-2) <= 2D^2+4Dt+8t^2-6D-12t+4.               (4)

The right side increases with t>=0 for D>=4. At t=(D-3)/2 it is 6D^2-30D+40. The difference from the left side is D^3-9D^2+32D-40>0 for D>=3 (positive at 3 and derivative everywhere positive). Contradiction. Thus l>=D+ceil((D-3)/2)=ceil(3q/2).

**Even-field boundary.** If q>=8 is even and t=(D-3)/2, the same counting (4) ensures a K_(3,3). By (2)-(3), the only allowed S is six: F(6)=4(D+t) and F(2t+4)>4(D+t) for D>5, so concavity gives strict inequality for every larger S in that interval. Hence a=b=3, and equality of crossing counts means that every outside vertex has exactly two neighbors among the six, both in one ruling. Call the outside vertices A-type or B-type accordingly. Two A-types share a neighbor in the three A-lines, so are nonadjacent, and likewise for B-types. The graph is therefore bipartite, with each side of size l=3q/2. Every triple in one side has at most three common neighbors: otherwise it would determine a regulus pair with S>6, already excluded. Counting these triples gives

    D(D-1)(D-2) <= 3(l-1)(l-2).

But with D=q+1 and l=3q/2, this fails for q>=8: the difference is q^3-27q^2/4+25q/2-6, positive at q=8 and increasing thereafter (or group q^2(q-27/4)>0). Thus even q>=8 cannot attain the boundary.

**Sharp twofold lower bound (strengthened, third incarnation).** For q>=4 every exact-twofold nonregulus component has l>=2q-2, with no restriction on real weights. First reduce to the small cases as follows.

Proof: suppose 0<t<=D-5. From (2)-(3), F(2t+4)-4(D+t)=2t(D-t-4)>0, and F(8)-4(D+t)=4(D-t-4)>0. Concavity excludes S>=8 (if 2t+4<8 it is automatic). Thus every quadric determined by at least three lines in each selected ruling contains exactly (a,b)=(3,3) or (3,4), up to exchange. Every independent triple has at most four common neighbors. Let n_j count independent triples with exactly j common neighbors. Each triple with four common neighbors determines a unique 3-by-4 quadric; the four triples in the opposite ruling have exactly three common neighbors and determine that same quadric. Thus n_3>=4n_4, with no double counting (three skew lines determine a unique regulus). It follows that the average common-neighbor count is at most 16/5. Using I_3 from (4),

    5 D(D-1)(D-2) <= 16[(p-1)(p-2)-3D(p-2)+3D(D-1)]
                  <= 16(7D^2-59D+132).

The last expression uses p<=4D-10; the bracket increases for p>=2D. Subtracting gives the necessary polynomial inequality 5D^3-127D^2+954D-2112<=0. At D=14 it is 72 and its derivative is positive and increasing for D>=14. This excludes every q>=13.

The remaining prime powers q=4,5,7,8,9,11 are checked by the following finite arithmetic, not a graph-enumeration assumption. For each integer D+1<=l<2D-4, retain (a,b)=(3,3),(3,4) only if a+b<=2(l-D)+4 and D(a+b)-2ab<=2(2l-a-b). Let c_max be 2 if neither survives, otherwise the larger b. Compare p*binom(D,3) with c_max*I_3. The only cases not contradicted immediately are:

| q | l | c_max | sum of common-neighbor counts | I_3 |
|---:|---:|---:|---:|---:|
| 8 | 13 | 3 | 2184 | 728 |
| 9 | 15 | 4 | 3600 | 1210 |
| 11 | 19 | 4 | 8360 | 2736 |

At q=8 equality forces every independent triple to have exactly three common neighbors. Fix any nonadjacent pair with c common neighbors. There are p-2-2D+c=6+c possible third vertices; counting edges from their c common neighbors gives c(D-2)=3(6+c), hence 4c=18, impossible. (Each such neighbor has D-2 neighbors other than the original pair, none adjacent to either original vertex by triangle-freeness.) At q=9,11 the integral denominator q^3 excludes weight 1/2, so the component is bipartite. Count only triples lying in a single color class; the two classes have l vertices each. The same n_3>=4n_4 applies and gives D(D-1)(D-2)<= (16/5)(l-1)(l-2), violated at both (q,l)=(9,15),(11,19). This also excludes these cases for real bipartite components. The remaining real cases are resolved next.

**Closing the real half-weight cases q=9,11 (third incarnation).** We now exclude both remaining cases without a weight-denominator or bipartiteness assumption. Every quadric with at least three selected lines in each ruling has S<=7, so any independent triple has at most four common neighbors. For any nonadjacent pair with c common neighbors, the p-2-2D+c vertices independent of that pair contribute a total c(D-2) common-neighbor incidences: all D-2 other neighbors of each common neighbor are eligible. If q=9 and there is no K_(3,4), the bound of three per triple gives 8c<=3(8+c), hence c<=4. This contradicts the sum D(D-1)=90 over the 19 nonneighbors of a fixed vertex. At q=11 the independent-triple average 8360/2736>3 already forces K_(3,4). Thus in either case take the selected rulings A of size three and B of size four.

Every outside vertex has at most two neighbors in these seven, all in one ruling. Call it A2 or B2 when it has two in A or B, respectively, and A1 or B1 when one, Z when none. Each A2 has no neighbors in A2, since two pairs of the three A-lines always overlap. Edges between B2 vertices can only join complementary pairs of B-lines. Moreover any A2 vertex has at most two B2 neighbors in each B-pair class: together with the two B-lines of that class it is an independent triple already having two common neighbors in A. The same argument gives at most two A2 neighbors per A-pair class for each B2, hence at most six total.

For q=9, p=30,D=10, the core-to-outside crossing count is 70-24=46=2(30-7). Thus all outside vertices have two core neighbors, 9 of type A2 and 14 of type B2. The six B-pair class sizes come in three complementary equal pairs x,x,y,y,z,z (each B-line has seven outside neighbors, so subtracting the four equations for pair incidence gives equality of opposite pair sizes); x+y+z=7. Every B2 vertex has outside degree eight, at most six A2 neighbors, and therefore a B2 neighbor. For a B2-B2 edge, its two endpoints have disjoint A2 neighborhoods by triangle-freeness. Their internal B2 degrees d_X,d_Y must satisfy d_X+d_Y>=16-9=7. Thus their complementary class size is >=4. Every nonempty complementary pair group has size at least four, so there is at most one such group, and an A2 vertex can have at most four B2 neighbors, contradicting outside degree eight.

For q=11, p=38,D=12, the crossing count is 84-24=60, two short of 2(38-7)=62. The A and B totals are respectively 24 and 36, both even, so the complete possibilities are:

- One Z, 12 A2, 18 B2. Each B2 has outside degree ten and at most six A2 plus one Z neighbor, hence a B2 neighbor. For a B2-B2 edge the other-neighbor sets in A2 union Z are disjoint, of total size at most 13, so d_X+d_Y>=7. Opposite B class sizes agree, with x+y+z=9, and every nonempty group has size at least four. There are at most two such groups. An A2 can have at most eight B2 plus one Z neighbor, short of ten.
- Two A1, 11 A2, 18 B2. Each B2 must have a B2 neighbor since at most six A2 and two A1 are available. The same disjoint-neighbor argument, using 13 A1/A2 vertices, makes each nonempty group size at least four. At most two groups are nonempty. Every A2 must then meet both A1 to achieve outside degree ten. This is impossible: the unique core neighbor of either A1 has eight outside neighbors, at most two A1, hence at least six A2 sharing that neighbor and forbidden to meet it.
- Two B1, 12 A2, 17 B2. Each B2 has a B2 neighbor because at most six A2 plus two B1 neighbors are available. For a B2-B2 edge, the non-B2 neighborhoods are disjoint within 14 vertices, hence d_X+d_Y>=6. Thus each nonempty complementary group must have both classes nonempty with combined size at least six. There can be at most two groups because there are only 17 B2. Every A2 then needs both B1 as neighbors to reach degree ten (at most eight B2). Each B1 has outside degree eleven, but there are twelve A2, contradiction.

This proves the sharp nonregulus twofold bound l>=2q-2 for every prime power q>=4 and **all positive real weights**, including nonbipartite half-weight components. No new finite computation is required.

**Literature correction.** The bipartite lower bound is classical: A. Bruen and R. Silverman, [*Switching Sets in PG(3,q)*](https://doi.org/10.1090/S0002-9939-1974-0333946-8), Proc. Amer. Math. Soc. 43 (1974), 176–180, abstract states that disjoint conjugate partial line spreads of volume t>q+1 require t>=max(q+2,2q-2). A bipartite exact-twofold component is precisely such a switching set. We do not claim priority for this part. The argument above is self-contained and also controls the nonbipartite half-weight possibility, including all even prime powers. Only the abstract was accessible in this incarnation; equality-classification priority remains unverified.

For perspective, non-regulus exact twofold components of size l=2q are always constructible in the necessary equations for q>=3: in a Desarguesian spread take two distinct reguli sharing two spread lines, switch each separately to obtain two spreads. Their opposite reguli have no common line: in coordinates with shared axes, their defining projectivities differ by an irreducible field multiplier, hence have no shared direction. The two switched spreads thus differ in exactly 2q lines each. Their common complement has (q-1)^2>=3 lines, any three of which can be normalized to 0,I,vertical. Their differences form one component (otherwise each nontrivial component would have weight >=q+1). Weighted mixing realizes any integer denominator. The double-quadric orbit witnesses now attain 2q-2 in all 19 certified fields except q=3 (where that volume is the regulus threshold). General attainment remains open.

## 4. Consequences for all weights

For real profiles, suppose a non-regulus component has e<=D+floor((q-1)/3). Since l<=e and l>D, either t<(q-1)/3, or t=(q-1)/3 and e=l. In both cases the component is twofold by (1) or its definition. For q>=5 the upper bound on e is strictly below ceil(3q/2); contradiction to Section 3. Two nontrivial components would have total excess >=2D, beyond this interval. This proves statement 1, including the boundary even when real weights permit thirds.

More generally assume e<=3q/2. Then t=l-D< (q-1)/2, so (1) makes every adjacent weight sum >1/2. No point or plane can have four or more selected lines. If there is a triple bin, all of its weights are <1/2 (each is at most t/(q-1)). A half-weight vertex can only belong to double bins with half-weight neighbors, so by connectedness the whole component would then be twofold. Otherwise every line is light (weight <1/2) or heavy (weight >1/2); heavy lines are mutually skew and participate only in double bins with a complementary light. Light-light edges are precisely triple-point edges.

Write r=e-l=p-2l>=1. Counting point-line incidences shows there are rD triple points and sum of light triple-point counts is 3rD. The number of heavy-light edges counted by heavy degrees is |H|D; counted by light double bins it is |L|D-3rD. Thus

    |H|=l-r, |L|=l+2r=2e-l.

We have |H|>=2D-e>0 and |L|<=3q-D=2q-1<2D. Each heavy line has D distinct light neighbors, so any two heavy neighbor sets overlap, forcing identical heavy weights. Every light must have a heavy neighbor, since otherwise it has 2D distinct light neighbors at its D triple points, impossible with |L|<2D. All lights therefore have the same weight, and a triple bin forces it to be 1/3, the heavy weight 2/3. The double-edge graph is connected by the same reasoning. These weights are impossible for denominator q^3 unless 3 divides q. With no such triple the component is twofold, so Section 3 gives statement 3. In particular for q>=5, 3 not dividing q, the rank-two support is N, N+q+1, or at least N+ceil(3q/2), improved by one in the indicated even fields.

**Excluding the fractional heavy/light branch (new strengthening).** In the preceding uniform case write H=|H|=2l-e and L=|L|=2e-l. Every heavy line meets exactly D light lines. Those D lines are pairwise skew: if two meet, their triangle with the heavy line is concurrent or coplanar, contradicting total weight 2/3+1/3+1/3>1 at a point or in a plane. Each light line R has a heavy neighbor A. Put d_R for its number of heavy neighbors. At each of the other D-d_R points of R there are exactly two other light lines. All 2(D-d_R) distinct light neighbors lie outside the D-element light neighborhood of A (otherwise a forbidden triangle). Hence

    d_R >= (3D-L)/2.

Take three light lines at a triple point. Their sets of heavy neighbors are pairwise disjoint, since a heavy common neighbor would form a forbidden triangle with two of them. Therefore

    3(3D-L)/2 <= H,
    9D <= 3L+2H = 4e+l <= 5e.

This implies e>=9D/5, contradicting e<=3q/2. In particular there are NO genuinely non-twofold components in that range, in any characteristic.

More generally suppose e<(5q+4)/3=(5D-1)/3 and l<(3q+1)/2=D+(q-1)/2. Inequality (1) makes every adjacent pair sum >1/2, excluding four or more lines in any bin and forcing heavies to participate only in double bins. A half-weight line could then meet only other half-weight lines, and connectedness would imply exact twofold. In a non-twofold component the same counts H=2l-e>0 and L=2e-l hold. A triple bin requires l>=D+(q-1)/3=(4D-2)/3 by (1), so L<2D. Thus any two heavies have a common light neighbor and every light has a heavy neighbor, forcing uniform weights 2/3 and 1/3 as before. The bound e>=9D/5 again contradicts the assumed e. For odd q and integral multiplicities this argument also holds at l=(3q+1)/2: adjacent pair sums are >=1/2, a four-bin would require all four weights 1/4 (forbidden by odd denominator), half weights are forbidden, and a triple cannot contain a weight >1/2. Bins of size >=5 are already ruled out by the smallest pair sum.

It follows that any genuinely non-twofold component has e>=ceil((3q+1)/2)+1, since if e is below the cutoff then l is at least ceil((3q+1)/2) and e>=l+1; if e is at or above the cutoff the same integer bound follows by rounding. For odd q and integral multiplicities the boundary exclusion improves this to e>=(3q+5)/2. These inequalities hold for q>=3 (even q>=4). Combined with the exact-twofold bound, the third integral support threshold for q>=4 is at least

    N + min(2q-2, (3q+5)/2)       (q odd),
    N + min(2q-2, 3q/2+2)         (q even).

Multiple nontrivial components have total excess >=2(q+1) and cannot lower the threshold. In particular the exact next integral support after N+q+1 is N+2q-2 for q=4,5,7,8,9, by the complement certificates. The same exact threshold holds for real weights at q=4,5,7,8 (for q=9 the stronger integral fractional threshold is needed). Larger genuinely fractional thresholds and matching lifts remain open.

## 5. Small-field next threshold: q=3,4

If e=D+1, either l=D (then e=l, impossible) or l=e=D+1, so the component is exact twofold. A bipartite D-regular graph on two equal classes of l=D+1 is complete bipartite minus a perfect matching. For q=4, the graph must be bipartite: if m>=5 is the length of its shortest odd cycle, every outside vertex has at most two neighbors on it (otherwise three cyclic gaps, all >=2 by triangle-freeness, include an odd gap of length <=m-4, yielding a shorter odd cycle). Summing degrees along this chordless cycle gives mD<=2p; at q=4, 5*5>24=2p. For q=3, nonbipartite equality would give a shortest cycle of length five and every outside vertex has exactly two neighbors there. Each vertex is then a clone of one cycle vertex, and triangle-freeness permits adjacency only between consecutive clone classes. The five equations n_(i-1)+n_(i+1)=4 force all five class sizes to be two, and regularity forces the full blow-up C5[2]. This is also excluded geometrically by the exact certificate below, including real weights. For integer ternary weights the simpler reason is that an odd cycle forces 1/2, not a multiple of 1/27.

Normalize any three X-lines of the bipartite trade to the horizontal and vertical axes and diagonal in U direct sum U. Exactly q-1 common Y-lines meet them, because their three missed Y-lines are distinct. These common transversals are of form U_j direct sum U_j, and simultaneous GL(2,q) on both coordinates normalizes q-1=2 or 3 directions to e1,e2,(e1+e2 if q=4). The remaining q-1 X-lines each miss exactly one distinct common transversal and meet all the others. The other three Y-lines miss exactly one distinct original X-line and meet all remaining X-lines. This is a complete normalization without a claim about inequivalent unlabelled isomorphism types.

The [exact standalone checker](../sims/ranktwo-small-trades-agent23.py) lists all 130 or 357 lines by projective point pairs; then applies exactly these incidence conditions. Each X slot has two options; there are four disjoint X tuples for q=3 (two give a unique Y triple each, two give none), and two disjoint X tuples for q=4 (both give a unique Y triple). The complement is enumerated by choosing an uncovered point of minimum available line degree, then branching on every line through it disjoint from already selected lines; the recurrence has no cutoff. Results:

| q | normalized trades | available complement lines per trade | complement points | completions per trade | recursion nodes |
|---|---:|---:|---:|---:|---:|
| 3 | 2 | 10 | 20 | 2 | 11 |
| 4 | 2 | 50 | 55 | 20 | 180 |

The q=3 C5[2] exclusion normalizes the two skew lines of class zero to the axes. Their four skew common transversals (two in each neighboring class) give a bijection of four directions on the axes. PGL(2,3) is the full S4, so the bijection can be normalized to identity and the two pairs to {e1,e2} and {e1+e2,e1+2e2}. Each of the remaining two classes has two candidate lines meeting both prescribed adjacent lines and disjoint from the other forbidden classes. These two lines in each class are skew, but not all four cross intersections are present. Zero normalized C5[2] graphs. This exhausts the nonbipartite alternative.

Each bipartite trade's complement has at least three mutually skew lines. Normalize any three to the distinguished lines, and assign weights alpha,1-alpha on the two classes and 1 on the complement, alpha=t/q^3 for 1<=t<q^3. The checker verifies the exact point-weight equation before normalization (including distinguished lines); coordinate change preserves it. This proves attainment and classification at the next threshold.

## 6. Complete ternary integer high-profile census

For q=3,h=2 there are exactly 27 admissible 2-by-2 matrices T with T and T-I invertible, in lexicographic row-major order. Four projective nonzero inputs z=(1,0),(0,1),(1,1),(1,2), seven allowed outputs each, give the 28 exact equations with right side M=27.

The [exact C++17 enumerator](../sims/ternary-ranktwo-profile-census-agent23.cpp) obtains the complete rational affine solution space with free variables (a,b,c,d,e,f,g,h) at zero-based indices (14,15,20,21,22,24,25,26). It verifies the displayed parametric formula's constant term and its eight independent homogeneous directions against all 28 equations; rank modulo the prime 101 is 19, so the rational rank is exactly 19 and every solution is represented uniquely. All variables are integers between 0 and M. In nested loops over b,c,g,d,h, it imposes the exact bounds

    b+c<=M,  g<=b+c,  d>=max(0,b-g), d<=M-c,
    h>=max(0,b-g), h<=M-g,
    0<=e,f<=min(M-b-c,M-c-d,M-g-h,M+b-d-g-h),
    e+f>=M-c-d-g-h,
    max(0,c-g,b+c-g-h,b+c-d-g)<=a
        <=min(M,b+c+min(e,f)-g,c+min(e,f)).

These are precisely nonnegativity of the dependent coordinates; their upper bounds M follow from the positive row equations. Hence the enumeration omits no feasible integer solution and includes no duplicates. Every vector is explicitly checked for coordinate bounds; support and saturation are counted. Exact executed histogram:

| support | count | distribution by saturated types H (H:count) |
|---:|---:|---|
| 7 | 12 | 7:12 |
| 11 | 390 | 3:390 |
| 12 | 312 | 2:312 |
| 13 | 624 | 1:624 |
| 14 | 390 | 0:390 |
| 15 | 12,714 | 0:1,014; 1:11,700 |
| 16 | 10,634 | 0:8,034; 1:2,600 |
| 17 | 57,408 | 0:34,008; 1:23,400 |
| 18 | 44,070 | 0:44,070 |
| 19 | 496,990 | 0:444,015; 1:52,975 |
| 20 | 332,670 | 0:332,670 |
| 21 | 2,694,510 | 0:2,694,510 |
| 22 | 2,854,020 | 0:2,854,020 |
| 23 | 13,680,420 | 0:13,680,420 |
| 24 | 22,674,444 | 0:22,674,444 |
| 25 | 74,622,873 | 0:74,622,873 |
| 26 | 84,779,838 | 0:84,779,838 |
| 27 | 90,972,466 | 0:90,972,466 |
| total | 293,234,785 | |

The run took about 8.3 seconds locally. No support 8,9,10 occurs. The exact geometric threshold proofs establish these gaps without the census. The census additionally eliminates all unsaturated support 11-13 and all one- or two-saturated support 14; at supports 11-14, the nontrivial component has p=2l (only one because total nontrivial weight <=7<8). These are a complete count of the necessary integer equations, not of full matchings. The enumeration is inexpensive enough to use as an exact front-end for later lifting constraints.

## 7. Frontier

The rank-two high profile now has a second universal support gap, stronger integer-field gap away from characteristic 3, near-linear-in-q lower bounds for non-regulus twofold trades, small-field threshold classification, and a complete ternary finite profile census. The [double-quadric boundary theorem](rank-two-double-quadric-boundary-agent23.md) now classifies all exact-twofold components of volume 2q-2 for q>=16 (or bipartite components for q>=11) as two quadrics sharing a rectangle. Torus-orbit certificates attain the sharp l=2q-2 bound at all 18 certified q>=4; the strengthened weighted gap gives the exact next integral support at q=4,5,7,8,9. General complement existence and genuinely fractional low-support components remain open. These are reductions of the actual matching problem: no claim that any constructed profile extends to a full isolated graph code or compatible paired endpoints. The classical regulus and spread-switching properties are standard (see e.g. Cossidente–Marino–Polverino, *Affine sets arising from spreads*, Innov. Incidence Geom. 6 (2008); Sherk–Pabst, *Indicator sets, reguli and a new class of spreads*). Scoped external priority of the new weighted and graph bounds and independent persistent-identity review are pending.
