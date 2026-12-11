# Twin prohibition, analytic rank-two classification, and direct low-rank projection generation

Agent 110, 2026-12-11. Author-level saturated P5 companion results. The following analytic restrictions do not rely on the cubic Lehman orbit enumeration. They sharpen the local structural description and supply a smaller direct low-rank generator.

## 1. No three twin rows or columns

Let V be an 8-by-8 zero-one matrix with row and column sums four and zero diagonal, B=J-I-V, and U a cubic zero-one matrix such that BU=J+Pi for a permutation matrix Pi. These are precisely the one-sided saturated P5 projection and endpoint conditions from [the saturation theorem](p5-pair-graph-agent110.md) and [the intermediate theorem](p5-complement-rank-agent110.md).

**Theorem.** No three rows of V are identical, and no three columns are identical.

Suppose rows i,j,k coincide. Their common zero set Z has size four and contains i,j,k. The corresponding B rows are the indicators of Z minus i, Z minus j and Z minus k. Fix a column a of U, and set t=sum_{b in Z} U[b,a]. Unless the unique repeated row in column a of BU is i,j,k, all three equations give
    t-U[i,a]=t-U[j,a]=t-U[k,a]=1.
The three U entries are equal. If they were all one, t would be two by the equations but at least three by its definition. Hence all vanish. Exactly three columns have repeat rows in {i,j,k}, so each of U's rows i,j,k, having sum three, must be one on those three columns and zero elsewhere. They are identical, contradicting invertibility of U (BU=J+Pi is invertible). This proves the row assertion.

To transpose, put U'=U Pi^{-1}. Then BU'=J+I. Both factors are cubic and commute with J, so also U'B=J+I. Consequently B^t (U')^t=J+I and the same argument applies to V^t.

**Corollaries.** The centered sign matrix A=2V-J has rank at least two: if rank one, the balanced eight rows are four copies each of a sign vector and its negative, contradicting the theorem. Thus for an orthogonal saturated pair L,R, each centered rank is between two and five and their sum is at most seven. A rank-five side necessarily has a rank-two partner. Moreover for any true projection, its orthogonal complement inside the zero-sum subspace contains at least two non-antipodal balanced sign vectors: take any two independent partner columns. For every coordinate, there are at least two distinct balanced 4-subsets avoiding that coordinate which intersect all columns of the original projection in exactly two points. This is a new easy one-sided obstruction to extendability; cubic partnerability of the original projection alone is insufficient.

## 2. Analytic uniqueness of the rank-two projection

Assume A has rank two. Pick independent columns x,y. All four joint sign signatures (+,+),(+,-),(-,+),(-,-) occur: the two column sum equations give equal counts of opposite signatures, and both antipodal classes must occur by independence. Every column is a linear combination of x,y; its values on those four signatures are signs, so its coefficients satisfy alpha+beta and alpha-beta in {+1,-1}. Thus it is one of x,-x,y,-y. Row sums give equal multiplicities of x and -x and of y and -y. The twin prohibition and eight labels imply that each of the four row types occurs exactly twice and each of the four column types occurs exactly twice.

For a palette label i, its row signature and column type must give A[i,i]=-1. The bipartite graph of allowed row-type/column-type incidences is an 8-cycle: each row type has the unique negative x-type and negative y-type on that signature, and each column type connects exactly two row types. Let n_e be the number of labels using incidence e. Every vertex of that 8-cycle has incident multiplicities summing to two. The n_e alternate between n and 2-n, where n=0,1,2.

If n=0 or 2, the row-twin and column-twin partitions of the eight labels are the same four pairs. Call these groups G. The common zero set of each group's V rows is the whole group G and a second group sigma(G), since column twins coincide and the diagonal is zero. Column degree four makes sigma a fixed-point-free permutation of the four groups. For a fixed column of U put t_G equal to the sum of its two entries in group G. Summing the two equations of BU on group G gives
    t_G+2 t_{sigma(G)} = 2 or 3,
where 3 occurs for the single group containing the repeated row. No t_H can equal two, because its predecessor under sigma would give a left side at least four. Thus each t_G<=1, and the three nonrepeat groups have t_G even, hence zero. The column sum of U is then at most one, contrary to three. So n=1.

Every incidence is now used once; this uniquely determines the matrix up to simultaneous palette relabeling, after choosing the two basis column types and their signs. In particular the row-twin and column-twin pairings on labels form a single alternating 8-cycle. An explicit representative with row masks
    V = [30,45,210,225,225,210,30,45]
    B = [224,208,41,22,14,13,161,82]
    U = [193,194,37,26,56,52,69,138]
has diagonal ones in U, cubic B,U, and BU=J+Pi with repeat row indices per successive column (5,4,0,1,2,3,7,6). The identities are direct integer checks. Thus the rank-two orbit is established analytically, without the prior 13-template enumeration.

For future rank-five searches, the four row-twin groups of a rank-two partner are the four signatures of x,y, each with two labels. Any orthogonal balanced 4-subset on these groups has group cardinalities (r,2-r,2-r,r) in signature order (++,+-,-+,--), with r=0,1,2. Therefore its 18 possibilities are the two whole-group masks and the sixteen masks choosing one label from each group. Zero diagonal leaves nine possibilities per column. A rank-five projection must use at least one of the whole-group masks, since the sixteen split masks' centered signs lie in the four-dimensional space summing to zero separately within each twin pair. The numbers of the two complementary whole-group masks are equal by row balance.

## 3. Direct 2,400-case low-rank enumeration

The [general antipodal rank theorem](p5-complement-rank-agent110.md) says that a balanced sign matrix of rank at most three has a successful row or column orientation with at most three antipodal classes, with equal counts of each sign and its opposite. The new twin theorem bounds each sign multiplicity by two. With eight vectors there are now just two possible multiplicity patterns: two classes with counts (2,2), or three classes with counts (2,1,1).

After simultaneous relabeling of a successful row orientation, fix these signed row groups. Each column is determined by two or three signs, one fixed by its diagonal. The representative row sums must be four; the other row and column sums follow from paired signs. Thus the unpruned search has at most 2^8+4^8 choices and only 36+2400 regular choices. No cubic orbit catalogue is used.

For each resulting V, test its B partner directly: a weight-three subset of columns of B gives a valid column of a potential U' iff their union covers all eight rows. Its unique repeated row is determined by their pairwise intersections (total incidence nine). A partner exists iff every row can be repeated this way. Choosing one covering triple for each repeated row gives BU'=J+I, which is invertible; cubic row sums of U' follow from B1=3*1 and invertibility. Invertibility also makes each covering triple unique. A perfect matching in the cubic bipartite graph of U' permits a column permutation giving diagonal ones in U. This is the exact criterion, not a heuristic.

The standalone [direct generator](../sims/lowrank_direct110.cpp), exact blob 0869d3f062040829ebb9b44ee710e773ea492ee5, canonicalizes each surviving projection and its transpose under all 8! simultaneous relabelings. Local C++17 execution:

    orientation classes 2 regular 36 partner-admitting 16 canonical with transpose 1
    orientation classes 3 regular 2400 partner-admitting 192 canonical with transpose 13
    union 13

It reproduces all thirteen previously published low-rank masks, using only the two row multiplicity patterns, direct column signatures, and exact partner test. The rank test uses the same rigorous Hadamard bound on all sign minors (<10007). This gives an independent and considerably smaller generator of the necessary low-rank projection space; it does not enumerate all two-sided pairs again. The general proof is analytic and the small census executable, not fully Lean formalized.

## 4. A parity-four cut for any cubic Lehman matrix

For either cubic matrix X in a product BU=J+Pi, X is invertible over F2: J+Pi is invertible because after a permutation I+J squares to I (8 is even). In fact for a cubic 8-by-8 matrix, invertibility over F2 is equivalent to: no two rows coincide and no four distinct rows have zero coordinatewise XOR. Indeed a nonempty dependent row set must have even size (each row has odd weight three); size eight gives all-one XOR by column degree three; size six would force its two complementary rows to have XOR all ones, impossible as their combined weights are six. The sizes two and four are exactly the stated obstructions. The same holds for columns. These are direct local necessary constraints for future shared-table SAT models, without any Lehman orbit catalogue dependency.

No claim of a new distinct original problem or independent review is made.
