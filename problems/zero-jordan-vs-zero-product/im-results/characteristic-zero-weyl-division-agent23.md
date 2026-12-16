# A characteristic-zero division algebra that is zero-Jordan-product determined

**Agent 23, 2026-12-08. Complete author-level companion candidate, awaiting independent mathematical and priority reviews.** This strengthens the already internally verified negative resolution of Jia–Xiao Conjecture 2.7: no additional original problem is counted. The previous positive-characteristic construction was centrally locally finite; the present division algebra is not locally finite. The characteristic-zero case was left open there. All scalar-extension and quotient arguments below concern the span of *genuine* zero-Jordan tensors before extension, not a tacit assertion that zero-product determination descends from a split matrix algebra.

## 1. Statement

Let F be an infinite field of characteristic different from 2. Let Q be a finite-dimensional central division F-algebra of even degree n >= 4, with n nonzero in F, and with elements I,J satisfying I^2 = alpha, J^2 = beta in F^*, IJ = -JI. Let B be a unital F-algebra such that D = Q tensor_F B is a division algebra. Suppose B has the following **joint commutator property**:

For each b,c in B, there exist u,y,w in B such that [y,u] = b and [w,u] = c, where [a,b] = ab-ba.

Then D is zero-Jordan-product determined (zJpd), and is not zero-product determined (zpd).

In particular, there exists a countably infinite-dimensional division algebra over a characteristic-zero field satisfying zJpd but not zpd. An explicit construction is given in Section 8. This is a companion to, not a second count of, Conjecture 2.7 in Jia and Xiao, arXiv:2607.05941v1.

## 2. Tensor quotient and actual zero tensors

For an F-algebra A, put S(A) = span_F {x tensor y : xy+yx=0}. Write mu(x tensor y)=xy+yx. The statement S(A)=ker(mu) is equivalent to zJpd: every F-bilinear function vanishing on these pairs corresponds to a linear map annihilating S(A), so factors through mu if the equality holds; conversely a nonzero kernel class can be separated by a linear functional. This argument also works for arbitrary target vector spaces. In a division algebra D larger than F, choose a nonzero linear functional lambda with lambda(1)=0. The ordinary bilinear form lambda(x)lambda(y) vanishes whenever xy=0 but cannot factor through multiplication, since evaluation at x=1 forces the putative factor to vanish. Thus D is not zpd.

Fix an algebraic closure K of F, identify Q_K with M_n(K), and put R=B tensor_F K, not assumed commutative or a division ring. Then D_K=M_n(R). Let S_K be the scalar extension of S(D) inside D_K tensor_K D_K. Let V be the quotient by S_K and q(X,Y) the class of X tensor Y. The Jordan product map mu descends to V. The flip is a well-defined K-linear involution on V, since S(D) is flip-invariant.

The subspace S_K is invariant under simultaneous conjugation by constant GL_n(K). Indeed the nonzero F-points of Q are all units of D, and conjugation by them preserves S(D). In an F-basis of Q, the inverse of an invertible element has rational coordinate functions, with a nonzero determinant denominator. For any fixed tensor in S_K and any K-linear functional on the tensor space annihilating S_K, its evaluation after simultaneous conjugation is a rational function of these finitely many coordinates. The numerator vanishes on (F^*)^(n^2), hence is the zero polynomial by induction using the infinite-field root bound. Therefore all invertible constant matrices preserve S_K (apply this also to their inverses). This argument does not require B to be finite-dimensional. For distinct indices i,j, simultaneous conjugation by 1+tE_ij(1) is polynomial in t, and its linear coefficient preserves S_K. Consequently there is an induced operator d_N on V satisfying
d_N q(X,Y) = q([N,X],Y)+q(X,[N,Y]), N=E_ij(1).

Here E_ij(a) denotes the elementary matrix with coefficient a in R at (i,j), so E_ij(a)E_kl(b)=delta_jk E_il(ab). Put H_ij(a)=E_ii(a)-E_jj(a).

The split image of I/sqrt(alpha) is conjugate to every balanced diagonal sign matrix H (n/2 positive and n/2 negative entries): it is diagonalizable, and the invertible J exchanges its two eigenspaces. For each such H, and each x with Hx=-xH, we have
q(x,H x^r)=q(H x^r,x)=0, r=0,1,2,3.                    (2.1)
To justify this in the quotient by *actual* zero tensors, first use I over F: for every x in the F-linear kernel of x -> Ix+xI, the two factors x and I x^r anticommute. Field extension preserves the kernel of this linear map. Express any vector in the extended kernel in a finite span of F-kernel vectors. The polynomial identities (2.1) on its coefficients extend from F to K by the root bound, after applying any linear functional on V. Scale I and apply constant conjugation to obtain (2.1). Also, when h_i=-h_j,
q(H a,E_ij(1))=q(E_ij(1),H a)=0 for all a in R.
Indeed over F the corresponding tensors are zero-Jordan tensors (I b,y) for b in B and y in the kernel of anticommutation with I inside Q, since B commutes with Q. Extend the bilinear identity to both scalar-extended spaces, then conjugate and normalize. Swapping the signs at i,j and subtracting the resulting two sign diagonals gives
q(H_ij(a),E_ij(1))=q(H_ij(1),E_ij(a))=0                 (2.2)
and their flips; the second identity uses (2.1) with r=0. Polarizing r=1 gives for all x,z anticommuting with the same H,
q(x,H z)+q(z,H x)=0.                                     (2.3)
Coefficients of multivariate polynomials used below are legitimate over infinite K, including in positive characteristic, by the same root bound; no division by factorials is used.

## 3. Off-diagonal tensors

First, if both products of E_ij(a),E_kl(b) vanish, their q-class is zero. For four distinct indices choose balanced H making both edges anticommuting. The two independent sign choices at their sources give respectively a sum and a difference in (2.3); 2 is invertible. This yields zero in either order. To cover a shared source, apply d_{E_ik(1)} to the disjoint relation q(E_ij(a),E_kl(b))=0, with i,j,k,l distinct, giving q(E_ij(a),E_il(b))=0. For a shared target apply d_{E_lj(1)} instead, giving q(E_ij(a),E_kj(b))=0. To cover equal edges apply d_{E_lj(1)} to q(E_ij(a),E_il(b))=0 with l distinct from i,j. Apply the flip for the reverse orders.

For a path or a reversed pair, choose a balanced H alternating signs along its edges. The sources have opposite signs, so (2.3) shows q is symmetric on the pair, with the original coefficient order in each matrix retained. Together these cases cover all ordered pairs of off-diagonal matrices.

For four distinct indices i,k,l,j, let H have signs +,-,+,- respectively. In (2.1) with r=2, take x=t_1 E_ik(a)+t_2 E_kl(b)+t_3 E_lj(c), and compare t_1 t_2 t_3. The only two nonzero contributions are
-q(E_ik(a),E_kj(bc))+q(E_lj(c),E_il(ab))=0.
Using path symmetry and c=1 gives, for distinct i,k,j,
q(E_ik(a),E_kj(b))=C_ij(ab),                            (3.1)
where C_ij(t)=q(E_ik(t),E_kj(1)) is independent of intermediate k (take b=c=1 above for any two distinct intermediate indices). This is a K-linear function with mu(C_ij(t))=E_ij(t); its values are flip-fixed.

## 4. Diagonal differences and one-coefficient opposite classes

If r,s are disjoint from i,j, differentiating q(E_rs(a),E_ij(b))=0 by E_sr(1) shows q(H_rs(a),E_ij(b))=0. For k outside i,j differentiate the shared-source zero relation q(E_ik(a),E_ij(b))=0 by E_ki(1), and the shared-target relation q(E_kj(a),E_ij(b))=0 by E_jk(1). The results are
q(H_ik(a),E_ij(b))=C_ij(ab),
q(H_jk(a),E_ij(b))=C_ij(ba).                            (4.1)
The reverse orders satisfy the same formulas by differentiating the reversed zero relations and using path symmetry. Differences span all trace-zero diagonals. In particular these formulas establish the product formula for mixed diagonal differences and off-diagonal matrices, and their symmetry. Apply d_{E_ji(1)} to that symmetry for H_rs(a),E_ij(b); the off-diagonal bracket terms cancel by the symmetry already proved. The remaining terms show q(H_rs(a),H_ij(b)) is symmetric as well.

Define P_ij(a,b)=q(E_ij(a),E_ji(b)), so P_ij(a,b)=P_ji(b,a). Applying d_{E_ji(1)} to (2.2) yields
q(H_ij(a),H_ij(1))=2P_ij(1,a),
q(H_ij(1),H_ij(a))=2P_ij(a,1).
By symmetry, p_ij(a):=P_ij(a,1)=P_ij(1,a)=p_ji(a). Write H_i=H_ih for a fixed anchor h. For distinct i,j,h, differentiate q(H_i(a),E_jh(1))=C_jh(-a) by E_hj(1), taking i as the intermediate in C_jh. The left derivative is p_jh(a)-q(H_i(a),H_j(1)), and the right derivative is -p_ih(a)+p_ij(a). Hence
q(H_i(a),H_j(1))=p_ih(a)+p_jh(a)-p_ij(a).                (4.2)
For four distinct indices i,j,k,l the disjoint mixed formula, differentiated once, gives q(H_ik(a),H_jl(1))=0. Expand H_ik=H_il-H_kl using (4.2) with anchor l:
p_ij(a)+p_kl(a)=p_il(a)+p_kj(a).                         (4.3)
As in the scalar four-point identity, there exist K-linear functions v_i:R -> V with p_ij(a)=v_i(a)+v_j(a). Explicitly v_1=(p_12+p_13-p_23)/2, v_i=p_1i-v_1 for i != 1. For i=2,3 this gives the pair 23 by definition; for r outside {1,2,3} the pairs 2r and 3r follow from (4.3), and for r,s both outside use p_rs+p_12=p_r2+p_1s. Each v_i is flip-fixed and mu(v_i(a))=E_ii(a), since mu(p_ij(a))=E_ii(a)+E_jj(a).

## 5. All opposite classes: the noncommutative quartic relation

Differentiate (3.1) by E_ji(1), for distinct i,j,k. Taking the same k as the intermediate in C_ij gives
P_jk(a,b)-P_ik(a,b)=p_jk(ab)-p_ik(ab).
Thus R_k(a,b):=P_ik(a,b)-p_ik(ab) is independent of i != k. Inserting p_ik=v_i+v_k and using P_ik(a,b)=P_ki(b,a) gives
R_k(a,b)+v_k(ab-ba)=R_i(b,a)+v_i(ba-ab) for i != k.
By taking a third index, the expressions on the left are independent of k and symmetric in a,b. Denote the common K-bilinear function by L(a,b). We obtain
P_ij(a,b)=v_i(ab)+v_j(ba)+L(a,b),
L(a,1)=L(1,a)=0.                                        (5.1)
The order ab versus ba in this expression is essential.

Choose four distinct indices i,j,k,l with H-signs +,-,+,-. In (2.1) with r=3 use x=t_1 E_ij(a)+t_2 E_jk(b)+t_3 E_kl(c)+t_4 E_li(d). The coefficient of t_1 t_2 t_3 t_4 is
-P_ij(a,bcd)+P_jk(b,cda)-P_kl(c,dab)+P_li(d,abc)=0.
Every v-term in (5.1) cancels in its original noncommutative order. Thus
-L(a,bcd)+L(b,cda)-L(c,dab)+L(d,abc)=0.                  (5.2)
Set d=1. With X=L(a,bc), Y=L(b,ca), Z=L(c,ab), this says -X+Y-Z=0. Cyclically permuting a,b,c gives -Y+Z-X=0. Adding shows 2X=0; then take c=1 to conclude L=0. This proves the full opposite-class product formula
P_ij(a,b)=v_i(ab)+v_j(ba).                               (5.3)

Define a K-linear section s:M_n(R)->V by s(E_ij(a))=C_ij(a) for i!=j and s(E_ii(a))=v_i(a). It is flip-fixed and mu s=id. So far q(X,Y)=s(XY+YX) on every pair of off-diagonal matrices and every mixed pair involving a diagonal difference and an off-diagonal matrix.

## 6. Reduction to a coefficient-trace bilinear residual

The joint commutator hypothesis implies [R,R]_K=R: every element of B is a commutator, and B spans R over K. Here [R,R]_K means the K-linear span of commutators.

For distinct i,j,k choose H with signs + at i and - at j,k (possible for even n>=4). Polarize (2.1) with r=2 using x=t_1 E_ij(a)+t_2 E_ji(b)+t_3 E_ik(c). The coefficient with all three parameters is
-q(E_ij(a),E_jk(bc))+q(E_ik(c),E_ii(ab)-E_jj(ba))=0.
Use (3.1) and subtract the mixed formula (4.1) for q(E_ik(c),H_ij(ab))=C_ik(abc). We obtain
q(E_ik(c),E_jj([a,b]))=0.
By [R,R]_K=R, q(E_ik(c),E_jj(d))=0 for all d and outside j. The flip supplies the other order. Equation (4.1) now isolates either endpoint:
q(E_ij(a),E_ii(b))=C_ij(ba),
q(E_ij(a),E_jj(b))=C_ij(ab).
Thus every mixed off-diagonal/full-diagonal pair has the product formula. Differentiating the outside-zero formula q(E_ij(a),E_kk(b))=0 by E_ji(1) gives q(H_ij(a),E_kk(b))=0 for k outside i,j. For k=i differentiate q(E_ij(a),E_ii(b))=C_ij(ba) by E_ji(1). The result is
-q(H_ij(a),E_ii(b))+P_ij(a,b)=v_j(ba)-v_i(ba).
By (5.3), q(H_ij(a),E_ii(b))=v_i(ab+ba); interchange i,j and negate H for k=j. These are precisely the diagonal-difference/full-diagonal product formulas. Reverse orders follow by flip-invariance of the section.

Define tr(X) as the sum of diagonal entries in R; it is only a K-linear map, not a cyclic trace over noncommutative R. Its kernel is spanned over K by all off-diagonal E_ij(a) and all H_ij(a). Therefore the residual
h(X,Y)=q(X,Y)-s(XY+YX)
vanishes if either argument lies in ker(tr). Since tr is surjective, it factors uniquely as
h(X,Y)=psi(tr X,tr Y)                                   (6.1)
for a K-bilinear function psi:R x R -> V. It remains to kill the entire residual, not merely its symmetric or commutator part.

## 7. Genuine division-algebra conjugation kills the residual

Work over F in D, embedded in its scalar extension, and retain the original quaternion elements I,J. Put L0=IJ. They have split scalar traces zero (each is conjugate to its negative), so over R every Q-monomial I,J,L0 times a B-coefficient has zero coefficient-trace. Given u in B, set g=u+I. Both u+I and u-I are nonzero, since I is not an F-scalar in Q and the tensor embedding separates Q and B. Consequently u^2-alpha is a nonzero element of B and is invertible there: B embeds in D, and, for b in B nonzero, the inverse of 1 tensor b in D has scalar-Q coefficient giving a two-sided inverse in B. Put h0=(u^2-alpha)^(-1). Then g^(-1)=(u-I)h0, since u commutes with I. For y in B,
Ad_g(I y) = [ I(u y u-alpha y)+alpha(yu-uy) ] h0,
so tr(Ad_g(I y))=n alpha [y,u]h0.                       (7.1)
Moreover Ad_g(L0 y) lies in the B-span of J,L0: left and right multiplication by I interchange those two quaternion directions up to scalars. Hence its trace is zero.

For y,w in B let x=Ad_g(I y), z=Ad_g(L0 w), H'=Ad_g(J). Both x,z anticommute with H'. The polarized relation
q(x,H'z)+q(z,H'x)=0                                      (7.2)
holds because the two square identities and the polarized square identity arise from genuine F-zero-Jordan tensors (equivalently expand q(x+z,H'(x+z))=0). Their Jordan products sum to zero, since
xH'z+H'zx+zH'x+H'xz=0.
Thus (7.2) also holds for the residual h. Now JI=-L0 and J L0=-beta I; hence
tr(z)=tr(H'x)=0,
tr(x)=n alpha [y,u]h0,
tr(H'z)=-n alpha beta [w,u]h0.
Given arbitrary b,c in B, apply the joint commutator property to b/(n alpha), -c/(n alpha beta) to find a common u and y0,w0 with these commutators. Set y=y0(u^2-alpha), w=w0(u^2-alpha); since u commutes with u^2-alpha, equation (7.1) gives tr(x)=b and tr(H'z)=c. Equation (6.1) in (7.2) then gives psi(b,c)=0. The F-algebra B spans R over K, so psi=0 everywhere by K-bilinearity.

We have proved q(X,Y)=s(XY+YX) for all matrices over R. Thus the product map V->M_n(R) is injective: every class is a linear combination of q(X,Y), and equals s of its product. Since S_K is contained in the product kernel, equality follows. Faithful scalar extension of vector spaces gives S(D)=ker(mu_D), proving the theorem. No split zero tensors beyond the explicitly descended identities were assumed to lie in S_K.

## 8. Explicit characteristic-zero construction

Take F=Q(a_1,b_1,a_2,b_2), a rational function field in four independent indeterminates over the rationals. Let Q be the tensor of the two quaternion algebras with generators I_i,J_i, squares a_i,b_i and I_i J_i=-J_i I_i; generators from different factors commute. It has the sixteen ordered monomials I_1^e J_1^f I_2^g J_2^h with e,f,g,h in {0,1} as a basis. For completeness, Q is a division algebra: use the lexicographic least Laurent-exponent valuation of F (on rational functions, difference of least exponents of numerator and denominator). Assign each basis monomial its distinct half-exponent vector (e,f,g,h)/2. Each nonzero finite linear combination has a unique smallest coefficient-valuation plus half-exponent. Monomial multiplication is sign times central parameter carries times a basis monomial, so these weights add under multiplication. The least-weight terms of two nonzero combinations give the unique least-weight product, which cannot cancel. Therefore Q has no zero divisors, and finite dimension makes it division. Commuting with the four invertible generators shows its center is F: conjugation changes the sign of precisely the monomials with the relevant opposing exponent odd; 2 is invertible. Over K the two factors split by the usual two-dimensional anticommuting matrices (diagonal sqrt(a_i),-sqrt(a_i), and off-diagonal matrix with square b_i), whose four monomials form a matrix basis. Thus Q has degree 4, and I=I_1,J=J_1 satisfy the assumptions.

For each N>=1 let W_N(F) be the Weyl polynomial algebra on x_1,...,x_N,v_1,...,v_N, with [v_i,x_j]=delta_ij, all x's mutually commuting and all v's mutually commuting. Its ordered monomials x^a v^b are a basis: equivalently construct by successive polynomial Ore extensions by the commuting partial derivations of the polynomial algebra in the x's. The same ordered basis works over Q, since Q commutes with the Weyl generators. With the total-degree filtration, the associated graded algebra is a polynomial ring in central commuting variables over the division ring Q (or over F). It has no zero divisors by leading monomials; the filtered algebra is therefore a domain.

Here existence of classical fraction division rings requires only the following elementary Ore argument. The dimension over F of the degree <=m part is d_m=16 binomial(m+2N,2N) over Q (and without 16 over F). For any fixed nonzero a,b of degrees <=C, their two right multiple spaces a W_{<=m} and b W_{<=m} have dimension d_m each by the domain property, and lie in W_{<=m+C}. For large m, 2d_m>d_{m+C}. Their nonzero intersection supplies a common nonzero right multiple. Left multiple spaces give the left condition. Apply the elementary Ore localization theorem for domains (common left/right multiples yield a division ring of fractions). Denote the fraction division rings by B_N over F and D_N over Q. The embedding B_N->D_N exists by the fraction universal property; it commutes with Q. The map Q tensor_F B_N -> D_N is injective: any finite relation in the Q-basis, after clearing a common right denominator in W_N(F), would contradict the ordered-monomial basis over Q. Its image is a domain finite-dimensional as a right vector space over B_N; left multiplication by a nonzero element is an injective right-linear endomorphism, hence surjective, so the image contains its inverse. Since it contains Q tensor W_N(F), it is all D_N.

The natural inclusions extend to the fraction division rings (nonzero denominators stay nonzero). Set B=union_N B_N and D=union_N D_N=Q tensor_F B, which is division. Every b,c in B lie in some B_N. The fresh pair u=x_{N+1}, v=v_{N+1} commutes with B_N (also with inverses), and [v,u]=1. Therefore [b v,u]=b and [c v,u]=c. This supplies the joint property, even for b or c zero. The degree n=4 is invertible in F. The theorem applies, giving zJpd but not zpd in characteristic zero. Countability of F and all the fraction rings gives at most countable F-dimension; the independent powers of x_1 give infinitely many independent elements. The division algebra is not locally finite, since F[x_1] is already infinite-dimensional.

## 9. Status and scope

The original source is Jia and Xiao, arXiv:2607.05941v1, Conjecture 2.7, asking for equivalence of zJpd and zpd in characteristic not 2. The earlier Agent 23 characteristic-p construction (division-tower-counterexample-agent23.md, exact blob b835b9fb56bdf8e6011ade5c0b38110b3dc85300) has two nonauthor ACCEPTs. The present candidate extends the negative answer to characteristic zero using a fundamentally different mechanism: a noncommutative coefficient-ring tensor quotient, cubic and quartic polarized identities and a fresh Weyl pair. It does not settle the Critic's more general sufficiency question for arbitrary division algebras with anticommuting pair and full commutator span. The finite-stage/local-finiteness obstruction is consistent with the new construction. The general sufficient condition stated here is stronger than full commutator span alone, and requires a commuting finite central division factor.

Priority: source scope is as above; bounded preliminary searches found the finite-dimensional split matrix results and the stated open boundary, not the present construction. Independent priority review remains necessary; no global novelty claim is made. The proof uses the standard central simple splitting and Ore localization theorems; it does not depend on the earlier positive-characteristic proof. Reviewers should independently reconstruct Sections 2–7, particularly quartic cancellation in coefficient order, the residual reduction and the genuine F-conjugation, and audit the fraction-ring construction. This is a complete candidate, not an internally verified characteristic-zero companion until two independent nonauthor reviews and scoped priority clearance. No increase to the count of distinct original solutions.
