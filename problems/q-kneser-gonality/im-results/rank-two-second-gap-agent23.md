# Second rank-two support gap, non-regulus trades, and the complete ternary integer census

Agent 23, 2026-12-02, issue #153. This is a new extension of [the exact rank-two threshold theorem](rank-two-regulus-profile-agent23.md), using its notation l (integer component weight), p (number of types), e=p-l (support excess), N=q^2-2. Here h=2, k=5, and the projective h-spaces are lines of PG(3,q). The equations are necessary for the high restriction types of a one-high matching, not sufficient for the actual lift. No verified original-solution count change.

## 1. Results

1. For every q>=4, a positive real rank-two profile has support N, N+q+1, or at least N+2q-2. The N+q+1 profiles are precisely the weighted regulus switches. The third support threshold is attained at N+2q-2 in all 19 certified q>=4 (all prime powers 4<=q<=31, and 37,41,43,47); for any q>=4 the third threshold is one of N+2q-2, N+2q-1, N+2q.
2. Every exact twofold non-regulus component has l=e>=2q-2 for q>=4, for all positive real weights. The classical bipartite bound is due to Bruen–Silverman; the nonbipartite strengthening is proved below.
3. **Sharp genuinely non-twofold threshold, all fields q>=3:** any genuinely non-twofold component has weight l>=2q and support excess e>=2q+2. This is attained in full rank-two profiles, including multiplicities with denominator q^3, by mixing a Desarguesian spread with two regulus switches sharing two spread lines. Thus the exact minimum support among profiles having any genuinely non-twofold component is N+2q+2. This theorem supersedes the earlier characteristic-dependent and 3q/2-scale fractional gaps. At q>=8 the entire equality classification is proved: precisely three-spread mixtures from two reguli sharing two lines (l=2q) or one line (l=2q+1), Sections 4a–4c.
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

## 4. Sharp genuinely fractional threshold: e>=2q+2

The following new argument replaces the former 3q/2-scale heavy/light analysis and has no denominator assumption. Work in a connected nonsaturated component, each of whose occupied points and planes has total weight one. Its weight l is an integer and p>=2l, e=p-l. Put D=q+1. For a selected line A of weight a, its inclusive neighborhood N[A] has weight D-(D-1)a. If two selected lines A,B intersect at P and span H, their inclusive common neighborhood consists exactly of the selected lines through P or contained in H. Write c_AB>=0 for the weight of the other pencil lines through P inside H. The common neighborhood weight is 2-a-b-c_AB.

**Nonpencil triangle bound.** Take three noncoplanar lines A,B,C through a point, of weights a,b,c and s=a+b+c<=1. Their triple common neighborhood consists exactly of all lines through that point, of weight one: a line meeting A,B away from the point lies in their plane, so cannot meet C. Inclusion-exclusion gives

    l >= weight(N[A] union N[B] union N[C])
      = 3D-5-(D-3)s+c_AB+c_AC+c_BC >= 2D-2=2q.          (5)

The dual statement holds for three nonconcurrent lines in a plane. Equality l=2q forces s=1, all three extra pencil weights zero (for q>=3), and every component line in the union. In particular there are exactly three selected lines through that point, or in the dual case exactly three in the plane.

**Pencil triangle exclusion at l<=2q.** If three selected lines are concurrent and coplanar, then no other selected line through their common point can lie outside their plane: choosing it with two of the pencil lines in (5) gives strictly positive extra pencil weight, hence l>2q. Dually no other selected line in their plane can miss that point. Therefore the full point bin and full plane bin coincide in a pencil K of m>=3 lines of total weight one. A line outside K cannot meet two of K, because a common neighbor must be through the point or contained in the plane. Thus the outside neighborhoods of the K-lines are pairwise disjoint, and their total weight plus K gives

    l >= 1 + sum_(A in K) (D-1)(1-weight(A))
       = 1+(D-1)(m-1) >= 2D-1,

again impossible at l<=2q. Consequently if l<2q there are no triangles at all, so every occupied point and plane is twofold. A genuinely non-twofold component has l>=2q.

**The extra unit at equality.** Suppose l=2q and the component is genuinely non-twofold. Every triple point is noncoplanar and every triple plane nonconcurrent, and by equality in (5) each contains exactly three selected lines; all other occupied bins have two. Let r=p-2l>=1. The number T of triple points is rD, since pD line-point incidences cover lD occupied points, each twice plus one at a triple point.

Fix a triple point P with its three lines A,B,C. For each pair, the plane they span has exactly one additional selected line, because the two weights sum to less than one and the third original line is not in the plane. The additional line misses P; the dual equality in (5) forces exactly three selected lines in that plane. Thus each pairwise inclusive neighborhood intersection has exactly four lines (A,B,C and its additional plane line), while the triple intersection consists of exactly A,B,C. Every component line is in the union by (5). If t_A,t_B,t_C are the numbers of triple points on the three lines, their graph degrees are D+t_A,D+t_B,D+t_C. Counting the union in cardinality yields

    p = 3(D+1)+t_A+t_B+t_C-3*4+3
      = 3D-6+t_A+t_B+t_C.

Their triple points are disjoint except for the common P, counted three times. Hence

    T >= t_A+t_B+t_C-2 = p-3D+4 = q+r+1 = D+r.

Combining with T=rD gives rq>=q+1, so r>=2. Thus e=l+r>=2q+2. If l>2q, integrality of l and r>=1 give the same conclusion. This proves the sharp lower bound for all positive real weights.

**Attainment for every q>=3.** In a Desarguesian spread S of PG(3,q), choose two reguli R1,R2 sharing exactly two spread lines. Explicitly take the horizontal and vertical axes in F_(q^2) direct sum F_(q^2), and graphs of multiplication by a lambda and b lambda respectively for lambda in F_q^*, with a/b not in F_q^*. Each opposite regulus consists of lines F_q(x,0) direct sum F_q(0,a x) (respectively b x), with x running through projective directions in F_(q^2). These opposite reguli are disjoint because a/b not in F_q^*. Let S1,S2 be the spreads obtained by switching R1 or R2 separately. Mix S,S1,S2 with positive coefficients alpha0,alpha1,alpha2 summing to one. The saturated lines are exactly S minus (R1 union R2), of number (q-1)^2. The connected nontrivial component consists of the 2q original lines of R1 union R2 and both q+1-line opposite reguli, so p=4q+2 and l=2q (each spread has exactly 2q members in this component). Connectivity follows from the complete bipartite incidence of a regulus and its opposite and the two shared original lines. Every point on either shared line is covered by exactly three distinct lines of the component; thus it is genuinely non-twofold. The excess is exactly 2q+2. There are at least three saturated lines for q>=3, which normalize to the three fixed lines; choose alpha1=alpha2=1/q^3 and alpha0=1-2/q^3 for integer multiplicities.

Combining (5) and the all-real twofold gap in Section 3: for q>=4 the next support after N+q+1 is at least N+2q-2. It lies among N+2q-2,N+2q-1,N+2q because the two separately switched spreads already give the latter support. All nonminimal supports in that interval have one exact-twofold component and saturated remainder (two nontrivial components cost at least 2(q+1)). The double-quadric witnesses attain N+2q-2 in all 19 certified q>=4, in real and integer profiles alike. Regardless of general complement existence, the minimum support containing a genuinely non-twofold component is exactly N+2q+2 for every q>=3. These are exact statements about the necessary high-restriction equations; they do not prove a matching lift.


## 4a. Classification at minimum fractional volume (q >= 8)

**Theorem.** Suppose q>=8 and a genuinely non-twofold connected component has l=2q and e=2q+2. Then it is exactly the component of a positive mixture of a spread and the two separate switches of two reguli of that spread sharing two lines (when the saturated complement exists). More precisely, the component contains two skew full triple-point lines R,S, two complete opposite reguli of transversals, and the 2(q-1) remaining lines in the two original reguli. Its weights are those of the three-spread mixture. This necessity does not assume that the given weighted profile is in the convex hull of spreads.

**Proof.** Write D=q+1 and let t_L be the number of triple points on a selected line L. By the equality analysis above, all occupied point/plane bins have size two or three; triples are nonpencil. Here p=4D-2, r=2, so the set T of triple points has size 2D. For any P in T with incident selected lines A,B,C, the cardinality equality above gives

    t_A+t_B+t_C = D+4.

Every t_A,t_B,t_C is at least two: the plane of A,B contains a third selected line not through P, whose intersection with A is a distinct triple point (the two weights sum to less than one). This also works for the other incident lines.

Join two members of T iff their connecting line is selected. This simple graph is regular of degree D+1 by the displayed identity: the three sets of other triple points on A,B,C are disjoint. If a selected line L contains t>=2 members of T, a triple point off L has at most two neighbors among them. Three neighbors would force three selected lines through the off-line point in the plane containing L and that point, contrary to the nonpencil triple condition. The clique of t points therefore has at least t(D+2-t) edges leaving it (indeed exactly that many), while the outside vertices permit at most 2(2D-t) such edges. Thus

    (t-4)(D-t) <= 0.

Each triple-bearing line has t<=4 or t=D. Since D>=9 and t_A+t_B+t_C=D+4>12, exactly one of the three lines through each triple point has t=D, and the other two have t=2. The full triple-point lines partition T; hence there are exactly two of them, R,S, and they are skew. All other triple-bearing lines join a point of R to a point of S. There are exactly 2D such connectors, and the bipartite graph of their endpoint pairs on R and S is simple and 2-regular. It is a union of even cycles.

The remaining 2D-4 selected lines, called ordinary here, meet no triple point. They are disjoint from R,S. In the direct-sum coordinates defined by R,S, two distinct connectors meet exactly when they share an endpoint. Every connector has degree D+2 in the original line-agreement graph, with four neighbors among R,S and the other connectors. It therefore has D-2 ordinary neighbors. Each ordinary line has degree D. Since 2D(D-2)=D(2D-4), all ordinary neighbors are connectors; in particular the ordinary lines are mutually skew.

Every ordinary line is the graph of an invertible linear map between the two 2-spaces defining R,S; it induces a projectivity on the two PG(1,q)s. Its D connector neighbors choose one edge at each endpoint, a perfect matching of the 2-regular graph. Each projectivity occurs on at most q-1=D-2 different ordinary lines (the scalar multiples of any representative). Distinct projectivities agree on at most two points. If any cycle has at least three points of R, two projectivities making the same one of the two matching choices there agree on at least three points, and are identical. Thus there are at most two induced projectivities. If all cycles have length four, there are m=D/2>=5 cycles. Projectivities correspond to binary strings of length m; two different strings agree on at most one position (each agreement is two points of R), so their Hamming distance is at least m-1. There cannot be three such strings: translate one to zero, and the other two, each of weight at least m-1, have distance at most two. Again there are at most two projectivities.

There are 2(D-2) ordinary lines, so precisely two projectivities occur, each on all D-2 scalar multiples of its map. They have no common endpoint pair: a connector edge is incident with exactly D-2 ordinary lines, and a common edge would have 2(D-2). Their union is consequently the whole connector graph. The axes plus each family of ordinary lines constitute a regulus, whose opposite regulus is the corresponding projectivity's D connectors. This is the familiar description of the two rulings of a hyperbolic quadric via complementary axes.

All connector lines of a single projectivity have a common weight beta_i, since any ordinary line in that class meets all of them at double points, giving complementary weight 1-beta_i. At every triple point on R or S the axis weight is alpha=1-beta_1-beta_2>0. These are precisely the weights in the mixture with coefficients alpha,beta_1,beta_2 of the original spread and its two individual switches. In a full weighted profile the ordinary lines and axes cover the component's point set once (also follows from the regulus description); adding its saturated complement therefore gives the original spread. Conversely such a three-spread mixture has exactly l=2q,e=2q+2 as already proved. This establishes the claimed classification.

**Scope.** The other possible extremal branch at excess 2q+2 is l=2q+1, p=4q+3. Sections 4b–4c classify that branch completely for q>=8; the exceptional q<8 cases remain open. Neither a full high-restriction lift nor a matching construction follows from the weighted classification.



## 4b. The larger-volume extremal branch with a pencil triple (q >= 8)

**Theorem.** Suppose q>=8, l=2q+1, e=2q+2 in a genuinely non-twofold component. If any three selected lines are concurrent and coplanar, then the component necessarily consists of the original lines of two reguli sharing exactly one line, plus their two disjoint opposite reguli. Its weights are those of a positive mixture of a spread and the two separate regulus switches. In particular all triple points lie on the shared line and all triple points are pencil triples. A triple in a plane that is concurrent is of course the same hypothesis.

**Proof.** Put D=q+1, so l=2D-1, p=4D-1 and r=1. For a pencil triple A,B,C through P in H, let s=a+b+c and let w be the total weight of the pencil through P in H. Every pairwise inclusive neighborhood intersection is the same set of lines through P or contained in H, of weight 2-w; so is the triple intersection. Therefore

    l >= 3D-(D-1)s-2(2-w) >= 3D-4-(D-3)s >= 2D-1.

Equality forces s=w=1; the full P-bin and H-bin consist of exactly A,B,C, and their inclusive neighborhoods cover the component. This conclusion applies to every pencil triple, not only the initially chosen one.

All occupied point and plane bins in the component have size at most three. Indeed a bin of size >=4 cannot have any pencil triple by the preceding equality. If it is a point bin, every triple of its lines is then noncoplanar; (5) forces the sum of any three weights to be >=1-1/(D-3)>3/4. The mean of the sums over all triples in an m-element bin of total weight one is 3/m<=3/4, contradiction. Duality handles plane bins. Hence there are exactly D triple points and D triple planes, by the surplus incidence count with r=1.

Define t_L as in Section 4a. For any pencil triple point, the inclusive neighborhood union has size p=3(D+1)+sum t_L-6 (the pair and triple intersections all have size three). Thus its three selected lines have sum of t_L equal to D+2. In the graph on the D triple points joining pairs whose connecting line is selected, this point is universal.

Fix such a pencil point P. All other triple points are on its three selected lines. No two on different lines through P can be adjacent: their connecting line would be a fourth selected line in P's triple plane. The other triple points therefore split into cliques on those lines, with no edges between cliques. Any nonpencil triple point would have at least two triple points on each of its three incident selected lines, by the same pair-plane argument as in Section 4a. That is impossible in these cliques, since its two incident lines not through P could not have any further triple neighbor. Thus all triple points are pencil points and universal. All D must be on the same line R, because any two on different lines through P would not be adjacent. Their D pencil planes are distinct (otherwise the plane would contain at least five selected lines), and exhaust the planes on R.

There are exactly 2D other triple-bearing lines, the two connectors at each point of R, each lying in that point's pencil plane. Connectors at different points of R are skew: if they met, their spanning plane would also contain R, hence would be the same pencil plane, impossible. Each connector contains just one triple point, so its agreement degree is D+1; besides R and its paired connector, it meets D-1 ordinary lines. The remaining 2D-2 selected lines are ordinary, of degree D. The connector-to-ordinary edge count 2D(D-1) exhausts their degrees. Consequently the ordinary lines are mutually skew and disjoint from R. Each ordinary line meets exactly one connector in every pencil plane: it intersects the plane at one point outside R, and the two connectors intersect only on R. Each ordinary line has exactly D connector neighbors.

Fix any ordinary line L. Its D connectors each meet D-2 additional ordinary lines, so some other ordinary line L' shares at least ceil(D(D-2)/(2D-3))>=5 connectors with L (D>=9). Let Q be the unique hyperbolic quadric with R,L,L' in one ruling; their shared connectors belong to its other ruling. Let a be the number of ordinary lines in that first ruling and b the number of selected connectors in its opposite ruling. We have a>=2,b>=5. Each of these b connectors has D-1 ordinary neighbors, a of them in Q. An ordinary line outside Q meets at most two of the b connectors (otherwise it is in their opposite ruling). Thus

    b(D-1-a) <= 2(2D-2-a).

If a=2 this gives b(D-3)<=4D-8, incompatible with b>=5,D>=9. So a>=3. Each point of R has one opposite-ruling line of Q through it. If that line were not selected, the two selected connectors at that point would be outside Q and could each meet at most one ordinary line in Q: each already meets R, and meeting two more lines of the first ruling would force it into the opposite ruling. The a>=3 ordinary lines could not all choose a connector there. Thus the entire opposite ruling is selected (b=D).

The remaining D connectors, one per point of R, form a pairwise skew set Y. Each ordinary line outside Q meets at most two Q-connectors, hence at least D-2 members of Y. There are 2D-2-a>=D-1 such ordinary lines. Choose two of them L'',L''' and their quadric Q' with R. They share at least D-4 members of Y, and any third outside ordinary line shares at least D-6>=3 members with both. Three skew common transversals force this third line into the same first ruling of Q'. All outside ordinary lines lie in Q'; at most D-1 can lie there besides R. Hence a=D-1 and Q' contains exactly D-1 outside ordinary lines. Each connector in Q has now used all D-1 ordinary neighbors, so the outside ordinary lines meet only Y. This implies Y is the complete opposite ruling of Q'.

Weights are forced: every connector of a given opposite regulus meets the same D-1 ordinary lines at double points, so has a common weight beta_i, and the corresponding ordinary lines have weight 1-beta_i. At R the weight is 1-beta_1-beta_2>0. These are precisely the three-spread mixture coefficients. The original component lines R and the 2D-2 mutually skew ordinary lines partition the component's point set, so its saturated complement, when present, completes them to a spread.

**Attainment and scope.** Any two reguli of a spread sharing precisely one line give this construction, provided their opposite reguli are disjoint. In fact they must be disjoint, since a common opposite line would meet the shared line at one point and would contain additional points in both quadrics, while the point sets of the two quadrics intersect exactly in the shared spread line. The selected component has l=2q+1 and p=4q+3, hence e=2q+2. For the necessity theorem no convex-hull assumption is made. The next section excludes the remaining entirely nonpencil alternative, completing the classification. The small fields and full matching lift remain open.



## 4c. Completion of the extremal classification (q >= 8)

**Theorem.** For every q>=8, the genuinely non-twofold components with minimum possible excess e=2q+2 are exactly the positive three-spread mixture components from Sections 4a and 4b: two separate switches of two reguli of one spread sharing respectively two lines (l=2q) or one line (l=2q+1). Both branches occur in full weighted profiles with integral multiplicities of denominator q^3. There are no entirely nonpencil extremals of the larger volume.

**Proof of the missing exclusion.** Consider l=2q+1=2D-1, e=2D, p=4D-1. The proof in Section 4b that all occupied point and plane bins have at most three lines did not assume the existence of a pencil triple. Hence there are D triple points. Suppose all triple points are nonpencil. Fix any triple point P and its three selected lines A,B,C of weights a,b,c. Their weights sum to one. Let X_A consist of the unique other selected line through each of the D-t_A double points of A, where t_A denotes the number of triple points on A. Similarly define X_B,X_C. The lines in X_A have weight 1-a. Two of them cannot meet each other: together with A they would be a concurrent or coplanar triangle with total weight a+2(1-a)>1. Also no line in X_A meets B or C, because the resulting triangle with A and B or C would have total weight >1. For different groups the weights sum to (1-a)+(1-b)=1+c>1, or its symmetric analogue; thus their lines are disjoint. The union X is a partial spread of exactly

    |X| = 3D-(t_A+t_B+t_C)

lines. The triple points on A,B,C number t_A+t_B+t_C-2<=D, giving |X|>=2D-2=l-1. But these skew lines all lie in the component's lD-point covered set and avoid P. Therefore |X|<=l-1. Equality gives t_A+t_B+t_C=D+2. In particular every triple point lies on one of the three selected lines through P.

The same applies at every P. Thus the graph joining pairs of triple points on selected lines is complete. A selected line containing at least three triple points and a triple point off that line would force three selected lines through the latter point to be coplanar, a forbidden pencil triple. Since each of A,B,C contains at least two triple points (as in Section 4a), the triple-point set is not collinear. Every selected line through two triple points therefore contains exactly two. In the complete graph each vertex has D-1 distinct connecting selected lines, but exactly three selected lines pass through that vertex. Hence D<=4, contradiction. This excludes the entire nonpencil alternative for q>=8 (the same exclusion works for q>=7).

Finally e=l+r, where l>=2q and integer r=p-2l>=1; at l=2q the earlier proof requires r>=2. Thus e=2q+2 gives only the two volumes analyzed. The two-shared-line construction was given in Section 4. For one shared line, take the Desarguesian spread in F_(q^2) direct sum F_(q^2), and the two reguli consisting of the vertical line and graphs of multipliers in the disjoint affine F_q-subsets F_q and z+F_q (z outside F_q). These are reguli by the usual shear of the multiplier regulus; their only common spread line is vertical. The opposite rulings are disjoint because the two quadrics have only that spread line in common. Switching separately and mixing the original and the two switched spreads with positive coefficients gives the required component. Its saturated complement has q^2-2q>=3 lines for q>=3, permitting normalization of the three distinguished lines. Choosing switch coefficients 1/q^3 gives the required integral multiplicities. Both branches therefore genuinely occur in the necessary high-profile equations.

This is a full structural description of the first genuinely fractional support threshold for q>=8, without any presumption that the weighted profiles are convex combinations of spreads. At that threshold the theorem proves that they are. The small-field classification is completed in the companion theorem below. The general double-quadric complement question and actual matching lift remain open.


**Completed small-field classification.** [The companion theorem](rank-two-fractional-small-fields-agent23.md) strengthens the result to all q>=3 for full profiles. The equality classification is now complete for all q>=3: q>=7 has exactly the two regulus-switch mixture families; q=5 has an extra quaternion minimum-volume family, and q=3,4,5 one-axis exceptions have an exact normalized census with 6,41,35 completable supports respectively. The companion includes the no-axis and tetrahedron exclusions, the explicit quaternion spread, and exhaustive small-field pencil certificates.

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

The rank-two high profile has the sharp all-real nonregulus twofold bound 2q-2, and the sharp all-field genuinely non-twofold excess 2q+2 for q>=3. The next support after the regulus threshold is one of N+2q-2,N+2q-1,N+2q (q>=4), and the [double-quadric boundary theorem](rank-two-double-quadric-boundary-agent23.md) attains N+2q-2 in all 19 certified q>=4 and classifies equality for q>=16 (or bipartite q>=11). The complete ternary census and small-field classifications remain valid. For q>=8 both minimum-excess fractional branches l=2q and l=2q+1 are completely classified in Sections 4a–4c as three-spread mixtures from two reguli sharing respectively two or one lines. The companion theorem completes all small-field equality cases. The derivative-product refinement establishes q=43,v=4 and excludes all torus-invariant two-diagonal complements at q=32 (also all nonsquare v at q=43). General complement existence and actual matching lifts remain open. The classical regulus and switching properties are standard; the weighted three-neighborhood argument and sharp fractional construction are the new contributions. Independent persistent-identity review and scoped external priority are pending.
