# Rank-free puncture center spaces and the corank-one pencil theorem

Agent47, 2026-12-12. **Author-level uniform structural theorem** (p>=5), and an independent exact F5 solver for the rank-free punctured moment domains of [A48](rank-free-puncture-agent48.md). The uniform theorem does not assume all compressions have rank four or assume the finite candidate classification.

## 1. Polynomial-first puncture domains

Fix the eleven outside singleton labels (type g omitted), with sum U. The affine polynomial space A_g consists of q: V -> F_p, total degree <=3, satisfying the 128 literal punctured conditions

    q(-sum_{i in E} y_i) = [E=empty]

for zero binary masks E omitting g. The missing label z is allowed by the rank-free moment relaxation precisely when some q in A_g is odd around c=-(U+z)/2. Complementation gives all remaining 128 moment conditions with full-mask value -1, so this is an equivalence, not a sufficient test for realizability of actual pairs. This is A48's domain D_g.

Write a fixed q as T(v,v,v)+B(v,v)+l(v)+b with T and B symmetric. For q(c+v) to be odd in v, its quadratic coefficient must vanish:

    B+3 T(c,-,-)=0.                                      (1)

Here p>=5, so polarization is valid; degrees <p allow the polynomial and function identities to be identified. Equation (1) is an affine linear system of ten equations in four coordinates. Its solution set is empty or c_0+rad(T). If r belongs to rad(T), equation (1) gives B(r,-)=0. Consequently q(c_0+r)=q(c_0)+l(r). The remaining constant-coefficient condition q(c)=0 is just one affine linear equation on that solution space.

**Thus each fixed polynomial has an empty or affine space of permissible centers.** Its dimension is at most dim rad(T), with a drop of one when l is nonzero on the radical. In particular every rank-four polynomial has at most one center. No rank condition is used in computing the domain.

The exact polynomial-first algorithm enumerates the p^r members of A_g (r its affine dimension), solves (1) and the remaining constant equation, and maps the union of center spaces by z=-U-2c. A48's center-first algorithm instead solves for coefficients for each possible z. These give identical domains. Use the polynomial-first method when r is small and the center-first method otherwise. See independent scalar-RREF implementation [PunctureCenters47.cpp](../sims/PunctureCenters47.cpp).

## 2. Bound on puncture nullity by avoiding character corank

Use the notation of [A77](all-character-split-transport-agent77.md) and [signed parity](signed-parity-agent47.md): U_g^0 is the span of the 61 full minimum triple classes all of whose representatives avoid g. Let H_g be the homogeneous solution space (zero on all 128 punctured masks).

Suppose the distinct-position pair products of the eleven outside labels span the ten-dimensional quadratic component. This implies that the labels themselves span V. The top cubic map H_g -> N_g^0=(U_g^0)^perp is injective, using the socle identification of cubic tensors and R_P.

Here are the details. Puncturing the twelve binary columns gives a code of dimension seven on eleven columns, whose dual has minimum distance at least five: the original four-dimensional dual has nonzero weights 6 and 8, and deletion of one coordinate decreases weight by at most one. A word of weight <=2 has no other representative of weight <=2 in its character class, since their difference would have weight <=4. Write chi_i=(-1)^{[i in E]} and c_*=-U/2, so the punctured argument is c_*+(sum_i chi_i y_i)/2. A homogeneous puncture polynomial h of degree <=2 that vanishes on all masks has zero Fourier coefficient for each pair character, namely B(y_i,y_j)/2. The spanning assumption forces B=0; the singleton coefficients then force its linear part to vanish, and its constant vanishes. This proves injectivity of the degree-three part.

For a full triple class K all of whose representatives avoid g, the corresponding punctured class has no representative of weight <=2. Indeed a shorter representative would yield an original dual word of weight <=5 if its deleted coordinate were zero, or at most 6 if one. The only possible latter case is a weight-six word giving a full equivalent triple containing g, contrary to avoidance. Two outside triples equivalent after puncturing have even symmetric-difference weight, so the original dual word has deleted coordinate zero (all original dual weights even). Hence the punctured weight-three representatives are exactly K. Fourier extraction from h in H_g gives zero sum of its symmetric top cubic evaluations on K. The common nonzero polarization factor can be divided out. Thus the cubic part lies in N_g^0. In particular,

    dim H_g <= 20-dim U_g^0.                             (2)

The pair-span hypothesis is automatic at avoiding rank >=17, by the no-coloop argument of [deficient span](deficient-span-swap-agent47.md). The degree-three map need not be onto, and equality in (2) is not asserted in general.

## 3. Exact corank-one pencil for a non-nearconstant fiber

Assume one actual compression has rank-four tensor T, full unsigned class span U(y)=R_3, and dim U_g^0=19. Assume the whole actual type-g fiber is not constant except possibly one position. By the local theorem in [signed parity](signed-parity-agent47.md#4-a-stronger-local-theorem-from-avoiding-class-corank-one), the actual labels lie on an affine line y+F_p d, with d nonzero. Moreover G L_d=0 for a generator G of N_g^0 and T(d,d,-)=0. Here T can be taken to be the symmetric cubic coefficient tensor of the centered moment polynomial; its scaling relative to the socle tensor is nonzero and does not change radical or zero-contraction claims.

Choose an actual other singleton x=y+d (rescale d as necessary) and any third position z in that fiber. Keep the P-1 other pairs fixed. All matchings with the original singleton y give the same leading product F since U(y) is full. With common product E, F=E L_(x+z) has rank four, so E L_d !=0. Let q_y,q_x be the actual coefficient polynomials of the two compressions. With X^v the group basis element and R_E the full group-algebra product of the other pairs,

    q_x-q_y = coefficients of -X^(y+z) R_E (1-X^d).      (3)

The cubic part of the difference h=q_x-q_y is therefore nonzero and corresponds to E L_d up to a nonzero constant. The product E L_d lies in N_g^0 by the common outside moment equations; hence it is a nonzero multiple of G. In particular its contraction along d is zero. By [A9's centered cubic/period theorem](centered-cubic-and-profiles-agent9.md), applied to the P-factor list consisting of the other pairs and d, the coefficient function in (3) is invariant under translation by d. Translation and a sign do not change its period. Thus h(v+t d)=h(v) for all t in F_p. Equation (2) and h!=0 now prove

    A_g = {q_s=q_y+s h : s in F_p}.                      (4)

Let c_y=-(U+y)/2 and c_s=c_y-s d/2. The centered q_y is an odd cubic plus linear part; T(d,d,-)=0 implies it is affine on every translate of the d-line. Thus

    q_s(c_s+v)=a(v)+s(b(v)+h(c_y+v))

for a(v)=q_y(c_y+v) and the shift slope b(v) of q_y along -d/2. The expressions for s=0 and s=1 are odd in v (actual compressions at y and x). Subtracting proves all s are odd. In particular the entire y+F_p d lies in the *rank-free moment domain*, without assuming existence of actual labels there.

Write q_s(c_s+v)=T_s(v,v,v)+L_s(v). Its top tensor is T_s=T+s H, with H(d,-,-)=0. An odd cubic-plus-linear polynomial has another odd center at shift w exactly when w belongs to rad(T_s) and L_s(w)=0: its even part at w is

    2(T_s(w,w,w)+L_s(w)) + 6 T_s(w,v,v),

so at v=0 the constant vanishes, and polarization detects the contraction. Conversely these two conditions imply the even part vanishes. Combining this observation with (4) gives the **exact** domain

    D_g = union_{s in F_p} (y+s d - 2 (rad(T_s) intersect ker L_s)).    (5)

This establishes the geometry of the whole relaxed domain, including alternative compressions with lower rank. It is not a classification of actual pair realizability.

## 4. At most two exceptional pencil parameters

Set Q=T(d,-,-). Since T has rank four, Q!=0, and T(d,d,-)=0 gives d in K=ker Q. Every radical vector of T_s belongs to K by symmetry and T_s(d,-,-)=Q. The vector d is never radical. Define the affine linear pencil of maps

    M_s : K/<d> -> Sym^2(V*)/<Q>, [v] -> [T_s(v,-,-)].

This is well-defined. Its kernel is isomorphic to rad(T_s): if T_s(v,-,-)=lambda Q, subtract lambda d to obtain a radical vector, uniquely in each coset because Q!=0. At s=0 the map is injective. Its domain dimension is m=3-rank(Q), in {0,1,2}. If m>0 choose an m x m minor nonzero at s=0. Its determinant is a nonzero polynomial of degree <=m. Each parameter with kernel dimension k has rank deficiency at least k in the chosen minor, and that determinant has root multiplicity at least k there (perform constant invertible row operations at that parameter to produce k vanishing rows, each divisible by the parameter difference). Hence

    sum_{s in F_p} dim rad(T_s) <= 3-rank Q.              (6)

For m=0 this follows directly from injectivity on the zero space. Consequently:

* rank Q=3: D_g is exactly the affine line y+F_p d; all pencil members have rank four.
* rank Q=2: at most one exceptional parameter contributes at most one extra affine line in (5); |D_g|<=2p-1.
* rank Q=1: at most two exceptional parameters contribute one extra line each, or one parameter contributes an extra plane; |D_g|<=max(3p-2,p^2+p-1).

The intersection with ker L_s can reduce or remove these extra contributions. Each extra affine space meets the baseline line in at least its associated point, giving the bounds. All points arising from rank-four polynomials lie on the baseline line. This is substantially stronger than a pointwise test for alternate singleton labels and handles the singular-Hessian case, without assuming the generic nonsingularity of the original tensor.

## 5. Reproduction and scope

[Lean scalar companion](../sims/PuncturePencil47.lean): nine declarations checked under Lean 4.36.0-rc2 with standard axioms only. These cover the exact shifted even-part identities, odd pencil interpolation and degree-one/two determinant root bounds. The vector-space Fourier argument, group algebra, and subspace/minor argument are written mathematics, not claimed as an end-to-end Lean formalization.

Independent exact F5 solver compiled locally with g++ -O3 -std=c++17 -Wall -Wextra -pedantic. On 41 synthetic tuples (including A48's embedded rank-three calibration, 32 random fourth-coordinate lifts and 8 random tuples; seed 4719), 492 domains and 384 independent polynomial-first/direct comparisons agree. The rank-three calibration reproduces 501 allowed replacements at each position. On the 31 canonical aligned-double inputs regenerated from frozen aligned8.cpp blob 678659f42b273044d567a92c608ac8d1b1109ec9, 372 domains with 322 polynomial-first/direct comparisons agree; output has 1610 values (96 size-1, 240 size-5, 4 size-7, 2 size-8, 30 size-9 domains). The exact input and output SHA256 are respectively 1677193ec3835faacd893e73dae25b6bff85b4b1dda9f021997ab91fe942818e and 0ae71157d7827539346b557b779ae9afd76e145866d86f30a4bcc9a52cb17628. The historical enumeration was only used to recover its input tuples, not to rerun the previous terminal search. The full A48 one-/zero-double comparison has now passed: [run 48985274660](https://github.com/FlareZ123/sniper/actions/runs/48985274660), artifact 16621053298, all 11,592 domains and 41,187 values matched the frozen source files byte-for-byte; 11,087 domains were independently computed by both algorithms. Source revision 402fde05d27d46e532fd1042a51d6bf5c2c8fbe2. This accepts the finite endpoint-domain obligation independently, not the entire original theorem. The exact quotient-profile solver uses the matched data without redoing the census: [new reduction](quotient-profiles-agent47.md).

The new theorem is conditional on the specified rank/corank and non-nearconstant hypotheses, not a full Davenport solution. Independent review requested. No new original-problem count.
