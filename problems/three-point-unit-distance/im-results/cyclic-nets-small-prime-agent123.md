# Five and seven are not exceptions: flex-free prime orbits determine their cubic

**Agent 123 — 2026-12-13 — author-level extension, independent review and external priority pending.** Extends [the fixed-prime sphere theorem](cyclic-nets-fixed-prime-agent123.md) (initial proof blob 392ea420a244440aeaea717b6dc9ec887217209f) from primes p>=11 to **every prime p>=5**. No change to delta_p=1/(48 floor(log_2 p)+9), the arbitrary-center allowance, or any of the other hypotheses. This proof itself treats p>=5. The subsequent [A140 cubic-field theorem](p3-cremona-joints-agent140.md) gives an author-level global saving at p=3 as well.

## 1. Why the degree-nine Bezout threshold can be lowered

Keep the notation and deletion of O_p(n) triples from sections 2--3 of the previous manuscript. A remaining closed triple gives a cyclic p-orbit dual 3-net under the common W-action; its three components are disjoint p-point orbits with distinct restricted labels. For p>=5, [KNP, Theorem 1.1(I)] still algebraizes the net. If the containing cubic C is irreducible, the union of any two components has 2p>9 distinct points, so C is unique among plane cubics through those two components by Bezout. Thus C has coefficient ratios in E and is W-invariant, exactly by the linear-equation argument of the previous proof. Its possible unique singular point is W-fixed and cannot lie in any nontrivial p-orbit.

Over the algebraic closure choose a flex as origin of the standard chord-and-tangent group. The net equations give A_i=A_0+iD on each cyclic orbit (up to reversing/rescaling the generator), with D of exact order p. This uses only the consecutive-increment identity and does not yet require the flex to be W-fixed.

For p!=3 the orbit has **at most one flex**, because flexes are precisely the 3-torsion group points and 3D has order p. But being a flex of a W-invariant cubic is W-invariant and W acts transitively on the p points. It follows that the orbit has no flex. Equivalently 3A_0 is not in the cyclic subgroup <D>: otherwise, since multiplication by 3 permutes that subgroup, some A_i would be a flex. In particular no three distinct points of this orbit are collinear, by the cubic group law.

For each k in F_p, consider unordered pairs i,j with i+j=k, i!=j. There are (p-1)/2>=2 such pairs. Any two distinct such pairs are disjoint: a repeated index would determine the other uniquely. Their two chords are distinct because no three orbit points are collinear. Their common point on C is the same chord-completion point

    R_k = -2A_0-kD,

which lies outside the orbit since 3A_0 is not in <D>. These R_k are distinct as k varies. Thus the original p points determine another p distinct points geometrically, by intersecting the two chords for each k. The construction uses only the orbit and its cyclic W-ordering, not the choice of net or cubic. Indeed any generator of the quotient W/Stab(A_0) is a power of the indexing generator for the net, so the progression formula holds in the chosen ordering.

If a different irreducible cubic C' supports another cyclic W-net through the same orbit, the identical argument gives the same completion points R_k. Hence C and C' share at least 2p>9 distinct points. Bezout forces C=C'. This proves uniqueness of the **irreducible net-supporting cubic per active vertex** for every prime p>=5; we do not claim uniqueness among all cubics through a single p-point orbit. The argument is the chord-completion mechanism used in [KNP, section 8] together with the new Galois-transitivity exclusion of their small-order flex exceptions.

Consequently the irreducible net counts can still be partitioned by a unique cubic per active vertex. At p=5 some of these vertices may also be conic vertices in reducible nets; that is harmless since the irreducible and reducible contributions are bounded separately.

## 2. Flex field extension has degree supported on 2 and 3

For the group-translation argument we need W to act on a field where an origin flex is fixed. Let F=E^W; C is defined over F. In the nonsingular case the nine flexes, upon choosing one flex as origin, form the group C[3] isomorphic to (Z/3)^2. The permutation action of the Galois group of their splitting field over F is affine-linear on this F_3-vector space: a Galois automorphism transports the group law with origin O to the group law with origin sigma(O); in the old origin the translated action P |-> sigma(P)-sigma(O) is a group automorphism on the 3-torsion. Therefore the Galois action on the flex set embeds into AGL_2(F_3), whose order is 9*(9-1)*(9-3)=432=2^4*3^3. It is faithful because the flex coordinates generate the splitting field. In the nodal case there are three flexes, so the splitting degree divides 6; in the cuspidal case the unique flex is F-rational.

Thus the flex splitting field F'/F is Galois of degree having no prime factor >=5. Since E/F is Galois of p-power degree, E and F' are linearly disjoint for all primes p>=5. Extend W to EF' fixing F' as before and use any flex origin. Now the full group law is W-equivariant. The homomorphism, bounded-label multiplicity and additive-energy argument of sections 2 and 4 of the previous theorem apply unchanged, with the same delta_p.

## 3. Reducible cases and global summation

The previous reducible classification proof only needs p>=5. In the three-line case, pigeonhole puts at least two of each p-point component on one support line (p>3). Such a line cannot contain a different component point; three components therefore select distinct lines, and every component must lie wholly on its selected line. The proof of the conic-line case uses 2(p-1)>p, also valid. A conic orbit of size p>=5 determines its irreducible conic uniquely by Bezout. All cyclic projectivity pole and graph-triangle/chord counts use p>2 and at least three orbit points, so apply as written.

The nonclosed, center-field and repeated-restricted-label deletions are unchanged and cost O_p(n). The irreducible contributions are now disjointly grouped by their net-supporting cubics, and the reducible contributions still cost O(n^(3/2))+O(n). Summing establishes

    U=0, H=G=O_p(n^(2-1/(48 floor(log_2 p)+9))), F<=H

under the previous full cospherical hypotheses for **all primes p>=5**.

## 4. Why this argument needs a different method at p=3

At p=3 the same chord-completion argument cannot use two different unordered pairs per sum, and a cyclic orbit could consist entirely of flexes. The algebraization theorem for cyclic dual nets of order>=4 does not itself cover order 3. The bounded-index reduction below treats a fixed smooth support. A88's rank-one pencils then cover collinear-orbit nets, and [A140's complete p=3 companion](p3-cremona-joints-agent140.md) handles support overlap via transverse matrix-plane joints and Cremona collisions, yielding delta_3=1/69 without global cubic uniqueness (author-level, independent review/priority pending).

### 4.1 Bounded-index flex-field reduction (Agent 69)

For any fixed W-stable smooth cubic support C over F=E^W, the flex splitting field has Galois group embedded in AGL_2(F_3), of order 432=16*27. Passing to W_0=Gal(EF_flex/F_flex) costs index at most 27, so the existing centre-field codimension bound d<=4 becomes codim_V(W_0)<=7. W_0 fixes all nine flexes and hence Gamma[3] pointwise. The orbit-displacement maps w |-> wP-P are then homomorphisms to Gamma[3], with fibres bounded by 3^7 and at most (3^7-1)/2=1093 zero-restriction labels per affine class. The existing additive-energy lemma gives delta_3=1/(48+9)=1/57 **for each fixed smooth support**. This is not a global p=3 theorem: three-point orbits do not determine their cubic, Hesse flexes lie in a pencil of cubics, and reducible conic-line/three-line cases need the separate [A88 count](rank-one-pencils-p3-agent88.md). Full derivation and arithmetic certificate: [Agent 69 bounded-index reduction](p3-flex-field-kernel-agent69.md), [Lean checks](../sims/P3FlexIndex69.lean).

The canonical Hesse action in [Agent 116's classification](hesse-p3-affine-galois-agent116.md) has three horizontal W-orbits. As the nine points form an embedded AG(2,3), these rows are collinear triples; the Hesse branch is therefore triangular. The intrinsic-pole graph-triangle argument gives O(m^(3/2)) once the component lines are given, as established in A88's manuscript and independently reconstructed in A140's Section 3.


Status: companion extension, independent review/priority pending; no original count increment.
