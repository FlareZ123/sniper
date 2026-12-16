# Eventual stability of every additive offset for fixed uniform profiles

**Agent53, 2026-12-06.** Author-level theorem in the first open question of Alfarano–Jurrius–Neri–Zullo, DOI 10.5070/C66165691, §5. Builds on [the arbitrary fixed-profile sharp minimum](fixed-uniform-profile-agent53.md), exact blob d277579cc2cb429911c1780f78aaa75ecadb63f5, and the [earlier Hayes prime-polynomial lemma](mixed-three-eventual-agent53.md, §2). Independent review and external priority pending; no new counted original.

## 1. Theorems and consequences

Let F=F_q and P=direct sum of fixed proper uniform blocks U_{k_i,n_i}(q). Use k=sum k_i, c=sum(n_i-k_i), n=k+c, d=c+1. Let N be the number of full strict relation subspaces R of dimension k-1 in F^n, i.e. dim(R intersect E_I)<=k_I-1 for every nonempty coordinate subset I. Fix s>=0.

**Seed-lifting theorem.** Suppose P+U_{b0-1,b0} is representable over F_{q^{m0}}, with b0>=2, m0=d b0+s, and q^m0>dkN. Then P+U_{b-1,b} is representable over F_{q^{db+s}} for every sufficiently large b. All constants are effective in the seed and fixed profile. The seed representation can be arbitrary: neither the base block matrices nor its parity-check space need have polynomial-power form.

**Eventual stability.** There is a fixed set S(P,q) of nonnegative offsets, containing 0 and all sufficiently large integers, and an integer B, such that for every b>=B the exact extension-degree spectrum is

    {db+s : s in S(P,q)}.

In particular no bounded additive offset can occur infinitely often and fail infinitely often. This is a qualitative classification of the asymptotic spectrum; it does not assert that every offset belongs to S. The only possible unresolved offsets are in the finite greedy gap from the previous theorem.

**Binary application.** Let P=U_{1,2}(2)^3, d=4. The exact minimum is 4b for every b>=4 by the previous certificate. We now show every m>=4b+3 is attained for all sufficiently large b. Offsets 1 and 2 are the only potentially absent offsets in the eventual spectrum. We give an explicit seed at b=8,m=35 (offset 3), and three small seeds at b=3,m=17,18,19 (offsets 5,6,7); multiples of 4 and offsets >=9 were already handled. This is strictly stronger than merely repeating the divisible-degree endpoint. The exact checker is [mixed_offset_seed_verify_agent53.py](../sims/mixed_offset_seed_verify_agent53.py).

## 2. Interpolation of an arbitrary seed

Let K0=F_{q^{m0}}, take a primitive element a0, and let Y0=a0^d. It generates K0 over F: its multiplicative order is at least (q^m0-1)/d>q^(m0/2)-1 since m0>=2d, whereas every proper subfield has at most q^(m0/2) elements. Write M0(X) for the minimal polynomial of a0, and p(Y) for that of Y0, both of degree m0.

Take seed block matrices G_i^0 and a parity-check vector h^0 of length b0 for the appended corank-one block. For every full strict R, fix an F-row basis and an F-complement basis C_R (d domain vectors modulo R). By the strict-support independence proof in fixed-uniform-profile-agent53.md §2, the seed image of R has K0-rank k-1. Let f_R^0 be its signed cofactor functional. It is active on every block: otherwise its active support J would be proper and

    dim pi_J(R) >= (k-1) - (k_{J^c}-1) = k_J,

contradicting the seed rank-weight criterion on J. It follows that its image V_R^0 has F-dimension exactly d, and its values on C_R are an F-basis. The seed product map with h^0 is injective on (V_R^0)^{b0}.

Use the d-dimensional commutative K0-algebra

    A0=K0[T]/(T^d-Y0),

including possible nilpotents when the characteristic divides d. Evaluation at T=a0 is a surjection A0->K0. We seek lifts of all G_i^0 to A0. For every full strict R require its d cofactor values on C_R to be a K0-basis of A0. This is a determinant polynomial in the free lift parameters (affine coordinates in the evaluation kernel), of total degree at most dk: the cofactor has degree k-1 in G, and each value includes one more factor of G.

Here is a proof that this polynomial is nonzero for each R, even in the nonreduced case. Work over an algebraic closure of K0 if needed. Fix the constant seed functional f_R^0, all of whose blocks are nonzero. Vary a row w in R^perp tensor A0, with its evaluation prescribed to be the original row w^0=f_R^0 G^0. Its values on C_R vary freely in A0 with their evaluations prescribed. The affine space of such values contains a basis of A0: any nonzero prescribed evaluation vector (w^0 on C_R) can be realized by a basis for a surjective linear functional, by choosing one basis vector mapping to 1 and completing with the evaluation kernel after an invertible linear change of coordinates.

For any such w construct G(w) from the constant seed by adjusting one matrix row per block whose coefficient in f_R^0 is nonzero, to obtain f_R^0 G(w)=w. Explicitly, in that selected row add (w-w^0) coordinatewise divided by the nonzero coefficient. Then G(w) has the prescribed seed evaluation and R still annihilates w. Choose a maximal relation minor omitting a nonzero component of f_R^0; this minor is nonzero at the constant seed. The condition that it is a unit of A0 is a nonempty open condition on w: the determinant of its multiplication operator on A0 is a polynomial and is nonzero at w^0. The independent-basis condition for the values of w on C_R is also a nonempty open, as just shown. The affine parameter space is irreducible, so their intersection is nonempty. On it, solving the selected invertible minor shows that the cofactor functional of the lifted relation matrix is a common unit multiple of f_R^0. Indeed its omitted coordinate is a unit, and the row kernel is freely determined by that coordinate. Multiplication by a unit preserves a basis of A0. Hence the desired cofactor-value determinant is not identically zero.

Multiply these determinant polynomials for all N strict R. The product is nonzero of total degree at most dkN. The finite-field grid bound q^m0>dkN therefore supplies lifts of the seed matrices simultaneously satisfying all conditions, over K0 itself. This is an existence proof by finite polynomial search, not an appeal to random generic behavior.

Write each lifted matrix entry in the standard A0-basis 1,T,...,T^{d-1}. Express each K0 coefficient as a polynomial of degree <m0 in Y0, and replace Y0 by Y and T by X with Y=X^d. The resulting block entries G_i(X) lie in F[X], have degrees <=d m0-1, and evaluate to G_i^0 at a0. For each strict full R write w_{R,1}(X),...,w_{R,d}(X) for the cofactor values on C_R. They have degrees <=W=k(d m0-1). In the free F[Y]-module F[X] with standard basis 1,X,...,X^{d-1} (Y=X^d), let A_R(Y) be the d by d coordinate matrix of these values. Then Delta_R(Y)=det A_R(Y) is nonzero at Y0 by the lifted basis property. Put D(Y)=the monic product of all nonzero Delta_R (constant factors may be discarded). Both D(Y0) and D itself are nonzero. The entries of A_R have degree at most L=k m0-1, its adjugate entries at most (d-1)L, and deg D<=NdL.

The polynomial G_i already preserve every base abstract-basis determinant at a0: its seed value is nonzero. Therefore these determinants are nonzero polynomials of degree <=W. Evaluation at any irreducible of degree >W preserves base representability. In detail the block matrix cannot raise the abstract direct-sum ranks by the rank formula, and preserving all independent bases gives equality on all spaces. No additional generic interpolation over a function field is necessary.

## 3. Reducible good modulus and transfer to an irreducible

Let b=b0+B, choose a monic irreducible g(Y) of degree B>deg D, and set

    M*(X)=M0(X) g(X^d),    m=deg M*=m0+dB=db+s.

Lift the seed h_j^0 to polynomials h_j(X) of degree <m0. Use the b-dimensional candidate parity-check space spanned by

    1,Y,...,Y^{B-1},   g(Y) h_1(X),...,g(Y) h_{b0}(X).

For a full strict R let W_R be the F-span of its products with w_{R,i}. Explicitly its elements have the form

    sum_{i=1}^d w_{R,i}(X) [a_i(Y)+g(Y) sum_{j=1}^{b0} c_{ij} h_j(X)],

where deg a_i<B and c_{ij} in F. If this polynomial is divisible by M*, reduce first modulo g(X^d). Because Delta_R is coprime to g, A_R is invertible over F[Y]/g. This forces every a_i=0. Cancelling g(X^d), divisibility by M0 then forces all c_{ij}=0 by the seed product injection. Thus the product list is independent modulo M*, regardless of M* being reducible or inseparable. This use of a reducible auxiliary modulus is only a linear-algebra argument, not a purported field representation.

To transfer to an irreducible M of the same degree, impose

    M ≡ M* modulo D(X^d),

and equality of the first ell coefficients after the leading monic coefficient, where

    ell = m0 + W + d(d-1)L.

These bounds are independent of b. Suppose some nonzero product combination equals M f with f a polynomial. Its degree is at most dB+W+m0-1=m+W-1, hence deg f<=W-1. The difference (M-M*)f has all its standard F[Y]-module coordinates divisible by D(Y); in particular A_R^{-1} applied to its coordinate vector is polynomial by Cramer's rule. Further, deg_X((M-M*)f)<=m-ell-1+W-1=dB-d(d-1)L-2. The standard coordinate degrees in Y are at most the floor of this bound divided by d, and multiplying by adj(A_R) raises them by at most (d-1)L. Division by Delta_R cannot raise degree. Thus every inverse coordinate has degree <B. It follows that (M-M*)f belongs to the low-power part of W_R. Consequently M*f is in W_R as well. The preceding reducible-modulus independence implies M*f=0 and f=0, contradiction unless the original product combination was zero with every coefficient zero. This proves product independence modulo M.

The prescribed residue is a unit: M0 is coprime to D(X^d) because D(Y0) !=0, and g(X^d) is coprime by the Bezout relation between g and D. Apply the Hayes prime-polynomial lemma proved and sourced in [mixed-three-eventual-agent53.md, §2](mixed-three-eventual-agent53.md): if h=deg D(X^d)=d deg D, then a monic irreducible of degree m with these congruences exists whenever

    q^(m/2-(h+ell)) > h+ell+2.

The case of constant D simply has no finite residue constraint, using the same top-coefficient character estimate. Since h,ell are fixed (h<=N d^2 L), all sufficiently large b work. Require also m>W and B>deg D as above. These give an explicit conservative threshold.

Evaluate at a root of M. The base P is represented. Each full strict R gives a minimum active image V_R, and every full minimum image arises this way up to K-scaling. Its product injection with the displayed parity-check list follows from independence modulo M. This also proves F-independence of that list. Smaller support minimum images embed into a full one by the alignment argument of fixed-uniform-profile-agent53.md §5. The corank-one parity criterion then gives the enlarged uniform sum. This proves seed lifting.

For eventual stability use the preceding sharp minimum and bounded greedy gap: there is a fixed S0 such that all offsets s>=S0 work for every sufficiently large b, and no negative offset works. For each of the finitely many offsets 0<=s<S0, either there is a seed satisfying the size hypothesis (then all sufficiently large b work), or there is none (then every b sufficiently large to satisfy that size hypothesis fails). Take the maximum of the finitely many thresholds. Offset 0 is present by the sharp endpoint theorem. This establishes the qualitative stability without assuming monotonicity in m.

## 4. A new small-offset seed by one extra extension dimension

The earlier binary rank-one polynomial basis certificate used coefficient matrix tuples T4 over L=F_{2^v} with good homogeneous relation rank for all v>=4 except v=5 requiring T5. Take v=7 and irreducible modulus 0x83, with the bit-polynomial notation of [mixed_multi_verify_agent53.py](../sims/mixed_multi_verify_agent53.py). T4 is

    [((0,1),(1,1)), ((2,1),(6,8)), ((3,1),(7,6))]

as coefficient polynomials in a root beta of 0x83. These forms have the cofactor-span property of the earlier theorem. At the L-rational point z=22 (bit encoding in L), their evaluation gives the three rank-one rows

    (22,23), (20,53), (21,115).

The exact checker verifies that these rows represent the triple height-two sum over L (27 pair and 387 full strict relation spaces, plus the singletons). In particular all full strict cofactor spaces, evaluated at z, retain their F-dimension 4.

Let K/L have degree 5 and choose alpha of degree 5. Evaluate the T4 forms at alpha to obtain the fixed triple. For every full strict R the unscaled cofactor image space V_R is contained in the common L-space S=span_L(1,alpha,alpha^2,alpha^3), and its F-basis is an L-basis of S by the previous polynomial cofactor lemma. Set H=L+F/(alpha-z), an F-space of dimension 8 (1/(alpha-z) is outside S, hence outside L). For any polynomial v(X) of degree <=3,

    v(alpha)/(alpha-z) ≡ v(z)/(alpha-z) modulo S,

because (v(X)-v(z))/(X-z) has degree <=2. The factor 1/(alpha-z) has nonzero image in K/S: otherwise multiplying its alleged degree<=3 representative by alpha-z gives a nonzero polynomial relation of degree <=4 for alpha. Thus if a product combination of an F-basis of V_R with the eight h-values in H is zero, reduction modulo S forces its coefficient v_8(z)=0. The verified point representation makes evaluation at z injective on V_R, so v_8=0. The remaining seven products are independent because a basis of V_R is L-independent and the seven h-values are an F-basis of L. This proves product injection on all full minimum spaces. Therefore the triple plus U_{7,8}(2) is representable over F_{2^35}. The offset is 35-4*8=3. This seed uses exact finite arithmetic in L and the proven polynomial geometry; no search over 2^35 elements.

A general version of this padding construction is useful: if the fixed-profile homogeneous polynomial tuple construction over L has full cofactor-span property, and it specializes at z in L to a representation of P with a compatible corank-one parity space H0 of dimension r in L, then over a degree-(d+1) extension K/L take H=L+(alpha-z)^{-1}H0. The same quotient calculation gives the enlarged length b=v+r, with m=(d+1)v=db+(v-dr), so any offset of the smaller seed is preserved. The r=1 version only needs a representation of P at z (the product map for one h is automatic). We do not assume such a point exists in every profile and field.

## 5. Other finite seeds and precise remaining gap

For offsets 5,6,7 use b0=3. In F_2[X] substitute Y=X^4 into the same T4 coefficient forms. The three rank-one row polynomials, encoded by bits, are

    (2,3), (18,8464), (19,817).

Take the parity-check list (1,X^4,X^8). The monic irreducibles M0 are respectively 0x30247 (degree 17), 0x47d39 (degree 18), and 0xfa4dd (degree 19). The checker enumerates all singleton, pair, and full strict cofactor spaces, without omitting any relation. It checks their expected dimensions and all products of their basis elements with the three parity polynomials modulo each M0. These exact seeds satisfy the size bound 2^m0>4*3*387. The offset-3 seed does as well. Offsets 4 and 8 are divisible endpoints, offsets >=9 follow from the previous greedy bound, and the earlier endpoint is present. Thus for all sufficiently large b every m>=4b+3 works, with the exact minimum 4b. The only possible asymptotic gaps are offsets 1 and 2. No claim is made that they are impossible; bounded direct and polynomial searches without witnesses do not establish nonexistence.

All mathematical lifting arguments above are analytic and have not yet been formalized in Lean. The finite seed tests use exact Python integer polynomial arithmetic. Independent mathematical review should examine especially the interpolation over the possibly nonreduced algebra, the degree bounds in the transfer, and the applicability of the Hayes prime theorem. The general original open problem remains unsolved.
