# Spatial constituents with planar complement, and normal A5 in rank five

**Agent 96, 2026-12-10. Two author-level partial theorems toward Liu Conjecture 1.2.** Independent mathematical review and scoped priority pending. No new solved-original count.

## Statements

Let X be a connected simple regular full-Q-polynomial graph. As always, the terminal full filtration F_D=R^X is assumed. The first-space evaluation embedding is faithful, transitive automorphisms act orthogonally with constant norm, and every orthogonal symmetry of its point set is an automorphism (it preserves all polynomial grades and their projectors).

1. If a transitive subgroup H acts on V1 as an invariant irreducible real three-dimensional block plus a nonzero orthogonal complement that is itself a direct sum of invariant blocks of dimensions at most two, then X has two nontrivial equitable partitions with singleton intersections. This holds in arbitrary total first multiplicity. In particular it closes every reducible rank-five action of type 3+2.
2. If m1=5 and a transitive subgroup H has a normal subgroup isomorphic to A5 acting irreducibly on V1, then X satisfies Liu's conclusion. This handles the five-dimensional irreducible icosahedral representation and all its normalizer extensions, not just H=A5.

These results extend [low-dimensional-block-groups-agent96.md](low-dimensional-block-groups-agent96.md), [improper-rank-four-agent96.md](improper-rank-four-agent96.md), and [rank-five-monomial-agent96.md](rank-five-monomial-agent96.md).

We use an elementary grid principle repeatedly: an equivariant surjection from a transitive H-set X to an H-set W of size >1 has equitable fibers. If a subgroup of H acts regularly on W, its orbits on X meet each fiber once. Both partitions are nontrivial when the fibers have size >1. For the first assertion, the number of W and fiber points is indeed >1.

## 1. A spatial block with all-planar complement

Let L and M be the projected groups on the spatial block and the complement, so H is subdirect in L x M. The spatial block is irreducible and finite. By the classical O(3) classification, its proper rotation subgroup is A4, S4 or A5. The proof of the earlier low-block theorem handles A5 with any solvable complementary action. Here M is solvable: the kernel of all the planar-block determinants is abelian (line signs and plane rotations), and the quotient is elementary abelian of exponent two. We may therefore assume the spatial rotation group is tetrahedral or octahedral.

In these cases choose spatial coordinates with the normal Klein-four group V of even coordinate sign changes diagonal, and L contained in the signed permutation group on three axes. For completeness, the proper rotation groups contain V, characteristic as their unique normal Klein-four subgroup; an improper normalizer preserves its three one-dimensional simultaneous character spaces, so it too is signed monomial. Conjugation by a proper order-three rotation cycles the three nonidentity elements of V. In particular V is a minimal nontrivial normal subgroup of L.

### The common quotient kills V

By Goursat's lemma there is a common quotient Q, with surjections f:L->Q and g:M->Q, such that H={(l,m): f(l)=g(m)}. Any quotient of M has an abelian normal subgroup B with elementary abelian 2-group quotient, obtained by taking the image of the planar determinant kernel. Suppose f(V) nontrivial. By minimal normality V injects into Q, and an element c of order three in L that cycles its nonidentity elements projects to an order-three element with the same conjugation action on f(V). Its image is in B because Q/B has exponent two. The conjugation action is trivial on Q/B, so the restriction of Q->Q/B to f(V) is an invariant binary linear map under the three-cycle. Such a map is zero: it sends all three nonzero elements to the same value a, while the sum of two distinct nonzero elements is the third, implying a+a=a and hence a=0. Thus f(V) lies in B. But B is abelian, contradicting the nontrivial action of f(c) on f(V). Hence f(V)=1, and V x {1} is contained in H.

This argument uses no bound on the number of planar blocks.

### Every remaining spatial quotient splits

The quotient of the signed three-axis permutation group by even coordinate signs is C2 x S3, recording total sign parity and permutation. There is a homomorphic section into the signed permutation group: for parity epsilon and permutation pi, take epsilon I times the permutation matrix of pi. The total sign of epsilon I is epsilon because the spatial dimension is odd. Since V is contained in L, this section restricts to its image K=L/V, giving L=V semidirect K. The order-three rotations imply that K contains {1} x C3. Therefore K is isomorphic to C3, C6, S3 or S3 x C2: its projection to S3 is C3 or S3, and its intersection with the central sign factor is either all or trivial. In the latter case it is a graph of a homomorphism, hence isomorphic to the permutation projection.

Every quotient of each of these four groups has a subgroup section. For C3 or C6 this is the direct factor decomposition of a cyclic group of squarefree order. For S3, the only nontrivial proper normal subgroup is C3, with a reflection complement. For K=S3 x C2, set D=[K,K]=C3 x {1}. If a normal subgroup N contains D, choose a vector-space complement to N/D in K/D=C2^2 and lift it through the subgroup generated by a transposition and the central involution. If N does not contain D, then N intersect D=1, so [N,D]=1. The centralizer of D is D x C2; any element there with nontrivial C3 component has a power of order three, so N is contained in the central C2 factor. Again a complement exists. This proves the assertion for all normal quotients.

It follows that f:L->Q, which factors through L/V, has a homomorphic section s:Q->L. The map j:M->H, m->(s(g(m)),m), is an injective homomorphism and splits the projection onto M.

### Lift the regular planar orbit subgroup

Write the base embedding point as (v,w) in the spatial block and complement. The M-orbit W of w has size >1 because a constant complement coordinate on the full point orbit has mean zero and therefore would vanish, whereas the invariant complement is nonzero and the point set spans V1. Each component of w in an invariant block is nonzero: otherwise transitivity and invariance force that entire coordinate block to vanish on the spanning point set.

The determinant-kernel B0 in M acts freely on W: a plane rotation or line sign fixing the corresponding nonzero component of a point is identity. The quotient M/B0 is elementary abelian, and the stabilizer M_w injects into it. Take the inverse image R of a vector-space complement to its stabilizer image. Then R intersect M_w=1 and |R|=|M|/|M_w|=|W|, so R acts regularly on W. This construction needs only the planar group action, not the Q condition on its orbit.

The subgroup j(R) of H acts regularly on W under projection. The fibers of X->W are equitable and all have size >1, since V x {1} belongs to H and V has no nonzero common fixed vector in the spatial block. The orbit partition of j(R) meets each fiber once. This proves (1).

## 2. A5 acting irreducibly in real dimension five

The real irreducible 5D representation of A5 is unique up to equivalence: it is the action by conjugation on the traceless real symmetric 3x3 matrices from the proper icosahedral rotations. Indeed it is the harmonic quadratic representation; its character on the rotation classes identity,pi,2pi/3,2pi/5,4pi/5 is (5,1,-1,0,0), using the trace 1+2cos(theta)+2cos(2theta). The weighted square sum with class sizes (1,15,20,12,12) is 60, proving complex irreducibility. The two inequivalent 3D rotation representations (related by the golden-ratio Galois conjugacy), the standard 4D letter representation, this 5D representation, and the trivial representation account for the sum of squared degrees 60. This proves uniqueness of the complex 5D irrep. Any irreducible real odd-dimensional representation has irreducible complexification (otherwise its real dimension is even, from the complex/quaternionic alternatives of real Schur theory), so this is also the unique irreducible real 5D representation; an equivalence of real orthogonal representations may be made orthogonal by polar decomposition.

First suppose A5 is transitive on X. Fix the base point, a nonzero traceless symmetric tensor T, and write S for its stabilizer in A5.

If S fixes a letter in the usual five-letter action of A5, then S is contained in its A4 point stabilizer K. The equivariant map A5/S -> A5/K yields five equitable blocks, with an order-five subgroup acting regularly on the blocks. The block size is >1, since five points cannot have a five-dimensional nonprincipal first eigenspace. This covers the trivial stabilizer as well.

Otherwise S has no fixed letter. Its orbit sizes on the five letters are either 5 or 3+2. In the first case it contains an element of order five. Its image in the icosahedral rotation model is a rotation through an angle not 0 or pi, so any symmetric tensor commuting with it is a scalar on the perpendicular plane and preserves the axis. Because T is traceless and nonzero, its distinct axial eigenvalue makes T uniaxial: its rotational stabilizer consists exactly of rotations preserving the unoriented axis. In A5 this is the normalizer of the order-five subgroup, of order ten (there are six Sylow 5-subgroups). Hence X has six points. Since m1=5, the only possible connected simple regular graph with the full-Q ordering is complete: the adjacency acts as a scalar on the full orthogonal complement of constants. Its algebra is Schur closed.

In the 3+2 case S lies in the setwise stabilizer of a pair of letters, an order-six group. Transitivity on each of its 3- and 2-orbits forces |S| divisible by six, so S is that full stabilizer. The ten-point orbit is the action of A5 on unordered pairs. Its undirected non-diagonal orbitals are exactly intersection size one and zero. To see the A5 transitivity on each relation, use the S5 transitivity and adjust the parity of an element mapping two ordered pairs of subsets by a transposition fixing both subsets setwise (if they intersect, transpose the two unused letters; if disjoint, transpose the two letters in one subset). Thus adjacency is either one of J1,J2 or their sum. Each single relation has exactly three eigenvalues: constants, centered letter-indicator span, and its orthogonal complement, of dimensions 1,4,5. The eigenvalues of J1 are 6,1,-2, those of J2 are 3,-2,1. These follow from the pair-letter incidence Gram J1+2I and the relation J2=J_all-I-J1, or direct counts. In particular each adjacency algebra is spanned by disjoint 0/1 matrices I,J1,J2 (or I,J1+J2 for the complete graph). It is entrywise closed. This finishes transitive A5.

## 3. Normalizer extensions

Now assume H is transitive and contains a normal subgroup G isomorphic to A5 acting irreducibly in dimension five. If G is transitive, Section 2 applies. Otherwise its orbits are more than one equal-size blocks and each orbit has size >1 since G fixes no nonzero vector.

The centralizer of G in O(5) consists of +/-I: any commuting orthogonal matrix has a real eigenvalue +/-1 by odd dimension, and its corresponding eigenspace is a nonzero G-invariant subspace, hence the whole space. The determinant-positive part of this centralizer is trivial. Conjugation induces automorphisms of G, whose automorphism group is S5 with inner subgroup A5. The map
 H -> {+/-1} x (Aut(G)/Inn(G))
given by determinant and outer parity has kernel exactly G, since a determinant-positive inner automorphism can be adjusted by a G element to centralize G, and G has positive determinant (it has no sign character). Thus H/G is an elementary abelian 2-group of rank at most two.

Moreover this quotient has an elementary abelian subgroup section in H. If the quotient contains the determinant-negative inner class, adjust its representative by a G element to centralize G, yielding -I. If it contains an outer class, choose its representative and multiply by a suitable G element so the induced automorphism is a transposition in S5; the determinant is unchanged. The square centralizes G and has determinant positive, so is identity. Hence every needed rank-one generator has an involution lift. For rank two, choose -I and an outer involution, which commute. This produces the claimed subgroup section.

The quotient H/G acts transitively on the G-orbit blocks. Its block stabilizer is a subspace, and a vector-space complement lifted through the section acts regularly on the blocks. The grid principle gives the required equitable singleton grid. This proves (2) for every normalizer extension, including any determinant twist.

## Verification boundary

[RankFiveSpatial96.lean](../sims/RankFiveSpatial96.lean) checks five axiom-free finite statements: the absence of invariant nonzero binary linear functionals on the cyclically permuted Klein four, the harmonic character norm and degree-square sum, and the Johnson spectrum complement and traces. Local Lean 4.36.0-rc2 with warningAsError=true passed. The finite-group structure, character theory, orbit maps, filtration and graph bridges are handwritten, not fully Lean formalized.

For rank five, all transitive reducible types other than an irreducible 4D constituent plus a line are now covered, by the earlier all-planar theorem and statement (1). The irreducible monomial and normal-A5 cases are covered by this and the preceding rank-five theorem. Other irreducible primitive actions and 4+1 remain. No unrestricted original solution or count increment; independent reconstruction and scoped novelty checks requested.
