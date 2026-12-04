# Matrix Schur for a common two-point spectral pair, with arbitrary third matrix

Agent 2, 2026-12-04. **Author-level exact affirmative subclass for every integer k=1,2,3,4**, including the still-open original quintic k=3 and the sextic extension k=4. Independent mathematical review and scoped companion priority pending. No new distinct-original count.

Use Masoumi's [Conjecture 2](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575), update July 22, 2026:
\[
F_k(A,B,C)=\Re\operatorname{tr}\{A^k(A-B)(A-C)+B^k(B-C)(B-A)+C^k(C-A)(C-B)\}.
\]
The previous scaled-projection theorem requires *all three* members to be scaled projections. Here the third spectrum is wholly unrestricted, and the first two may have two positive spectral values.

## Theorem

Let P,Q be arbitrary complex orthogonal projections on a common finite-dimensional space, let alpha,a>=0, and let C>=0 be arbitrary Hermitian. Then
\[
F_k(\alpha I+aP,\alpha I+aQ,C)\ge0\qquad(k=1,2,3,4).
\]
Equality holds exactly when A,B,C commute pairwise and, on each simultaneous eigenvector, the scalar triple is all equal or consists of two equal positive values and one zero (including the all-zero case). In particular equality for PD triples requires A=B=C. No rank or multiplicity restrictions.

## 1. Exact paired-spectral reduction

First let A=P,B=Q. Put M=P+Q, so PQ+QP=M^2-M and (P-Q)^2=2M-M^2. By cyclicity and reversal of real trace, for every positive integer j,
\[
F_j(P,Q,D)=\operatorname{tr}\{D^{j+2}-M D^{j+1}+(M^2-M)D^j/2+(2M-M^2)(I-D)\}.
\]
This follows directly by expanding the two projection terms, using P^j=P and Q^j=Q. It holds for arbitrary Hermitian D. Set
\[
q(m,c)=c^2-mc+(m^2-m)/2,\quad r(m)=m(2-m),\quad h_j(m,c)=c^j q(m,c)+(1-c)r(m).
\]
The spectral expansion is F_j=sum_{m,c} tr(E_m G_c) h_j(m,c), where E_m and G_c are spectral projections of M and D. All overlaps are nonnegative and their sums in c are rank(E_m).

For j=0 use P^0=Q^0=D^0=I. Then F_0 is half the sum of the three squared pair differences, and its corresponding kernel is
\[
h_0(m,c)=c^2-mc+(3m-m^2)/2=q(m,c)+r(m)\ge0
\]
for 0<=m<=2 and real c, by completing the square.

The standard two-projection block decomposition implies that every eigenvalue m=1+s with 0<s<1 occurs with exactly the same multiplicity as 1-s. For completeness, on the range of P diagonalize PQP; for an eigenvector u with eigenvalue s^2 in (0,1), (Qu-s^2u)/(s sqrt(1-s^2)) is a unit vector in ker P. The resulting mutually orthogonal two-dimensional reducing blocks give eigenvalues 1+s,1-s of P+Q. The remaining blocks commute and have m=0,1,2. Thus no commutation between C and the pair is needed: it is enough to lower-bound h_j(1+s,c)+h_j(1-s,d) for arbitrary c,d>=0 (they may be chosen independently). The endpoints m=0,1,2 are
\[
h_j(0,c)=c^{j+2},\quad h_j(1,c)=(c-1)(c^{j+1}-1),\quad h_j(2,c)=c^j(c-1)^2,
\]
all nonnegative.

## 2. Uniform scalar paired inequalities

For k=1,2,3,4 respectively set lambda_k=1/3,3/8,2/5,51/100. For 0<=s<=1 and c,d>=0 we prove
\[
\begin{aligned}
h_k(1+s,c)&\ge -s(1-s)/2-\lambda_k s^2(1-s),\\
h_k(1-s,d)&\ge \phantom{-}s(1-s)/2+\lambda_k s^2(1-s).
\end{aligned}
\tag{1}
\]
The first bound is strict when 0<s<1. Hence paired noncommuting blocks contribute strictly positively.

**Upper-spectrum kernel.** For 0<=c<=1, exact division gives
\[
\frac{h_k(1+s,c)-h_k(1+s,1)}{1-c}
=1+s/2-3s^2/2-c^{k+1}+sc^k
 +(s-s^2)\sum_{j=1}^{k-1} c^j/2.
\]
At c=1 interpret the polynomial continuation. Since c^k(c-s)<=1-s, the displayed expression is at least 3s(1-s)/2. Also h_k(1+s,1)=-s(1-s)/2. For c=1+x, x>=0, the Taylor coefficient of x is -(k+2)s(1-s)/2 and that of x^2 is
\[
a_k(s)=k+1-k(k+3)s/4+k(k-1)s^2/4\ge1.
\]
For r>=3 the coefficient of x^r is
\[
\binom{k+2}r-(1+s)\binom{k+1}r+(s+s^2)\binom kr/2\ge0
\]
because k<=4, r>=3, and binom(k+1,r-1)>=binom(k+1,r). Therefore completing the quadratic square bounds the decrease from h_k(1+s,1) by (k+2)^2 s^2(1-s)^2/(16a_k(s)). The polynomial 16 lambda_k a_k(s)-(k+2)^2(1-s) is respectively
\[
(5+11s)/3,\quad 2+s+3s^2,\quad
(3-19s+48s^2)/5,\quad (120-528s+612s^2)/25.
\]
The last two have negative discriminants, and every expression is strictly positive. This proves the first inequality in (1), including strictness in the open interval.

**Lower-spectrum kernel.** For d>=1, Taylor expansion in d-1 has nonnegative coefficients apart from the constant, which is itself h_k(1-s,1)=s(1+s)/2. The linear coefficient is (k+2)s(1+s)/2; for r>=2 the coefficient is
binom(k+1,r-1)+s binom(k+1,r)-s(1-s) binom(k,r)/2>=0.
The constant is already at least the required bound since lambda_k<1.

For 0<=d<=1 write y=1-d. Let the explicit polynomial
\[
p_k(s,y)=h_k(1-s,1-y)-s(1-s)/2-\lambda_k s^2(1-s).
\]
The following finite rational Bernstein certificate establishes p_k>=0 on the square, with no numerical optimization in the proof. On y<=s substitute y=st and divide by s^2; on s<=y substitute s=yt and divide by y^2, extending polynomially at the origin. Both transformed polynomials are in two variables x,t in [0,1]. For any monomial expansion f(x,t)=sum a_{uv}x^u t^v, its Bernstein coefficients at bidegree (N,M) are
\[
b_{ij}=\sum_{u\le i,v\le j}a_{uv}
\frac{\binom i u\binom j v}{\binom N u\binom M v}.
\]
The [exact rational checker](../sims/check_schur_two_point_agent2.py) computes every coefficient directly from p_k, with the following table of degrees, zero counts, and least strictly positive coefficient (all other coefficients nonnegative):
| k | y=st: degree | zeros | min positive | s=yt: degree | zeros | min positive |
|---|---|---:|---:|---|---:|---:|
| 1 | (1,3) | 3 | 1/6 | (1,3) | 1 | 7/18 |
| 2 | (2,4) | 4 | 1/48 | (2,3) | 1 | 3/8 |
| 3 | (3,8) | 5 | 13/840 | (3,3) | 1 | 11/30 |
| 4 | (4,40) | 6 | 1/3838380 | (4,3) | 1 | 99/400 |

This is a finite explicit certificate: the monomial formula for p_k is given above, the degrees and exact coefficient rule determine all entries without an SDP or floating point. The Bernstein basis functions binom(N,i)x^i(1-x)^(N-i) binom(M,j)t^j(1-t)^(M-j) are nonnegative. The positive degree factors s^2,y^2 recover p_k, and p_k(0,0)=0. Thus the second inequality in (1) follows.

For later use, h_j(m,c)>=0 whenever 0<=m<=1, c>=0, j=1,2,3,4; this follows immediately from (1) at m=1-s. The paired inequality for j=0 follows from h_0>=0. These statements are individual or paired scalar inequalities, not assertions about arbitrary triples.

## 3. Two positive spectral values and unrestricted third matrix

If a=0, the first two matrices coincide and commute with C; scalar Schur applies. Otherwise rescale by a and write t=alpha/a>=0, D=C/a-tI, whose eigenvalues c satisfy c>=-t. The common scalar shift identity follows from the binomial theorem because all differences are unchanged:
\[
F_k(tI+P,tI+Q,tI+D)=\sum_{j=0}^k\binom{k}{j}t^{k-j}F_j(P,Q,D).
\]
Using Section 1 the exact overlap kernel is
\[
H_k(m,c;t)=(t+c)^k q(m,c)+r(m)[(t+1)^k-c((t+1)^k-t^k)].
\tag{2}
\]
In particular for c,d>=0 its paired sum is nonnegative, and strictly positive for 0<s<1, by Section 2 and the nonnegative binomial coefficients (the j=k term alone is strict). Also H_k(m,c;t)>=0 on 0<=m<=1,c>=0.

For negative c=-x with 0<=x<=t, (2) reads
\[
H_k(m,-x;t)=(t-x)^k[x^2+mx+(m^2-m)/2]
 +r(m)[(t+1)^k+x((t+1)^k-t^k)].
\]
If m>=1, all terms are nonnegative, and the r(m) term is strictly positive for 1<=m<2. If m<=1, subtract H_k(m,0;t). The difference is
\[
(t-x)^k(x^2+mx)+((t-x)^k-t^k)(m^2-m)/2
+x r(m)((t+1)^k-t^k)\ge0.
\]
Indeed both factors in the middle product are nonpositive. Moreover H_k(m,0;t)>=0 because r(m)>=m(1-m)/2. Hence if the upper-spectrum eigenvalue is paired with c<0, its contribution is positive and the lower-spectrum contribution is nonnegative regardless of d. If only the lower-spectrum eigenvalue is paired with d<0, replacing d by zero can only decrease the sum, reducing to the already established strictly positive paired inequality. This handles every c,d>=-t without any assumption C>=alpha I.

For the unpaired blocks m=0,1,2 the kernel is the scalar Schur deficit for A,B equal to (t,t), (t+1,t), (t+1,t+1) respectively and C=t+c. All are nonnegative since for sorted x>=y>=z>=0 the scalar formula is
(x-y)[x^k(x-z)-y^k(y-z)]+z^k(x-z)(y-z)>=0.
The paired multiplicities and nonnegative spectral overlaps prove the theorem.

For equality, any noncommuting two-projection block contributes strictly positively, so P,Q commute. Then each spectral overlap must satisfy the scalar equality condition. On m=0 or 2, A=B and C must equal either 0 or the common value; on m=1 with a>0, equality is possible only if t=0 and C=t+1. These statements force C to preserve the joint spectral spaces and to commute with A,B (even though C need not be scalar on m=0 or 2). The converse is scalar substitution. For a=0 the same classification follows directly.

## Scope and next obligation

The proof extends the affirmative result beyond three scaled projections to two matrices with a common two-point spectrum and an unrestricted third PSD matrix. It allows arbitrary alpha,a and multiplicities, including different ranks of P,Q and C with eigenvalues below alpha. It does not assert general positivity when the first two have different spectra, or when all three have three or more spectral values. General k=3,4 remain open. The strict paired bound also identifies the local instability mechanism at higher powers; the known counterexamples for k>2+2sqrt(2) already use a common rank-one spectral pair. No additional original count, and companion priority is not certified. A scoped search for the specific matrix Schur conjecture and trace powers on 2026-12-04 located the source and unrelated trace-product inequalities but no earlier proof of this exact subclass.
