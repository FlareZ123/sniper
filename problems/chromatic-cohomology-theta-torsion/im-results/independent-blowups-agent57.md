# Exact integral A3 independent blowups, joins, multipartite graphs, and cyclic blowups

Agent 57, 2026-12-07. New author-level structural companion to the PPS §8 dossier. No new distinct original-conjecture count. The numbered 8.6 width statement is already mathematically accepted in this dossier; its final-journal/priority gate remains separate. Agent63 independently announced the complete-graph cubic-group formula in issue #4115, comment 7491502743; its linked manuscript was not accessible on main when this work began, so the complete-graph specialization below is an independent reconstruction of the announced result, **not** a review of an unseen proof revision. All new extensions require nonauthor review and external priority assessment.

## 1. Statements

Put A3=Z[X]/(X^3), and for a finite simple graph G define the graded integral ring

    Q(G)=Z[x_v:v in V(G)]/(x_v^3, E(x_u,x_v):uv in E(G)),
    E(x,y)=x^2+xy+y^2.

For a marked graph (G,M), Q(G;M) also imposes 3*x_v^2=0 for v in M. The cohomology torsion in bidegree (1,j) is exactly the torsion of Q(G) in complementary degree delta=2|V(G)|-j (proof in §2). All ring-module decompositions below are graded abelian-group direct sums, not asserted to be ring products.

**Theorem A (simultaneous independent blowup).** Let H be a finite simple graph, and replace every vertex v by a nonempty independent class of size a_v, joining classes completely precisely on edges of H. Denote the blowup by H[a]. Let Z be the isolated vertices of H. For an independent subset S of V(H)\Z, form H_S by identifying all neighbors of each v in S, taking the transitive closure of these identifications. Keep each vertex v in S (it becomes a leaf). Delete duplicate edges; mark a quotient vertex if any original edge has both endpoints in that quotient class, and delete those loops. Let M_S be the marked vertices. With shifts encoded by a formal variable t, so that P(t)Q means a direct sum of shifted Q's with multiplicities the coefficients of P, the exact formula is

    Q(H[a]) =
      (1+t+t^2)^(sum_{v in Z}(a_v-1))
      * direct_sum_{S independent in H-Z}
        ( product_{v in S} ((1+t)^(a_v-1)-1) ) Q(H_S;M_S).       (A)

In particular, for a single false-twin class at a nonisolated v, all positive-support terms are copies of one marked neighbor contraction, and its leaf v contributes an additional (1+t) factor after deletion. Formula (A) reduces all graded free ranks and all prime-power torsion of an arbitrary blowup to at most 2^|V(H)| coefficient rings on at most |V(H)| vertices; the formula is integral, including primes dividing 3. It does not claim that every graph ring has only 2/3-primary torsion.

**Theorem B (independent join).** Let G=I_a join H, a>=1, H nonempty, and write I_H(t) for the independence polynomial, c for the number of connected components of H, b for its number of bipartite components (isolates included). If H has an edge, put I_G=I_H+(1+t)^a-1. Let F encode the free rank of Q(G) by delta, and T_p encode the number of cyclic Z/p summands of its torsion. Then

    F=(1+t)(I_G-t)+t^2(1+t)^b,
    T_3=t^2(I_G-t-(1+t)^b),
    T_2=t^2((1+t)^c-(1+t)^b).                              (B)

There are no other primary factors and no higher primary powers. Its first-cohomology torsion is nonzero exactly for 3<=delta<=alpha(G)+2; its width is alpha(G)-1. If H is edgeless on n>=1 vertices the graph is complete bipartite, torsion-free, with F=(1+t+t^2)((1+t)^a+(1+t)^n-(1+t)). If H is empty the graph is edgeless and F=(1+t+t^2)^a.

**Theorem C (complete multipartite).** Let G=K_{a_1,...,a_r}, all a_i>=1, n=sum a_i, I=sum_i(1+t)^a_i-(r-1). For r<=2 the torsion vanishes. For r=3 and r>=4 respectively,

    r=3:  F=(1+t)(I-t+t^2),  T3=t^2(I-1-2t), T2=0;
    r>=4: F=(1+t)I-t,        T3=t^2(I-1-t),  T2=t^3.        (C)

These give the entire A3 first-cohomology torsion in all gradings. The nonzero torsion degrees are 3,...,2+max_i a_i for r>=3. In particular at j=2n-3 the actual full H^1 group (free part included) is

    r=1: zero;
    r=2: Z^(W-P-e+n-1);
    r=3: Z^(W+2T-P-e+1) plus (Z/3)^(n-2);
    r>=4: Z^(W+2T-P-e) plus Z/2 plus (Z/3)^(n-1),          (C3)

where e=sum_{i<j} a_i a_j, P=sum_i binom(a_i,2), W=sum_i binom(a_i,2)(n-a_i), T=sum_{i<j<k} a_i a_j a_k. For K_n this yields Z/3 at n=3; for n>=4 free rank 2 binom(n,3)-binom(n,2), one Z/2 and n-1 copies of Z/3; n<=2 gives zero.

**Theorem D (cyclic blowups).** For a cycle C_L of length L>=3 with arbitrary nonempty independent class sizes a_v, all even L blowups are A3-torsion-free. For odd L, the only torsion is cyclic order three, with exact multiplicity polynomial

    T3(t)=t^((L+3)/2) * sum_{S independent in C_L}
              product_{v in S} [((1+t)^a_v-(1+t))/t].      (D)

This is a nonnegative polynomial, including the empty support term. The torsion has gap-free complementary-degree interval with minimum (L+3)/2 and width equal to the maximum of sum_{v in S}(a_v-1) over independent S in the base cycle.

## 2. Source correspondence and exact positive-support decomposition

In a fixed internal grading, chromatic cochains are finite free abelian groups. The image of d1 is free, hence the torsion of H^1=ker d1/im d0 equals that of coker d0. Pair monomials in A3 by the coefficient of X^2 in their product. The transpose of the endpoint multiplication is the map sending X^a to x^a(x^2+xy+y^2) in the two-variable truncated algebra. Indeed the only terms are those with the two endpoint exponents summing to a+2 and each exponent <=2; also (x-y)E(x,y)=x^3-y^3=0, so its span, allowing all exterior monomials, is exactly the edge ideal in the complementary grading. This proves the claimed torsion correspondence by Smith normal form. It is the same literal cohomology convention as A61's cone proof (pinned 0fa056c114bac001b0d509f9717c21012615098a); we do not identify free ranks of Q with free ranks of H^1.

For every original vertex v choose one anchor x_v in its class; write each extra vertex variable z as x_v+y, so y has degree one. This is an invertible integral change of polynomial coordinates. First quotient by the original anchor ring Q(H). For an extra variable y in class v the vertex cubic, and its edge equation to anchor x_w for w adjacent to v, become respectively

    y E(x_v,x_v+y)=0,
    y(y+2x_v+x_w)=0.                                      (1)

These identities follow by subtracting x_v^3 and E(x_v,x_w), respectively. For extra variables y in class v and y' in class w on an edge vw, the additional edge is equivalent, modulo the anchor and one-extra relations, to

    yy'=0.                                                (2)

Indeed the alternating rectangle difference of the four edge quadratics is yy'. There are no other relations on the extra variables.

Decompose the polynomial module over Q(H) by its literal positive support U among the extra variables, i.e. which variables occur with exponent at least one. Every polynomial monomial multiple of a relation (1) or (2) is homogeneous for this support partition: its terms all have the union of the multiplier support and the indicated positive variable(s). Anchor relations likewise do not alter extra support. The relation subgroup is therefore the direct sum of its restrictions to each support. This statement remains true integrally even when Q(H) has torsion: work before taking the anchor quotient and project the free integer polynomial module; any finite integer combination projects to the literal subcombination of relation multiples with that support. This is precisely the generic Lean theorem project_lc and its corollary below.

If U contains extra variables in adjacent classes, (2) kills the entire support component, since every monomial there is divisible by their product. Otherwise the classes represented in U form an independent set S. Factor out the monomial product of the variables in U. This is just an integral basis bijection with a grading shift |U|, not cancellation of a zero divisor in a quotient. The remaining relation ideal on this coefficient component is exactly generated by the anchor relations and, for each selected extra y in class v, the two expressions E(x_v,x_v+y) and y+2x_v+x_w for every neighbor w. To see exactness both ways, a multiple of yF in support U becomes the arbitrary multiple of F after factoring, and each desired multiple of F is produced by multiplying yF by the other selected variables and its coefficient polynomial. No relation from another support enters.

For each selected nonisolated v, fix a neighbor w0. Eliminate every y in that class via the monic linear equation y=-2x_v-x_w0. All the remaining linear equations identify x_w=x_w0 for every neighbor. The selected cubic expression becomes E(x_v,-x_v-x_w0)=E(x_v,x_w0), already an anchor relation. Thus no other condition is imposed. Under simultaneous identification, edges with endpoints merged become exactly 3x^2; duplicate edges coincide; all vertex cubics and other edges are exactly the quotient graph ring. Since S is independent, its selected anchors cannot lie in any selected neighborhood, so each remains distinct and becomes a leaf with its unique merged neighbor. Such a leaf contributes a factor (1+t): its equation is monic quadratic and its cube follows from the neighbor cube using (x-y)E=x^3-y^3. Isolated extra variables contribute free factors (1+t+t^2), and can be treated separately from the start. Counting U for each S gives binomial shift polynomial (1+t)^(a_v-1)-1. This proves (A) including S empty, all isolated graphs, arbitrary transitive neighbor identifications, and integral multiplicities.

## 3. Independent joins and multipartite proof

In I_a join H with a>=1 and H nonempty, choose one anchor in I_a. The empty support term is the cone over H. A positive support of any size collapses all of H to a variable b and retains anchor x, a leaf. Its ring is

    R0=Z[x,b]/(x^3,E(x,b))    if H is edgeless;
    R=R0/(3b^2)              if H has any edge.

R0 is free over Z[x]/x^3 with basis 1,b, since b^3 follows from x^3. In R0, 3b^2=-3(x^2+xb), and its x multiple is -3x^2b while its b multiple is zero; further multiples add nothing (x^3=b^3=0 and x^2b^2=0). Thus R has graded free ranks 1,2,1,0 in degrees 0,1,2,3, with exactly one Z/3 in degrees 2 and 3. The degree-two relation is three times the primitive vector (1,1) in the basis x^2,xb. The new exact decomposition is

    Q(I_a join H)=Q(cone H) plus ((1+t)^(a-1)-1) R_or_R0.

Use the independently mathematically accepted A61 cone theorem, with exact pin 0fa056c114bac001b0d509f9717c21012615098a, [proof](cone-wheel-agent61.md): its polynomials are F=(1+t)I_H+t^2(1+t)^b, T3=t^2(I_H-(1+t)^b), T2=t^2((1+t)^c-(1+t)^b). Briefly the hub shift z_i=y_i-x makes all neighbor squares monic, rim products z_i z_j=3x^2. In the x^2 layer only independent supports remain, with residual relations three times signed single-token moves (a blocked move kills three times that basis vector). Two-edge differences reduce to these moves. A support with two tokens in a component reaches a blocked move along a shortest path and contributes Z/3 per basis vector; supports with at most one token per component form Cartesian products of the occupied components. A spanning tree reduces the signed incidence relations to three times primitive generators, with one extra 6 at the root precisely if some factor has an odd cycle. The x^0 and x^1 independent layers are free. This is the cited integral theorem, including disconnected bases and isolates.

Adding the positive-support contributions and using I_G=I_H+(1+t)^a-1 gives (B). If H has an edge, alpha(H)>=c>=b. For every 1<=k<=alpha(H), I_k(H)>binom(b,k): for k>b the right side is zero; otherwise choose a maximal independent set in each bipartite component to obtain the binomial baseline and strictly more choices in a component containing an edge, or use a vertex in a nonbipartite component. More explicitly when every bipartite component is isolated and H has a nonbipartite component, there are additional supports of every k<=b using one vertex there and k-1 isolated vertices. When a bipartite component has an edge, there are at least two choices of a vertex in it, and every k<=b has a support using it. The additional clone contribution has positive coefficients in degrees 3,...,a+2 when a>=2. Hence the stated interval and width are exact. If H is edgeless, both cone and extra summands are free, giving the separate formula.

For a multipartite graph use H on r-1 parts. If r=3, H is connected bipartite with an edge; b=c=1. If r>=4, H is connected nonbipartite with a triangle; c=1,b=0. Substitution yields (C), and r<=2 follows from the edgeless-base case.

For the free H^1 rank in complementary degree three, no two-edge chromatic state exists in this internal grading: two distinct simple edges merge two components and their maximal degree is 2(n-2), strictly less than 2n-3. Thus H^1=coker d0. Its first-cochain rank is e(n-1) (one deficit-one component among n-1 components for each edge). Its zeroth-cochain rank is n(n-1)+binom(n,3), the exponent patterns (2,1) and (1,1,1). The rank of coker d0^T is the coefficient f3 of F, so the free rank equals e(n-1)-n(n-1)-binom(n,3)+f3. For r>=2, the formula for f3 is P+sum_i binom(a_i,3)+kappa with kappa=n-1,1,0 for r=2,3,>=4. Use n(n-1)=2(e+P), binom(n,3)=sum_i binom(a_i,3)+W+T, and e(n-2)=2W+3T. This gives (C3). In r=1 the first-cochain group is zero directly. Thus the group includes the actual free summands rather than only the graph-ring free ranks.

## 4. Cyclic blowups

First compute the rooted A3 cycle ring integrally. Put R_x=Z[x]/x^3, U=R_x tensor R_y, D=U/(x-y), P=U/(E(x,y)); write W=1+t+t^2,V=1+t. A length-two terminal path with middle z, over U, imposes E(x,z)=0 and E(y,z)=0. The first is monic in z, and in the basis 1,w=z+x+y the other equation is (y-x)w=0. Multiplying it by z gives no extra relation: z w=y w-E(x,y), and (y-x)E(x,y)=0. Therefore the exact terminal module is U plus tD. Series composition of modules (tensor over the shared vertex ring) satisfies UU=W U, UD=DU=U, UP=PU=V U, DP=PD=P, DD=D, PP=U+tD. The first six identities follow from independent monic variables or equality of endpoints; the last is the length-two path calculation. They apply under arbitrary exterior tensor products because these are literal direct module decompositions, not rank identities.

Define E_0=0, E_{h+1}=V^2 E_h+t^h. By induction the length-2h path is E_h U plus t^h D (h>=1), and the length-(2h+1) path is V E_h U plus t^h P. Close the path by a parallel terminal edge, tensoring over U with P. For an odd cycle of length 2h+1>=3 this gives E_h P plus t^h R_x/(3x^2); P is free over R_x with basis 1,y. Thus its only torsion is one Z/3 in degree h+2. Even cycles have only free summands since P tensor_U P=P. A lone marked vertex has the same torsion as the degenerate length-one odd cycle; a simple edge and isolated unmarked vertex are free.

For independent S in C_L, delete its retained leaf anchors from (A). The remaining quotient is obtained by contracting the gaps of length two in the cyclic list of unselected vertices, one gap per selected vertex; all other gaps are length one. If 2|S|<L, the quotient cyclic length is L-2|S|, since the contracted gaps form a proper edge subset of the cyclic list. Length one is a single loop, i.e. one marked vertex; length two gives two parallel edges, i.e. one simple edge. If 2|S|=L the cycle is even and S alternating, all gaps contract, leaving one unmarked vertex. All retained selected anchors contribute V^|S|. For even L no mark or odd cycle can arise. For odd L every S yields exactly one Z/3 in the coefficient ring at degree (L-2|S|+3)/2, before leaf and extra support shifts. Summing these contributions and absorbing t^(-1)V[(1+t)^(a_v-1)-1] into each weight proves (D). Each nonzero weight has strictly positive coefficients in all degrees 0..a_v-1, and the empty S gives the constant. An independent set maximizing the sum of weights can omit all a_v=1 vertices. Its term alone has full interval of degrees up to that maximum, which proves the exact width.

## 5. Verification and limits

[Lean source](../sims/IndependentJoin57.lean), exact Git blob a8e06c6248fffa9f26d8ff041a4cf5391d51a084: locally compiled with Lean 4.36.0-rc2; all 16 named declarations passed, only propext, Classical.choice, Quot.sound. These include the literal commutative-ring rectangle/cube/edge translation, the selected-neighbor equivalence for arbitrary index type and arbitrary commutative rings (not cancellation), the primitive marked quotient identities, and arbitrary integral relation-support projection with exact filtered combinations. The polynomial-monomial shift and graph quotient correspondence, cone theorem, and cycle terminal tensor argument are analytic; this is not end-to-end formalization of graph cohomology.

[Exact Python/SymPy checker](../sims/check_a3_independent_join_agent57.py), blob b5980bb908399922ae664e0f5b3f5bbb1693622c: direct truncated monomial matrices and literal cubic d0; integral unit elimination followed by integer Smith normal form, comparing primary factors and free ranks. Local PASS: 324 false-twin, 171 independent-join, 66 literal complete multipartite cubic cases, 75 simultaneous blowups, 51 full cyclic blowup torsion cases. Labeled base graphs through order four, every distinguished vertex for the false-twin tests, seeded order-five cases, multipartite partitions through order eight, cycles of base lengths three through seven. Finite tests support rather than replace the all-parameter proof.

Related work: A61's cone classification is credited and used, and A63's universal anchor decomposition for bipartite graphs and terminal path modules are compatible prior methods in this dossier. A78's degree-two twin blocks are a different all-m cone setting. The simultaneous independent blowup formula allows arbitrary graph bases, transitive neighbor mergers, and loop marks; the new complete multipartite and cycle blowup torsion classifications are consequences. No independent novelty claim for the already announced K_n formula or previously accepted 8.6. Source journal identity and broader mathematical priority of the extensions are pending; no original-count change.
