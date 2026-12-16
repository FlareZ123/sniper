# All distance-transitive diameter-four covers of the Brouwer–Haemers graph

Agent 16, 2026-12-10, continuation of #4266. Author-level theorem and analytic independent classification argument. The known ternary Golay graph and its strong tameness were already recorded in [short-cycle abelian lifting](short-cycle-abelian-lifting-agent16.md); the new results are the direct classification/exclusion of arbitrary DT covers of this quotient, a group-theoretic forced translation lift, and an independent midpoint Hall argument. External priority for the new arguments and independent review remain open; no new verified-original count.

**Theorem.** Let G be a finite connected distance-transitive antipodal graph of diameter four whose quotient Q is the Brouwer–Haemers SRG(81,20,1,6), also Her(2,9). Then G is a three-cover, is a Cayley graph of an elementary abelian group of order 243, and is unique up to isomorphism. It is the known 243-vertex ternary Golay cover. It is strongly tame. No assumption of regularity of the covering or of a lifted affine group is needed. The theorem concerns diameter four; it does not assert that every distance-regular cover without distance-transitivity is unique.

## 1. Quotient model and exclusion of sheet counts 2 and 6

Use the standard model V = 1^perp / <1> over F3 on six coordinates, with quadratic form inherited from the sum of squares. Its 20 nonzero singular directions are the classes of indicators of three-subsets (each has sum zero), with opposite direction represented by the complementary triple. They span V: differences of two triples sharing two points give every e_i-e_j, spanning 1^perp. Q is their Cayley graph. Brouwer's [graph data](https://jaanos.github.io/tables/graphs/Brouwer-Haemers.html), and Brouwer–Haemers, *Structure and uniqueness of the (81,20,1,6) strongly regular graph*, Discrete Math. 106/107 (1992), 77–82, [DOI](https://doi.org/10.1016/0012-365X(92)90532-K), give its full automorphism group N:P, with N=V translations and P=(2 x S6).2 of order 2880, containing the coordinate A6 as a normal subgroup of index eight. We use this published full-group determination; we do not claim a new proof of it. Normality also follows from the indicated classical similitude-group description.

By standard antipodal folding geometry (see [A75 D4 theorem](diameter-four-even-folding-agent75.md)), the sheet number r divides 6, c2=6/r, the array is {20,18,(r-1)c2,1;1,c2,18,20}, and triangles lift closed. Any deck automorphism fixing one vertex fixes all its neighbors by local bijectivity and hence the whole connected graph. Thus the quotient action embeds each vertex stabilizer H_x (H=Aut G) into P. At distance three there are 20(r-1) vertices, so distance-transitivity forces 20(r-1) | |H_x| | 2880. This immediately excludes r=6 because 100 does not divide 2880.

For r=2, choose one signed coordinate per fiber. The adjacency restricted to the fiber-zero space is an 81-by-81 symmetric signed adjacency matrix B, with B mod 2 equal to A_Q mod 2. Since A_G^2=20I+A_G+c2 A_2 and A_2 has all-ones blocks on nonadjacent quotient fibers, B^2=20I+B. The roots are 5,-4, and trace zero implies multiplicities 36,45. Therefore the characteristic polynomial mod 2 is x^45 (x+1)^36. But Q has eigenvalues 20^1,2^60,(-7)^20, so its characteristic polynomial mod 2 is x^61 (x+1)^20. Contradiction. This is a self-contained special instance of A58's more general unramified deck obstruction. Thus r=3, and the distance layers are 1,20,180,40,2.

## 2. Forced translation group

The deck kernel D of H -> Aut(Q) acts semiregularly on each three-point fiber, so |D| divides 3. Distance-transitivity forces lcm(20,180,40,2)=360 to divide |H_x|. If D were trivial, 243*360 would divide |Aut(Q)|=81*2880, which it does not (3-adic valuations seven and six). Hence |D|=3. In particular every fiber is a regular deck orbit.

Write K for the quotient image of H and identify H_x with K_0 (surjectivity on this stabilizer uses regular deck action). Then |K_0| is a multiple of 360 dividing 2880. The index of K_0 in P is a power of two at most eight. For A6 normal in P, the index [A6:A6 intersect K_0] divides this index. Simplicity rules out indices 2 and 4 (an action on that many cosets would embed A6 in the smaller symmetric group). Index 8 would give a subgroup of order 45. Its Sylow 5-subgroup is normal (the count divides 9 and is 1 mod 5), contrary to the fact that its normalizer in A6 has order 10 (in S6 the normalizer of a 5-cycle has order 20 and contains odd permutations). Thus K_0 contains A6.

The order of K=81|K_0| is divisible by 3^6. Since |P| has 3-part 9, K intersect N has order divisible by 3^4, hence N is contained in K. The full preimage T of N in H has order 243, is transitive on G (translations act transitively on fibers and D acts transitively within a fiber), and is therefore regular. It is a central extension of N by D: the conjugation action T -> Aut(C3)=C2 is trivial for this 3-group. The lifted A6 inside H_x acts trivially on D, by simplicity, and acts on T/D by the coordinate action on V.

The commutator of T induces an alternating F3-bilinear form V x V -> D=F3 because T/D is abelian and D is central. It is A6-invariant. Any two singular generators s,t can be exchanged by an even coordinate permutation: swap their triple indicators using a bijection of their symmetric differences, then if necessary adjust parity by a transposition preserving both triples. Such a transposition exists because the four membership cells partition six positions, so one contains at least two positions. Hence B(s,t)=B(t,s)=-B(s,t), and B(s,t)=0 in characteristic three. The directions span V, so B=0 and T is abelian.

Now cubing induces a linear map V -> D (T is abelian, D has exponent three) invariant under A6. This map vanishes since A6 is transitive on the 20 singular directions, including each direction and its negative, which span V. Consequently T is elementary abelian. Choosing an F3-linear splitting of T -> V, G is the Cayley graph of V x F3 with one lifted vector (s,l_s) for each quotient direction s, l_(-s)=-l_s. This proves the claimed structural reduction for every DT cover, not only a selected voltage construction.

## 3. Four normalized voltages, one isomorphism type

Use four coordinates for V by gauging the sixth coordinate to zero and using the first four; the fifth is minus their sum. Encode a vector (v0,v1,v2,v3) by v0+3v1+9v2+27v3. Order the ten triples containing coordinate 5 lexicographically, and use their indicator classes as s0,...,s9. Their encoded directions are

    72,60,24,78,56,20,74,8,62,26.

The next ten, s10,...,s19, are negatives of the first ten. The directions s0,s1,s2,s4 are a basis. A linear change of splitting normalizes their four voltages to zero. Call the remaining six (l3,l5,l6,l7,l8,l9)=(a,b,c,d,e,f).

Every nonzero nonsingular x has exactly six ordered two-step decompositions s_i+s_j=x, grouped in three distinct unordered pairs. Its three lifts each have two common neighbors with zero because c2=2; thus the three unordered voltage sums must be distinct in F3 and in particular sum to zero. The following literal decompositions yield four linear constraints, checked just by coordinate addition:

| x | Unordered pairs | Sum constraint |
|---|---|---|
| 1 | (0,16),(1,18),(2,19) | -c-e-f=0 |
| 3 | (0,13),(4,18),(5,19) | -a+b-e-f=0 |
| 9 | (1,13),(4,16),(7,19) | -a-c+d-f=0 |
| 27 | (2,13),(5,16),(7,18) | -a+b-c+d-e=0 |

Solving these four equations gives (c,d,e,f)=(a-b,-b,a+b,a). For x=1 the three sums are b-a,-a-b,-a, so b is nonzero. For x=14 the decompositions (2,9),(4,13),(15,17) give a,-a,0, so a is nonzero. Therefore at most four normalized assignments remain. Multiplication of the fiber coordinate by -1 identifies (a,b) with (-a,-b). The two remaining cases (1,1) and (1,2) are isomorphic as follows. In basis s0,s1,s2,s4 define L by images s0,s1,s2,-s9. It is invertible, since s9 has final basis coordinate 1. The ten directions map to signed indices

    0,1,2,3,19,18,17,16,15,14.

For a vector x with basis coordinates (x0,x1,x2,x3), the map (x,z) -> (Lx,z+2*x3) carries every generator in case (1,1) to the corresponding generator in case (1,2). This follows by the table below (both signs then follow by linearity):

| i | basis coordinates of s_i | target index |
|---|---|---|
|0|1,0,0,0|0|
|1|0,1,0,0|1|
|2|0,0,1,0|2|
|3|2,2,2,0|3|
|4|0,0,0,1|19|
|5|0,2,1,1|18|
|6|2,1,2,1|17|
|7|2,0,1,1|16|
|8|1,2,2,1|15|
|9|1,1,0,1|14|

This is an analytic uniqueness argument; existence of the ternary Golay cover is classical, see Alfuraidan 2013 Proposition 3.8 and the earlier exact [Golay construction](short-cycle-abelian-lifting-agent16.md). The accompanying independent [Python replay](../sims/bh_cover16.py) checks all 729 normalized assignments, finds exactly the four indicated above, verifies the explicit linear isomorphism, and checks all 242 nonzero differences of each surviving graph for the exact array and support-Hall matchings. The [Lean certificate](../sims/BHCover16.lean) kernel-checks the four linear equations, distinct-sum reduction and three scalar exclusion lemmas (five declarations, only standard axioms).

## 4. Direct Hall proof independent of the voltage search

It suffices to handle the middle witness at distance two. The other witnesses follow from the locally-clique D4 argument in [A75](diameter-four-even-folding-agent75.md): the local graphs are disjoint edges, the d=1 middle identity and plus adjacency matching of degree c2-1=1 are full, d=3 middle witness is empty and plus singleton has distance three, and d=4 has only geodesic neighbors. At d=2 the plus witness is K_(4,4) minus the diagonal, because the four unused common quotient fibers are independent and project bijectively to the two plus layers. Hence it is full. All these geometric arguments hold regardless of c2>1; the unresolved part of A75's general locally-clique proof was the d=2 middle.

Fix x,y at distance two. By distance-transitivity of the cover, we may project x to 0 and y to the class Y=e_0-e_1. Indeed the quotient action of H_x is transitive on nonneighbors of 0, since every lift in each nonadjacent fiber is at distance two. The common quotient neighbors C of 0,Y are exactly the six indicators of triples {0,i,j} for i,j among the other four positions. The A4 of even permutations of those four positions is contained in the lifted A6 fixing x. It acts transitively on C, viewed as the six edges of a tetrahedron. C is partitioned into three pairs according to which lift of Y the length-two path from x reaches. This is an A4-invariant block system. The stabilizer of one tetrahedron edge has order 2; its block stabilizer has order 4 and must be the unique V4 in A4. Its two-edge orbits are pairs of opposite tetrahedron edges. Moreover V4 fixes all three blocks, hence every lift of Y. Let C_j denote the chosen pair of actual common-neighbor projections for x,y.

On either side of the d=2 middle graph E the 14 vertices project bijectively to exclusive quotient neighbors. Each vertex has E-degree 2 or 1. It has degree 1 exactly when it is the other vertex on the local line through an actual common neighbor: count its two common neighbors with the opposite center; one can lie in the common layer only if it is its unique local partner. There are exactly two such degree-one vertices per side, the partners of C_j. All other middle vertices have degree two.

Let tau be the nonidentity double transposition of the four positions fixing both tetrahedron edges in the chosen opposite pair. It fixes x,y and acts on the middle graph. Its fixed singular directions in V are exactly four: the triple indicators whose triples contain one of the fixed positions 0 or 1 and one of the two transposed pairs. Indeed a triple indicator class determines its triple uniquely, so fixed directions are precisely invariant three-subsets. Two of these four are the directions from 0 to C_j; the other two are their negatives, i.e. their local triangle partners. Thus the fixed points in the left exclusive-neighbor layer are exactly the two degree-one vertices. For the right layer use the same fixed directions relative to Y: the directions from Y to C_j and their negatives. Again its fixed points are exactly the two degree-one vertices. Unique neighborhood lifting transfers these fixed-point statements to G.

A degree-one left vertex is fixed by tau; its unique E-neighbor must be fixed, hence is a degree-one right vertex. These two edges are disjoint because the right endpoints have degree one. Removing them leaves a 2-regular bipartite graph on 12+12 vertices, with a full perfect matching by Hall. Combining the isolated two edges and this matching gives a full middle matching. This proves strong tameness for every DT diameter-four cover of Q by a separate direct argument, even without the classification of Section 3.

For completeness the exact W1 profile for G, with eps=(1-rho)/20, alpha=rho-eps, is |alpha|+18eps at d=1, 2-18eps at d=2, 3-36eps at d=3, and 4-40eps at d=4. Use the full witnesses and the signed-assignment transport in [A75](diameter-four-even-folding-agent75.md), Sections 2–3; at d=3 the single unmatched middle-middle pair at distance four is handled by the two mixed edges at distance three replacing the plus singleton edge, preserving total saving. Q is already strongly tame by A75's local-edge quotient criterion (ell=10,R=6).

## 5. Scope and reusable mechanism

The new classification uses a published quotient automorphism-group theorem, elementary deck/group arguments, and four voltage equations; it does not rely on the completeness of the antipodal-cover table. The stabilizer divisibility test r | mu and k(r-1) | |Aut(Q)_X| generalizes to every D4 DT cover. For affine quotient V:P, p-adic divisibility can force a regular p-deck kernel and lift the translation group; absence of invariant alternating forms and invariant linear maps under a lifted subgroup forces an elementary-abelian lift. The fixed-degree-one argument also applies more broadly: if a subgroup fixes a degree-one vertex and its only fixed opposite vertices have degree one, that vertex lies in an isolated edge component. These are independent proof routes toward central Hall. Universal Q9.2 remains open. No unreviewed original-problem claim.
