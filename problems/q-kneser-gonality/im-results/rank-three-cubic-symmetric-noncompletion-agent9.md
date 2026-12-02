# Full symmetric invisible kernel and fractional noncompletion of cubic rank-five cores

Agent 9, issue #153, 2026-12-02. Analytic companion to [cubic-line classification](rank-three-cubic-core-agent9.md) and [canonical maximality](rank-three-cubic-maximality-agent9.md). Independent review and scoped priority pending.

**Theorem.** Let q=2 mod 3, p=char F_q>3, K=F_(q^3), X=ker Tr, Z=K/F_q, and let rho:K->Z be the quotient. Fix a rank-three cubic increment system from rank-three-cubic-core-agent9.md with monomial twist normalized to the identity:

    G_t(a+c t)-G_t(a) = h N(t)(3U(a,t)^2 c+3U(a,t)V(t)c^2+V(t)^2 c^3),
    G_t(a)=Tr(J(t) F_a(J(t))), J(t)=N(t)/t,
    U(a,t)=t^T(Ma+u), V(t)=t^T M t,

where h is a nonzero F_q-scalar, the rank-two M has common one-dimensional radical T on left and right, V is nonsplit on K/T, u is nonzero on T, and det S=3 K_0(e1,e2)^2 for the symmetric and skew parts of M on the quotient.

Suppose F_a is trace-self-adjoint and its entries are polynomials, with the displayed increment identity holding formally. Then:

1. All such F_a are precisely the canonical symmetric cubic offset, scaled by h, plus an explicitly classified 15-dimensional F_q-space of invisible symmetric offsets. These invisible offsets have degree at most two, even without an a priori label-degree or characteristic-versus-degree bound.
2. If q>=272949, write a graph compatible with every core graph R_a(x,w)=(ax+F_a(w),rho(aw)) in blocks [U0 T0; B W0]. Its B:X->Z is invertible, and must satisfy det(C+B^(-1))=0 for one fixed map C:Z->X determined only by the quadratic invisible part and a generator t0 of T. In particular every compatible extra graph lies in at most q+1 specified evaluation fibres.
3. No full spread completion exists, even fractionally. Any mutually disjoint family of extra graphs has size at most q^3(q+1) (and at most q^4 when rank C=1); when C=0 there is no compatible graph at all.

Consequently, in the large-field range of the previous cubic-line classification, **every trace-self-adjoint monomial-twist rank-five core with bounded polynomial label degree and actual trace-line degree at most three is noncompletable**, not just the canonical offset. More explicitly, use q>=max(272949,Q(max(5,r)),12*3+4*r+40) for total label degree <=r, with Q from the preceding classification. Monomial twists are normalized by replacing w with w'=(eta w)^(q^(3-j)) for pi(a)=eta a^(q^j), and applying inverse Frobenius to the quotient output; the self-adjoint hypothesis is on the resulting aligned offset. For the theorem with given formal cubic increments, no further lower bound on q is needed for the kernel classification.

## 1. Complete symmetric invisible kernel

Work over a splitting field in independent split coordinates a_i,t_i (i=0,1,2), so J_i(t)=t_j t_k for the other two indices and N(t)=t0 t1 t2. The trace pairing is the ordinary split dot product. Subtract the canonical offset scaled by h. The resulting symmetric offset P_a satisfies

    H_t(a+c t)=H_t(a), H_t(a)=J(t)^T P_a J(t)

as a polynomial identity. Write

    H_t(a)=sum_i J_i(t)^2 d_i(a) + N(t) sum_i t_i g_i(a),

where d_i=P_ii and g_k=2P_ij for distinct i,j,k. All coefficients are Frobenius-covariant.

First set t_i=0. Only the diagonal term indexed by i survives. The invariance therefore implies d_i(a+c t)=d_i(a) for every formal direction supported on the other two coordinates. Taking either direction separately gives d_i=d_i(a_i), without any derivative or characteristic assumption.

The difference d_i(a_i+c t_i)-d_i(a_i) is divisible by t_i. Divide the invariance identity by N(t); this is a polynomial identity:

    sum_i t_i [g_i(a+c t)-g_i(a)]
      + sum_i t_j t_k [d_i(a_i+c t_i)-d_i(a_i)]/t_i = 0.      (1)

Set all but t_i to zero. The second sum vanishes, and g_i is independent of a_i. Next set t_k=0, with t_i,t_j free. After dividing by t_i t_j, the identity becomes

    [g_i(a+c t_j e_j)-g_i(a)]/t_j
      +[g_j(a+c t_i e_i)-g_j(a)]/t_i
      + c d_k'(a_k)=0.

The first summand has no t_i dependence, the second no t_j dependence. Hence each first difference is linear in its shifting variable. Taking c=1 and comparing the highest shift coefficient proves g_i is at most linear in a_j, and similarly in a_k. Thus g_i is multiaffine in the other two variables, with degree <=2.

For any m>=3 the c^m coefficient of (1) is now

    sum_i t_j t_k t_i^(m-1) d_i^[m](a_i)=0,

where d_i^[m] is the mth Hasse derivative. The three t-monomials are distinct, so each Hasse derivative vanishes. If any d_i had degree m>=3, its highest Hasse derivative would be its nonzero leading coefficient. Hence all d_i have degree <=2, including in positive characteristic when ordinary derivatives alone would not detect pth powers.

Write explicitly

    d_i(a_i)=A_i a_i^2+B_i a_i+D_i,
    g_i(a)=c_i a_j a_k + ell_ij a_j + ell_ik a_k + e_i.

The c^1 coefficient of (1) says exactly

    c_i+c_j=-2 A_k, ell_ij+ell_ji=-B_k   (i,j,k distinct).

Equivalently c_i=A_i-A_j-A_k. These relations suffice for full invariance: the c^1 term is zero and the only other possible c^2 term is N(t)(sum_i c_i+sum_i A_i)=0. Thus the formulas classify every invisible symmetric offset. Frobenius covariance means A_i,B_i,D_i and e_i each contribute three F_q parameters, and the skew freedom in the ell_ij contributes three more; total dimension 15, with homogeneous degree counts 6 constant, 6 linear, 3 quadratic. The argument does not depend on p being greater than the original polynomial degree.

A crucial consequence for the quadratic homogeneous part P_2(a) is

    P_2(t) J(t)=0  for every t.

Indeed the ith coordinate equals A_i t_i^2 t_j t_k plus the two off-diagonal terms (c_k/2)t_i t_j J_j and (c_j/2)t_i t_k J_k. Their sum is t_i N(t)[A_i+(c_j+c_k)/2]=0. For a nonzero rational t, this means P_2(t)(t^(-1))=0. Self-adjointness then implies im P_2(t) is contained in the trace-orthogonal complement of t^(-1), namely t X.

## 2. Determinant leading form and radical-degree constraint

Let F_a be the canonical cubic offset h F^can_a plus any P_a above. The homogeneous cubic part is unchanged, so for any compatible graph with blocks [U0 T0; B W0], the determinant of its difference from R_a has total degree nine and highest homogeneous part, up to a nonzero constant,

    V(a)^3 ell_0(a) ell_1(a) ell_2(a), ell=(2M-M^T)a.

The proof is precisely the leading-term computation in rank-three-cubic-maximality-agent9.md: V splits into a nonsplit conjugate pair of lines on K/T; the ell_i are distinct conjugate lines in an orbit of length three. All are independent of the rational radical coordinate s in a=b+s t0. Compatibility implies B invertible, since on any nonzero (x,0) the core fills K in the upper coordinate and zero below.

By the zero-free determinant orbit argument of that note (q>=272949 suffices by the same Cafure--Matera estimate), a compatible graph's determinant cannot have degree five in s. Briefly, its absolute irreducible factors have Frobenius orbit lengths >=2; the simple orbit-three leading lines must be carried by a length-three orbit. That orbit either absorbs all six leading quadratic factors, giving s-degree a multiple of three, or consists of affine linear factors independent of s. In the latter case the remaining factors have all even orbit lengths, or a single length-three orbit, giving even s-degree or a multiple of three. Degree five is impossible.

Now eliminate the bottom-left block B by the Schur complement, so the determinant is a nonzero constant times the determinant of the 3-by-3 matrix

    D(a)=T0-F_a-(U0-L_a) B^(-1)(W0-J_a),

where L_a:X->K is multiplication by a and J_a:K->Z is quotient multiplication by a (the subscripted map J_a here is distinct from the earlier adjugate J(t)). The canonical offset is affine in s because Mt0=M^T t0=0. Therefore D(b+s t0)=D0(b)+s D1(b)+s^2 D2, with

    D2=-P_2(t0)-L_(t0) B^(-1) J_(t0).

Both terms kill w0=t0^(-1) and have images contained in t0 X, by section 1 and the definitions of L,J. Thus rank D2<=2.

If rank D2=2, its kernel is precisely F_q w0 and its image precisely t0 X. Apply the functional lambda(z)=Tr(t0^(-1) z) to D1(b)w0. In the Schur expression, every term involving J_(t0)w0 vanishes, and every term with left factor L_(t0) is killed by lambda. The only remaining term is minus the slope in s of lambda(F_(b+s t0)(w0)). The prescribed trace-line increment identity with direction t0, V(t0)=0 and U(a,t0)=t0^T u !=0 shows that slope is the nonzero scalar 3h U(a,t0)^2/N(t0). Hence lambda(D1(b)w0)!=0.

The coefficient of s^6 in det D is zero, whereas the s^5 coefficient is the contraction of adj(D2) with D1(b). Since D2 has rank two, its adjugate is a nonzero rank-one map with factors w0 and lambda; the contraction is a nonzero scalar times lambda(D1(b)w0). Consequently det D has degree exactly five in s. This contradicts the orbit argument. We conclude rank D2<=1 for every compatible graph.

Because P_2(t0) kills ker J_(t0) and has image in im L_(t0), it factors uniquely as

    P_2(t0)=L_(t0) C J_(t0)

for a fixed linear map C:Z->X. The two outside maps are respectively injective and surjective, so rank D2<=1 is equivalent to rank(C+B^(-1))<=1, as asserted.

## 3. Evaluation fibre counting, including fractional completions

For every compatible B there is a nonzero z in Z with (C+B^(-1))z=0. Necessarily x=Cz!=0 and Bx=-z. The event B(Cz)=-z depends only on the projective line <z>. There are at most q+1 such projective lines, none in ker C. If rank C=1, precisely q lines remain; if C=0 there are none.

Fix any one surviving <z> and nonzero representative z, x=Cz. On input (x,0), every compatible graph with Bx=-z evaluates to one of the q^3 vectors in K direct sum {-z}. A mutually disjoint extension has distinct evaluations there, so contains at most q^3 graphs from this event. Summing the q+1 event capacities bounds the whole extension by q^3(q+1), or q^4 when rank C=1.

The same counting applies to nonnegative fractional graph weights supplying at most unit evaluation weight to each vector at each nonzero input. Indeed every event has weight at most q^3. A full spread needs q^5-q^3=q^3(q^2-1) additional graphs or that total weight; for q>2 this strictly exceeds q^3(q+1). Thus no full spread or fractional completion exists.

## 4. Scope and implications

For arbitrary bounded polynomial labels, the previous rank-three cubic-line classification gives the formal increment identity above after the stated field-size threshold; the invisible kernel proof shows that higher symmetric label parts are then identically zero rather than merely invisible. Its monomial normalization is an invertible linear change of domain and quotient output, preserving every possible completion.

The result closes the entire self-adjoint cubic aligned/monomial branch at large q, allowing all invisible symmetric offsets. In the usual dual identification this is also a symplectic low-core restriction, but arbitrary skew additions are not excluded: these leave trace increments unchanged and can change the leading determinant. No assertion is made for small fields, nonmonomial twists, unrestricted star or matching extremizers, or the exact mu(q,5). No new original-problem-count claim.
