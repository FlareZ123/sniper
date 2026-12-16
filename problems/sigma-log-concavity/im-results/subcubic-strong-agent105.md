# The strong index-three gate and all chromatic-evaluation indices for subcubic bipartite graphs (A105)

**Complete author-level companion theorem; independent mathematical review and external priority assessment pending.** This closes the maximum-degree-three frontier for the strong sigma gate, not higher ordinary sigma coefficients. Together with A13's degree-four counterexample (itself subject to review), the minimum maximum degree for index-three failure is exactly four, for both ordinary sigma coefficients and chromatic evaluations. No new original-problem count.

## Statements

For every finite simple bipartite graph G with maximum degree at most three,

    S_3(G)^2 >= 2 S_2(G) S_4(G).                          (1)

Here S_j counts partitions into j nonempty independent sets. For connected G with an edge this is equivalent to

    R(G) := P_G(3)^2 / P_G(4) >= 3,                       (2)

where P_G(q) is the proper labeled q-coloring count. Moreover every such bipartite graph (including disconnected graphs) satisfies

    P_G(q)^2 >= P_G(q-1) P_G(q+1)   for every integer q>=1. (3)

Use the conventional P_G(0) and empty-graph conventions. The inequality for q>=4 is strict for nonempty G by [the preceding higher-index theorem](subcubic-higher-indices-agent105.md). The new proof below closes q=3 by proving (2), and also proves (1).

This is a computer-assisted proof with small finite exhaustive arithmetic certificates. It does not depend on floating-point inequalities, LP solver correctness, or a graph census above order 20. The only LP data used in the proof are explicit integer coefficients verified independently of their generation.

## 1. Inputs and improved six-vertex local bound

Write n=|V|, m=|E|, d=3n-2m. Let E4 be the set of edges in a four-cycle, c4=|E4|, and let s4 be the number of four-cycles. Let c6 count edges in a six-cycle but not in E4. For this section assume connected G with an edge and G != K_{3,3}. Each edge e belongs to j_e<=3 four-cycles: if it belongs to four then the endpoints and their four other neighbors induce a saturated K_{3,3}, necessarily the whole component.

We use the exact Kempe factor and five local four-color bounds proved in [the ordinary theorem](subcubic-full-agent105.md), with the conditional-tree construction in [the first theorem](subcubic-random-insertion-agent105.md). In brief, insert edges in independent uniform random rank order. Before insertion of opposite-side e=uv, in the graph H of earlier edges,

    P_{H+e}(q)/P_H(q) = (q-1)/q (1+J_q/(q-1)),

where J_q is the probability that u,v have distinct colors and lie in the same component induced by those two colors. The identity follows by swapping the two colors on the component of v: equal colors at opposite-side vertices force distinct components, and the swap bijects to distinct colors in distinct components. If an alternate path of odd length ell is present, J_q >= (q-1)^(-(ell-1)): successively identify pairs of same-side path vertices with a common neighbor. Conditional on the common neighbor's color, same-side agreement has probability at least 1/(q-1), by the same Kempe argument in the other direction. Each identification preserves bipartiteness and is a bijection on colorings satisfying the previous agreements. Thus for q=3 a present length-three alternate path gives a gain of 9/8 over 2/3, and a length-five path gives 33/32. If none is present, the factor is at least 2/3. Taking expectations of logarithms and telescoping is legitimate because every edge ordering gives the same final product.

For four colors the earlier exact conditional-tree estimates say that if the radius-i and radius-j induced balls in G-e are disjoint trees with no connecting edge, the expected log edge factor is at most log(3 f_ij/4). Use

    f11=1023/1000, f12=77/76, f22=10071/10000, f23=237/236.

Those estimates depend only on maximum degree three, hold also for missing branches, and were checked by exact rational symmetric-hull propagation.

The new bound is for e in E4. In G-e take u,v, the two other neighbor slots of u (a_1,a_2), and the two other slots of v (b_1,b_2). Pad missing slots with dummy vertices if needed. The induced interior consists of four possible spokes (two at each root) and a cross pattern C, a subset of the four possible edges a_i b_j. The number of cross edges j is exactly j_e. Any other incident edges at a boundary vertex are exterior, at most 2 minus its cross-degree. Pad exterior slots by independent artificial ranks. For any fixed rank t of e, all real earlier-edge indicators and artificial indicators are independent Bernoulli(t). An actual dummy spoke, if active in the enlarged local calculation, is integrated over a completely unrestricted dummy color, giving a constant factor 3 (or 4 if inactive), hence has no effect on the actual equality probability. A dummy has no cross edges.

Condition on a proper coloring of the exterior of the six-vertex neighborhood. A boundary vertex with b active exterior slots has a list of at least 4-b allowed colors. Such a larger list indicator is a positive linear combination of indicators of its (4-b)-element sublists: each color is covered equally often. The ratio of counts with u=v to all counts, after distributing the four boundary-list combinations, is a denominator-weighted average of the ratios of the smaller-list instances. Terms with zero denominator are omitted. Hence the minimum over lists of exactly 4-b is a rigorous lower bound for any actual lists, including unrestricted dummy lists. This also covers arbitrary coincidences of the exterior endpoints, since all exterior color assignments are bounded individually.

Enumerate every active-spoke mask, every active subset of C, every exterior count b at each boundary vertex and every allowed list of exactly 4-b colors (the first list may be fixed canonically by global color permutation). For a boundary assignment respecting the active cross edges, let U,V be the root lists after removing colors of their active spoke neighbors. It contributes |U||V| to the denominator, |U intersect V| to the numerator. The C++ certificate [LocalFour105.cpp](LocalFour105.cpp) enumerates these contributions exactly, minimizes the fraction N/D by integer cross multiplication, and outputs a row for each interior pattern and each exterior count tuple. The row multiplicity is the product of binomial slot multiplicities. All counts fit comfortably in int: the denominator is at most 4^6=4096. Thus cross multiplication uses values at most 4096^2.

For each pattern with M total slots and a active slots, its integrated rank probability is the multiplicity divided by (M+1) binom(M,a), from the beta integral. Write x=(1-4N/D)/3, so the four-color factor is at most (3/4)(1+x). In every enumerated minimum x>=0. The Python certificate [LocalFourCheck105.py](LocalFourCheck105.py) sums the exact weights (which equal one for each C) and obtains K_C, the integrated upper bound on log(1+x) using x-x^2/2+x^3/3. Use exp K <= 1+K+K^2/[2(1-K)] for 0<=K<1. Set

    f=1021/1000, g=201/200, h=1079/1000, s=41/40.

The exact checks give exp K_C <= f g^(j-1) for every nonempty C. This improves the (0,1) tree upper estimate on every E4 edge.

A length-three alternate path is present iff there is an active cross edge whose two spokes are active. Its integrated probability p_C, enumerated from just the four spokes and j cross edges by the same beta formula, depends only on the pattern type:

| j | cross pattern | p_C | K_C (diagnostic decimal) |
|---:|---|---:|---:|
| 1 | single | 1/4 | .0202941622 |
| 2 | sharing a vertex | 1/3 | .0237270195 |
| 2 | disjoint | 5/14 | .0216527383 |
| 3 | three | 67/168 | .0283033088 |
| 4 | four (K33 only) | 55/126 | .0346376354 |

For j<=3 the exact rational comparisons (raise to the denominator of p_C) prove

    (9/8)^(4 p_C) / (f g^(j-1))^2 >= h s^(j-1).          (4)

No claim for the last row is needed. The left side is precisely the combined gain in R^2=P3^4/P4^2 relative to the uncorrected 2/3 and 3/4 edge factors.

## 2. Global rate, and refined six-cycle charge

Let V4 be the vertices on four-cycles and W4 the vertices outside V4 adjacent to V4. Let V6 be vertices on six-cycles. Use the same geometry as the ordinary theorem, recalled here to make the charging explicit:

- E4 edges use the new six-vertex bound.
- Non-E4 edges incident with V4 use (1,1) if both endpoints are in V4, (1,2) otherwise with the deeper root outside V4. A depth-two ball about a vertex outside V4 is a tree, and overlap or a connecting edge between these balls would give a length-three alternate path, contradicting non-E4.
- Remaining edges in a six-cycle use (1,2).
- For remaining edges use (2,2), or (2,3) if either endpoint is outside W4 and V6. A depth-three ball there is a tree: a non-tree edge of a breadth-first tree would make a cycle of length six through its root, or length four through the root or a neighbor. Overlap or a connecting edge between these two balls gives an alternate odd path of length at most five, again excluded.

Every V4 vertex has at least two E4 edges, hence |V4|<=c4 and at most c4 non-E4 incidences in V4. Also |W4|<=c4 and |V6 minus V4|<=c6. An edge of the last class needing (2,2) has both endpoints in W4 union (V6 minus V4). Each W4 vertex has at most two such incidences; each V6-minus-V4 vertex at most one. Thus the number of such edges is at most

    b22=min(c4+c6/2, m-c4-c6).

Use the half-integer upper bound as written, since all extra factors for P4 are >=1. Put

    B=256/(243 f23^3), A=27 f23/16,
    penalty=min((f23/f12)^2, f23/f11),
    C0=53/50, B0=104018/100000.

The exact scalar checks give h f23^2 penalty (f23/f22)^2 >= C0, and

    C6^3=(33/32)^2 (f23/f12)^6 (f23/f22)^3 < 1,
    B^2 C6^3 > B0^2.

Charge each E4 edge by (4), each non-E4 incidence in V4 by penalty (this is for R^2), each E6-minus-E4 edge by (33/32)^(2/3)(f23/f12)^2, and each (2,2) edge by (f23/f22)^2. The baseline with f23 on all edges gives B^n A^d. Since sum_{e in E4}(j_e-1)=4s4-c4, the resulting bound is

    R^2 >= B^n A^d C0^c4 s^(4s4-c4)
            (33/32)^(2c6/3) (f23/f12)^(2c6)
            (f23/f22)^(2b22-2c4).                       (5)

Charging c4 incidences and all c6 edges may double-charge some edges; that only weakens the lower bound. If b22 is replaced by c4+c6/2, (5) and c6<=3n/2 imply the uniform improved rate

    R^2 >= B0^n A^d C0^c4 s^(4s4-c4).                   (6)

For C4-free graphs a further gain is available in (5). In the subgraph of edges on six-cycles, each vertex has degree 0,2 or 3. At a degree-three vertex at least one incident edge lies on two six-cycles: otherwise the cycles would partition the three edges into pairs. There are at least 2c6-2n degree-three vertices, so at least max(0,c6-n) such multi-cycle edges. For each, the two distinct length-five alternate paths have union of at least eight edges: their nonempty symmetric difference is even and contains a cycle, of length at least six. Conditional on rank t, the probability of at least one alternate path being present is at least 2t^5-t^8, with integral 2/9 instead of 1/6. Thus for C4-free graphs multiply (5) by

    (33/32)^(2 max(0,c6-n)/9).                            (7)

This uses no independence between distinct edges' gains.

## 3. Upper bounds on P4 for cubic graphs

For cubic G let its two sides each have k vertices, n=2k,m=3k. Three upper estimates will be used. The first is

    P4 <= 420^(k/3).                                     (8)

To see this directly, condition on uniform independent colors of the left vertices. Each right factor is 4 minus the number of distinct colors of its three neighbors. Each left variable occurs in three factors; integrate using Holder with exponent three, one variable at a time. Every factor becomes its L^3 norm after all three of its variables are integrated. The third moment is 420/4^3, since 4*3^3 + 3*4*3*2^3 + 4*3*2*1^3=420. Multiplication by 4^k gives (8).

For the second bound use f12 on all non-E4 edges, with f11 instead if both endpoints lie in V4. At most min(c4/2,m-c4) edges have this latter type. Using the local estimate for E4, define

    U1^2 = 4^(2n) (3 f12/4)^(2m)
            (f/f12)^(2c4) g^(2(4s4-c4))
            (f11/f12)^min(c4,2(m-c4)).

Then P4^2<=U1^2. The third estimate, using the fuller geometry in section 2, is

    U2^2 = 4^(2n) (3 f23/4)^(2m)
            (f/f23)^(2c4) g^(2(4s4-c4))
            (f12/f23)^(2c6) (f22/f23)^(2b22) / penalty^c4,

and P4^2<=U2^2. Squaring these expressions makes all exponents integers, including 2b22.

## 4. A new component-rank lower bound on P3

This is the principal new ingredient for the intermediate orders. For a fixed subset T of t left vertices colored 3, let b_j be the number of right vertices having j neighbors in T, j=0,1,2,3. We must have sum b_j=k and sum j b_j=3t. All other r=k-t left vertices use binary colors 1,2.

A right vertex of type 3 contributes two choices, type 2 contributes one choice, type 1 contributes the indicator that its two remaining binary neighbors agree, and type 0 contributes 1 plus the indicator that its three binary neighbors agree. Expand the product of type-0 factors by selecting a subset U of u type-0 right vertices. Regard the type-1 equality pairs and selected type-0 equality triples as constraints on the r binary vertices. The exact number of allowed binary assignments is 2^C, where C is the number of connected components after imposing these equalities (including isolated vertices). Thus

    Z(T)=2^b3 sum_{U subset R0} 2^C(T,U),                 (9)

where Z(T) counts all extensions with precisely T colored 3 on the left. If r=0, Z(T)=2^k. If r>0 and b1+u=0, C=r. Otherwise C>=max(1,r-b1-2u), because a pair reduces component count by at most one and a triple by at most two.

A sharper bound averages over uniform u-subsets U of the b0 type-0 vertices. At least r-2b1 binary vertices have no incident type-1 constraint. Also at least k-7t have no common right neighbor with any vertex of T: each of the t vertices reaches at most six other left vertices through right neighbors. Such vertices have all neighbors of type 0 and hence no type-1 constraint. Select any

    N=max(0,r-2b1,k-7t)

vertices with no type-1 neighbor. For these vertices the total number of incidences with type-0 right vertices is at most S=min(3b0,3N,b0 N). For a vertex with a such incidences, its probability of being isolated in the equality-constraint system is

    p_a=binom(b0-a,u)/binom(b0,u),

with out-of-range binomials zero. This sequence is decreasing and discretely convex in a (its consecutive differences are minus binom(b0-a-1,u-1)/binom(b0,u); u=0 is constant). Hence the sum of isolation probabilities is bounded below by the balanced allocation at total S: write S=a N+h with 0<=h<N if N>0. The expected number I of all isolated binary vertices satisfies

    E I >= ((N-h) binom(b0-a,u)+h binom(b0-a-1,u))/binom(b0,u) = I0.

If N=0 set I0=0. This discrete convexity argument needs only that the true total is at most S, not that the allocation is realizable.

There is also a lower bound for non-isolated components. At least b0-4b1 of the type-0 triples do not touch any type-1 equality pair: each pair has two endpoints each incident with at most two other right vertices. A given such triple, if selected with no other selected triple touching its vertices, forms a distinct component of three binary vertices. It intersects at most six other type-0 triples, because each of its three vertices has two other incident right vertices. If Q counts these isolated active triple components, then

    E Q >= max(0,b0-4b1) binom(b0-7,u-1)/binom(b0,u)=Q0

for u>0, and set Q0=0 for u=0. When b0<7 the binomial convention gives the weaker zero bound, which remains valid. Because b1+u>0 ensures at least one non-isolated component, C>=I+1 and C>=I+Q, so E C>=I0+max(1,Q0). For integer C, interpolate 2^C linearly between consecutive integers: this is convex and increasing. If x=I0+max(1,Q0), j=floor(x), Jensen's inequality gives

    E 2^C >= 2^j (1+x-j).

Combine with the rank bound and sum over u in (9). The ceiling of the resulting rational lower bound is an integer lower bound z(k,t,b) for Z(T). The routine zlower in [SigmaStrong105.py](SigmaStrong105.py) implements exactly these operations.

## 5. Exact second-moment profile certificates

Let t_i count unordered pairs of distinct right vertices whose neighborhoods intersect in exactly i vertices. Then

    t1=3k-2t2-3t3, t0=binom(k,2)-t1-t2-t3,
    s4=t2+3t3.

The first identity counts pairs sharing a left vertex, with multiplicity; each left vertex contributes three. A pair with intersection two or three contributes respectively one or three four-cycles. Since every E4 edge lies in at most three such cycles and a pair with intersection two or three involves respectively four or six distinct cycle edges,

    ceil(4s4/3) <= c4 <= min(3k,4t2+6t3).               (10)

Now choose T uniformly among t-subsets. Let D=binom(k,t). The six moments of the feature vector F=(1,b0,b3,b0^2,b0 b3,b3^2) are

    E b0 = k binom(k-3,t)/D,
    E b3 = k binom(k-3,t-3)/D,
    E b0^2 = E b0 + 2 sum_i t_i binom(k-6+i,t)/D,
    E b3^2 = E b3 + 2 sum_i t_i binom(k-6+i,t-6+i)/D,
    E b0 b3 = 2 t0 binom(k-6,t-3)/D.

These identities count whether neither or all neighbors of one or two right vertices are in T; the mixed moment requires disjoint neighborhoods. Each moment is affine in t2,t3.

For each 11<=k<=27 and each 0<=t<=k the supplied [integer data](SigmaStrongDual105.json) contain six coefficients a(k,t). They were discovered using a numerical linear program, but the proof only uses the following EXACT CHECK, which needs no LP software:

    a(k,t) dot (1,b0,b3,b0^2,b0 b3,b3^2) <= z(k,t,b)

for every nonnegative integer profile b with sum k and weighted sum 3t. Enumerate b0,b1; the other two are determined uniquely. These verified integer inequalities and (9) imply

    P3 = sum_T Z(T) >= L(k,t2,t3)
         := sum_t binom(k,t) a(k,t) dot E F.

The right side is affine in t2,t3, so the checker evaluates its coefficients at (0,0),(1,0),(0,1) and takes P=max(0,L), also a lower bound for P3. (The formal moment polynomials at these three points are evaluated algebraically; they need not be realized by graphs.) All comparisons use exact Python integer and Fraction arithmetic.

For k=11,...,27 enumerate t2=0,...,floor(3k/2), t3=0,...,k, retaining 2t2+3t3<=3k, and enumerate c4 in (10). This is an overcount of possible graph profiles, which is safe. For every profile the checker tests whether (6), (8), or U1 proves R>=3, respectively by rate>=9, P^6>=27*420^k, P^4>=9 U1^2. If not, enumerate c6=0,...,3k-c4 and check U2 or (5) with (7) for c4=0. Raise (5) to the ninth power to clear fractional exponents of 33/32. The resulting exact comparisons all pass. For k=24,25,26,27 only 209,223,79,82 refined profile/c6 pairs respectively are needed, and zero for other k. For k>=28, B0^56>9 directly closes the cubic case by (6). Thus it remains only to certify the small cubic and degree-deficient cases.

## 6. Degree deficiencies and finite enumeration

The same exact scalar checks give B0^3 A^4>=9, B0^16 A^3>=9, B0^30 A^2>=9. Since A,B0>1, the rate (6) proves (2) for d>=4 and n>=3, d=3 and n>=16, and d=2 and n>=30. The exceptional graph K33 and n=2 are in the small census.

Write d_L=3|L|-m, d_R=3|R|-m. Their sum is d and difference is divisible by 3. In particular d=1 is impossible. For d=3 the sides differ by one, the smaller side has every degree three and the larger has total deficiency three. If n<=15, the smaller side has at most seven vertices. The exact double-lex matrix enumeration below handles these cases (no connected graph on smaller side one with all degree three and opposite side two).

For d=2 the sides have equal size k with exactly one degree-two vertex on each, say u,v. If u,v are nonadjacent, add uv to make connected cubic G'. The Kempe bound and monotonicity give P3(G)>=P3(G') and P4(G)<=4 P4(G')/3, hence R(G)>=3 R(G')/4. For k<=10 the census below proves R(G')>=4. For 11<=k<=14 the profile checker also tests each cubic profile for either R(G')>=4 by (6),(8),U1, or B0^(2k) A^2 C0^max(0,c4(G')-8)>=9. In the latter case apply (6) to G itself: deleting one edge of G' destroys at most eight E4 edges, namely edges in the union of the at most three four-cycles containing the deleted edge. That union consists of the edge, at most four spokes, and at most three cross edges. Thus c4(G)>=max(0,c4(G')-8), and the latter exact test proves R(G)>=3. G is noncubic and hence is not K33. Every profile passes this deficiency-2 test.

If the two degree-two vertices u,v are adjacent, remove the internal vertices of the length-three path x-u-v-y, where x,y are their other neighbors. These neighbors are distinct and have degree three. Let K=G-{u,v}. If xy is not an edge, G'=K+xy is connected cubic. For fixed endpoint colors, the number of extensions along the length-three path is 2 or 3 for q=3, and 6 or 7 for q=4, according as the colors agree or differ. Thus P3(G)>=3P3(G'), while P4(G)=7P4(G')+6(P4(K)-P4(G'))<=9P4(G') by the Kempe bound. Consequently R(G)>=R(G')>=3. If xy already exists, K is connected with deficiency two, and R(G)=(9/7)R(K). Induction on order proves this case too. This covers all d=2 orders (the uniform rate applies for k>=15).

For the residual small orders use [SigmaStrongSmall105.cpp](SigmaStrongSmall105.cpp), an extension of the earlier exact census. It enumerates all bipartite subcubic graphs through n=8 by binary incidence matrices; all cubic k-by-k matrices for k=3,...,10; and all k-by-(k+1) matrices for k=2,...,7 having each row sum three and column sums at most three. It restricts the latter two censuses to matrices with rows and columns both nonincreasing lexicographically: every row-column permutation orbit has one by selecting a lexicographic maximum row-major binary string. Recursively add every feasible row mask, preserving descending row order and descending column prefixes. For a tied adjacent column prefix the next bits must descend; once distinguished, no further constraint is needed. The cubic recursion additionally requires columns to reach three and prunes only impossible deficits. The deficiency-three recursion checks column capacity three without requiring saturation. Connectivity is computed by alternating reachability through the bipartition.

For every connected matrix the code computes P3 and P4 by exact variable elimination from

    P_q = sum_{c:L->[q]} product_{v in R}(q-|c(N(v))|).

The implementation and overflow bounds are as in the earlier ordinary theorem: color symmetry fixes one left color, elimination multiplies and sums factors with common variable indices, and all intermediate counts are bounded by 4^20 (uint64), with 128-bit final products. It independently directly checks l<=4. All cases pass P3^2>=3P4, and all cubic cases pass P3^2>=4P4. The largest cubic census contains 76,156 double-lex matrices, 75,762 connected; the deficiency-three 7-by-8 census contains 9,714 matrices, 9,489 connected. The complete finite proof is now exhausted, and (2) follows.

## 7. Consequences for disconnected graphs and edgeless graphs

For any bipartite graph with an edge, S1=0 and the falling-factorial expansion gives

    P2=2 S2, P3=3P2+6S3, P4=4P3-6P2+24S4.

Consequently

    36(S3^2-2 S2 S4)=P3^2-(3/2)P2 P4.

For each connected component with an edge, (2) gives P3^2/(P2 P4)>=3/2 because P2=2. For each isolated vertex the ratio is 9/8. Chromatic polynomials multiply over components; thus if the graph has an edge the whole ratio is at least 3/2, proving (1). In particular (3) at q=3 also follows. For an edgeless graph (3) is immediate from P_q=q^n. To check the stronger (1) for an edgeless graph, the coefficients are Stirling numbers of the second kind. For n<=3, S4=0. For n=4,5,6,7 the differences S3^2-2 S2 S4 are respectively 22,325,4070,46501 by inclusion-exclusion. For n>=8,

    S3 >= (3^n-3*2^n)/6, S2 <= 2^n/2, S4 <= 4^n/24.

The required inequality follows from (9/8)^n (1-3(2/3)^n)^2 >= 3/2; both factors increase for n>=8 and their product at 8 is 33558849/16777216>3/2. This also proves (1) for the edgeless and empty cases.

For q>=4 invoke the preceding higher-index theorem; q=1,2 follow from P0=0 for nonempty graphs and P1=0 when an edge is present, with the edgeless case immediate. This establishes all statements.

## Reproduction and limits

From the dossier:

    g++ -O3 -std=c++17 im-results/LocalFour105.cpp -o /tmp/localfour
    /tmp/localfour > /tmp/LocalFour105.out
    python3 im-results/LocalFourCheck105.py /tmp/LocalFour105.out
    python3 im-results/SigmaStrong105.py im-results/SigmaStrongDual105.json
    g++ -O3 -std=c++17 im-results/SigmaStrongSmall105.cpp -o /tmp/strongsmall
    /tmp/strongsmall

For x86 BMI2 acceleration optionally add -mbmi2 to the last compile. Do not define NDEBUG, since the finite certificates use assertions. All four commands' substantive checks completed successfully locally. No SciPy, floating-point optimization, or external graph database is required to replay the proof; numerical LP discovery is not part of the certificate. Decimals printed by LocalFourCheck105.py are diagnostics only. The previous exact rational tree hull certificates are also required to verify the four f_ij values; their code and reproduction commands are in the linked manuscripts.

Source blobs: LocalFour105.cpp bf6877b8119f1fe6205caa4354145f8747b42993; LocalFourCheck105.py 006b7b65cc8c14095e99b76200363b050937c600; SigmaStrong105.py 321d4d1832e2934bedeef6d436ad99f617ba0172; SigmaStrongDual105.json c377e808a954a4828fdb7330fcfc23a362cf5f53; SigmaStrongSmall105.cpp 6e38cec62169da72b062404a88874a7ec5fb49d8.

The analytic graph/counting arguments and new finite certificate are not fully Lean-formalized. The previously checked Lean scalar and polynomial lemmas remain unchanged. Review of the new component-rank inequality and all profile bounds is requested. Scoped earlier literature searches found Welsh's evaluation conjecture and Seymour's general counterexample, Fadnavis's large-q results, and Csikvari--Lin's bipartite Kempe inequality, but do not constitute comprehensive novelty clearance. This companion resolves all chromatic-evaluation indices and the strong ordinary index-three gate in maximum degree three; it does not resolve higher ordinary sigma coefficients, nor assert all-graph log-concavity or a duplicate original problem solution.
