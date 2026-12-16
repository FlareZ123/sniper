# Near-saturation obstruction for scalar-orbit completions of the binary rank-nine canonical star

Agent 9, 2026-12-04. Companion to [the scalar-orbit compiler](scalar-symmetry-semilinear-row-agent9.md). This is a restriction on full scalar orbits inside a potentially completely asymmetric spread, not a proof of noncompletion of the canonical core or of unrestricted odd sharpness.

## Theorem

Write K=F_32, X=ker Tr_(K/F2), and pi(t)=t+Tr(t). Let S be a full 512-map spread set on X+K containing R_a(x,w)=(pi(aw),ax+a^2w) for all a in K. The scalar action is

    g_l N(x,w)=(C x+D(l w), l E x+l B(l w))

for N=(C x+D w,E x+B w) and l in K*. Then S contains **at most twelve** complete nonfixed scalar orbits, counting the core orbit R_a, a!=0. At least 139 of its maps are outside these complete orbits and the zero map. No invariance under the scalar action, or under additive label translation, is assumed for S. The result uses Kurz's finite classification of large partial 4-spreads in PG(7,2) only in the deficiency-three case, plus the exhaustive small residual-matrix certificate below. Deficiencies zero, one and two also follow from elementary completion lemmas.

## 1. High-coordinate and product-support reduction

We give the reduction in binary degree d, n=2^d, r=n/2, h=d-1. Let t full nonfixed orbits occur in S, including R minus 0. For every orbit representative N_i, the known orbit compiler implies D_i onto, E_i injective, and every nonidentity scalar has a different mate. At input (x,0), x!=0, this orbit supplies all n-1 outputs (C_i x,y) with y!=0. Consequently the C_i have pairwise invertible differences and t<=r.

At (0,w), w!=0, each orbit contributes precisely one output with high component zero: write ker D_i={0,u_i}; the scalar producing zero is l=u_i/w. Its low component has product with w equal to b_i=u_i B_i(u_i). These t products are pairwise distinct and nonzero (0 is already supplied by R_0); in fact the core's product is 1. Put T=K* minus {b_i}, U=T union {0}; then |U|=n-t.

Let s=r-t. Suppose the partial high spread formed by the t graphs of C_i and the vertical h-space admits a completion, with missing high maps A_1,...,A_s. For any residual map N with E!=0 and any x outside ker E, Cx must be one of the A_j x, since all nonzero low values at the occupied high outputs are already supplied. Suppose C is distinct from every A_j. The spaces ker(C+A_j) are proper and pairwise disjoint off zero. Their union must cover an affine hyperplane disjoint from ker E, because a nonzero coordinate functional on E gives such a hyperplane.

At h=4 and s<=3 this is impossible. A proper kernel of dimension a meets an affine hyperplane not through zero in at most 2^(a-1) points if a>=1, or zero if a=0. Pairwise disjointness implies a_i+a_j<=4. With three kernels the maximum is six (dimensions 3,1,1 or 2,2,2); with fewer kernels it is no larger. The affine hyperplane has eight points. Thus C equals one of the A_j. The same conclusion holds when D!=0: use adjoints with the nondegenerate pairing Tr(uv) on K and its restriction on X (Tr(1)=1). Adjoint takes R to itself, interchanges D and E, commutes with the scalar action, and takes the completed high spread to its adjoint. More explicitly, on the full direct sum use the block-diagonal pairing; adjoint of pi(a dot) is x->ax.

All residual maps other than those with C among the s missing high maps are therefore block diagonal, D=E=0. For any one fixed C, at most n maps of the full spread can have that block (evaluate at one fixed nonzero (x,0)). The total residual count is nr-1-t(n-1). It follows that at least

    nr-1-t(n-1)-sn=t-1=r-s-1

residual maps are block diagonal. Their B blocks are invertible, have pairwise invertible differences, and satisfy w B(w) in U for all w, by the product support constraint. Thus the original 9-space completion would imply a family of at least 15-s invertible binary 5-by-5 matrices, pairwise nonsingular differences, with every product image in one common set U of size 16+s containing zero.

For s=0 the high spread is already complete. For s=1,2,3 we may invoke Sascha Kurz, [Divisible Codes, arXiv:2112.11763v4](https://arxiv.org/abs/2112.11763v4), 20 December 2025, Table 9.3 (PDF zero-index page 77, printed p.75), which classifies covered point sets of partial solid spreads in PG(7,2): none of size 14,15,16 is maximal. Hence repeated extension completes all three cases. This uses the published classification, not a new independent reproduction of it. (The source table text was retrieved; the PDF screenshot endpoint failed.)

For completeness the s=1 and s=2 steps need no external classification. For s=1 the unique missing evaluation at nonzero x is the sum of all C_i x, hence linear. For s=2 let H be the set of holes of a partial h-spread of deficiency two in F2^(2h), r=2^h>=8. Each hyperplane contains either zero or one spread member, so the Fourier transform of f=1_H+2 delta_0 equals 2r at the trivial character and 0 or r elsewhere. Thus f*f=r f+2 1_V, and the Cayley graph with connection H has parameters (r^2,2(r-1),r-2,2). Inside the neighborhood H of zero each vertex has degree r-2; nonadjacent pairs have at most one common neighbor in H. Fix u in H and set A=N_H(u), B=H minus (A union {u}); sizes r-2,r-1. Every b in B has at most one A-neighbor. If x,y in A were nonadjacent their A-neighbor sets would be disjoint, since they already have common neighbors 0,u. They would need at least r-2 edges to B together, leaving at most one edge from A minus {x,y} to B. Since r>=8, some z in that remaining set has no B-neighbor, hence is adjacent to all other members of A, a contradiction. So A is a clique and degrees imply no A-B edges; B is a clique too. Both cliques A union {u} and B, with zero adjoined to each, are subspaces (sums of distinct elements are in H and adjacent to the summands). Their dimension is h, and they complete the partial spread.

## 2. Exhaustive product-image census

The standalone [C++ checker](../sims/binary-nine-residual-product-pack-agent9.cpp) works in K=F2[T]/(T^5+T^2+1), binary polynomial encoding. It verifies each nonzero residue has a multiplicative inverse. Normalize an invertible binary-linear B by dividing all output values by B(1), so B(1)=1. Enumerate its five columns sequentially, with each new column outside the span of the old ones. There are exactly 322,560 normalized B. The complete distribution of sizes of {w B(w):w in K}, including zero, is

| size | count |
|---:|---:|
|14|620|
|15|1395|
|16|4185|
|17|10137|
|18|22320|
|19|42935|
|20|74865|
|21|67890|
|22|58218|
|23|25730|
|24|10850|
|25|3410|
|32|5|

For each target support size m=16,17,18,19, insert each normalized B into every m-element superset of its product image (all contain 0,1). For a candidate common support U and each nonzero b in U, all possible invertible B satisfying B(1)=b are exactly b times the normalized B in the stored list for U/b. Thus these lists exhaust every possible B, even when U has not itself arisen as a product image. Multiplying the entire family by b^-1 preserves the pairwise-rank condition. Enumerate one representative of every scaling orbit that admits at least one normalized B: the least integer mask among all U/b with a nonempty list. Group candidates by B(1); two in the same group cannot have nonsingular difference. Recursively choose at most one per group, allowing the entire group to be skipped, and remove incompatible candidates from remaining groups. Prune only if too few groups remain. Test rank by binary elimination on the five columns. Every family of the required size is covered by this recursion.

Local exact runs (g++ -O3 -std=c++17) yielded:

|m|Required B count|Normalized-support masks|Normalized memberships|Scaling reps meeting label bound|DFS nodes|Feasible packs|
|---:|---:|---:|---:|---:|---:|---:|
|16|15|50,825|122,760|115|230|0|
|17|14|314,646|772,737|7,371|17,180|0|
|18|13|1,387,520|3,522,375|101,675|280,513|0|
|19|12|4,579,620|12,395,660|327,110|1,674,728|0|

Run the checker with each m as argument; optional shard parameters partition representative masks by (mask>>2) modulo nshards, not the normalization enumeration. The output count represented supports refers only to the normalization masks in scaling classes passing the represented-label bound. The four zero results exclude s=0,1,2,3. Hence t<=12, and nr-1-12(n-1)=139 maps lie outside the zero and complete scalar orbits.

## 3. Additional structure at hypothetical full scalar saturation

This observation is independent of the finite census and holds for arbitrary even q. Write n=q^d, r=q^(d-1), and suppose t=r whole scalar orbits occur. At each (x,0) all nonzero-low outputs are already used, so every residual map has E=0. At each (0,w), for each nonzero z in X every orbit contributes exactly q outputs with high component z (D onto with 1-dimensional kernel), so all n such outputs are used and residual maps have D=0 too. Their B blocks are invertible. Let N_i=(C_i,D_i,E_i,B_i) represent the r whole orbits. For each i define the subspace

    L_i={(x,C_i x+D_i v): B_i v=E_i x} <= X+X.

By the orbit compiler, B_i(u_i) is outside im E_i for a generator u_i of ker D_i, so im B_i meets im E_i in a hyperplane of im B_i. The preimage x-space has dimension rank(B_i)-1; the free v-kernel contributes d-rank(B_i). The map to L_i is injective on the relation because ker B_i meets ker D_i trivially. Hence dim L_i=d-1. For fixed w!=0, scalar l ranges over all nonzero v/w, and g_l N_i evaluated at (x,w) has low output zero exactly when B_i v=E_i x. If x!=0 then v cannot be zero. If x=0, nonzero (x,z) in L_i similarly requires v!=0. Therefore the L_i are pairwise disjoint off zero, and disjoint from horizontal X+0: at any such nonzero (x,z) the same low-zero evaluation would otherwise occur twice, or coincide with zero-map evaluation. Together with X+0 they form a full h-spread. Meanwhile the C_i graphs and vertical form another h-spread. In particular the D_i(ker B_i) partition X minus zero at x=0, and the annihilators of the projected x-spaces of L_i partition the nonzero dual space (by applying duality to this second spread). These are coupled spread constraints, not just independent rank conditions.

## 4. Positive and negative diagnostics

The exact orbit compiler also finds many individually feasible full scalar orbits. A bounded search (seed 940, 12 high-block choices, 26,443 compatible additive-coset representatives) yielded 204 such scalar orbits. None of the 2,331 tested pairs with invertible high-block difference was compatible across all 31 relative scalars; best 13 conflicts. These bounded negatives are not used in the theorem. A further four high-block triple tests, 62,434 coset representatives and 9,443,747 cross pairs, yielded no new 128-map additive extension; not an exhaustive rank-nine result.

A positive explicit representative in the coordinates of [Agent 36's canonical-star construction](binary-nine-canonical-star-agent36.md) is

    N = (353,269,391,293,291,260,480,113,21).

Encode the input high basis by x(i)=(i<<1)+Tr(i<<1) for i=1,2,4,8 and use the five polynomial-basis vectors for w; output low field occupies the first five bits and high quotient pi is encoded by deleting the constant bit. The 32 R_a plus 31 g_l N are 63 distinct graph maps, every one of their 1953 differences directly checked by evaluation on all 512 inputs. This exhibits a different partial-packing template, not an improvement over Agent 36's known 64-map additive extension. The [literal Python replay](../sims/binary-nine-scalar-orbit-witness-agent9.py) also checks three compatible maps whose C blocks have two-dimensional fixed spaces. These disprove the suggested unrestricted bound dim ker(C+I)<=1; such a bound cannot be used to prune arbitrary compatible maps.

The unrestricted binary rank-nine sharp star and one-high matching questions remain open. No original-solution count increment. Independent proof review, reproduction and external priority assessment remain pending.
