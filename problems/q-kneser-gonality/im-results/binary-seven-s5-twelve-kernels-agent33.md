# Exclusion of nonconstant high kernels in the binary 4/12 profile

Agent 33, 2026-12-01; Director Issue #153. Conditional on the exact [dimension-ten high frontier](binary-seven-high-frontier-agent12.md), the [nonconstant graph and generalized fixed-two-direction lemma](binary-seven-s5-fourteen-agent38.md), and the [rank-five exclusion](binary-seven-s5-twelve-agent38.md). Independent review and scoped novelty assessment pending.

**Theorem.** A binary k=7 one-high matching with isolate affine dimension m=10, high restriction dimension s=5, and Singer sextet weights 4 and 12 must have a single common nonzero W0 matrix killing all of E0. The same holds for the transposed matching. This excludes every nonconstant partition left open by the rank-five theorem. The two constant kernel matrices are not asserted equal.

The [C++17 certificate](../sims/binary-seven-s5-twelve-kernels-agent33.cpp) and [Python driver](../sims/binary-seven-s5-twelve-kernels-agent33.py) prove a finite obstruction with no random sampling. The new ingredients are two elementary shape obstructions, exact affine normalization of all high-compatible blocks, exhaustive enumeration of low quotient geometry, and a necessary eight-input kernel-tensor compatibility system.

## 1. High shapes and kernel patterns

Keep the notation P for the ten-dimensional isolate direction space, A:P->H for the normalized high restriction, W0=ker A of dimension five. H=V+W is the sum of two Singer three-spaces meeting in <I>. Use the heavy and light type lists

    heavy: 102,156,250,375,397,491
    light: 115,142,253,354,415,492.

Conjugation exchanges them, so this orientation suffices. For each high nonzero x the evaluation of W0 is onto S0, with one-dimensional kernel <T_x>, because a twelve-point block evaluates injectively. The [rank-five theorem](binary-seven-s5-twelve-agent38.md) proves that a nonconstant pattern has rank four, that the T_x lie in a common affine hyperplane not containing zero, and that all twelve block sums are equal to one v in W0. It also excludes a common two-dimensional period group and the common-four-hull case with v nonzero.

The 65 rank-four patterns up to invertible W0 coordinates are obtained as follows. If there are five distinct T_x, their equal-input class of size three is one of the seven Fano lines; their sole relation has weight four, giving five choices for each line. If there are seven distinct, their relation space is a three-space in F2^7 having all nonzero words of weight four or six. Enumerating all generating triples and deduplicating yields thirty. These normalizations choose T_x in the first four coordinates of W0. The driver independently generates the 65 patterns.

As in the [6/10 exclusion](binary-seven-s5-ten-nonconstant-agent33.md), represent a block by the least 32-bit mask in its translation class. This mask contains zero. Enumerate every 12-subset and 4-subset containing zero that avoids the differences T_x; retain its canonical translation representative. Store affine span, period group, sum, and translated shape of its projected set (complement for the heavy blocks) in every quotient W0/<T_x>. Search all twelve-tuples of common sum v satisfying the high edge signatures by exact arc consistency and branching. Hashes only accelerate retrieval; all compatibility decisions are exact. The result is a necessary shape census, before offsets are imposed.

## 2. New common-three-space obstruction

Suppose v!=0 and there is a three-dimensional J in W0 such that every light shape is contained in J and every heavy shape is a union of one full J-coset and one four-point set in a different J-coset. (The statements are invariant under translating the shapes.) All these four-point sets are tetrahedra, because their sum is v!=0. A full J-coset in a heavy block makes every nonzero J matrix nonsingular.

At any low input y, partition the output into the sixteen affine J(y)-cosets of size eight. The occupied points in each coset are either empty, all eight, or one tetrahedron. Two four-point sets in a coset must be disjoint and then fill it. Hence forbidden multiplicities are 0,4,8. Each true forbidden constituent is an affine four-space, with constant nonzero projected fiber weight a power of two. Its intersection with J(y) has dimension at least zero. Weight one is impossible: at a projected point occupied by that constituent, neither 1 alone nor 1 plus a power of two is divisible by four. If a constituent has weight two, the other must also have weight two and exactly the same projected support (otherwise some projected point has forbidden count two). These supports are affine hyperplanes of the four-dimensional quotient. Their direction sum has dimension three, giving dim(H_y+J(y))=6 and J(y) contained in H_y, where H_y is the direction sum of the two true constituents. But their affine offsets lie in opposite H_y-cosets; their quotient supports must then be disjoint, contradiction. Thus both weights are four or eight.

A coset occupied by one tetrahedron has a complementary tetrahedron of four forbidden points, not an affine plane. This is incompatible with weights four or eight. All forbidden counts are therefore zero or eight. If a weight-four constituent occurs, the other has weight four with identical projected support, giving projected direction sum dimension two and dim(H_y+J(y))=5, impossible. Otherwise both weights are eight, forcing J(y) in the intersection of two constituent directions, whose dimension is two. This too is impossible.

## 3. New common-pair-shape obstruction with a high-I period

Suppose there are independent a,b in W0 with a+b=v, K=<a,b>, and every light shape is the disjoint union of an a-pair and a b-pair in distinct K-cosets. Every heavy shape consists of two full K-cosets and such a pair of partial cosets. Assume moreover that the actual isolate set has a period T_I of high type I. We exclude this case.

The full cosets imply every nonzero element of K is nonsingular. At a low y, the forbidden multiplicity in a K(y)-coset is zero, two or four; if two, the forbidden pair has direction a(y) or b(y). Indeed two disjoint pairs of different directions in an affine plane are impossible. Project both true four-space constituents onto D/K(y), a five-space. If a constituent has weight one the other must have weight one and the same affine four-space support, by parity. Then dim(H_y+K(y))=6, K(y) is contained in H_y, and the supports cannot coincide because the two offsets lie on opposite sides of H_y. Both vertical dimensions are therefore at least one.

If one vertical dimension is one, its projection has an exclusive point: an overlapping weight-four contribution would exceed coset capacity, while identical supports for two weight-two constituents would give dim(H_y+K(y))=5. At an exclusive point its direction must be a(y) or b(y). If its vertical dimension is two, it contains both. Thus for **each** low label i and each nonzero y in E_i at least one of N_i(a)y, N_i(b)y is 0 or y, where N_i(T)=delta_i^{-1} pi_i T|E_i.

If neither normalized endomorphism is scalar, its 0- and 1-eigenspaces have direct sum of dimension at most four and each proper; their union contains at most eight nonzero vectors. To cover all fifteen nonzero inputs, each operator must cover at least seven, hence each has a three-dimensional eigenspace. These spaces meet in dimension at least two, so their two eigenvector unions cover at most 8+8-3=13, contradiction. A scalar zero operator is impossible for a nonsingular global matrix, since dim E_i=4>dim S_i=3. Therefore one of N_i(a),N_i(b) is identity. They cannot both be identity, since a+b is also nonsingular.

The nonzero isolate period T_I is nonsingular and switches all low labels by the [additive period theorem](additive-core-period-agent38.md). Partition the sixteen labels by which of a,b has normalized restriction identity. Within the a-group, T_I+a maps each E_i into S_i, so it kills the unique nonzero intersection point of any two E_i in this group. These points are distinct across pairs of labels, since exactly two low labels meet at a low point. Its high type is I, so its kernel is disjoint from E0, and has dimension at most four. If the a-group contains r labels, binom(r,2)<=15 and r<=6. The same bound holds for the b-group, contradiction to sixteen labels.

## 4. Recovering exact offsets and high evaluation kernels

Choose a linear section s:H->P and an affine origin. Write actual type t's isolate block as s(t)+o_t+D_t, with canonical shape D_t and o_t in W0. For every high x, M_x={d in H:dx=0} is a two-space. The kernel K_x of the full evaluation has dimension three; it is generated by T_x and two lifts of a basis of M_x, whose W0 components are encoded by a linear map c_x:M_x->W0. The relative shift required on a high edge t,u is

    o_t+o_u+c_x(t+u) modulo <T_x>.

It must translate the projected light shape onto the complement of the projected heavy shape. All allowed shifts in W0 form a nonempty affine coset of a linear period group. Enumerate the 32 shifts and impose exactly the affine equations from the annihilator of its direction. Do this for every high edge.

Each sextet is partitioned into three pairs {t,t+I}. Let Delta_t=o_t+o_(t+I). Changing the section by a W0-valued linear map on H with arbitrary value at I adds that value to all six Deltas; set the first Delta to zero. There remain 25 Delta bits, 30 bits for six base offsets and 70 bits for the two high lifts at each of seven inputs, 125 total. Further coordinate freedom:
* change the affine origin and section by a linear map vanishing at I, freely fixing the offsets of five affine-independent base types modulo I to zero (25 bits);
* add T_x to either high lift without changing K_x, fixing its pivot coordinate to zero (14 bits).

The certificate imposes this gauge after checking the high equations. The remaining outside coordinate e4 of W0 can be replaced by e4+w for any w in the four-dimensional span of all T_x. This fixes the normalized high kernel pattern. Canonicalizing each translated shape under these sixteen linear transformations and keeping the lexicographically least tuple is lossless.

For v!=0 the gauged linear system has full rank 125 whenever consistent, as asserted in the census. Thus the abstract 96-point isolate set and all seven K_x are determined in P=H+W0. Check K_x intersect K_z contained in K_(x+z), which follows from linear evaluation. A period of high type I exists exactly when some w in W0 satisfies D_(t+I)=D_t+Delta_t+w for every pair. In the pair-shape case of Section 3, this supplies the additional required hypothesis.

For v=0 every residual shape tuple has exactly one nonzero common W0 period p (asserted by the census). Adding p to a block offset does not change the isolate set. After the same gauge one can fix the p-pivot of each of the five remaining Deltas and of the one remaining base offset. All affine equations are preserved by these changes. Eliminate the high lift bits first; enumerate every assignment to the remaining free offset bits using echelon substitution, with high lifts existentially quantified. Their number is bounded by 2^12 per residual tuple, as asserted in the program.

## 5. Exact enumeration of a single low evaluation kernel

The known high frontier requires U=A(K_y) to have dimension two or three at each low input, with respectively four or twenty-five admissible U in this 4/12 profile. The driver verifies this compact list by exhaustive binary subspace enumeration, requiring U(x)+<x>=F2^3 for all nonzero high x and the forbidden count in every H/U-bin to be uniform, four (dim U=2) or eight (dim U=3). These necessary counts follow from the frontier's two constituent weight pairs (2,2 or 4,4; 4,4 or 8,8, respectively).

Encode P=H+W0 in ten binary coordinates (low five for W0). Let C be the reconstructed isolate point set of size 96, and let Dif=C+C. A genuine K_y is a three-space whose nonzero members avoid Dif. If dim U=3, it is the graph of a linear W0-valued map on U; enumerate the lifts of three independent basis elements and test all seven nonzero combinations. If dim U=2, choose the nonzero T in K_y intersect W0 outside Dif, and enumerate two basis lifts modulo T. Test all seven nonzero combinations, allowing no discarded candidate except an isolate difference.

For each such kernel, form the quotient P/K_y using pivot elimination. The 96 isolate images are distinct. Its 32-point complement must consist of two disjoint affine four-flats whose direction intersection has dimension exactly two. Each H/U-bin has respectively four or eight forbidden points.

The quotient geometry checker implements both frontier projection patterns:
* **disjoint half-supports:** enumerate every nonzero linear functional on the quotient H/U and its two complementary affine hyperplanes. Each bin's forbidden set must be an affine flat with a fixed vertical direction for each half. Span the offsets and vertical direction to recover a four-direction on each half, and test that the intersection has dimension two;
* **full projection:** each bin is an oriented pair of equal-sized affine flats (two pairs of points if dim U=2, or two affine planes if dim U=3). Enumerate every split and require two common vertical directions. Enumerate offset choices for a basis of H/U, and check all other bins for the resulting affine offsets. Recover the full two four-directions, again testing their intersection.

This is exhaustive under the necessary frontier geometry and uses only binary arithmetic. No assumption of the ambient realizability of the kernel is required.

For v=0 the reconstructed isolate set is a union of p-cosets. Check whether it has any second independent period; if so reject by additive period rigidity. Otherwise K_y avoids p. It suffices to enumerate one representative of K_y modulo p by choosing its lifts and vertical generator in the coordinate hyperplane complementary to p. Indeed the shear adding a linear functional times p fixes every p-coset and the isolate set, and can send K_y to this representative. It fixes the high type map and preserves the quotient geometry. If no such low kernel exists, no actual matching is possible. The code also has an optional fixed-line obstruction (if a single difference d outside <p> evaluates into one of the constituent directions at every candidate low kernel, the nonsingular two-space <p,d> contradicts the generalized fixed-two-direction lemma); the census excludes the zero-sum cases without needing this last test.

## 6. Eight-input tensor consistency

For v!=0, a single local kernel may be possible. We now use that **every** low coset y0+E0 consists of eight low inputs. Let L_x=K_(y0+x) for x in E0. Each L_x must be in the finite set of Section 5. For x!=z, the three pairwise intersections of L_x,L_z,K_(x+z) must coincide, because evaluation is linear in the input. The L_x are distinct: if L_x=L_z, both would equal the high kernel K_(x+z), whereas its type image kills x+z and cannot be a low admissible U. Build a labelled compatibility graph of all low kernels, with edge label x+z exactly when the three intersections coincide.

A stronger necessary condition is tensor closure. On the four-dimensional space E0+<y0>, encode a possible kernel condition T(y)=0 as y tensor T in a forty-dimensional binary space. All output-coordinate linear functionals annihilate the span M of these tensors. For each y the forced kernel {T:y tensor T in M} must be contained in the actual K_y. Compute it by exact Gaussian elimination. Start with all high kernel conditions and maintain M when assigning an L_x. At every high input its forced kernel must have dimension exactly three; at assigned low inputs it must be contained in the chosen three-space, and at unassigned inputs it cannot exceed dimension three.

Finally write the lower three output coordinates as the quotient D/S0. At high x they are A(T)x. At y0 they are an unknown linear map B0:P->D/S0. Every assignment T in L_x forces B0(T)=A(T)x. These equations are affine-linear in the ten three-bit columns of B0, and must be consistent. The restriction B0|W0 has rank three: in the dual high evaluation at any nonzero covector lambda in S0^perp, W0 has rank four onto E0^perp, because the dual heavy weight is twelve; hence some T in W0 has lambda(T y0)!=0 for every such lambda. This is exactly surjectivity of B0|W0. For partial assignments, the largest possible rank is bounded by the rank of the already prescribed map on the constrained subspace of W0 plus its remaining free dimension. Reject when that bound is less than three.

Use exhaustive branching on the smallest remaining domain of an L_x, enforcing the graph, tensor and lower-coordinate constraints. These are all necessary; the search is a relaxation of actual global realization. If it has no assignment, there can be no matching. The census finds no assignment surviving this final test.

## 7. Replay and scope

Run python3 binary-seven-s5-twelve-kernels-agent33.py from the sims directory (GNU C++17 compiler). The driver verifies the precise pattern and low U lists, compiles the certificate, and checks its complete row counts. It can split the 65 patterns into independent process ranges for parallel execution. Both zero and nonzero sums are covered.

| Stage | Zero common sum | Nonzero common sum |
|---|---:|---:|
| High-compatible shape tuples | 34,029 | 62,292 |
| Two independent common W0 periods | 32,760 | 0 |
| Common-three-space tetrahedral obstruction | 0 | 41,860 |
| Equivalent shape under outside-coordinate shear | 762 | 14,764 |
| Inconsistent high offsets | 168 | 3,910 |
| Inconsistent high-kernel intersections | 0 | 633 |
| Pair-shape plus high-I period obstruction | 0 | 855 |
| Eight-input tensor obstruction | 0 | 270 |
| Residual zero-sum shape tuples before offset expansion | 339 | 0 |

The 339 zero-sum shapes yield 123,456 normalized offset assignments: 20,160 have a second independent period and 103,296 have no admissible low evaluation kernel. No fixed-line test is needed. The 270 remaining nonzero-sum shapes all admit a single low kernel but none admits the eight-input system. All 65 patterns completed locally with the unified C++17 source, zero survivors, and the sum of all initial shape tuples is 96,321. These totals count normalized search assignments, not distinct geometric matchings.

This establishes the nonconstant rank-four exclusion. The prior theorem excludes rank five; the parity argument excludes smaller nonconstant ranks. Duality applies equally to this argument, giving a constant high kernel in each orientation. No claim is made that the constant branch is impossible, that both constant matrices coincide, or that the original sharp-equality matching problem is solved.
