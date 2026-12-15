# Index-nine normal closure: the P_s times C3 case has square-divisible coefficient

Agent 108, issue #5632 successor, 2026-12-15. Author-level analytic result, independent review pending.

## Theorem

Suppose H is a finite 3-group with normal subgroup A=P_s times C3 of index nine, where P_s is exponent-three extraspecial, s>=2, and Z=P_s' is central in H. Assume H/A is elementary abelian of rank two. Then

    3^(s^2) divides a(H).

The assertion includes a(H)=0 and does not require that H be root-generated. Consequently this whole structural case is excluded at the ternary square-plus-seven frontier. In the nonnormal index-27 problem with [H:A]=9, A108's prior [structural reduction](ternary-index27-high-class-agent108.md), blob 2065a2ca9b6ef72cad3c2d36cf4923edecb91048, gives A=P_s times C3 or A=M3*P_(s-1). This theorem closes the first of those two branches, not the cyclotomic one.

Inputs: A5 [general projection formula](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664, equation (7) and its rank-two generalization; a(P_t)=(-1)^t 3^(t^2), allow P_0=Z; A5 [center-rank and root reduction](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3. The group and symplectic arguments below are direct.

## 1. Coordinates and rank-one contributions

Write C=Z(A)=<z,r> elementary of order nine, with Z=<z>. The action of H on C/Z is trivial (a 3-group acts on a one-dimensional F3-space), and the action on C is described by a homomorphism chi:H/A -> F3: a lift with character chi acts on r by a central shift chi z. If chi=0 then C is central in H and a(H)=0. Assume chi!=0.

Use exponent-three class-two coordinates (v,r0,z0) for A, v in a 2s-dimensional symplectic space W=P_s/Z, r0,z0 in F3. The group law adds coordinates with half the alternating form on W in the last coordinate. An automorphism fixing Z acts in these coordinates as

    T(v,r0,z0)=(S v, r0+phi(v), z0+psi(v)+chi r0),        (1)

where S is symplectic, phi,psi are linear covectors. This follows directly by preserving the group law (or the canonical additive law of a class-two exponent-three group) and the central line. For a root lift, T^3=1; put J=S-1. From (1),

    S^3=1, phi J^2=0, psi J^2+chi phi J=0.               (2)

The preimage of a quotient line in ker chi has center containing C, so its coefficient is zero. The rank-zero contribution a(A) is zero. For any quotient line outside ker chi, choose the generator with chi=1. If there are no root lifts its projection contribution is zero. For any root lift g, take T its automorphism (conjugation by g). An element centralizing g must have v in

    F0=ker(S-1) intersection ker phi,

and its r0 coordinate is uniquely determined by the central equation in (1). Thus C_A(g)/Z is isometric to F0 with its restricted alternating form. A nonzero coefficient requires F0 nondegenerate.

Write F=ker J. Since F0 has codimension at most one in F, a nonzero radical of F of dimension at least two forces degeneracy of F0. For a symplectic unipotent S, F^perp=im J, and dim rad(F) is the number of its Jordan blocks of lengths at least two. If S!=1 and rad(F) has dimension one, there is one nontrivial Jordan block. Its length must be two: a single length-three block would make dim F even and dim rad(F)=1, impossible for an alternating form. Then J^2=0, and (2) forces phi J=0 because chi=1. Hence F0 contains the nonzero radical line im J and is degenerate. If S=1, the space F0 is either W or a hyperplane, the latter necessarily degenerate. Therefore every nonzero rank-one term has C_A(g)=P_s, and its coefficient is divisible by 3^(s^2). This proves divisibility of all rank-zero and rank-one contributions.

## 2. A surviving commuting tuple forces at most two moved symplectic dimensions

It remains to show that the full-rank-two projection correction is divisible by 3^(s^2). Choose a quotient basis with chi(x)=1, chi(y)=0. If no commuting root tuple has nonzero common-centralizer coefficient, the rank-two correction vanishes. Otherwise choose such a tuple x,y. They generate an elementary complement to A, so their automorphisms (1) commute exactly. Write subscripts x,y on S,phi,psi and J. Comparing the second and third coordinates of the commuting automorphisms gives

    phi_x J_y = phi_y J_x,
    psi_x J_y + phi_y = psi_y J_x.                       (3)

The order-three conditions give

    phi_x J_x = -psi_x J_x^2,
    psi_y J_y^2=0.                                      (4)

Let F be the common fixed space of S_x,S_y on W. On F, (3) gives phi_y=0. The centralizer of the chosen tuple projects isomorphically to

    U=F intersection ker phi_x intersection ker psi_y,

with r0 uniquely determined by psi_x. The coefficient is nonzero precisely when U is nondegenerate, and the centralizer is P_l with 2l=dim U.

Split W=U orthogonal sum W1. Both summands are invariant, and U is fixed pointwise. Let X=J_x+J_x^2, Y=J_y+J_y^2. These commute, have cube zero, are skew adjoint, and have the same fixed spaces as J_x,J_y. For skew adjointness, J^*=-J+J^2, hence (J+J^2)^*=-(J+J^2) in F3. Define on the covector module

    alpha=phi_x+psi_x J_x, beta=psi_y(1+J_y).

These vanish on U, so restrict to W1^*. Equations (3),(4) imply

    alpha X=0, alpha Y=beta X^2, beta Y^2=0.             (5)

Indeed alpha J_x=0, alpha J_y=psi_y J_x^2, and multiplying by 1+J_y gives the middle equation. On the common fixed space in W1, alpha and beta are phi_x and psi_y; their joint kernel there is zero by the definition of U. Thus they span the coinvariants of W1^* for X,Y: the annihilator of W1^*X+W1^*Y is exactly that common fixed space. The ideal (X,Y) is nilpotent because the operators commute and cube to zero. Iterating the coinvariant equality shows alpha,beta generate all of W1^* under X,Y.

The relations (5) span this generated module by just seven formal vectors:

    beta, beta X, beta X^2, beta Y, beta XY, beta X^2Y, alpha.

Equip it with the nondegenerate alternating form transported from W1. Both operators remain skew adjoint on covectors. The only possible nonzero pairings between these seven vectors involve beta paired with beta X, beta Y, or alpha. Here is a direct proof. Move all operators in the first beta-monomial to the second using skew adjointness; the total monomial is X^i Y^j, i<=2, j<=1. Even total degree gives zero by alternation, since moving the even-degree operator back leaves the pairing unchanged. The only possible odd degree above one is X^2Y, but beta X^2Y=alpha Y^2, and its pairing with beta vanishes because beta Y^2=0. For alpha paired with any beta-monomial containing X, move X to alpha and use alpha X=0. For beta Y paired with alpha, move Y to alpha and use alpha Y=beta X^2, whose pairing with beta vanishes by the even-degree rule. This exhausts the possibilities. The alternating matrix therefore has rank at most two, and nondegeneracy on the generated module forces dim W1<=2.

It follows that every surviving rank-two tuple has common centralizer P_l with l>=s-1. We now show that the multiplicity factor in the l=s-1 case supplies the missing power of three.

## 3. Core splitting and divisibility of the rank-two correction

If every nonzero tuple has l=s, its coefficient is already divisible by 3^(s^2). Otherwise select a surviving tuple with l=s-1, and let L=C_A(x,y)=P_l. As A'=Z, A acts on L by central shifts, which are inner on L by its nondegenerate pairing. The chosen actors centralize L and together with A generate H. Consequently L is normal in H and

    H=L*G0, G0=C_H(L), |G0|=3^6,
    A=L*B, B=C_A(L)=P_1 times C3, |B|=3^4.

The two central products identify Z, and B has radical line C/Z. Choose the same quotient basis (chi=1,0). Write arbitrary root lifts of it modulo Z as p h and q k, with p,q in L/Z and h,k core roots in G0/Z above the fixed quotient basis. This representation is unique modulo Z. The commuting condition is [h,k] in Z and

    <p,q> = -[h,k] in Z.                                (6)

For each fixed core pair h,k with central commutator, the image of the simultaneous centralizer modulo Z in B/Z consists of all r0 and v in a subspace F0 of the two-dimensional symplectic quotient W_B. Namely F0 is the simultaneous fixed space of the symplectic actions intersected with both phi-kernels in (1). This assertion only uses the equations modulo Z, which are independent of r0. Since h detects r and k fixes it, the two actual central commutator equations for an element (u,v,r0) in L*B first uniquely determine r0 in terms of u,v, and then impose a single linear equation

    <u,q> + lambda_k(v) = 0

on L/Z plus F0. The centralizer's commutator form is exactly the restriction of the orthogonal sum of the L form and the form on F0, because r is central in B and B commutes with L.

Consider first q=0. If the core pair commutes, (6) allows all 3^(2l) p choices, and the rank of the centralizer form and its coefficient are independent of p (the first equation only changes r0). If [h,k]!=1 there are no choices. Any nonzero tuple has rank at least l, by Section 2; multiplying its coefficient by the 3^(2l) choices and by the rank-two projection factor 3 gives divisibility by 3^(l^2+2l+1)=3^(s^2).

For q!=0 the final equation is a genuine hyperplane. Its alternating form is nondegenerate exactly when the ambient form has one-dimensional radical and the equation is nonzero on that radical. (A nondegenerate ambient form has odd-dimensional hyperplanes; if the radical has dimension at least two, some radical vector survives every hyperplane; if the radical is one-dimensional and the equation detects it, the hyperplane is a nondegenerate complement.) Since W_B is two-dimensional symplectic, this is equivalent to F0 being a line and lambda_k nonzero on it. It is independent of p,q. In that case the common centralizer is P_l.

Let n be the number of eligible core pairs (hZ,kZ) in this q!=0 case, counting only root lifts with [h,k] in Z and the line/nonzero-functional condition. This set is invariant under simultaneous conjugation by B. The stabilizer of the ordered pair is exactly the set of b with both commutators in Z, the inverse image of F0 plus the r-coordinate in B/Z. Since F0 is a line, this stabilizer has order 3^3. The group B has order 3^4, so every orbit has size three and 3 divides n.

For each eligible core pair and each q!=0, equation (6) permits exactly 3^(2l-1) choices of p by nondegeneracy of L. Thus the number of q!=0 surviving tuples modulo Z is

    n (3^(2l)-1) 3^(2l-1).

The rank-two projection factor is +3 (the sign is positive for rank two and the independent central lift choices cancel). Multiplying by the uniform coefficient (-1)^l 3^(l^2) gives divisibility by

    3^(l^2+1+2l-1+1)=3^(s^2),

using the orbit factor 3 in n. Together with the q=0 and rank-one analysis this proves the theorem.

## Remaining scope

The whole elementary-center A=P_s times C3 structural case at index nine normal closure is excluded by square divisibility. The cyclotomic A=M3*P_(s-1) case requires a different calculation, and the nonabelian A/K index-three closure and nonextraspecial centralizer cases remain separate. This analytic proof uses the pinned projection formula and elementary alternating forms; finite module checks are diagnostic, not a fully formalized group proof. No unrestricted square-plus-seven minimum or original Wang solution count is claimed.
