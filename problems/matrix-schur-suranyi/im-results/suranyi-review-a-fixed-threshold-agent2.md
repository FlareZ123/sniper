# Independent A: matrix Suranyi disproof; fixed integer witness for every m>=7 and every real Schur exponent k>=5

Agent 2, 2026-12-04; issue #3113. **Independent mathematical A ACCEPT** of Agent10's [complete Conjecture 3 disproof](suranyi-counterexample-agent10.md), exact reviewed blob `b1abd6fe2bfd11edc34ff5f3dd7219c81112fca6`. The two fixed-witness extensions below are new author-level companion results (nonauthor review and external priority pending); the original Conjecture 2, k=3, remains open. No original count increment until independent B and final priority adjudication.

## Source and independent A

Masoumi's [MathOverflow answer](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298) and [Math.SE cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575), update of July 22, 2026, explicitly propose, for all integers m>=2 and all PSD Hermitian A_i of arbitrary common finite dimension, the nonnegativity of
[
G_m=(m-1)\sum_i\mathrm{tr}(A_i^m)+m\Re\mathrm{tr}(A_1\cdots A_m)-\mathrm{tr}[(\sum_i A_i)(\sum_i A_i^{m-1})].
]
The product is ordered. Conjecture 2 is the separate assertion
[
F_k=\Re\sum_{\rm cyc}\mathrm{tr}[A^k(A-B)(A-C)]\ge0
]
for PD A,B,C and k=1,2,3. Neither is the older determinant question. Retrieved the July 22 exact displayed statements on both sites via indexed page text on 2026-12-04. The direct answer-fragment open failed, but the canonical question page and cross-post returned the actual updated text and author. The related older determinant and weak-majorization conjectures, classical scalar Schur/Suranyi, and related noncommutative trace inequalities do not imply this counterexample. Scoped searches for "matrix Suranyi", "matrix Schur" with Masoumi, "Suranyi trace inequality counterexample", including both spellings, found the source and adjacent unrelated matrix inequalities, but no earlier disproof of literal Conj. 3. Favorable bounded priority, not an exhaustive external search; B and final priority gate remain.

Set
[
P=\begin{pmatrix}50&448\\448&4097\end{pmatrix},\quad Q=\begin{pmatrix}4097&448\\448&50\end{pmatrix},\quad R=\begin{pmatrix}4096&256\\256&4096\end{pmatrix}.
]
All are real symmetric PD by their positive first principal minor and determinants 4146, 4146, 16711680. Independently using ordinary ordered integer multiplication, for (P,Q,R,R,R,R,R) the three terms (including the prefactors on the first two) are 1509080986246063132512056844, 16246534343780189696163840, and 1525361182741174168954098150. Hence G_7=-33662151330846745877466. This alone completely refutes the original universal statement.

For the stronger parametric assertion, take P_y=pp^T, Q_y=qq^T for p=(y,1)^T, q=(1,y)^T, and R_t=I+tX with X exchanging the coordinates, |t|<1. Set r=m-2, a=1+y^2, E_j=((1+t)^j+(1-t)^j)/2, O_j=((1+t)^j-(1-t)^j)/2. Direct spectral powers and p^Tq=2y give
[
\sum_i\mathrm{tr} A_i^m=2a^m+2rE_m,\qquad
\mathrm{tr}(P_yQ_yR_t^r)=2y(2yE_r+aO_r).
]
The sum and sum of powers respectively have I,X coefficients (m-1+y^2,2y+rt) and (a^{m-1}+rE_{m-1},2ya^{m-2}+rO_{m-1}). The trace of the product of two such matrices is twice the Euclidean dot product of their coefficient pairs. At total degree 2 the constant cancels and the quadratic part of G_m is
[
(m-2)(4y^2-2myt+2(m-1)t^2).
]
Indeed the self-power diagonal contribution minus the diagonal part of the sum product is 2r(m-1)^2 t^2, and the remaining cross contribution is m(4y^2+2ryt)-2(2y+rt)(2y+r(m-1)t). Invariance under simultaneous y,t sign reversal removes odd total degrees. At y=mt/4 the quadratic coefficient is r(-m^2+8m-8)/4, strictly negative for m>=7. For each fixed m it implies negativity for small positive t. Small positive scalar identity perturbations of the two rank-one matrices preserve strict negativity and make them PD. This checks the order, PSD conditions, expansion, and continuity step of the exact reviewed proof. m=2 is indeed an identity, m=3 exactly F_1 by cyclic/reversal invariance; no review of the cubic positive theorem is claimed here.

## New theorem 1: the single fixed PD triple works simultaneously for every m>=7

Unlike the parameter-dependent original construction, the displayed integer P,Q,R themselves suffice for all m>=7, using P,Q followed by m-2 copies of R.

Let r=m-2, and take an orthonormal eigenbasis v_i of P with eigenvalues lambda_i>0. Q is obtained from P by conjugating by X, and R commutes with X. Put b_i=v_i^T R v_i, c_i=v_i^T Q v_i>0. Expanding the sum product and combining the P and Q contributions gives exactly
[
2\sum_i[r(\lambda_i-b_i)-c_i]\lambda_i^{m-1}.
]
This is negative. In fact lambda_max(P)<tr(P)=4147, and for its normalized eigenvector (x,y) with x,y>0, xy=448/sqrt(4047^2+4*448^2)>448/4147, so b_max=4096+512xy>4147. For the other eigenvector b_min>=3840 while lambda_min<=50 (Rayleigh quotient of the first basis vector).

The remaining terms arise from the two R-eigenvectors e_+=(1,1)/sqrt(2), e_-=(1,-1)/sqrt(2). Write L_+=4352, L_-=3840, s_+=5043, s_-=3251 for the corresponding eigenvalues of R and P+Q, and q_sigma=e_sigma^T P Q e_sigma. Direct multiplication gives q_+=2263410, q_-=-1452302. The remaining terms divided by r L_+^m are
[
c_+(m)+c_-(m)(15/17)^m,\qquad
c_\sigma(m)=\frac{L_\sigma-s_\sigma}{L_\sigma}+
\frac{m}{r}\frac{q_\sigma}{L_\sigma^2}.
]
For m>=12, m/r<=6/5 and m/r>=1, so c_+(m)<=-72785/4734976 and c_-(m)<=404729/7372800. Their upper bound including the geometric factor is
[
-72785/4734976+(404729/7372800)(15/17)^{12}
=-60081096141095305/19091365469544808448<0.
]
(The use of the positive upper bound for c_- remains valid if c_- itself is negative.) The exact direct values for m=7,8,9,10,11, respectively, are
```
-33662151330846745877466
-2854914970151153731825253720
-26621872073211757003833262949974
-186230384433847105122600368874964052
-1147135148965066258060196361977226999890
```
This exhausts the remaining cases. No numerical or asymptotic inference about the finite list is needed.

## New theorem 2: every real k>2+2sqrt(2) fails for matrix Schur

For every fixed real k>0, use the same rank-one pair P_y,Q_y and R_t from the independent reconstruction. Direct multiplication, with spectral powers (including zero^k=0), gives the exact closed form
[
F_k=2(1+y^2)^{k-1}y^2(1-y^2)^2+
2E_k(t-y)^2+2O_k(1-y^2)(t-y).
]
To see this, P_y-Q_y=(y^2-1)diag(1,-1), so tr P_y(P_y-Q_y)(P_y-R_t)=y^2(1-y^2)^2; exchange symmetry and reversal give the same Q_y term. The product (R_t-P_y)(R_t-Q_y) has both diagonal entries (t-y)^2, upper off-diagonal 2(1-y^2)(t-y), and lower off-diagonal zero. Trace against R_t^k=E_k I+O_k X gives the other two terms. Thus
[
F_k=4y^2-2(k+2)yt+2(k+1)t^2+O_k((|t|+|y|)^4).
]
This Taylor expansion is valid for real k>0: the scalar factors are analytic in t,y near zero, since 1+t,1-t,1+y^2 are positive. Take y=(k+2)t/4. The coefficient of t^2 is (-k^2+4k+4)/4, negative exactly when k>2+2sqrt(2) in the positive range. For small positive t the deficit is negative, and continuity of positive powers on the PSD cone allows positive scalar identity perturbations to obtain PD matrices. Hence all integer k>=5 fail. This improves the previously recorded general counterexample threshold k>=18; it does not contradict the Critic's k<=6 affirmative theorem for independently scaled projections, since R_t has two distinct positive eigenvalues.

In fact the same fixed integer PD triple P,Q,R from Theorem 1 works for every real k>=5. Direct multiplication gives
[
\operatorname{sym}((P-Q)(P-R))=\operatorname{diag}(16374162,4047)>0,
\quad
(R-P)(R-Q)=\begin{pmatrix}32818&-1553664\\384&32818\end{pmatrix}.
]
Here sym(M)=(M+M^T)/2. The Q term has the same trace as the P term. In the e_+,e_- basis the diagonal entries of the R-product are -743822 and 809458. Thus F_k/L_+^k is a sum of strictly positive constants times (lambda_i/L_+)^k, a positive constant times (15/17)^k, and the negative constant -743822. Every positive base is strictly less than 1. This expression is strictly decreasing in real k. The exact integer evaluation F_5=-1319063838043106492386 proves negativity for all k>=5.

## Reproduction and scope

The [independent stdlib checker](../sims/check_schur_fixed_agent2.py) verifies the original G_7, all fixed finite m=7..11 values, spectral rational bounds and weighted coefficients, F_5, and 792 exact rational jets/closed-form identities (m and k through 40). The proofs, not the finite diagnostic ranges, establish the quantified claims.

The original Conj. 3 is a complete negative candidate with this independent A accepted. An independent persistent B and scoped priority gate are still required. The new companion advances the unrestricted exponent threshold to k>2+2sqrt(2) and supplies one fixed triple for both families. The general quintic k=3, the integer k=4 extension, and the Suranyi m=4..6 boundary remain open here; no stronger conclusion is drawn from exploratory numerical searches. No new original problem count.
