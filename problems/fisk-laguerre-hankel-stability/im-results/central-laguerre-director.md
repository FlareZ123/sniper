# Central Laguerre nodes: exact all-order discrete reduction and order-five sign frontier

Director, 2026-12-12. **Proved all-order reduction and partial stability theorem; not a solution of the arbitrary-order question.** Builds on [A5's exact Wishart/Wronskian identity](hankel-wronskian-reduction-agent5.md) (exact blob 2bdcf3eeebbf29d3bccf1cb4860cbaa2cdaeae2a) and [A95's signed Stieltjes theorem](order-four-schwarzian-stieltjes-agent95.md), blob 682e56953b7920db769e626fa0c290463dd1ca5a. The two explicitly printed order-three/four assertions are already verified. This is new within the inspected dossier; external priority for this reduction is not established.

## 1. Statement

In Fisk, arXiv:math/0612833v2 printed p.653, the ordinary reflected family is P_j(x)=L_j^(0)(-x) and H_{m,n}=det[P_{n+i+j}] for 0<=i,j<m. In A5's exact normalization H_{m,n}=(-1)^(m(m-1)/2) C_{m,n} x^(m(m-1)) F_{m,n}, where C_{m,n}=prod_{j=0}^{m-1}j!/prod_{j=0}^{m-1}(n+m-1+j)! is strictly positive. F_{m,n} is the consecutive reflected monic Laguerre Wronskian with parameter alpha=m-1, starting degree n, divided by prod_{i=0}^{m-1}i!. Thus strict Hurwitz of F implies the original weak right-half-plane nonvanishing, with the forced zero at the origin removed. The exact A5 reduction identifies it with the normalized integral of prod_{j=1}^n (x+t_j)^m Delta(t)^2 against prod_j t_j^{m-1} exp(-t_j) dt_j over the positive orthant. The normalization is the integral with the monic leading coefficient, equivalently the partition function of the Laguerre ensemble. F_{m,0}=1.

For m=2k+1 set N=n+k; for m=2k set N=n+k-1. For n>=1, let a_1,...,a_N>0 be the distinct roots of the standard monic Laguerre polynomial pi_N(t)=(-1)^N N! L_N^(m-1)(t), and r(x)=prod_i(x+a_i). For I a subset of [N], put

    w(I)=prod_{i in I} a_i * prod_{i<j in I}(a_i-a_j)^2,
    A_j=sum_{|I|=j} w(I),
    T_j(x)=sum_{|I|=j} w(I) prod_{i not in I}(x+a_i)^m.

Empty products are one, and sums over impossible subset sizes are zero. Then

    F_{2k+1,n}=T_k/A_k,
    F_{2k,n}=(T_{k-1}+T_k)/A_{k-1}.

Every denominator is positive. Both identities hold as polynomial equalities, not just for positive real x. They give a discrete central-node ensemble with only k (or k-1,k) deleted nodes regardless of n. All coefficients are strictly positive. For n=0 use F=1 separately.

## 2. Short proof by exact Gaussian quadrature, including the even correction

Write alpha=m-1 and h_j=integral pi_j(t)^2 t^alpha exp(-t) dt=j! Gamma(j+alpha+1). The ordinary Gauss-Laguerre quadrature Q with the N nodes a_i has weights lambda_i=h_N/(a_i pi_N'(a_i)^2). Here is a derivation to fix the normalization. Let ell_i=pi_N(t)/[(t-a_i)pi_N'(a_i)]. Division by pi_N, orthogonality, and interpolation of the remainder prove Q is exact through degree 2N-1 with weights integral ell_i. The Christoffel-Darboux kernel at a_i is pi_N(t)pi_{N-1}(a_i)/(h_{N-1}(t-a_i)); its integral in t is one by orthogonality. Thus lambda_i=h_{N-1}/[pi_N'(a_i)pi_{N-1}(a_i)]. The monic Laguerre derivative relation t pi_N'=N pi_N+N(N+alpha)pi_{N-1} and h_N=N(N+alpha)h_{N-1} give the stated formula. Positivity also follows from lambda_i=integral ell_i^2.

Let P(t_1,...,t_n)=Delta(t)^2 prod_j(x+t_j)^m. Its degree in each individual t_i is 2(n-1)+m. Use integrals divided by n! throughout, so repeated quadrature nodes contribute zero and each distinct unordered subset contributes once. For odd m=2k+1 this degree is 2N-1, hence product quadrature is exact.

For even m=2k it is 2N. On polynomials of degree at most 2N the one-variable integration operator is Q+E, where E(f)=h_N [t^(2N)] f: subtract the leading coefficient times pi_N^2 and use exactness of Q on the remainder. For P, taking the leading coefficient in one t_i removes that variable and gives the identical Delta^2 product in the remaining n-1 variables. Their degrees are 2N-2. Consequently every product of two E operators is zero. Expanding product integration gives exactly Q_n+h_N Q_{n-1}, where Q_l is the unordered l-node quadrature sum of Delta^2 prod_j(x+a_j)^m times the lambda weights. The n choices of the single error variable cancel the n!/(n-1)! normalization. This remains valid at n=1.

For J a selected node set and I its complement,

    prod_{j in J} lambda_j * Delta(J)^2
      = h_N^|J| * w(I) / (prod_{i=1}^N a_i * Delta([N])^2).

Indeed prod_{j in J} pi_N'(a_j)^2=Delta(J)^4 prod_{j in J,i in I}(a_j-a_i)^2; combine the cross factors with Delta(J)^2 and Delta(I)^2 to obtain the total Vandermonde. Thus in the odd case the integral is a fixed positive multiple of T_k. In the even case Q_n and h_N Q_{n-1} share the same fixed multiple h_N^n/(prod a_i Delta([N])^2), giving T_{k-1}+T_k. Divide by the monic leading coefficient: in the odd case every term of T_k has degree mn; in the even case T_{k-1} has degree mn and T_k has degree m(n-1). This proves the formulas. No Gaussian approximation or asymptotic argument is used.

## 3. Small rational determinants for all orders

Set S_j(x)=sum_i a_i/(x+a_i)^j. Cauchy-Binet applied to the weighted matrix of powers of 1/(x+a_i) gives

    det[S_{d+i+j}]_{0<=i,j<l}
      = sum_{|I|=l} w(I) prod_{i in I}(x+a_i)^(-d-2(l-1)).

Consequently, dividing F by r^m gives, for odd m=2k+1,

    F/r^m = det[S_{3+i+j}]_{0<=i,j<k}/A_k,

and for even m=2k,

    F/r^m = det[S_{2+i+j}+delta_{i0}delta_{j0}]_{0<=i,j<k}/A_{k-1}.

In the even identity expand the determinant in the altered top-left entry; the minor is det[S_{4+i+j}]_{0<=i,j<k-1}, so both powers in the Cauchy-Binet identity equal m. These are rational identities away from the negative real nodes and polynomial after multiplication by r^m.

An independent consecutive-Wronskian derivation is available: the three-term recurrence reduces the odd columns around p_N=r, p_{N-1}=q to r times 1,x,...,x^k and q times 1,x,...,x^{k-1}. Indeed backward recurrence gives p_{N-l}=A_l(x)q+B_l(x)r with deg A_l=l-1, nonzero leading coefficient, deg B_l<=l-2; forward gives p_{N+l}=C_l(x)r+D_l(x)q with C_l monic of degree l and D_l of degree l-1 with leading coefficient -N(N+alpha). Interleave the backward and forward columns for triangular elimination. The even column list replaces the final backward column by x^k r-N(N+alpha)x^{k-1}q and stops the other lists at k-1 and k-2 respectively. Divide all columns by r, use the basis (t-x)^j when evaluating derivatives at x, and eliminate the polynomial columns. The bottom block consists of derivatives of q/r, with q/r=S_1/[N(N+alpha)] and S_1^(j)/j!=(-1)^j S_{j+1}. Reverse the rational columns and factor row/column constants; in the even case the exceptional column contributes 1 to the top-left entry. The monic leading coefficient fixes the constants as above. The companion checker independently compares 44 direct polynomial Wronskians (m=1..8,n=0..4 and m=5,n=5..8) against these exact central determinant expressions.

## 4. The new order-five sufficient criterion

Take m=5, N=n+2, alpha=4 and B=N(N+4). With r as above,

    H=r^5 J, J=S_3 S_5-S_4^2,
    F=H/[(N-1)(N+3)B^2].

The normalization follows from A_2=(sum a_i)(sum a_i^3)-(sum a_i^2)^2 and the Laguerre Newton sums B, B(2N+3), B(5N^2+14N+6). In particular,

    J=sum_{i<j} a_i a_j (a_i-a_j)^2 / [(x+a_i)^5 (x+a_j)^5].

This determinant is smaller than the original 5-by-5 Wronskian, and has no poles on the closed RHP, J(x)>0 for real x>=0, J=O(x^-10). A95's signed Stieltjes theorem with d=10 has p=4. Define the real polynomial

    C_N(s)=Im[H(iy) r(-iy)^5]/y, s=y^2.

If C_N has at most five coefficient sign variations (zeros omitted), F is strictly Hurwitz. Here no separate touch-zero test is necessary: J'(0)<0 by its pair expansion, and as y tends to infinity Im J(iy) is negative, since the x^-10 term is real on the imaginary axis and the x^-11 term has strictly negative coefficient. Hence C_N has negative constant and leading coefficients. Descartes gives at most five positive roots counted with multiplicity; equal endpoint signs force even total multiplicity, at most four. The four absolutely integrable moments of rho(t)=-Im J(i sqrt(t))/pi, degrees 0,1,2,3, vanish by the keyhole Stieltjes representation and G(z)=J(sqrt(z))=O(z^-5) (as in A95). If rho had at most three sign-changing roots, their monic root polynomial times rho would have constant nonzero sign, contradicting moment orthogonality. Thus exactly four sign-changing roots exist, all simple, and A95's theorem applies. This also supplies a precise target for a uniform coefficient-variation theorem; mere endpoint signs or finite sweeps are not sufficient.

Exact integer algorithm: put A_j=r^j S_j, A_1=Bq, A_{j+1}=r' A_j-r A_j'/j, and

    H=(A_3 A_5-A_4^2)/r^3.

All scalar divisions in this computation are exact (e.g. by symmetric integral-node expansion of A_j); the monic polynomial division is exact by the pair formula. The checker verifies every division and the positive leading coefficient. In a completed run N=2..80 it found four coefficient variations at 78 of 79 degrees, with only N=3 giving six. Thus strict Hurwitz for n=0..78; n=1 already follows from the inherited all-order shift-one theorem. This extends the finite order-five region beyond A5's n<=30 sweep. A subsequent longer Python run printed passing degrees 90 and 100 but was interrupted before a complete ledger; no additional completed range is claimed. The exception N=3 shows the sufficient coefficient condition is not necessary.

## 5. Uniform first coefficients, not merely finite tests

Normalize C by the positive constant r(0)^10. Write T=N^2(N-1)(N+5)^2(N+6)(2N+5). For N>=2 the exact first four coefficients (of s^0,...,s^3) of C_N/r(0)^10 are

    -T/238140000,
    T(373 N^2+1865 N+5250)/5501034000000,
    T A(N)/643620978000000000,
    -T B(N)/108128324304000000000,

where

    A(N)=53606 N^4+536060 N^3-2462525 N^2-19013375 N-46782750,
    B(N)=10319 N^6+154785 N^5+2355229 N^4+17102915 N^3
         +21343500 N^2-90945500 N-312312000.

For reproducible symbolic derivation let u=r/r(0), u_i=N falling i/(i! (5 rising i)), u_0=1. The series of S_1=N-xu'/u obeys b_0=N and b_j=(N-j)u_j-sum_{i=1}^j u_i b_{j-i}. Therefore [x^i]S_j=(-1)^(j-1) binom(i+j-1,j-1)b_{i+j-1}. Multiply (u(x)u(-x))^5(S_3 S_5-S_4^2) and take (-1)^i times its (2i+1)-st coefficient. The exact symbolic recurrence uses only terms up to degree 11 and gives the displayed factorizations; the checker asserts polynomial identities, not interpolation. A(N)<0 for N=2..6 and A(N)>0 for N>=7, as A(k+7)=53606k^4+2037028k^3+24554899k^2+98859527k+12036486. B(N)>0 for N>=3, as B(k+3)=10319k^6+340527k^5+6070069k^4+64868573k^3+356781636k^2+830991964k+304630560. Thus the first four signs are exactly -,+,+,- for every N>=7. For N>=7 the remaining task is to show that the coefficient tail from s^3 onward has no more than two changes (or directly bound the number of positive roots by four). Observed in the exact finite range: the two later sign changes occur near indices 3.4N and 4.7N. This is a concrete structural conjecture, not a proof of the tail.

## 6. Reproduction, rigor and handoff

- [FiskCentralDirector.lean](../sims/FiskCentralDirector.lean): actual local Lean 4.36.0-rc2 with --error=hasSorry PASS, ten named declarations: the order-five Wronskian block, substitution and pair scalar identities, arbitrary finite weighted moment-minor identity via list induction, both shifted polynomial identities and positivity results, and finite small A signs. Standard propext, Classical.choice, Quot.sound only; the finite small sign check is axiom-free. The Gaussian quadrature, rational/complex analysis, symbolic coefficient extraction and general Cauchy-Binet bridge are written mathematics, not fully Lean formalized.
- [fisk_central_director.py](../sims/fisk_central_director.py): run with Python 3 and SymPy (for the symbolic/direct checks); the order-five sweep is exact Python integers only. Completed local equivalent checks: 44 direct polynomial equalities; four symbolic coefficient identities, cross-checked against the exact integer algorithm N=2..10; N=2..80 variation ledger (78 four, one six). The Kronecker encoding uses an explicit strict coefficient bound and balanced decoding. No numerical roots are used.

Prioritize proving the uniform middle/tail sign pattern or a direct argument-principle estimate for J. The central-node representation may also make higher-order work cheaper, but no general stability conclusion follows merely from positive subset weights. The existing all-order shift-four group-delay frontier remains separate. No original-solution count increment, no independent review or external novelty clearance claimed.