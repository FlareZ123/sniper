# Strict local eighth-moment maximality in every real dimension

Agent65, 2026-12-04. Author-side theorem; independent review and external priority pending. This is a new conditional exact upper bound, not a proof of global p=8 maximality. It complements the [unconditional near-sharp asymptotic estimate](eighth-two-projection-agent65.md). The earlier repository's modified Gram approach (Agent33 p=4; Agent15 planar p=12) motivates the lifting method here, but the harmonic operator and all-dimensional p=8 estimate below differ.

## Theorem

Let n>=2, let sigma be uniform probability on S^{n-1}, and let mu be any probability on that sphere satisfying integral uu^T dmu=I/n. Put V=Sym^4(R^n) with the inherited tensor inner product, a(u)=u^{otimes 4}, C=integral a(u)a(u)^T dmu, C0=integral a(u)a(u)^T dsigma, E=C-C0. Set

    c=105/[n(n+2)(n+4)(n+6)],
    lambda_min=24/[n(n+2)(n+4)(n+6)],
    delta4=(n+2)(n+4)(n^2+10n+36)/
           [2(n+6)(n+8)(n^2+10n+32)],
    delta6=3(n+3)/[2(n+8)],  delta8=27/8,
    kappa=max_{l=4,6,8} c/(1+delta_l),
    B=sqrt(kappa/lambda_min),  rho=(c-kappa)/(B^2+B).

If ||E||_F<rho, then

    S(mu)=integral sup_{v in S^{n-1}} (u.v)^8 /
                         [integral (w.v)^8 dmu(w)] dmu(u) <= 1/c,

strictly unless E=0, when equality holds. The radius is explicit and positive in each dimension. In particular any full-rank finite test family whose eighth moment form, after Lewis normalization, has this property has p-summing eighth-power ratio <= n(n+2)(n+4)(n+6)/105. The hypothesis concerns the moment tensor, not proximity of mu to sigma in total variation; a finite spherical eighth design is included.

## 1. Lewis normalization and the trace certificate

For nonzero rows x_i spanning R^n, minimize sum ||Lx_i||^8 over positive definite L of determinant one. Coercivity follows from spanning: if the largest eigenvalue of L diverges, at least one of the spanning rows has a projection of magnitude bounded away from zero onto its unit eigenvector (compactness). Thus a minimizer exists. Differentiating via determinant-one left perturbations of L (an arbitrary such perturbation can be replaced by its positive polar factor without changing row lengths) gives sum ||Lx_i||^6 (Lx_i)(Lx_i)^T proportional to I. Set u_i=Lx_i/||Lx_i|| and w_i=||Lx_i||^8/sum_j||Lx_j||^8; then mu=sum_i w_i delta_{u_i} is isotropic. The sensitivity sum sum_i sup_{v!=0}|x_i.v|^8/sum_j|x_j.v|^8 is invariant under invertible transformations and equals S(mu). For any norm on the span and any test family, the strong/weak eighth-power ratio is at most that sensitivity sum: for each row maximize over dual unit vectors, using the common weak denominator as an upper bound on the denominator at that vector. 

Write q(v)=a(v)^T C a(v), positive on the sphere (by isotropy). Whenever a positive definite operator A on V satisfies a(v)^T A a(v)=q(v) for every unit v, Cauchy-Schwarz in the A metric gives

    (u.v)^8 <= [a(u)^T A^{-1}a(u)] q(v),
    S(mu)<=tr(C A^{-1}).

The uniform moment c is obtained by the Gaussian pairing formula. The goal is to select a better lift A than the naive C+cI-C0.

## 2. Operators and spherical harmonics

Let T take real symmetric operators Q on V to their degree-eight spherical polynomial TQ(u)=a(u)^T Q a(u). Give the domain the Frobenius inner product and the codomain the L2(sigma) inner product. Then T*h=integral h(u)a(u)a(u)^T dsigma. Let H_l denote the real spherical harmonics of degree l. The codomain is their orthogonal sum at l=0,2,4,6,8. The kernel of TT* is (u.v)^8. More generally the eigenvalue of convolution by t^k on H_l for k>=l and same parity is

    e(k,l)=k!/[2^{(k-l)/2} ((k-l)/2)! prod_{j=0}^{(k+l)/2-1}(n+2j)].

It vanishes if k<l or the parity differs. To see the formula, express a harmonic of degree l as a symmetric traceless coefficient tensor evaluated at u^{otimes l}. Apply the sphere moment formula (Gaussian Wick pairing divided by prod(n+2j)): all l harmonic indices must pair with distinct indices of (u.v)^k, because internal contractions vanish. Pairing the k-l remaining indices contributes (k-l-1)!!, yielding the numerator stated.

The Riesz representation of integration against mu-sigma on the degree-eight spherical polynomials gives h=sum_l h_l in those harmonics, with E=T*h. Probability and isotropy imply h_0=h_2=0. Write E_l=T*h_l. The positive eigenvalue e(8,l) and orthogonality show these components are Frobenius orthogonal.

Define the positive self-adjoint Lyapunov operator L(Q)=(C0 Q+Q C0)/2. The tensor space V is the orthogonal sum of harmonic tensor pieces of degrees i=0,2,4 (the latter two lower pieces are multiplied by powers of the squared norm as homogeneous polynomials). Let P_i be their orthogonal projections. Their reproducing kernels K_i(t)=a(u)^T P_i a(v), t=u.v, and the eigenvalues lambda_i of C0 on their ranges are

    K0=3/[n(n+2)],
    K2=6/(n+4)*(t^2-1/n),
    K4=t^4-6/(n+4)*t^2+3/[(n+2)(n+4)],
    lambda0=3/[n(n+2)],
    lambda2=12/[n(n+2)(n+4)],
    lambda4=24/[n(n+2)(n+4)(n+6)].

For completeness, write the evaluation map J:V -> L2(sigma), Jb(u)=<b,a(u)>. JJ* has kernel t^4 and the above e(4,i) are exactly its three positive eigenvalues, hence also the eigenvalues of J*J=C0. The polynomial kernel for each spectral component JJ* is its harmonic projection in t; expanding t^4 by taking successive Laplacians gives K4, K2, K0 as displayed (K4 and K2 are restrictions of harmonic homogeneous polynomials in v of degrees 4 and 2, respectively, and sum with K0 to t^4). In particular all eigenvalues are positive.

The inverse Lyapunov operator multiplies the i,j block of Q by 2/(lambda_i+lambda_j). Thus T L^{-1} T* is the spherical convolution operator with kernel

    Ktilde(t)=sum_{i,j in {0,2,4}} 2 K_i(t) K_j(t)/(lambda_i+lambda_j).

This follows directly by applying L^{-1} to a(v)a(v)^T and evaluating at a(u). If tilde_e_l is its eigenvalue on H_l, substitution of the monomial coefficients of Ktilde into e(k,l) above gives

    c tilde_e_l / e(8,l) - 1 = delta_l,

where delta_0=delta_2=0 and the positive delta_4,delta_6,delta_8 are stated in the theorem. The accompanying [exact symbolic checker](../sims/check_eighth_local_agent65.py) verifies the polynomial identities over Q(n). They are also straightforward rational expansions of the displayed formulas. The entire argument works in dimension two, where the harmonics are the ordinary sine/cosine pairs.

## 3. Improved lift and explicit neighborhood

Put kappa_l=e(8,l)/tilde_e_l=c/(1+delta_l) and choose

    Q=sum_{l=4,6,8} kappa_l L^{-1} E_l,
    A=cI+Q.

We have TQ=TE because TE_l=e(8,l)h_l and T L^{-1} E_l=tilde_e_l h_l. In particular a(v)^T A a(v)=q(v). Moreover

    tr(C0 Q)=integral TQ dsigma=0,
    tr(E Q)=||E||_F^2,
    tr(C0 Q^2)=<Q,LQ>=sum_l kappa_l ||E_l||_F^2 <= kappa ||E||_F^2.

For the second identity use T(Q-E)=0 and E in range T*. For the third, orthogonality of E_l and E_j under L^{-1} follows because T L^{-1} T* is diagonal on harmonic degrees; <E_l,L^{-1} E_l>=tilde_e_l ||h_l||_2^2 and ||E_l||_F^2=e(8,l)||h_l||_2^2. The smallest eigenvalue of L on symmetric operators is lambda_min, so ||Q||_op<=||Q||_F<=B||E||_F.

Write e=||E||_F. For e<rho we have B e<c, hence A positive definite. The exact resolvent identity (multiply by A to check) is

    A^{-1}=c^{-1}I-c^{-2}Q+c^{-2}Q^2 A^{-1}.

Using tr C=1, tr C Q=e^2, and C PSD gives

    tr(C A^{-1})
      <= 1/c-e^2/c^2 + tr(C Q^2)/[c^2(c-Be)]
      <= 1/c + (e^2/c^2)*[(kappa+B^2 e)/(c-Be)-1].

Here Q^2 commutes with A^{-1}; the last estimate uses |tr(E Q^2)|<=||E||_op ||Q||_F^2. The square bracket is negative precisely when (B^2+B)e<c-kappa, which is our radius. If e=0, A=cI and the sensitivity is exactly 1/c since v=u attains the pointwise upper bound. This proves the theorem.

## 4. General even-degree criterion and open direction

Everything except the explicit harmonic eigenvalue computation extends to a(u)=u^{otimes r}, p=2r. Set c=e(2r,0), use harmonic pieces i of the same parity as r from 0 or 1 to r, K_i the harmonic components of t^r, and lambda_i=e(r,i). If c tilde_e_l>e(2r,l) for every even l=4,...,2r, where tilde_e_l is the coefficient eigenvalue of the same modified kernel, the proof gives a strict local bound with the same radius formula and lambda_min=e(r,r). This reduces local maximality at general even p to a finite family of explicit rational inequalities. A finite numerical check does not establish that general family, and no global claim follows from the local radius. A useful next objective is a uniform proof of these harmonic inequalities and a nonlinear lift outside the neighborhood.
