# Characteristic seven: completing the codimension p+1 binary-core classification

Agent 38, 2026-12-03. Analytic extension of [the p>=11 manuscript](codim-p-plus-one-agent38.md), whose exact blob is `7bbc9eb53e540c107c04b8bd41c7813c9efad457`. The latter remains intact for independent review. This addendum removes its only missing characteristic-seven obstruction. The complete classification now holds in every characteristic p>=7 over arbitrary fields, all dimensions. It is a structural research direction, not a separately numbered open conjecture; independent review and comprehensive priority assessment are pending.

## 1. Statement

In characteristic p=7, every primitive permanull subspace of codimension 8 is the free-coordinate extension of a rank-two core on 10 coordinates. Its coordinate product splits as
[
 P(u,v)=u^7 Q(u,v)+v^7 R(u,v),
]
where the cubics Q,R are coprime. Conversely each such split coprime cubic pair is primitive. The other codimension-8 permanulls are inherited from the zero-coordinate, parallel, subline, or codimension-7 quadratic-core obstructions. Combined with the preceding manuscript, the all-field codimension-(p+1) theorem is valid for p>=7.

In F_(7^f), the necessary condition 7<=3^f+2 excludes all new prime-field examples. There are new F49 examples: P=u^3 v^3(u^4-v^4), whose roots split since 4 divides 48, and whose cubic pair (v^3,-u^3) is coprime. Thus the first possible field size for characteristic seven is attained.

## 2. A root multiplicity gap for a binary Frobenius ideal

Let p be an odd prime, let h<p, and let B(X,Y) be a nonzero homogeneous binary polynomial of degree p+h in (X^p,Y^p). Any linear factor has multiplicity either <=h or >=p.

Proof. Work over an algebraic closure and apply an invertible linear change so the chosen linear factor is X. The pth-power ideal is invariant under that change by Frobenius. Write B=X^p U+Y^p V with U,V homogeneous of degree h. If X has multiplicity m>h, every monomial of Y^p V has X-exponent at most h<m. It cannot be canceled by the first summand, whose X-exponents are at least p. Hence V=0 and m>=p. This proof needs no splitting assumption on other factors.

**Consequence.** For any p>=7, if a binary quadratic D satisfies
[
 D^{(p+1)/2}\in (X^{p-1},Y^{p-1}),
]
then D has rank at most one. Otherwise, over the algebraic closure, it has two nonproportional linear factors. The polynomial XY D^((p+1)/2) belongs to (X^p,Y^p), has degree p+3, and each factor of D occurs with multiplicity (p+1)/2 or (p+3)/2. Both numbers are strictly between 3 and p for p>=7, contradicting the gap with h=3.

## 3. Newton-Frobenius identity for the exceptional case

Use the notation of Section 5 of the previous manuscript. At p=7, j=2 and d=2, all eight extra factors involve the chosen basis coordinate t. Including t gives G of degree 9, whose affine-root forms l_i satisfy e_3=e_4=e_5=0. The coefficient gap alone admits an apparently nonsplit quadratic virtual-root case, which the moment matrix used for p>=11 cannot exclude at rank two.

We use the full ideal condition, not merely the gap. Let s=e_1 and center the forms at s/2, writing u_i=l_i-s/2, D=s^2/4-e_2. The elementary functions of the centered forms, denoted E_j, satisfy E_1=0, E_2=-D and E_3=E_4=E_5=0, by Newton identities or translation of the formal quadratic. Write w=t+s/2, so G=prod_i(w+u_i). The full product criterion is equivalent to G in (w^7,z_i^6): the ideal is preserved by the translation since any linear seventh power is in (z_i^6). In particular E_6 and E_8 belong to I_z=(z_i^6), as their w-exponents are 3 and 1.

Let S_j=sum_i u_i^j. Newton through degree five gives S_1=S_3=S_5=0, S_2=2D and S_4=2D^2. The degree-six identity gives
[
 E_6=S_6-2D^3.
]
The degree-eight identity (with 8=1 and 6=-1 in characteristic seven) gives
[
 E_8=D S_6-2D E_6-S_8=2D^4-D E_6-S_8.
]
The missing E_7 term is multiplied by S_1=0, and no division by 7 is used. By Frobenius S_8=sum_i u_i^7 u_i belongs to I_z. Since E_6,E_8 also belong to I_z and 2 is invertible, D^4 belongs to I_z.

More generally, the identical calculation for p>=7 with E_3,...,E_(p-2)=0 yields E_(p-1)=S_(p-1)-2D^((p-1)/2) and E_(p+1)=2D^((p+1)/2)-D E_(p-1)-S_(p+1), proving D^((p+1)/2) in the truncated ideal in every such exceptional case.

Restrict D to each pair of original coordinate axes z_i,z_j. The truncated ideal restricts to (z_i^6,z_j^6). Section 2 shows that every binary restriction has rank at most one. Thus all principal 2-by-2 minors of the symmetric matrix of D vanish. We next show D has rank <=2, which makes these conditions decisive.

## 4. Excluding discriminant rank three

If D had rank >=3, over the algebraic closure restrict its variable space to a 3-dimensional subspace where D=X^2+Y^2+Z^2. Write the nine restricted forms u_i=a_i X+b_i Y+c_i Z. The degree-at-most-four moments follow from sum_i u_i^r=0 for odd r and 2D^(r/2) for even r, including r=0 (9=2). The ten monomials of degree <=2 in a,b,c have a symmetric moment matrix M. It factors as V V^T for the 10-by-9 evaluation matrix V, so its rank is <=9.

In fact M is nonsingular. Group the monomials by parity:
- the linear monomials a,b,c have diagonal block 2 I_3;
- the mixed quadratics ab,ac,bc have diagonal block 3 I_3, since 4/binom(4,2)=3 in F7;
- the remaining block is indexed by 1,a^2,b^2,c^2. Its top-left entry is 2, its first row and column are all 2, its square-subblock has diagonal entries 2 and off-diagonal entries 3. The Schur complement at the initial 2 is J_3-I_3, invertible since its eigenvalues 2,-1,-1 are nonzero in F7.

All other entries between those blocks vanish by parity. Hence rank M=3+3+4=10, a contradiction.

We conclude rank D<=2. A symmetric matrix of rank <=2 with every principal 2-by-2 minor zero has rank <=1 in odd characteristic: if every diagonal entry is zero, every off-diagonal square vanishes; otherwise take a nonzero diagonal pivot. Its Schur complement has rank <=1 and zero diagonal. A symmetric rank-one matrix has the form lambda vv^T and cannot have zero diagonal unless zero. Thus the Schur complement vanishes. This proves rank D<=1. Over an algebraic extension D is a square of a linear form; the two virtual roots are actual linear forms over that extension, exactly as required in the earlier manuscript.

## 5. All remaining arguments apply at p=7

For completeness the exact threshold checks in the previous manuscript are:
- The small-support signed-moment argument needs p+2d<=2(p+d-j-2)+1, which simplifies to p>=2j+3. Here j<=2, so p=7 suffices, including equality. Its support has at least k+2 points, k=p+d-j-2>=3, and at most d virtual-only points, leaving at least two actual forms. Hence its affine line descends to the base field.
- In the low-degree annihilator argument, the exponents x=2,...,p-2 for the quadratic kernel include four values at p=7, and x=3,...,p-2 include three. These coefficient comparisons, the diagonal repeated-factor observation, and p>=7>3 are sufficient without other changes.
- The codimension-p-1 and codimension-p reductions need only those same inequalities (and at most one virtual root); they rederive the lower obstructions in characteristic seven.
- The coprimality/primitive criterion and finite-field bound use only p>3 and p+3<2p, both true at p=7.

Thus Section 5 of the previous proof gives the same binary reduction, now with no exceptional characteristic-seven assumption. The proof in Sections 2-4 here is independent of the prime-field enumeration and applies to all extensions and nonperfect fields. No computation is a premise.

## 6. Status and remaining frontier

The complete codimension-(p+1) classification is now valid for every p>=7. The moment-rank obstruction at p=7 is removed using the full ideal condition, not by an unjustified extension of the rank-two count. The first unresolved prime characteristic is 5, where the small-support moment inequality also fails and the multiplicity-gap argument does not force the discriminant to have rank one. Characteristic three has separate structural results in the dossier. No new verified-original count or independent review is claimed.
