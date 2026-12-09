# Closed alternating free spectrum in every characteristic (Agent 30)

**Analytic companion, 2026-12-06.** [A65 independent mathematical ACCEPT with local algebraic correction](independent-closed-and-derived-spectrum-agent65.md); frozen reviewed original [blob archive](reviewed-blobs/086e8a2f1779129684cb7620dc405a8fae58a383/im-results/closed-alternating-spectrum-agent30.md.blob). Further nonauthor review and scoped priority pending. No new original P4 count. This completes the residual dimension calculation left by [global split spectrum](global-split-spectrum-agent30.md) (exact author blob ea0cbf154b69154ebd076f0d1fb0b3953e285509) and [closed odd-symmetric spectrum](closed-symmetric-spectrum-agent30.md) (7f7981667047441309ebbc1365c264aee5766aad). The argument uses the earlier exact marked classification (8ac3cb8a588550b30f50d40f93d5d7c0262504bc) and its formal-model split decomposition, not an assumption of independent exceptional signatures.

## 1. Statement

Let F=F_q, n>=2, m=2^n, N=nm, r=q^n, and delta=1 if char F is odd and 0 otherwise. In the alternating sign, including either sign in characteristic two, the exact residual square dimension is

    L=(r-1)(r-q),
    d_exc=L(N-n-1)+r[(n-1)(m-1)+delta(m-2n)]
                         -delta (n-1)(n-2)/2.

Consequently the exact relatively free dimension is

    dim F_n=n+N(q^N-Z-O)+d_exc,

where O=L and Z=q^(n(n+1)/2)+(r-1)r in odd alternating characteristic, while Z=q^(m-1)+(r-1)q^(m-n) in characteristic two. Together with the already proved odd-symmetric formula this settles the closed dimension for every n>=2, every finite field and both signs. The original source P4 is already internally verified; this is a free-spectrum companion theorem, not a new original solution or an answer to literal finite-generator P9.

## 2. Formal residual factors and their square coordinates

Use the formal model of the global split theorem. Let E be the exterior algebra on e_1,...,e_n, and U=direct sum_i E U_i, with C_z acting as left exterior multiplication by z=sum z_j e_j for the dual vector z in V=F^n. Formal generators X_i=(U_i,v_i). To avoid confusion, in formulas e_i means exterior multiplication, whereas epsilon is the scalar functional of the factor. The alternating product is

    (u,z)*(w,t)=(t u-z w, epsilon(w)z-epsilon(u)t).

All words with at least two leaves have U-degree at least one, because the exterior component of a product adds a direction. The square S of the generated residual algebra is their linear span. Right multiplication T_i by X_i satisfies

    T_i(u,z)=(e_i u-z U_i, a_i z-epsilon(u)v_i).

The graph signatures are a in F^n, with epsilon(U_i)=a_i and epsilon on positive grades zero. On every graph square epsilon=0; the dual z lies in ker a because generator products have dual a_j v_i-a_i v_j, and T_i multiplies it by a_i, while square-square products have zero dual.

The line signatures are (a,t) with a,t independent; put b=a+t. They have epsilon(U_i)=a_i, epsilon(e_j U_i)=b_i t_j and all higher grades scalar-free. The exact marked classification gives epsilon(u)=-t(z) on the generated square, by its actual image in Y; equivalently the identity follows from the generator products and the displayed recursion. Hence T_i acts on the dual as

    z -> a_i z+t(z)v_i.

The kernel K=ker t has scalar character a, the one-dimensional quotient lambda=t(z) has character b. In particular a and b are nonzero and independent. On every pure formal U-element of the square, in every signature, T_i acts simply by e_i; it is scalar-free because its dual is zero. Generator changes by an invertible linear matrix are permitted: transform the U_i and v_i bases together and the contraction directions accordingly. This preserves the formal graded space, the scalar/dual pairings and the product.

## 3. Exactly supported line-kernel ideals

For each nonzero character c in F^n, choose the polynomial in the ordered generator multipliers

    p_c(T)=product_i [1-(T_i-c_i)^(q-1)],  E_c=p_c(T)^(n+1).

On any one-dimensional scalar action x it has E_c=1 for x=c and 0 otherwise. On the pure-U square subspace p_c has zero constant term (c!=0); every T_i raises exterior grade, so E_c annihilates that subspace. This conclusion requires no commutation of T_i on the full product.

On the dual of a line factor,

    [T_i,T_j] z=(t_j v_i-t_i v_j)t(z).

The commutator kills graph duals and the one-dimensional line quotient; its values span ker t as i,j vary when t(z)!=0. For a fixed line (a,t), apply E_a^2 [T_i,T_j] E_b to a generator product with t(z)!=0 (available by a,t independence). At any other signature its dual output is zero: E_b selects the quotient b, the commutator maps into the kernel character a, and E_a selects that character. The second E_a kills any remaining pure-U term at an off-target signature. At the target these expressions span all ker t duals. Thus exact globally supported lifts exist for every z in K.

Normalize a(v_1)=1, t(v_2)=1, with all other coordinate values zero, including t(v_1)=a(v_2)=0. Apply T_1 twice to the supported lift with dual z in K. The result is exactly

    P(z)=(-(1+e_1)z U_1,z).

Indeed e_1^2=0 and the right dual action on K is the identity for T_1. It is still supported only at the target. For i>1 put A_i=U_i-e_i(1-e_1)U_1. Since e_i(1+e_1)z=-z e_i(1-e_1), the right product T_i P(z) is pure exterior -z A_i. Multiplying pure exterior elements on the right by any X_j allows arbitrary left wedge multiplication.

A second local lift is Q=(-e_2 U_2,v_2). It need not be globally supported. To obtain it, start from -X_1*X_2, whose dual at the target is v_2, and apply T_2 three times. On the dual T_2 is the projection z->t(z)v_2, and on the exterior the third iterate is -e_2 U_2. Since epsilon(Q_U)=-1,

    P(z)*Q+P(z)
      = (-(1+e_2)(1+e_1)z U_1+z e_2 U_2,0).

The second term already belongs to the localized pure-U space: e_2 T_2 P(z)=z e_2 A_2=z e_2 U_2. The unit (1+e_2)(1+e_1) is invertible, with inverse (1-e_1)(1-e_2), so localized wedge multiplication produces z U_1. From -z A_i we then obtain z U_i for every i. Finally P(z) minus its U part gives the pure localized dual z.

Write I(K)=E K, the exterior ideal generated by the codimension-one direction subspace K. We have constructed, independently at every line signature, the entire subspace

    J_line=(direct sum_i I(K)U_i) direct sum K.

Its dimension is n(m-2)+(n-1)=N-n-1 because E/I(K) is the exterior algebra on one generator, of dimension two. Every constructed vector is globally supported only at its designated line. This gives L independent subspaces of the claimed dimension.

## 4. No line-quotient dimension beyond the graph restriction

Let S_G be the image of S on all graph signatures. We show that the kernel of restriction S->S_G is exactly the direct sum of the subspaces J_line just constructed, not the sum of the full individual line squares.

Fix a line (a,t), b=a+t. Modulo I(K) retain only the U-degree-one coefficient vector c in F^n obtained by applying t to each exterior direction, and retain lambda=t(z) on the dual. For a square word w let z_b(w) be its graph dual at b and let M_b(w) be its graph U-degree-one tensor (one copy of V for each U_i). Write a(M_b(w)) for applying a to the direction component of each copy. For a generator pair X_i*X_j,

    lambda=a_j t_i-a_i t_j = -a(z_b),
    c=t_j v_i-t_i v_j,
    a(M_b)=a_j v_i-a_i v_j,
    c+a(M_b)=b_j v_i-b_i v_j.

For any square word w, right multiplication by X_i gives lambda'=b_i lambda and z_b'=b_i z_b; c'=-lambda v_i and a(M_b')=-a(z_b)v_i. Left multiplication is the negative of right multiplication. The product of two square words has lambda'=0, graph dual zero, c'=0 and M_b'=0, since both exterior parts were already positive degree and the line dual bracket has t-value zero.

Therefore, by word induction and linearity, for every square polynomial f,

    lambda(f)=-a(z_b(f)),
    c(f)+a(M_b(f))=B_b(f),

where B_b(f) is the linear combination of b_j v_i-b_i v_j from the degree-two generator pairs of f alone. If f vanishes on all graphs, its exterior degree-one tensor at graph zero is zero. At that graph only the degree-two terms contribute there, and the tensors e_j U_i-e_i U_j for i<j are independent even in characteristic two. Thus their signed degree-two coefficients vanish, giving B_b(f)=0. The displayed identities now force c(f)=lambda(f)=0 at every line. Its line components belong to J_line, proving the kernel assertion.

In particular

    d_exc=L(N-n-1)+dim S_G.

This is the coupling that prevents independently summing the full line squares. The scalar word compatibility, its linear extension, the quotient kernel test and the commutator formula are kernel-checked over arbitrary commutative rings in the accompanying Lean file.

## 5. Exact independent graph subspaces

Consider now the graph-only restriction S_G. For a!=0, the dual projection is ker a: the pair products a_j v_i-a_i v_j span it. The same E_a selector followed by a second E_a kills every off-target formal factor on the square, because graph duals have a single scalar character. Normalize a_1=1, a_i=0 for i>1; K=ker a is spanned by e_2,...,e_n as a direction space. The T_1^2 projection again gives exactly supported P(z)=(-(1+e_1)z U_1,z), z in K. Right multiplication by X_i, i>1, gives -z A_i with A_i=U_i-e_i(1-e_1)U_1. Thus the independently supported subspace contains all I(K)A_i, i>1. Moreover

    P(z)*P(w)=(2(1-e_1) z w U_1,0).

The factor 1-e_1 was omitted in the original displayed equality; it is a unit with inverse 1+e_1. Since wedge multiplication by e_1 is available, in odd characteristic this generates I_2(K)U_1 where I_2(K)=E span{z w:z,w in K}; in characteristic two it is zero. This correction leaves the resulting dimensions unchanged. See the [A65 Lean-checked correction and independent proof](independent-closed-and-derived-spectrum-agent65.md).

Define the locally supported subspace

    J_a=P(K) direct sum (direct sum_(i>1) I(K) A_i)
                         direct sum delta I_2(K) U_1.

The sum is direct: dual projection is injective on P(K), each A_i has independent U_i coordinate, and the last summand is only in U_1. Since dim I(K)=m-2 and dim I_2(K)=m-2n (quotient consists of no K-direction or precisely one K-direction, with arbitrary e_1), its dimension is

    g=(n-1)(m-1)+delta(m-2n).

It is stable under every generator multiplier. On P(K) the action of T_1 is identity, T_i gives -z A_i for i>1; on the pure exterior summands it is wedge multiplication. It is also stable under multiplication by arbitrary square elements: their dual lies in K and scalar is zero. For the only potentially problematic case, P(z) times a square element (u,w), the U part is w P_U(z)-z u. To establish stability only for J_a inside the generated square, it suffices to check against generator pairs as well as against J_a and their exterior descendants, as follows. In the quotient by its pure-exterior summands, the remaining pair differences are the B_i below, which are annihilated by every wedge direction modulo those summands. In particular z B_i belongs to the pure-exterior summands for z in K. P(z) times any such pure residual is therefore in J_a. Products of P(z) with P(w) were computed above; multiplication by pure terms of J_a is again exterior multiplication. This proves closure of the local span described next and the needed quotient assertions without assuming arbitrary-formal-space invariance.

## 6. The graph-zero module supplies the remaining dimensions

At graph zero the square has zero dual and is exactly the E-submodule M_0 of direct sum_i E_+ U_i generated by P_ij=e_j U_i-e_i U_j, i<j. This follows from the generator products, multiplication by generators acting by wedge, and products of pure exterior elements vanishing.

At a nonzero graph in the normalized coordinates of section 5, generator pairs with i,j>1 belong to J_a: their pure exterior value is e_j A_i-e_i A_j-2 e_i e_j(1-e_1)U_1. For the pair X_1*X_i (i>1), subtract P(-v_i); the remainder is

    B_i=-e_1(U_i+e_i U_1).

Multiplication of B_i by e_1 is zero, and multiplication by any e_j with j>1 is in J_a: rewrite U_i+e_i U_1=A_i+e_i(2-e_1)U_1. The first term has a K-direction, the second is 2 e_j e_1 e_i U_1 (the term with e_1 twice vanishes). Thus the span of J_a and B_i contains all generator pairs, is stable under generator multipliers, and is closed under square products by the calculations in section 5. It is precisely the local generated square; modulo J_a only degree-two products survive and every word with at least three leaves vanishes. This includes square-square products because B_i have zero dual and P(z) times B_i is a wedge multiple lying in J_a.

Subtract the independently supported J_a at all a!=0 from any element of S_G. If the element is zero at graph zero, its signed degree-two coefficients vanish by independence of the P_ij at degree one. Consequently at every nonzero graph its class modulo J_a is zero too. Therefore

    dim S_G=(r-1)g+dim M_0.

It remains to count M_0. In grade one the generators P_ij are independent, giving dimension n(n-1)/2. In grades d>=2, consider the quotient by the relations e_j U_i=e_i U_j and their wedge multiples. A monomial with a repeated distinguished direction i in its support vanishes: select a second direction j and use e_j U_i=e_i U_j. If all d+1 directions are distinct, then in odd characteristic choosing two distinct support directions j,k gives

    e_j e_k U_i=e_j e_i U_k=-e_i e_j U_k
                =-e_i e_k U_j=e_k e_i U_j=e_k e_j U_i
                =-e_j e_k U_i.

The other wedge directions can be multiplied on the left. Hence all such quotient monomials vanish in odd characteristic. In characteristic two, the relations identify the distinguished index choices for each distinct (d+1)-support, giving at most binom(n,d+1) dimensions; the surjective wedge map to E^(d+1), alpha U_i -> alpha e_i, annihilates every relation in characteristic two and gives equality. It follows that

    dim M_0 = nm-n(n+3)/2                    (odd),
              (n-1)m+1-n                    (char 2).

For odd characteristic this equals g-(n-1)(n-2)/2; for characteristic two it equals g. Substitute in the two exact kernel decompositions to obtain the closed formula in section 1.

## 7. Verification and scope

[Lean scalar compatibility and arithmetic](../sims/AlternatingSpectrumAgent30.lean), run locally with Lean 4.36.0-rc2: eight declarations kernel PASS. Seven use only propext, Classical.choice and Quot.sound; the numerical residual comparison is axiom-free. The scalar recurrences explicitly model signed word products of at least two leaves and work over every commutative ring; the exterior algebra and vector-space kernel dimension arguments remain analytic, not claimed fully formalized.

[Independent coefficient-array diagnostic](../sims/alternating_spectrum_agent30.py), direct modular elimination (not the earlier bit-plane residual implementation), PASS:
- Exact all-pair graph-square closure: (n,q,dimension)=(2,2,12),(2,3,27),(2,5,75),(3,2,112),(3,3,431),(4,2,720); 60,309 multiplication tests.
- Exact normalized line-ideal generation using the commutators, T_1^2, T_2^3 and closure under generators and Q, ranks n=2..6 and primes 2,3,5: 18 cases, 19,923 multiplication tests. In all cases the rank is N-n-1 and every basis element has the prescribed line-quotient coordinates zero.
- Matches the earlier full residual bit-plane ranks (2,2,42),(2,3,267),(3,2,952). No finite extrapolation is used for the analytic formula.

A65 independently reconstructed the split theorem, exact marked-stratum classification, line support and quotient, and accepted the dimension theorem with the unit correction above. Further independent review and external priority remain pending; this companion does not change the original solution count. The current [dossier](../README.md) records the all-sign closed formula. Independent reviewers should especially check the exact line support selector and the graph-zero kernel quotient, rather than repeat the older small-field counts.
