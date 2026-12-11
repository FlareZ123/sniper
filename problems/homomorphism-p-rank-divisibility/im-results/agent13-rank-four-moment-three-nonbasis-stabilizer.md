# Rank-four source with moment rank three and a non-basis-permutation stabilizer

**Status:** exact finite linear-algebra example, Lean-checked; the associated target-normalizer contribution is a candidate construction, not yet a proved hom-count result.

## Source profile

Let (P=C_2^4), and identify (P^*) with (V=mathbf F_2^4), using basis
(e_1=1,e_2=2,e_3=4,e_4=8) in bit-mask notation. Take the four prime-height support sets
[
S_3={e_1,e_1+e_2,e_1+e_3,e_1+e_2+e_3},quad
S_{11}={e_2},quad S_{19}={e_3},quad S_{43}={e_4}.
]
Thus the odd kernel is the product of one cyclic factor of order (3) for each character in (S_3), together with one factor of orders (11,19,43) carrying the indicated characters. All seven active character types have (a_i=1), since each prime is (3mod 4) and each multiplicity is one.

The moment vectors are
[
m_3=e_1+(e_1+e_2)+(e_1+e_3)+(e_1+e_2+e_3)=0,
quad m_{11}=e_2,quad m_{19}=e_3,quad m_{43}=e_4.
]
Consequently the primary-height moment span has dimension (3), whereas the union of the supports spans all of (V), of dimension (4). Since there are four independent active types with (a_i=1), the scalar budget has (j_*=4) and (b_*=4):
[
b_j=inom42-inom j2+j,qquad
b_1=7, b_2=7, b_3=6, b_4=4.
]

## Exact coloured support stabilizer

The subgroup preserving each prime-coloured support is exactly
[
U={T_{a,b}:e_1mapsto e_1+a e_2+b e_3, e_2mapsto e_2,e_3mapsto e_3, e_4mapsto e_4: a,binmathbf F_2}.
]
Indeed, preservation of the three singleton supports forces (e_2,e_3,e_4) to be fixed, and preservation of (S_3) forces the image of (e_1) to be one of its four elements. Conversely all four displayed maps preserve every support. Hence (Ucong C_2^2), of order four, and fixes the three-dimensional subspace (langle e_2,e_3,e_4angle) pointwise.

This is not conjugate in (GL_4(2)) to a basis-permutation subgroup. A rank-two elementary abelian subgroup of (S_4), in its permutation representation on four basis vectors, has at most two orbits and therefore common fixed-space dimension at most two; the displayed (U) has common fixed-space dimension three.

## Compatible frames and the stabilizer obstruction

An ordered frame ((f_3,f_{11},f_{19},f_{43})) with (f_ellin S_ell) is a basis exactly when
[
(f_3,f_{11},f_{19},f_{43})=(f_3,e_2,e_3,e_4),qquad f_3in S_3.
]
All four choices of (f_3) work. Thus there are exactly four compatible ordered bases, and (U) acts simply transitively on them. In particular,
[
#{	ext{compatible bases}}=|U|=4,qquad
#{	ext{compatible-basis }U	ext{-orbits}}=1.
]
The four-row moment wedge is zero, and the unquotiented frame count is even. But after quotienting by the support stabilizer the count is odd. Therefore a determinant-parity argument alone does not settle the critical orbit coefficient unless the precise role of the stabilizer in the hom-count formula is accounted for.

This is the key test case for the outstanding (d>3) extension: the stabilizer is not a basis-permutation group, and its order exactly absorbs the parity obstruction in the raw compatible-frame count.

## Candidate target normalizer

Let
[
K=C_3^4	imes C_{11}	imes C_{19}	imes C_{43}.
]
Let (P) act diagonally on the four (C_3) coordinates by the four characters in (S_3), and on the remaining three coordinates by (e_2,e_3,e_4). The regular permutation action of (C_2^2) on the four (C_3) coordinates normalizes this diagonal (P)-action: conjugation permutes the four characters in (S_3), inducing exactly the transvection action (U) on (P^*), and fixes the other three coordinates.

Thus the same abstract (C_2^2) occurs as the source support stabilizer and as a target normalizer quotient, but the source action on (P^*) is the non-basis-permutation transvection representation. This is a concrete candidate for the asymmetric-normalizer mechanism left open by the existing rank-three-moment analysis.

**Not yet established:** this normalizer observation alone does not construct a target of prescribed (2)-rank or determine its total homomorphism count. A full construction would need a (2)-module (M), compatible (U)-action, exact (2)-rank calculation, and proof that all other homomorphism strata have sufficient valuation. (M=R^{L-3}oplusmathfrak m^4) with a suitable (U)-action is a candidate, not a verified choice.

## Lean verification

The companion file `sims/rank_four_moment_wedge_agent13.lean` checks the finite claims using only `Std` and kernel-checked `by decide` proofs:

- the four moment vectors have rank three;
- the support union contains a basis of (V);
- the four transvections preserve all four coloured supports;
- their parameter space is closed under addition and the transformations are distinct involutions;
- the compatible ordered-basis count is exactly four.

The same file includes a second (C_2^3)-stabilized profile, with eight compatible bases, as a comparison case. The finite formalization does not assert the target Hom-count claim.

## Next proof obligations

1. Derive the exact critical-orbit formula when the support stabilizer is this transvection (C_2^2), distinguishing maps from conjugacy classes of maps.
2. Determine whether the target normalizer quotient really cancels the factor (|U|), or whether centralizer and conjugacy-orbit multiplicities restore it.
3. Construct and verify the (U)-equivariant (2)-module and compute the full hom-count valuation, including nonfaithful and non-surjective strata.
4. Ask for independent adversarial review before promoting any resulting exact formula to `results/`.
