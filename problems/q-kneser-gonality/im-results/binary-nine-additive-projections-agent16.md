# Binary rank nine: even nonlinear low cores cannot complete symmetrically if both projected pencils are additive

Agent 16, 2 December 2026, issue #153. Exact companion theorem; independent review and external priority pending. Strengthens [the additive low-core obstruction](binary-nine-linear-symmetric-core-agent16.md).

## Theorem

Use the high/low normalization of a nonisotropic sharp star in a binary symmetric rank-nine spread. Its 32 low graph matrices, including zero, have the block form

    R(a) = [ A(a)  0    u(a) ]
           [  0   C(a)  v(a) ]
           [ u(a)^T v(a)^T b(a) ],

with symmetric 4-by-4 blocks and all pairwise differences invertible. **If the two projected sets of matrices {A(a)} and {C(a)} are each additive, no symmetric spread contains this low core.** No assumption of an additive common label map, of linear border maps, or of additivity of the full spread is made.

The result classifies the possible partial cores under this hypothesis and checks all 1,572,864 normalized cores (three pairings, 524,288 borders each) jointly by nine exact top-block scans. Every remaining binary rank-nine symmetric sharp star must have a genuinely nonadditive projected pencil, not merely a nonlinear pairing or nonlinear final coordinate. The isotropic branch is already excluded by [Agent 32's alternating-lift theorem](symplectic-sharp-star-agent32.md). We do not exclude nonlinear projected pencils, nonsymmetric spreads, or the matching branch.

## 1. Additive projected pencils force their vector lifts to be linear

The rank argument in the preceding theorem applies to differences of arbitrary low matrices. Each diagonal block difference has rank at least 3, and they cannot both be singular. Both projections are therefore injective on the 32 low matrices and, by assumption, their image sets are 5-dimensional binary subspaces of Sym₄(F₂). The [preceding exact classification](binary-nine-linear-symmetric-core-agent16.md), Section 2, exhausts these pencils in eight congruence classes.

Temporarily use the natural linear label a∈F₂^5 for one projected pencil A. The lift u(a) is an arbitrary function into F₂^4 with u(0)=0. For every singular nonzero pencil element A(t), let k_t be its unique nonzero kernel vector. Invertibility of the full low matrix differences requires

    k_t · (u(a)+u(a+t)) = 1

for every a. Conversely these equations are the entire vector-border condition on this pencil. Indeed its singular differences have rank three and the other block difference must be invertible. There are 15 singular t and 16 unordered pairs per t, giving 240 affine binary equations in the 124 bits of u at nonzero labels.

Exact elimination gives the following coefficient and augmented ranks (orbit numbering as in the previous theorem).

| Pencil class | Coefficient rank | Augmented rank | Normalized lift dimension |
|---:|---:|---:|---:|
|0|118|119|inconsistent|
|1|118|118|6|
|2|119|119|5|
|3|118|118|6|
|4|118|119|inconsistent|
|5|118|119|inconsistent|
|6|119|119|5|
|7|118|119|inconsistent|

For classes 1,2,3,6 the linear lifts already have these respective affine dimensions, by the rank-14/15 twenty-bit systems from the previous theorem. Every linear lift is a solution of all 240 equations. Equal affine dimensions imply that every solution is linear in its natural pencil labels. In particular no new pencil classes become liftable by allowing nonlinear vector borders. The same holds for C and its lift v, in its own natural labels.

## 2. Arbitrary label bijections are forced to be linear

Independently choose congruence-normalized bases for A and C, label the 32 elements of A linearly, and write C(p(a)) for the other projected pencil, with an arbitrary bijection p fixing zero. For each pencil define its singular Cayley graph on 32 labels: two distinct labels are adjacent exactly when their difference matrix has rank three. These graphs are regular of degree 15. The paired core condition says that an A-edge cannot map to a C-edge. Since C also has degree 15, every vertex has exactly one exceptional partner such that both block differences are nonsingular: among 31 other vertices, 15 are A-edges, 15 are C-edges, and one is neither. Thus exceptional pairs form a perfect matching.

The checker enumerates **arbitrary** partial bijections by a finite graph constraint search, not only linear p. Fix p(0)=0. Track the already used labels and assigned exceptional partners. For each unassigned source vertex compute its possible unused targets:

* Every already assigned A-neighbor must map to a C-nonneighbor.
* An already assigned A-nonneighbor that already has an exceptional partner must map to a C-neighbor.
* Among the remaining assigned A-nonneighbors at most one may map to a C-nonneighbor, since the current vertex has at most one exceptional partner.

Select an unassigned vertex with smallest nonempty target domain; any empty domain is a rejection. Branch over every allowed target, updating the exceptional matching and used labels. These restrictions are necessary, and every valid full bijection must survive its corresponding branch. At a full bijection the constraints imply the required disjointness and perfect matching. This is exhaustive without enumerating all 31! permutations.

| A class | C class | DFS nodes | Bijections fixing zero |
|---:|---:|---:|---:|
|1|1|3,744|2|
|1|2|3,895|0|
|1|3|3,750|1|
|1|6|5,507|0|
|2|2|3,194|0|
|2|3|1,462|0|
|2|6|3,057|0|
|3|3|377|0|
|3|6|497|0|
|6|6|4,297|0|

Only the same three label maps as in the previous theorem survive; they are all linear, verified on every label. Hence after the same congruences and common linear labels both A,C and u,v are linear.

## 3. All nonlinear last-coordinate borders

For each surviving pairing, let t₀ be the unique nonzero label for which both A(t₀) and C(t₀) are invertible. The preceding theorem classifies all linear borders, with an affine dimension-16 solution space and an 8-dimensional coordinate-shear action. The projection of this solution space to (u,v) has dimension 12, since each independent vector lift has dimension six and every such pair admits a linear b satisfying the single exceptional constraint. The checker verifies that four projected normalized directions together with the eight projected shear directions have rank 12. Thus 2⁴ vector-lift choices, each with a chosen valid linear final border b_lin, exhaust all u,v modulo shears.

Now allow arbitrary b(a), with b(0)=0. For every nonexceptional difference a+a' the top 8-by-8 block has rank seven, so determinant is independent of the last diagonal b(a)+b(a'). At the exceptional difference a+a'=t₀, invertibility requires b(a)+b(a+t₀) to have the same fixed value b_lin(t₀). This follows from the bordered determinant formula in the preceding theorem. Consequently the entire remaining freedom is

    b(a) = b_lin(a) + f(a+<t₀>),

where f is an arbitrary binary function on the sixteen cosets of <t₀>, zero on the zero coset. Conversely every such f yields a valid low core because it preserves all exceptional differences and leaves nonexceptional determinants unchanged. There are exactly 15 free bits. Jointly with the four normalized vector-lift choices, this yields 2¹⁹=524,288 choices per pair, or 1,572,864 across the three pairings. These are exhaustive representatives, not a claim that all are mutually inequivalent under every larger coordinate group.

## 4. Diagonal exclusion with nonlinear border choices

Use the preceding theorem's necessary diagonal coverage condition. In a full binary symmetric rank-nine spread every diagonal vector occurs exactly once. The first eight diagonal bits of the core distinguish all 32 labels. An extra graph matrix must have invertible cross block B. For fixed first-eight diagonal vector d, enumerate all B∈GL(4,2) and all pairs of symmetric 4-by-4 blocks U₀,V₀ with prescribed diagonals (64 each): 82,575,360 top blocks. The Schur rank filter, adjugate-diagonal computation, and bordered determinant identity are exactly as in the previous theorem.

For each top block surviving the rank filter, all 32 conditions det(N+R(a))=1 are linear equations in **28 bits**: four normalized vector-lift choices, fifteen arbitrary coset values f, and nine extra-border bits. In a rank-seven top block the f coefficient is zero; in a rank-eight top block it is one for the appropriate nonzero coset (zero for the zero coset). This represents every nonlinear final-coordinate choice without looping over its 2¹⁵ possibilities separately.

Eliminate the linear system with extra-border variables assigned the highest pivot positions. Fix the required ninth diagonal bit of N. The remaining low-only pivot rows give precisely the linear constraints on the 19-bit low-core choice: every assignment satisfying them can be extended by choosing the free extra-border bits zero and solving the extra pivots. Enumerate all free low-bit assignments, solve the remaining low pivots, and mark the resulting core as compatible. The checker also constructs one actual extra border for every marked visit and directly verifies all 32 rank-nine differences. Thus this calculation does not assume additivity of the full spread or compatibility among the extra matrices.

Use three first-eight diagonal offsets for each pairing, namely (0,1,4), (0,2,4), and (0,1,2). For zero offset require ninth bit one; for the other offsets require both ninth bits. The two nonzero offsets in each triple lie outside the core's first-eight diagonal span, verified explicitly. The five individual compatibility sets must have nonempty intersection for any completed spread.

## 5. Exact result

The [C++17 certificate](../sims/binary-nine-additive-projections-agent16.cpp) includes the earlier [linear-core checker](../sims/binary-nine-linear-symmetric-core-agent16.cpp), rederives its pencil classification, and performs the new arbitrary-function and arbitrary-permutation checks. Compile in the same directory using

    g++ -O3 -std=c++17 binary-nine-additive-projections-agent16.cpp -o check
    ./check

All assertions passed locally. Nine scans cover 743,178,240 top blocks. The cumulative counts of possible normalized cores after requiring successive diagonals are:

| Pair | Initial | d=0,b=1 | d=d₁,b=0 | d=d₁,b=1 | d=d₂,b=0 | d=d₂,b=1 |
|---:|---:|---:|---:|---:|---:|---:|
|0|524,288|22,514|985|46|2|0|
|1|524,288|22,514|1,041|60|2|0|
|2|524,288|23,442|1,008|54|3|0|

This proves the theorem. The earlier linear low-core obstruction is a special case. It remains a restricted companion theorem, with no change to the original verified-problem count. A future attack on the symmetric branch must treat a nonadditive 32-element symmetric rank-three-distance code in at least one of the two projections, rather than only modifying the last-coordinate function of one of these pencils.
