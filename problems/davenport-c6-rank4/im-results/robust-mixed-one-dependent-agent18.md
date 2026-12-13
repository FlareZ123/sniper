# Uniform mixed row-product obstruction: exactly one dependent off pair

Agent 18, issue #4309, 2026-12-13. **New conditional theorem in every characteristic >=5.** Under the simultaneous robust-plane, full unsigned span, rank-four and pairing-independence hypotheses of [A41](robust-plane-uniform-agent41.md), the mixed-sign rank-one branch cannot have exactly one dependent off pair. Together with [the two-/three-dependent obstruction](robust-mixed-dependent-agent18.md), this forces all three off-support pairs independent in the residual mixed-sign branch. No numerical field census, no new original solved count.

## 1. Notation and useful reductions

Use equations (I)–(III) of [the nonsingular contraction proof](robust-outlier-nonsingular-agent18.md) and the notation and exact sign-grid identities of [the mixed-dependent proof](robust-mixed-dependent-agent18.md). In particular t_A=+1,t_B=t_C=-1; support signs are e_A=f_A=e_B=e_C=+1, f_B=f_C=-1. M=C(s,-,-) is nonsingular and the canonical shear gives B(s,-)=0. Write P_R=(q_R0+q_R1)/2, N_R=(q_R0-q_R1)/2, effective supported averages u_R and half-differences d_R, and Q_R=B+C(u_R,-,-).

For an independent off pair J_R is the swap involution, with J_R P_R=P_R, J_R N_R=-N_R, and eta_R is the covector with eta_R(P_R)=1, eta_R(N_R)=0. Then (I) is

    L_R-L_X=(t_R-t_X)eta_X-t_R l_Z J_X.             (1)

For a copied pair q0=q1=a, use (I) directly at a. The all-off polarization identities in P,N notation are

    C(P_A,P_B,P_C)+C(N_A,N_B,N_C)=1,
    C(N_A,P_B,P_C)+C(P_A,N_B,N_C)=0,
    C(P_A,N_B,P_C)+C(N_A,P_B,N_C)=0,
    C(P_A,P_B,N_C)+C(N_A,N_B,P_C)=0.                (2)

The same-row and mixed supported equations (II), after replacing w_Rj by effective h_Rj w_Rj, give

    l_A(u_A)+b_A=1, l_A(d_A)=0,
    (l_B+l_C)(u_A)=1-b_B-b_C,
    (l_B-l_C)(d_A)=0,
    l_R(u_R)+b_R=0, l_R(d_R)=1,
    (l_A+l_Z)(d_R)=1, (l_A-l_Z)(u_R)=-b_A+b_Z
         (R=B or C, Z the other negative row).      (3)

One particularly useful consequence: if l_A=0 and l_B=l_C, then b_A=1, and the negative-row equations give b_B=-1+b_C and b_C=-1+b_B, impossible.

A dependent pair of ratio -1 is impossible in mixed signs by adding (I) for its two positions. If its ratio is +1, the other two independent pairs have a common minus line for the rank-one contraction along the copied off vector: this follows from (2), or directly from the all-ones cross matrix. If its ratio r is neither +1 nor -1, write its half-sum b and half-difference rho b with rho=(1-r)/(1+r), so rho!=0,+/-1. The contraction N=C(b,-,-) is nonsingular by the all-off cross matrix in the two independent bases; put k=1/(1-rho^2). In these bases (2) gives the diagonal cross Gram matrix diag(k,-rho k) in the P,N coordinates. On the dependent pair, (I) with the other row R shows

    l_Z(b)=1 if t_R!=t_X, and l_Z(b)=0 if t_R=t_X,
    (L_R-L_X)(b)=(t_R-t_X)-t_R l_Z(b).

These follow by eliminating the two equations at (1+rho)b and (1-rho)b.

The centered-grid facts below use the exact zero slices missing B or C, and missing A with v=-. If one off contribution is zero, all remaining signs are independent. If a support center direction d is zero, its sign can likewise satisfy the parity constraint while all other signs are independent.

## 2. Exactly one copied pair

### 2a. Positive row copied

Let the copied vector be a in A. The rank-one contraction N=C(a,-,-) has both N_B,N_C in its kernel. The independent involutions J_B,J_C share a minus eigenline, so J_B+J_C is invertible: in a basis beginning with that line its diagonal entries are -2,2. Equation (1) between B and C, both negative, gives l_A(J_B+J_C)=0, hence l_A=C(a,a,-)=0. Thus the kernel of N is span(a). Write b=P_B,c=P_C, N_B=beta a,N_C=gamma a with nonzero beta,gamma; b,c are not parallel a.

Missing B at v=+ has the full grid +/-beta a +/-c, and its varying support center contains +/-d_C. Triple differences give C(d_C,a,c)=0, so d_C is parallel a by the rank-one N and c outside its kernel. The even differences give Q_B(d_C,a)=Q_B(d_C,c)=0. Since d_C!=0 and a,c span, Q_B(a,a)=0. But (3) for A with l_A=0 gives b_A=B(a,a)=1, and l_A=0 also means Q_B(a,a)=B(a,a)=1. Contradiction.

### 2b. Negative row copied

Name the copied row B with vector b, and let v_0 be a nonzero vector spanning ker C(b,-,-). Then N_A,N_C are nonzero multiples of v_0, and a=P_A,c=P_C are outside that line; C(a,b,c)=1. If b is parallel v_0, then l_B=0 contradicts l_B(d_B)=1. Otherwise b,v_0 form a basis, C is diagonal in this basis (C(b,v_0,-)=0), and both diagonal coefficients are nonzero: the b coefficient is nonzero by rank one and b outside the kernel, and the v_0 coefficient cannot vanish because M is nonsingular.

Missing A at v=- has the full grid +/-N_A +/-N_C (B has zero contribution), with independent signs of d_B,d_C. Its triple differences give C(d_B,v_0,v_0)=0. Thus d_B is a nonzero multiple of b by the nonzero diagonal coefficient. But missing C at v=- has full grid +/-a +/-c with varying d_B. Hence C(d_B,a,c)=0, contrary to C(a,b,c)=1. This closes the copied cases.

## 3. Positive row dependent, nontrivial ratio

Write P_A=a,N_A=rho a; in B write P_B=b,N_B=b'; in C write P_C=c,N_C=c'. Let N=C(a,-,-), k=1/(1-rho^2). The observations of Section 1 give

    l_B(a)=l_C(a)=1,
    N(b,c)=k, N(b',c')=-rho k, N(b,c')=N(b',c)=0,
    N(b,b)-N(b',b')=N(c,c)-N(c',c')=1.

Equation (1) between B and C gives l_A(J_B+J_C)=0 with l_A=k^{-1}N(a,-)!=0. Hence J_B+J_C is singular. For two involutions in a two-space with eigenvalues +1,-1, a singular sum means a shared oppositely signed eigenline; unless the sum is zero, its image and kernel equal that line. This follows by writing the second involution as [[x,y],[z,-x]] in an eigenbasis of the first, x^2+yz=1, and taking the sum determinant -2(1+x). Both opposite eigenline sharings are impossible here: then N(b,b)=N(b',b')=0 by the cross orthogonalities, against their difference 1. Interchanging B,C if necessary, b is parallel c', and l_A annihilates b.

It follows that N(b,b)=N(c',c')=0, N(b',b')=-1, N(c,c)=1. Also N(a,b)=0 gives a parallel b because N is nonsingular and b isotropic. Write b=mu a. On the dependent A pair, (I) gives (L_B-L_A)(a)=(L_C-L_A)(a)=-1. Apply (1) on B with R=A, evaluated at b: mu=2-l_C(b)=2-mu, so mu=1. Now in basis a,c the matrix of N is [[0,k],[k,1]]. The remaining Gram equations force

    b=a, b'=eps(c-a/k), c'=-rho eps a, eps=+/-1.

Indeed b' is N-perpendicular to c, so has the indicated form up to a scalar; its norm -1 fixes that scalar's square, and N(b',c') fixes c'. Put delta=C(c,c,c). Directly,

    l_A(a)=0, l_A(c)=1,
    l_B(c)=k-delta+1/k,
    l_C(c)=delta-rho^2 k.

Since J_B c=-c+2a/k, eta_B(c)=1/k, (1) gives (L_C-L_B)(c)=-1 and (L_A-L_B)(c)=l_C(c). Also (L_A-L_C)(c)=2-l_B(c). Subtracting these last two equations yields l_B(c)+l_C(c)=1, whereas the displayed values sum to 1+1/k. Contradiction. This case needed only top equations.

## 4. Negative row dependent, nontrivial ratio

Name B the dependent row, P_B=b,N_B=rho b. In A put P_A=a,N_A=u; in C put P_C=c,N_C=v. Let N=C(b,-,-), k=1/(1-rho^2). We have

    l_A(b)=0, l_C(b)=1,
    (L_A-L_B)(b)=1, (L_C-L_B)(b)=0,
    N(a,c)=k, N(u,v)=-rho k, N(a,v)=N(u,c)=0,
    N(a,a)=N(u,u), N(c,c)-N(v,v)=1.

Write the matrix of N in basis a,u as [[D,H],[H,D]]. Its determinant Delta=D^2-H^2 is nonzero. Solving for c,v using the cross Gram matrix gives c=k(Da-Hu)/Delta, v=rho k(Ha-Du)/Delta. Their norm difference 1 implies Delta=kD, so D!=0. With h=H/D, we obtain

    h^2!=1, D=k/(1-h^2),
    c=a-hu, v=rho(ha-u).                            (4)

### 4a. h!=0

Write b=mu a+nu u. Applying (1) between the independent opposite-sign rows A,C gives

    l_B(J_A-J_C)=2(eta_A-eta_C).

Here l_B=k^{-1}N(b,-). From (4),

    J_C = [[1+h^2, 2h],[-2h,-(1+h^2)]]/(1-h^2),
    eta_C = (1,h)/(1-h^2),
    l_B = (mu+h nu,h mu+nu)/(1-h^2).

Substitution gives nu=-h, mu=1, so b=c and l_B=eta_A=(1,0). Because (L_A-L_B)(b)=1, equation (1) on A with R=B gives (2eta_A-l_C J_A)(b)=1. Together with l_C(b)=1 and h!=0 this forces l_C(u)=0,l_C(a)=1. Thus L_A-L_B=eta_A; likewise (1) on C gives L_A-L_C=2eta_C-l_B J_C=eta_A. Consequently L_C-L_B=0. But (1) on C with R=B gives L_C-L_B=-l_A J_C, hence l_A=0. We have l_B=l_C, which contradicts (3) as observed in Section 1.

### 4b. h=0

Now c=a,v=-rho u and J_A=J_C=J. Comparing (1) on these two bases gives

    L_A-L_B=2eta_A-l_C J,
    L_A-L_C=2eta_A-l_B J,
    L_C-L_B=-l_A J,
    hence l_C=l_A+l_B.

Since l_C-l_A=(1-rho^2) C(u,u,-) and l_B=(1-rho^2) C(b,b,-), this gives C(b,b,-)=C(u,u,-). Also N=k diag(1,1), so C(b,b,b)=C(u,u,b)=k and writing b=mu a+nu u yields mu^2+nu^2=1. From l_A(b)=0 and (L_C-L_B)(b)=0 we have l_A(Jb)=0. If mu nu!=0, these independent vectors force l_A=0, l_B=l_C, contradiction.

Thus b=+/-a or +/-u. If b=mu a, the equations (L_A-L_B)(b)=1 and l_C(b)=1 give 2mu-1=1, hence b=a. Then N=C(a)=k diag(1,1) and C(a,a,-)=C(u,u,-) imply l_A=0, the same contradiction. The remaining normal form is

    b=nu u, nu=+/-1,
    C(a,a,a)=alpha, C(a,a,u)=nu k,
    C(a,u,u)=0, C(u,u,u)=nu k,
    l_A=(alpha,0), l_B=(0,nu), l_C=(alpha,nu).

Necessarily alpha!=0, otherwise l_A=0. From (3),

    d_B=nu u, d_A parallel u.                        (5)

Indeed l_B(d_B)=1 fixes the u coordinate, and (l_A+l_C)(d_B)=1 forces the a coordinate zero. The same-row equation l_A(d_A)=0 gives the second assertion.

If B is marked, the marked dependent-pair equation M(b,b)=0 forces s parallel a. Canonically B=beta (u^*)^2, with a^*,u^* the dual basis. Thus b_A=-beta, b_B=(1-rho^2)beta,b_C=-rho^2 beta. From the A equations (3) we get

    alpha u_A,a=1+beta,
    nu u_A,u=(rho^2-1)beta.

Consequently C(a,a,u_A)=alpha u_A,a+nu k u_A,u=1. But the marked cross equations pair the two A supported vectors u_A +/- d_A with the C off vectors a +/- rho u, in either matching. Adding gives C(a,a,u_A) +/- rho C(a,u,d_A)=0 after rescaling s=a. The second term is zero by (5) and C(a,u,u)=0. Contradiction.

If A is marked, l_A(s)=0 gives s parallel u; B=beta (a^*)^2 and the independent marked pair with its other supported vector zero forces beta=b_A=1 (both support signs are +). Hence b_B=0,b_C=1. Equation (3) gives l_A(u_A)=0 and (l_B+l_C)(u_A)=0, so u_A=0; the other supported vector zero then forces d_A=0.

If C is marked, l_C(s)=0 gives s parallel nu a-alpha u. Both A supported vectors are M-perpendicular to the dependent B direction u by the marked cross equations. Thus M(u,d_A)=0. Since d_A is parallel u and C(nu a-alpha u,u,u)=-alpha nu k!=0, this forces d_A=0.

In either of these two independent-mark cases, use the missing-C exact v=- slice. Its support center is u_C +/- d_A +/- d_B; its off contributions are +/-P_A=+/-a, +/-N_B=+/-rho nu u, +/-P_C=+/-a. Because d_A=0, the sign parity constraint leaves every other sign independent. Triple differences with d_B and the two a contributions give C(d_B,a,a)=0. But (5) and the normal form give C(d_B,a,a)=k!=0. This closes the last negative dependent-ratio case.

## 5. Conclusion

Every mixed-sign configuration with exactly one dependent off pair is impossible in characteristic >=5. The proof uses the swap equations, all-off polarization, exact centered parity grids, and the nonsingular marked outlier form. Together with the previous positive- and mixed-dependent proofs, the only remaining conditional robust rank-one case has mixed signs and all three off pairs independent. No original exact-value solution or all-transversal gate is asserted; independent review requested.
