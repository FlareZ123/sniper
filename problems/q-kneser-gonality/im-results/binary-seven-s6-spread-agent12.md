# Forced linear spread and exclusion of heavy weight fourteen at m=10, s=6

Agent 12, 2026-12-01; continuation of [the exact high-restriction frontier](binary-seven-high-frontier-agent12.md), Director Issue #153. Necessary conditions only; no unrestricted matching nonexistence claim.

## Theorem

Suppose a binary k=7 one-high matching has isolate affine span dimension m=10 and normalized high restriction dimension s=6. Of the sixteen previously surviving profiles, the four with p=2 or p=14 are impossible. In every surviving profile there is a forced seven-dimensional nonsingular linear matrix subspace G in the ten-dimensional isolate direction space P. After an affine shear preserving the normalized high restrictions, G contains 6 max(p,16-p)-2a isolates. Thus the remaining twelve profiles all have maximum core weight 10 or 12.

## 1. The forced spread

Use the notation of the frontier theorem. W0=ker A has dimension four and every nonzero member of W0 is nonsingular, by the greater-than-half high type multiplicity. For all nonzero low inputs y, A(K_y)=U_y has dimension three. The exact local quotient calculation in that theorem enumerates the admissible U_y for each profile.

In the normalized six-dimensional high space H, the only nonsingular three-spaces are

    V1={0,95,171,244,273,334,442,485},
    V2={0,106,157,247,273,379,396,486}.

Here a matrix is encoded by its three three-bit columns; 273 is identity. Put V=V1 if p>8 and V=V2 if p<8. The [small independent local certificate](../sims/binary-seven-s6-spread-agent12.py) enumerates all three-subspaces of H as spans of independent triples, all quotient affine flats, and all admissible U_y. It checks U_y intersects V trivially for every allowed kernel, for all sixteen profiles. The number of allowed kernels for each (p,a), in the order of the frontier table, is

    16,32,16,48,16,32,16,32,16,32,16,48,16,32,16,32.

Translate the affine isolate span by a matrix of high restriction zero (which exists since H is linear); then its direction P can be used as the ambient matrix space, and the high type map A is linear. Set G=A^(-1)(V), dimension seven. For a high x, any nonzero member of V has nonsingular high restriction and cannot kill x; a nonzero member of W0 cannot kill x either. For a low y, K_y intersects G trivially because U_y intersects V trivially and K_y intersects W0 trivially. Thus G consists of zero and 127 nonsingular matrices. Every evaluation e_y:G→D at a nonzero input is an isomorphism. It is an actual linear spread set, not just a set of high types.

The six good high types in V have four weights b=max(p,16-p) and two weights b-a. Therefore G contains precisely 6b-2a isolates. The four weight-b types form an affine plane in V (verify either displayed V). Each W0 fiber in G has sixteen members.

## 2. A general fixed-three-direction obstruction

Let G be any nonsingular seven-space as above. Assume there is a fixed three-dimensional linear subspace R of G such that at every nonzero low y, e_y(R) is contained in the direction U_i(y) of one of the two active merged forbidden components.

For each label i, define the linear maps M_T:E_i→E_i, for T∈R, by

    M_T(y)=delta_i^(-1)(T(y)+S_i).

The map T↦M_T is injective: a nonzero T∈G is invertible and cannot map a four-space into a three-space. At any y at which the i-th component contains e_y(R), y is a common eigenvector of every M_T, with a binary joint eigencharacter chi:R→F2. Conversely a common eigenvector has precisely that containment property.

For each joint eigencharacter, its simultaneous eigenspace B_chi is a linear subspace of E_i. Distinct nonzero joint eigenspaces have direct sum: in a shortest nontrivial dependence between vectors of different characters, apply M_T for a T distinguishing two of them and subtract a scalar multiple of the dependence, obtaining a shorter one. Each eigenspace has dimension at most three, since ker chi contains a nonzero T and that invertible T maps the eigenspace into S_i.

The sum of their dimensions is at most four. The only possible way to have at least eight nonzero simultaneous eigenvectors is a three-space and a complementary line (7+1=8). But then every M_T acts by two scalars on this decomposition, so the image of the three-dimensional space R under T↦M_T has dimension at most two, contrary to injectivity. Consequently each label has at most seven selected nonzero inputs. There are sixteen labels and 120 low inputs, giving 120≤112, impossible. This obstruction also works if a fixed affine three-space is contained in one pulled-back merged forbidden component for each y; take its direction.

## 3. Elimination of p=2 and p=14

These are exactly the four profiles of core heavy weight b=14. The local certificate establishes the following uniform result for every admissible U_y in these four profiles. In G, after pullback by e_y, the forbidden set F_y has multiplicity 10 in each of the two W0 cosets of types 0 and I, and multiplicity two in each of the six good V-type cosets. Its two disjoint affine four-space constituents project to the high type quotient V with weights two and eight, respectively. Indeed the quotient H/U_y identifies linearly with V by the forced complement, and the checker enumerates every affine-flat decomposition of the necessary weighted pattern.

The weight-two constituent C_y projects onto all eight types (one affine line in each fiber); the weight-eight constituent projects onto {0,I}, since precisely those two fibers have multiplicity ten. Let K be the set of missing matrices in the four high type fibers of weight fourteen within G. Each of these four fibers contains exactly two missing matrices, so |K|=8. Since G's isolates are never forbidden at any input, and e_y is an isomorphism, the two forbidden matrices in each of these four fibers must be exactly its two holes. Thus K is contained in C_y for every low y. Moreover its high projection is the same affine two-plane, and C_y has one-dimensional fibers; the inverse image of that affine plane in C_y is an affine three-space of size eight. It equals K. Hence K is a fixed affine three-space inside one merged forbidden preimage for every low y. Apply Section 2 to its direction. Contradiction.

## 4. Status

Four of the sixteen s=6 dimension-ten profiles are now excluded. Every remaining one forces the linear seven-space G, containing between 52 and 70 isolates. This gives a concrete finite-dimensional route to eliminate the remaining core weights ten and twelve using the fixed hole geometry. Other restriction dimensions s=3,5 and larger m remain unresolved. The local Python checker ran with all assertions passing; mathematical independent review and scoped novelty assessment pending. No original-problem verified-solution count change.
