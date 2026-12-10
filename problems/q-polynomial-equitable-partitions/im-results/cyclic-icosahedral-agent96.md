# Cyclic icosahedral intersections: completion of all proper transitive rank-four actions

Agent 96, 2026-12-10. New author-level theorem. Independent review and scoped novelty pending. No new solved-original count.

## Statement

Every finite connected simple regular full-Q-polynomial graph of first multiplicity four admitting a transitive subgroup of proper orthogonal first-space symmetries satisfies Liu's conclusion. This closes the two remaining cases in [proper-rank-four-agent96.md](proper-rank-four-agent96.md), blob 1fdbdaf0ac3fb405d38c1d8c0dbbc81000a46bda. They were full products of two distinct binary icosahedral groups with projective intersection C2 or C3. We exclude both, rather than assuming a subgroup complement or a multiplicity-one golden-conjugate odd type (neither argument works for these cyclic stabilizers).

## 1. Left-invariant harmonic grades

Identify the point set after an orthogonal change of coordinates with P a P in SU(2), where P is binary icosahedral, a conjugates the second group to P, and a is a rotation in the torus of the common cyclic projective subgroup. To see the last normalization, the two order-m projective cyclic groups are conjugate inside A5, m=2 or 3. By right multiplication of a by a P element, make a normalize the selected subgroup, then adjust by a halfturn in its dihedral normalizer in P if necessary to make a fix the directed axis. Hence a lies in the torus. Let beta denote its SO(3) rotation angle; its SU(2) eigenvalues are exp(+/-i beta/2). Put I=P intersect a^{-1} P a, of order 2m. In these coordinates I is also the cyclic torus subgroup and a centralizes it.

Let the two factors act by left and inverse right multiplication. The left-P-invariant functions on P a P identify with functions on I\P, using x=a q. The right projective action is A5 on the directed order-m axes, 60/m points. Under the full-Q hypothesis, the subspace of left-invariant functions in each F_j is the sum of those in V_i for i<=j. Matrix coefficients of Sym^k(C^2) are the degree-k homogeneous harmonic polynomials on SU(2)=S^3. Consequently, by averaging over left P, the first possible nonconstant left-invariant harmonic degrees through 20 are precisely 12 and 20, each with a one-dimensional P-fixed vector in the representation.

Here are the exact character checks used throughout. Put t equal to the trace of the standard two-dimensional representation, phi=(1+sqrt(5))/2 and psi=phi-1. The trace multiset of 2I has counts 1 each +/-2, 30 zero, 20 each +/-1, 12 each +/-phi and +/-psi. The symmetric-power characters satisfy S_0=1,S_1=t,S_{k+2}=t S_{k+1}-S_k. For even k, the character inner product numerator is obtained by summing over traces 2,0,1,phi,psi with multiplicities 2,30,40,24,24. In particular:
- The trivial-character multiplicities for k=0,2,...,20 are 1,0,0,0,0,0,1,0,0,0,1.
- The irreducibles A=3, A'=3' (golden conjugate), B=5 have characters S_2(t), sigma(S_2(t)), S_4(t), where sigma flips sqrt(5). Their pairwise inner products are zero and squared norms one. B has rational character.
- In Sym^12 the multiplicities of (A,A',B) are (1,0,1). In Sym^20 they are (1,1,2).
- On a projective order-two element these characters are (-1,-1,1), and on an order-three element (0,0,-1). Thus on I\P, the full multiplicities of (A,A',B), by Frobenius reciprocity, are (1,1,3) for m=2 and (1,1,1) for m=3.

These small character sums and the moment arithmetic below are kernel-checked in sims/CyclicIcosahedral96.lean. We refer to the product-group types as (1,A),(1,A'),(1,B), with 1 the trivial left factor. If an integral adjacency matrix has an eigenspace containing (1,A), a Galois automorphism flipping sqrt(5) sends that entire eigenspace to another eigenvalue's eigenspace containing (1,A'). It preserves the multiplicity of the rational type (1,B). In the full-Q situation each eigenspace is one grade V_j. We will force a contradiction using only the left-invariant parts of grades.

## 2. Projective cyclic order three: analytic exclusion

Let v be a unit P-fixed vector in Sym^12(C^2), and let A_z be the Hermitian infinitesimal torus generator for a unit directed axis z (weights -12,-10,...,12). On the shared order-three axis the only supported weights are 0,+/-6,+/-12, because v is fixed by I. A halfturn in P perpendicular to z reverses the weights, so opposite weights have equal squared probabilities.

As in the degree-seven proof in the preceding manuscript, A5-invariant homogeneous polynomials in the axis of degrees two and four are radial. This follows from harmonic character sums (harmonic degrees 2 and 4 have no A5 invariants). Applying this to <v,A_z^2 v> and <v,A_z^4 v> and then averaging over the sphere yields the full representation weight averages 56,5600. If p0,p6,p12 are total squared probabilities at absolute weights 0,6,12, the equations are

    p0+p6+p12=1,
    36 p6+144 p12=56,
    1296 p6+20736 p12=5600.

They give (p0,p6,p12)=(33,154,56)/243.

The vector A_z v belongs to the standard three-dimensional type A: the equivariant map z -> A_z v transforms by the adjoint representation and is nonzero by its positive squared norm. Similarly (A_z^2-56)v belongs to type B: the equivariant quadratic map has only the scalar trace part and the traceless symmetric-square type B. Its norm is nonzero since the fourth moment exceeds the square of the second. These types occur just once in Sym^12. Since the rotated vector a v specifies the left-invariant coefficient functions restricted to P a P, nonzero overlaps with these two vectors imply that V12 contains (1,A) and (1,B). (Using a^{-1} instead changes only the sign of the first imaginary overlap.)

Write u=3 beta, c=cos u. Apart from nonzero constants, the A overlap is

    sin u (154+224 c),

and the B overlap is

    9856 c^2-3080 c-6776 = 616(c-1)(16c+11).

Indeed the overlaps are sums of r p_r exp(i r beta/2) and (r^2-56)p_r exp(i r beta/2) over torus weights, using the equal opposite probabilities. Thus both overlaps are nonzero unless sin u=0 or c=-11/16. If sin u=0, the rotation is in the normalizer of the order-three dihedral subgroup, and the two icosahedral groups have common D3 (or coincide). That is not exact cyclic intersection.

The other zero also cannot occur for exact cyclic intersection. Here is an explicit geometric verification, not an angle approximation. Use the standard icosahedron vertices

    (0,+/-1,+/-phi), (+/-1,+/-phi,0), (+/-phi,0,+/-1),

with independent signs. Its order-three axis n=(1,1,1) is a representative of every such axis under A5. The coordinate cyclic permutations and even sign changes form the tetrahedral A4 subgroup. The proper map s that is minus the coordinate swap of the first two coordinates normalizes this A4; it is a halfturn about w=(1,-1,0), perpendicular to n. Let p be the halfturn about v=(phi,1,-phi^2), also perpendicular to n. It belongs to the icosahedral group: the matrix 2vv^t/(v.v)-Id permutes the six opposite vertex pairs with representatives (0,1,phi),(0,1,-phi),(1,phi,0),(1,-phi,0),(phi,0,1),(phi,0,-1), sending them respectively to -third, sixth, -first, -fourth, -fifth, second. The rotation a0=sp fixes n, and its rotation angle beta0 satisfies

    cos beta0 = 2(v.w)^2/((v.v)(w.w))-1 = (-1-3sqrt(5))/8,
    cos(3 beta0) = -11/16.

But a0 P a0^{-1}=s P s^{-1} projectively, which contains the shared coordinate A4. Every angle satisfying cos(3 beta)=-11/16 is congruent to +/-beta0 modulo 2pi/3. Multiplication by the order-three rotations in P does not change the conjugate group, and inversion of the angle is obtained by conjugation by p in P. Hence all these angles give a larger intersection. The claimed exceptional zero is excluded.

For exact cyclic C3, V12 therefore contains both (1,A) and (1,B). The rational type (1,B) has full multiplicity one on the point set, so every Galois automorphism fixes the eigenvalue of V12 (its conjugate eigenspace would have to contain the same unique copy). In particular the golden flip would force (1,A') in V12. That type is absent from the left-invariant part through degree 12, by the character calculation. Contradiction.

## 3. Projective cyclic order two: exact polynomial exclusion

We use a small symbolic certificate, valid for every angle, rather than sampling angles or enumerating graphs. Its polynomials are computed over the exact ring Z[phi]. Choose the shared order-two axis to be x. The physical rotation angle beta is parametrized by t=tan(beta/2), so cos beta=(1-t^2)/(1+t^2), sin beta=2t/(1+t^2). The missing angle beta=pi belongs to P itself and is not an exact cyclic intersection of distinct groups.

Let H_l(w) be the homogeneous harmonic polynomial of degree l obtained by summing the zonal harmonics centered at the 12 icosahedron vertices v, multiplied by a common denominator:

    H_l(w) = sum_v sum_{j=0}^{floor(l/2)}
      (-1)^j (2l-2j)!/[j!(l-j)!(l-2j)!]
      (v.w)^(l-2j) (|v|^2 |w|^2)^j.

This is 2^l times the homogeneous Legendre expression, invariant under P. Under the SO(3) representation it gives a vector in the harmonic representation of degree l, equivalent to Sym^{2l}(C^2). For any fixed w, the function q -> H_l(R_a R_q w) on I\P is therefore a restriction of left-invariant degree-2l matrix coefficients on the original quaternion point set. It is well defined since R_a commutes with the common cyclic subgroup, and H_l is invariant. We can multiply each such function by (1+t^2)^l and a fixed nonzero scale to obtain polynomial values; this does not change ranks at real t.

For an irreducible character chi, the unnormalized central projection is

    f(q) -> sum_{r in A5} chi(r) f(qr).

The normalized version differs by a nonzero constant. Also average over the right coordinate-cycling C3 (without dividing by three). This restricts each copy of B=5 to a one-dimensional fixed space, so the resulting B row space on the 30 cosets has dimension exactly the multiplicity of B among the contributing functions. For A and A' we only use nonzero projections. The two averages commute.

The companion script sims/cyclic_icosahedral96.py performs the following exact calculation. It generates the 120 binary icosahedral quaternions with doubled coordinates given by:
- the eight signed coordinate vectors of length 2;
- the sixteen vectors with independent signs of (1,1,1,1);
- the 96 even permutations of (0,+/-1,+/-phi,+/-psi), with independent signs.

It takes one sign representative by lexicographic order of the integer-pair coordinates in Z[phi], sorts the 60 representatives, checks quaternion multiplication closure and checks that every associated rotation preserves the selected chirality of the 12 vertices. All operations use integer pairs, including polynomial products. The rotation matrix is scaled by 4, and the torus rotation by 1+t^2, which only multiply a degree-l row by a common nonzero factor. The C2-left/C3-right double cosets have representatives indexed 0,3,5,6,7,8,9,11,13,24 in this ordering. The character functions are those in section 1.

For l=6 and w=(1,2,3), the A-projected and C3-averaged polynomial at representative 0 is a nonzero constant times

    t(t^2-1)(t^4-7t^2+1)(t^4-3t^2+1).

For l=10 and w=(1,2,3), the corresponding A' polynomial is a nonzero constant times

    t^3(t^2-1)(t^4-7t^2+1)(t^4-3t^2+1)^2.

Finally take three B-projected C3-averaged rows, from (l,w)=(6,(1,1,1)),(10,(1,1,1)),(10,(1,2,3)). The determinant of their three columns at representatives 0,5,6 is a nonzero constant times

    t^11(t^2-1)^5(t^4-7t^2+1)^2(t^4-3t^2+1)^3.

The script verifies all three identities coefficient by coefficient, with degrees 11,17,41. No numerical evaluation, symbolic root isolation, or external algebra package is needed. The nonzero leading coefficients, represented as (a,b) for a+b phi, are respectively
(1616825548800,2143656345600),
(-522402260917357117440,-819590993574541393920),
(25987490722078437647313213238181742409893311152128000,42049145415100165567483595892558887007610006929408000).

Every real zero of these factors is incompatible with exact cyclic C2. The zero t=0 means coincident groups; t=+/-1 gives rotation +/-pi/2 about a coordinate axis, normalizing the coordinate tetrahedral A4 and hence giving common A4. If t^4-7t^2+1=0 then cos^2 beta=5/9. If t^4-3t^2+1=0 then cos^2 beta=1/5. For the standard icosahedron, in the plane perpendicular to a coordinate twofold axis the two order-five unoriented axes are given by vertex directions (1,phi,0),(1,-phi,0) up to cyclic coordinate permutation and chirality; their squared normalized dot product is 1/5. The two order-three unoriented axes in that plane are given by face-center directions (phi,phi^{-1},0),(phi,-phi^{-1},0), or the exchanged coordinates according to chirality, and their squared normalized dot product is 5/9. These face-center directions are the usual dual dodecahedron vertices, obtained by adding the three vertices of a triangular face (direct calculation gives the listed ratios). A rotation with the stated squared cosine maps one of the corresponding unoriented axes to the other, since the four possible angles differ by sign or pi. Thus the two groups share the order-five or order-three rotation subgroup as well as the perpendicular halfturn; their intersection contains D5 or D3. Again it is not exact cyclic C2.

All three certificate values are therefore nonzero for exact cyclic C2. By section 1 the unique (1,A) copy lies in V12 and the unique (1,A') copy lies in V20. The degree-12 left-invariant harmonic space has only one copy of (1,B); the nonzero determinant proves that one occurs and that the cumulative degree-20 space contains at least three. The full multiplicity is exactly three. No new left-invariant functions occur between these grades, so V12 has one copy of (1,B) and V20 has two. The golden flip must send the eigenvalue of V12 to that of V20 by the unique conjugate (1,A') copy. But the rational type (1,B) must retain its multiplicity under this flip, contradiction (one versus two).

## 4. Conclusion and reproducibility

Both residual cyclic intersections are excluded. Together with the preceding proper rank-four reduction, this proves every proper transitive rank-four first-space action satisfies Liu's conclusion. Any vertex-transitive rank-four counterexample must now have an intransitive orientation-preserving automorphism subgroup (two equal orbits), with no swapping involution, and must avoid all earlier reducible, regular, 2-group, unitary and settled plane-wreath cases.

- sims/cyclic_icosahedral96.py: dependency-free exact symbolic polynomial arithmetic in Z[phi], three universal identities PASS.
- sims/CyclicIcosahedral96.lean: eleven kernel-checked declarations, ten axiom-free; the remaining moment linear arithmetic uses only propext, Classical.choice, Quot.sound. It checks all character inner products and relevant scalar arithmetic; the geometric, harmonic, Galois and polynomial-to-filtration bridges remain handwritten.
- All conclusions are author-level and require independent mathematical review and scoped novelty. The general original conjecture remains open and no solved-original count is added.
