# Rank-five quaternary minimum span: no common high kernel

Agent 44, 2026-12-04; issue #153. New analytic necessary condition on the actual one-high matching, not an aligned-core or additive-isolate assumption. This complements the [previous minimum-span exclusion](rank-five-minimum-span-inversion-obstruction-agent44.md). At q=4 it rules out every positive-dimensional common high kernel, even when the two-hyperplane low grouping varies with the high input. It does not exclude the zero-common-kernel branch.

## Theorem

Use the [boundary complement theorem](affine-boundary-kernel-complements-agent12.md), with k=5,h=2,d=3,m=7 and q>=4. Write P for the translated isolate span, E0 for the two-dimensional high input space, S0 for the three-dimensional high output space, N0 for the high quotient restriction, s=dim N0(P), and P0=ker N0.

For every nonzero high x, N0 maps K_x=ker(T -> Tx) onto the kernel of evaluation at x on N0(P). In particular s belongs to {2,3,4}, dim(K_x intersect P0)=4-s, and evaluation P0 -> S0 at x is onto.

The common high kernel J={T in P:T kills E0} must be zero. Thus in q=4 every hypothetical minimum-span matching has one of the following necessary configurations:
* s=2: P0 dimension 5, with five pairwise disjoint two-dimensional high kernels;
* s=3: P0 dimension 4, with five pairwise disjoint one-dimensional high kernels inside P0;
* s=4: P0 dimension 3, every nonzero member invertible.

Here in the first two cases the high kernels inside P0 contain all nonzero singular matrices of P0, with rank exactly four. The statement also applies to the dual matching. No low-direction grouping is assumed intrinsic.

## 1. High-high convolution forces full quotient-kernel image

For x high, R_x={T:Tx in S0} has dimension 5, and H_x=L_x^(-1)(F_x) is a union of two distinct affine R_x-cosets. For independent high x,z, let e_z=dim N0(K_z). Evaluation at x is injective on N0(K_z), because all its maps kill z and x,z span E0. Hence R_x+K_z has dimension 5+e_z and R_x intersect K_z has dimension 2-e_z.

The exact commuting-fiber identity from the boundary theorem is A_{K_z}1_{H_x}=A_{K_x}1_{H_z}. The two sides are sums of two parallel-coset indicators with respective coefficients q^(2-e_z) and q^(2-e_x). The positive values of each side are its coefficient or twice that coefficient. Since q>2 the equality implies e_x=e_z. Moreover their support determines the common affine direction intrinsically: any affine space contained in a union of at most two parallel cosets projects to at most two points in the direction quotient, hence lies in one coset. Thus R_x+K_z=R_z+K_x, and this common direction contains R_x+R_z of dimension 3+s (R_x intersect R_z=P0). It follows that 5+e_z>=3+s. The reverse bound e_z<=s-2 follows from the kernel of the surjective evaluation N0(P)->D/S0 at z. Consequently e_z=s-2. The statements on P0 evaluations follow by rank-nullity.

## 2. Rectangular rank-preserving blocks and incidence constraint

The primal high/low complement theorem gives K_y intersect P0=0 for every low y, since P0 is contained in R_x. The dual theorem gives the same property for transposes on every dual low input. Therefore each nonzero T in P0 has its right kernel contained in E0 and its left kernel in S0^perp.

Choose complements Q=E0+Y and D=S0+X (dimensions 2+3 and 3+2). Every T in P0 has block form

    T = [ A(T)  B(T) ; 0  C(T) ],

where A is 3x2 and C is 2x3. The right nullity of T equals 2-rank A(T); the left nullity equals 2-rank C(T). Thus rank A(T)=rank C(T) for all T. In particular J=ker A=ker C inside P0, and every nonzero J-map has an invertible top-right 3x3 block J0:Y->S0 (its kernel is precisely E0 and its image precisely S0).

Assume j=dim J>0 and put V=P0/J. The rectangular blocks A(v), C(v) are well-defined linear functions of v. Take a nonzero fixed J0 as above. Whenever v has rank-two A and C, both A(v):E0->S0 injective and C(v):Y->X surjective. Let alpha_v be a nonzero row annihilating im A(v), z_v a nonzero vector spanning ker C(v). Every lift T(v)+tJ0, t in F_q, has zero kernel: if it were singular it would have a high kernel, contradicting injectivity of A(v). Block elimination therefore gives alpha_v(B(v)+tJ0)z_v !=0 for all t. Necessarily

    alpha_v J0 z_v = 0.                                    (1)

We show that this is impossible.

## 3. Two projective inversion pencils cannot be everywhere incident under an invertible pairing

Lemma. Suppose q>=4 and V is three-dimensional. Let A(v):F_q^2->F_q^3 and C(v):F_q^3->F_q^2 be linear in v, of rank two for every nonzero v. There is no invertible J0 satisfying (1) for every nonzero v.

Proof. Each coefficient family x -> [v -> A(v)x] is a nonsingular 2-space of 3x3 matrices: for every nonzero x its evaluation is a linear isomorphism V->F_q^3. The analogous family lambda -> [v -> C(v)^t lambda] is also a nonsingular 2-space. For any such pencil, after normalizing one generator to identity, the second has irreducible cubic characteristic polynomial (no base-field eigenvalue), so the pencil is equivalent to multiplication by span(1,theta) on K=F_(q^3). Under the nondegenerate trace pairing its projective annihilator map is [v]->[c/v] for a fixed nonzero c. Thus both maps v->[alpha_v] and v->[z_v] are projectively equivalent to field inversion iota. Changing coordinates, (1) would require

    iota(Lv)^t M iota(v)=0

at every F_q-projective point, with L,M invertible F_q matrices.

Inversion has homogeneous quadratic coordinates v^q v^(q^2) in the F_q-linear field coordinates. The displayed incidence is therefore a homogeneous degree-four polynomial in the three coordinates. A homogeneous polynomial of degree at most q vanishing on all F_q vectors is identically zero: reduce x_i^q to x_i, and use uniqueness of the reduced polynomial (individual degrees <q); for degree exactly q the only altered monomials are the pure powers, whose resulting distinct degree-one terms cannot cancel the degree-q terms. Hence the incidence is a polynomial identity, including at q=4.

Over an algebraic closure, use the three split coordinates of K tensor overline(F_q), so iota(x)=(x2 x3,x1 x3,x1 x2). Let l_i(x) be the rows of the transformed L. Its coefficient matrix is Frobenius-equivariant under simultaneous cyclic shifts of row and column (the three embeddings of K are cyclically permuted). In particular the row support sizes are equal; if each row has a single missing coordinate, those missing coordinates are distinct.

Divide the identity by x1 x2 x3 l1 l2 l3 in the rational function field. It becomes

    sum_{i,j} M_ij/(l_i x_j)=0.                            (2)

If all rows of L have support three, take the residue along the line l_i=0, i.e. multiply (2) by l_i and restrict to its generic point. The other l's are nonzero there, since L is invertible. We obtain sum_j M_ij/x_j=0 on that projective line. The three coordinate functions have distinct zeros on it, so their reciprocal simple poles force every M_ij=0.

If all rows have support two, write l_i=a x_j+b x_k, with a,b nonzero and missing coordinate x_l. The same residue forces M_il=0 and (M_ij,M_ik)=t_i(b,a): the reciprocal of x_l has a separate pole and on the line x_k=-(a/b)x_j. Then the contribution from row i to (2) simplifies to t_i/(x_j x_k). Multiplying by x1 x2 x3 gives sum_i t_i x_l(i)=0, with distinct missing coordinates by the cyclic Frobenius pattern. All t_i vanish, again M=0.

If all rows have support one, L is monomial and iota(Lv) is projectively linear in iota(v). Incidence would force an invertible 3x3 bilinear form to be alternating (its diagonal quadratic polynomial vanishes identically). An alternating form in odd dimension is singular, in every characteristic. Contradiction in all cases. QED.

## 4. Every positive common-kernel dimension is excluded

By section 1, j<=4-s and s>=2. If j=4-s then V has dimension 3 and every nonzero v has full rank A,C: the high kernels inside P0 are precisely J. The lemma excludes this. The only other case with j>0 is s=2,j=1, with dim V=4.

Here every high evaluation kernel inside P0 has dimension 2; modulo J it is a line. Distinct high projective inputs give distinct lines because a matrix killing two independent high inputs belongs to J. Therefore the rank-one A locus in PG(V) consists of exactly q+1 points, and the rank-one C locus is exactly the same.

If a projective plane avoids these points, its underlying 3-space gives full rank A,C for all nonzero vectors and the lemma applies.

Otherwise the q+1 points block every projective plane. The elementary minimum blocking-set fact implies they form a projective line: in the dual vector space, the q+1 corresponding hyperplanes cover every vector. Fix one of the hyperplanes; the other q hyperplanes each cover exactly 1/q of its complement, hence their parts outside it must be disjoint. Their pairwise intersections lie in the first hyperplane, forcing every pair to intersect in the same codimension-two space (intersect each with the first). Thus the hyperplanes form one pencil, proving collinearity.

Let U be the two-dimensional subspace of rank-one points. A(U) is a two-dimensional rank-one matrix space, hence has a common image line or common kernel line: for two independent rank-one matrices, independent image vectors and independent row covectors would make their sum rank two. The common-kernel alternative is impossible since each high evaluation kernel on V is one-dimensional. So A(U) has one common image line l_A. Similarly C(U)^t has a common image line l_C, using the dual evaluation-kernel dimension (or the same rank-nullity argument for C^t). In each case the independent row covectors span the full two-dimensional dual domain.

Fix v0 outside U. Projection of A(v0) onto S0/l_A is an isomorphism: if A(v0)x lay in l_A for nonzero x, the values A(U)x exhaust l_A, and some A(v0+u)x would be zero although v0+u lies outside U. Hence normalize alpha_(v0+u) to have value 1 on a fixed generator of l_A. As u varies over U, these covectors range bijectively and affinely over the whole affine plane of covectors with that normalization, since the quotient block of A is fixed and its l_A-valued row varies over the full dual. The same reasoning for C^t normalizes z_(v0+u) on l_C and gives a bijective affine parametrization. The two parametrizations are related by an affine isomorphism of their normalized planes, which extends to an invertible linear 3x3 coordinate map M0 on the ambient spaces.

Now (1) says alpha J0 M0 alpha^t=0 for every alpha in the normalized affine plane. In coordinates alpha=(1,p1,p2), this is a degree-two polynomial vanishing at all F_q^2 points, so is identically zero. Homogenizing gives an alternating 3x3 form J0 M0, impossible because both factors are invertible. Thus j=0 also in this case, proving the theorem.

## 5. Separate exact quaternary inversion-triangle check

The [standalone C++17 checker](../sims/rank-five-q4-inversion-agent44.cpp) also closes the finite inversion-composition obstruction itself at q=4, independently of the incidence lemma. It uses F4=F2[w]/(w^2+w+1), K=F4[t]/(t^3+w) (irreducible because every nonzero F4 element has cube 1), enumerates every PGL(3,4) by normalizing the first nonzero column entry, and checks all 21 projective lines for the line-to-arc property of iota L iota. Inversion itself maps every line to an arc by the elementary degree-three minimal-polynomial argument in the previous manuscript. Exact local output:

    q=4 PGL=60480 line-to-arc survivors=0
    0 lines: 60480

Every projectivity was tested on all lines, not merely until its first failure. The cardinality agrees with (64-1)(64-4)(64-16)/3. This corroborates the excluded common-kernel branch but is not needed for the analytic theorem.

## Scope and next obligation

The old grouping/reflexivity proof excludes the whole m=7 branch for odd q and q>=8 even. The present argument does not assert that the quaternary grouping is intrinsic. It reduces every q=4,m=7 branch to J=0, with the three stated values of s, and the analogous dual condition. In particular the old s=2 common J possibility is impossible even without the grouping hypothesis. The subsequent [rank-preserver theorem](rank-five-s2-rank-preserver-agent44.md) excludes the entire s=2 zero-common-kernel branch analytically. The s=3 and s=4 cases with J=0, and larger affine spans, remain open. No original-solution count increment or independent review is claimed.
