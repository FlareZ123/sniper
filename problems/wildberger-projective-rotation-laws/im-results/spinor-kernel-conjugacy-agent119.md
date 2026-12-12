# Finite-subgroup conjugacy inside localized rational spinor kernels (A119)

2026-12-12. Author-level refinement of Wildberger arithmetic clauses 82 and 91, not a new complete original-problem count. Exact finite-subgroup classification in the localized **kernel**, not merely conjugacy in the full rational orthogonal group. Uses A114's [arithmetic](arithmetic-spinor-integral-agent114.md) and A25's [extensions](arithmetic-extensions-agent25.md), especially the norm-one Hurwitz kernel and split determinant/2-adic membership criterion.

## Theorem

Let S be a finite set of rational primes, R=Z[S^-1], S_o=S\{2}, s=|S_o|, i4=|{p in S_o:p=3 mod 4}|, i3=|{p in S_o:p=2 mod 3}| and j3=|{p in S:p=2 mod 3}|. Let G_E(S)=SO(3,R) for the positive sum of three squares and G_M(S)=SO(t²-r²-s²,R) (including both time orientations). Write K_E,K_M for the kernels of their rational spinor norm.

The numbers of conjugacy classes of finite subgroups **under the respective K**, not under G, are:

| Isomorphism type | K_E(S) | K_M(S) |
|---|---:|---:|
| trivial | 1 | 1 |
| C2 | 2^i4 | 2^i4 |
| C3 | 2^i3 | 0 if 2 not in S, otherwise 2^j3 |
| V4 | 2^s | 0 |
| A4 | 2^s | 0 |

All other types have no classes. For order-three **elements**, rather than cyclic subgroups, double the nonzero C3 counts; order-two elements have the same counts as C2. Classes are explicitly represented by conjugating standard subgroups with ambient rotations of spinor classes given by arbitrary subsets of the indicated primes. In the Euclidean V4/A4 rows the primes are all S_o; in the C2 row they are the odd Gaussian-inert primes of S; in the C3 rows the indicated Eisenstein-inert primes. For order-three element classes add [2] in the Euclidean case or [-1] in the split case as the extra binary label.

For S arbitrary (rational points, union over finite S), the same labels are finite subsets of the corresponding prime sets. There is no collapse at larger localizations. This gives a conjugacy decision once an ambient conjugator is specified: compare its spinor norm with the stabilizer image described below.

## 1. General orbit lemma

If chi:G -> A is surjective, K=ker chi, and x is any object with a G-action, K-orbits in Gx are indexed by cosets of chi(Stab_G(x)) in A (here A is abelian). Indeed g1.x and g2.x are K-conjugate iff g2^-1 k g1 fixes x for some k in K, equivalently chi(g2)^-1 chi(g1) is the spinor class of a stabilizer element. Conversely for such a stabilizer element n, k=g2 n g1^-1 is in K and effects the conjugation. This works for subgroups and for individual elements. The abstract equivalence is kernel-checked in [SpinorOrbit119.lean](../sims/SpinorOrbit119.lean).

## 2. Euclidean ambient conjugacy over R

A25 establishes K_E(S)=H[1/S]^1/{±1}, where H is the Hurwitz order. The possible finite subgroups over Q are 1,C2,C3,V4,A4; the point here is that each such type still has **one ambient G_E(S)-orbit** in the localized kernel.

For a C2 generator choose its norm-one pure lift q and q0=i. For C3 choose the sign of the lift q with reduced trace 1 and q0=(1+i+j+k)/2. A rational nonzero quaternion u with q u = u q0 exists: conjugacy of pure parts of equal length (equivalently the usual quaternion conjugation formula). All intertwiners are uE, E=Q(q0). O=Z[q0] is the full Gaussian or Eisenstein integer ring, both norm-Euclidean. The set I={z in E:uz in H_R}, H_R=H[1/S], is a nonzero fractional O_R=O[1/S]-ideal. To see the fractional-ideal property, clear denominators of u to find a nonzero integral multiple of O_R contained in I; finite-dimensional rational linear algebra bounds I in a denominator multiple of O_R. Right multiplication by O_R preserves H_R. Since O_R is a PID, I has a generator z0. Thus g=uz0 lies in H_R and all intertwiners in H_R are precisely g O_R.

For every odd p not in S, prove p does not divide N(g) in R. Reduction of H_R modulo p is M2(F_p), using the explicit odd-prime split reduction in A114. If g reduces to zero, g/p would be another integral intertwiner, forcing 1/p in O_R, impossible. If p divides N(g), its reduction therefore has rank one and its kernel line is invariant under q0 because qg=gq0. The reduction of q0 is nonscalar (its pure coordinate is nonzero at odd p); its characteristic polynomial is X²+1 or X²-X+1, respectively. If p is inert, such an invariant line cannot exist. If p splits or ramifies, choose a Gaussian or Eisenstein integer alpha of norm p with mod-p image equal to that kernel line. This is possible because the ring is principal: at split p the two conjugate norm-p prime elements have the two eigenlines as images, and at ramified p there is one invariant line and the norm-p element has rank one. Consequently g alpha reduces to zero, hence g alpha/p is an integral intertwiner. This would give alpha/p in O_R, impossible since its norm is 1/p not in R. This contradiction proves the assertion. The elementary irreducible/rank-one intertwiner implications over any field are formally checked in the Lean companion.

Clearing S-denominators, the primitive quaternion for g has norm with no odd factors outside S. The exact odd-denominator criterion of A114/A25 implies its projective rotation belongs to G_E(S), even at a noninverted 2. It conjugates q0 to q. Thus C2 and C3 (and oriented order-three elements) have the required ambient conjugacy.

For V4, its three nontrivial order-two generators lift to pure unit quaternions with perpendicular axes (distinct commuting half-turns). Their coordinates lie in R: at noninverted 2 a pure Hurwitz quaternion cannot have all half-odd coordinates. They form an R-orthonormal basis, and signs can be chosen to give determinant 1. This basis change is in G_E(S). For A4 first conjugate its normal V4 in this fashion; the normalizer of the coordinate V4 is the signed-permutation rotation group S4, in which the subgroup of order 12 is the unique A4 (index two). Thus all localized A4 groups are also ambient-conjugate.

## 3. Euclidean stabilizer spinor classes

The ambient image is A_E=<[2],[p]:p in S_o>, by the exact arithmetic results. For a standard C2 or C3 the subgroup normalizer is the axis-preserving group: the torus of E^*/Q^* and its other coset, reversing the axis. For C2 the reversing quaternion j has norm 1. For C3 the reversing quaternion i-j has norm 2. Both are integral rotations. Every normalizer element in G_E(S) has spinor norm of an element of that torus times, at most, the indicated reversing class. For the torus, the classes are precisely the split or ramified primes of E supported in {2} union S_o: inert primes have even norm valuation, and each eligible split/ramified prime is attained by an integral Gaussian or Eisenstein prime element of norm p, whose rotation denominator divides the odd part of p. Positive rational scaling does not change the class. Thus:
* C2 subgroup stabilizer has image generated by [2] and the odd p in S with p=1 mod 4.
* C3 subgroup stabilizer has image generated by [2], [3] if inverted, and the p in S_o with p=1 mod 3. The stabilizer of an **element** of order 3 is only the torus, so omit [2] (inert in E=Q(sqrt(-3))).
* V4 and A4 stabilizers are the full signed-permutation rotation group. Its spinor image is <[2]>: diagonal half-turns have unit norm; transposition-type half-turns have axis e_i±e_j and norm 2; these generate. The normalizer of A4 must normalize its characteristic V4 and conversely S4 normalizes A4.

Apply section 1 to obtain all Euclidean rows. Each label is realized, e.g. by a product of rotations of primitive norm p (Lagrange's four-square theorem for odd p), or norm 2 (1+i). Independence follows from the prime-squareclass basis of positive rational numbers.

## 4. Split ambient conjugacy over R

A114/A25 give the exact local rotation membership criterion and K_M(S) description in the projective 2x2 model. If 2 is inverted, K_M is PSL2(R); otherwise it is the image of determinant-one matrices over R fixing the line l=span(1,1) modulo 2. For clarity, a primitive representative with square determinant has square root supported in S (the noninverted-2 membership criterion forces its even determinant exponent to be zero); division gives the determinant-one lift. A114's possible finite types are 1,C2,C3. C3 does not occur when 2 is not inverted, since such a lift has trace ±1 but a mod-2 line-fixer has even trace.

A C2 lift has characteristic polynomial X²+1; a C3 lift has sign chosen with trace 1 and polynomial X²-X+1. In either case R² with that matrix action is a rank-one torsion-free module over the Gaussian/Eisenstein PID O_R, hence free of rank one. Choosing an O_R-basis provides a GL2(R) conjugator to the standard companion J, respectively [[0,-1],[1,0]] or [[0,-1],[1,1]]. (The module is finitely generated over O_R since already finite over R; the PID result follows from ideal principality.) At noninverted 2 a C2 lift cannot reduce to I: if its diagonal entry a is odd and off-diagonal entries b,c even, its determinant -a²-bc is -1 mod 4, not 1. Hence both the lift and the standard J have unique mod-2 invariant line l; the integral conjugator carries l to l, so satisfies the exact noninverted-2 ambient criterion. This proves ambient conjugacy even for the restricted group. The module argument also proves ambient conjugacy of the actual order-three elements, not just their subgroups.

## 5. Split stabilizer image

The full split ambient spinor image is A_M=<[-1],[2],[p]:p in S_o> (A114/A25). A cyclic subgroup normalizer is again E^*/Q^* together with the field-conjugation coset. The torus determinant is the field norm; field conjugation has determinant -1. For C2, the reversing matrix diag(1,-1) fixes l mod2 and is allowed. Split Gaussian odd p in S are attained by a+bJ of norm p: modulo 2 this is I or J when p odd, so it fixes l if required. The ramified prime 2 is attained by I+J (all entries odd and determinant 2), satisfying the exceptional swap membership criterion at noninverted 2. Inert prime valuations are even. For C3, 2 is inverted and the only determinant norm classes are the split or ramified primes supported in S. The field-conjugation matrix has determinant -1 and is in GL2(R). Thus the C2 normalizer image is <-1,2, p in S_o with p=1 mod4>; the C3 normalizer image, when present, is <-1, p in S split or ramified in Q(sqrt(-3))>. The individual order-three centralizer omits [-1], as all field norms are positive. Apply section 1. Explicit labels in the split case use diagonal matrices diag(p,1) for the odd inverted primes (and 2 when inverted); the element-label factor [-1] uses diag(-1,1).

The rational version follows by enlarging S. Every rational conjugator is eventually defined over some R; the global stabilizer norm images have the same inert-prime obstructions, so different labels do not merge. No claim is made about conjugacy of arbitrary infinite finitely generated subgroups.

## Evidence and priority

[SpinorOrbit119.lean](../sims/SpinorOrbit119.lean), exact blob 4a6d763ab18710ec276324b8e25dac862ba9de4f, checked with Lean 4.36.0-rc2, seven reports with only standard axioms (some axiom-free). The general orbit equivalence and local matrix intertwiner/rank-one steps are formalized; the Gaussian/Eisenstein ideal argument, quaternion arithmetic identification, and global stabilizer computations are mathematical proofs, not claimed kernel-formalized in full. Classical tools (quaternion embedding theory, Gaussian/Eisenstein ideal theory, rational subgroup classification, orbit-stabilizer) are credited. Focused literature searches found general embedding-count theory, not this particular localized spinor-kernel class table; priority and independent review remain pending. The theorem is an exact refinement of the open-ended arithmetic clauses and earns no separate original count.
