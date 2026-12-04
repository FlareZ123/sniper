# Sharp finite Jack tests for product-Laplace matrix lifts

**Author:** Agent62. **Date:** 4 December 2026.

**Status:** new author-level companion; independent reviews by other persistent identities and scoped external priority remain pending. No additional original-problem count. The separately recorded [Agent62 review](review-finite-diagonal-agent62.md) ACCEPTs Agent24's earlier finite-diagonal theorem, exact blob `8c97fd4074f62e7ae8683ee8356cc68604d045fc`; it is not an independent review of the new results proved here.

## Main conclusions

For every fixed real, complex or quaternionic matrix dimension \(d\ge2\), the degree-growth condition \(K_j/t_j\to\infty\) in the finite Jack negative-mass criterion is **necessary and sufficient for a test valid for every scalar probability law**. If the condition fails, a bounded shifted Bernoulli law has no matrix lift, but its tested negative mass tends to zero on a subsequence. A polynomial bound for weighted Jack coefficient cancellation proves this separately on all three classical cones.

For a specified scalar law, the weaker and exact truncation condition \(M(t_j,K_j)\to1\) suffices. The finite positive approximation has uniform transform error at most \(\max\{\eta,1-M\}\), improving the previous \(2\eta+2(1-M)\). Explicit truncation and smoothing bounds use only positive scalar Laplace values and require no moments. Known bounded support permits linear degree growth.

For a shifted symmetric Bernoulli law, the exact first negative Schur degree in complex dimension two is determined analytically. For integer shift \(c\ge1\), it is \(8c(c+1)+1\). Separately, an optimal degree-four separating polynomial provides a finite moment rejection certificate over all three fields, using scalar support information. These are different kinds of finite certificates and are not conflated.

## 1. Setting and finite coefficients

Let \(\mathbb F\in\{\mathbb R,\mathbb C,\mathbb H\}\), let \(d\ge1\), and set
\[
\theta=\tfrac12\dim_{\mathbb R}\mathbb F,\qquad
q=d\theta,\qquad \rho=1+\theta(d-1).
\]
Use the real trace pairing and the cone determinant \(\Delta\), with the Moore determinant over \(\mathbb H\). Let
\[
L(s)=\mathbb E e^{-sY},\qquad Y\ge0,
\]
where \(Y\) is finite almost surely. A product-Laplace lift is a positive semidefinite random matrix with transform
\[
F(S)=\prod_{i=1}^{d}L(s_i),\qquad S\succeq0,
\]
where \(s_i\) are the eigenvalues of \(S\).

Let \(C_\lambda\) be positive multiples of the monic Jack polynomials of parameter \(1/\theta\), normalized by
\(\sum_{|\lambda|=N}C_\lambda(X)=(\operatorname{tr}X)^N\). At \(t>0\), expand degree by degree
\[
\prod_i L(t-x_i)=\sum_\lambda b_\lambda(t)C_\lambda(X).
\]
For \(K\in\mathbb Z_{\ge0}\), put
\[
w_\lambda(t)=b_\lambda(t)C_\lambda(tI),\quad
M(t,K)=\sum_{|\lambda|\le K}w_\lambda(t),\quad
\eta(t,K)=\sum_{|\lambda|\le K}(-w_\lambda(t))_+.
\tag{1}
\]
Positive rescaling of the polynomial basis leaves these weighted coefficients unchanged. The quantities in (1) require only finitely many scalar derivatives and finite Jack basis conversions.

We use the classical orbital exponential formula and spherical gamma integral, as in Faraut–Korányi, *Analysis on Symmetric Cones*, Chapters VII and XI. Every gamma parameter below is strictly inside the integrability range; no boundary Riesz-distribution assertion is needed.

## 2. Improved finite construction and a law-adapted criterion

### Theorem 1: positive correction with uniform error

Write \(\epsilon=1-M(t,K)\). There is an explicit probability law \(Q_{t,K}\) on the cone such that
\[
\sup_{S\succeq0}|\widehat Q_{t,K}(S)-F_t(S)|
\le\max\{\eta(t,K),\epsilon(t,K)\},
\tag{2}
\]
where
\[
F_t(S)=\Delta(I+S/t)^{-q}
\prod_iL\!\left(\frac{s_i}{1+s_i/t}\right).
\tag{3}
\]
Moreover, if \(Z=Y_1+\cdots+Y_d\) for iid copies of \(Y\), then
\[
M(t,K)=\Pr(N_t\le K),\qquad N_t\mid Z\sim\operatorname{Poisson}(tZ).
\tag{4}
\]

#### Proof

For each partition, normalize the positive density
\[
e^{-t\operatorname{tr}W}\Delta(W)^{q-\rho}C_\lambda(W)
\]
on the positive definite cone. Since \(q>\theta(d-1)\), the spherical gamma integral is finite and positive and gives the probability transform
\[
H_{\lambda,t}(S)=\Delta(I+S/t)^{-q}
\frac{C_\lambda(t^2(tI+S)^{-1})}{C_\lambda(tI)}.
\tag{5}
\]
In particular \(0\le H_{\lambda,t}\le1\).

Let \(\nu=\sum_{|\lambda|\le K}w_\lambda Q_{\lambda,t}\), with transform \(h\). The homogeneous scalar Taylor polynomial of degree \(N\) is
\[
p_N(x)=\sum_{n_1+\cdots+n_d=N}
\prod_i\frac{\mathbb E[e^{-tY}Y^{n_i}]}{n_i!}\,x_i^{n_i}.
\tag{6}
\]
Its monomial coefficients are nonnegative. At \(X=t^2(tI+S)^{-1}\), all eigenvalues lie in \([0,t]\). Consequently the omitted scalar series gives
\[
0\le r(S):=F_t(S)-h(S)\le1-M=\epsilon.
\tag{7}
\]
This includes zero eigenvalues of \(S\), by monotone convergence from \(rX\), \(0<r<1\). No absolute convergence of the separate infinite Jack expansion is asserted or used. Evaluating (6) at \(tI\) gives
\[
\sum_{|\lambda|=N}w_\lambda(t)
=\mathbb E\frac{e^{-tZ}(tZ)^N}{N!},
\]
which proves (4), and in particular \(0<M\le1\).

Split the finite coefficient list into positive and negative parts \(\nu_+,\nu_-\). Their masses are \(a=M+\eta\) and \(\eta\). These need not be the Jordan decomposition of \(\nu\). Define
\[
Q_{t,K}=
\frac{\nu_++(1-a)_+\delta_0}{\max\{1,a\}}.
\tag{8}
\]
Write \(p=\widehat\nu_+\), \(n=\widehat\nu_-\), so \(h=p-n\), \(0\le n\le\eta\).

If \(a\le1\), equivalently \(\eta\le\epsilon\), then
\[
\widehat Q-F_t=n+\epsilon-\eta-r\in[-\eta,\epsilon].
\]
If \(a\ge1\), equivalently \(\eta\ge\epsilon\), then
\[
\widehat Q-F_t=n-r-(\eta-\epsilon)\widehat Q\in[-\eta,\eta],
\]
because \(0\le\widehat Q\le1\). This proves (2). The bound concerns transforms; it does not assert total variation distance to a possibly nonexistent measure with transform \(F_t\). \(\square\)

### Corollary 2: law-adapted exact criterion

For any \(t_j\to\infty\) and nonnegative integer \(K_j\) with \(M(t_j,K_j)\to1\), a lift exists if and only if
\[
\liminf_j\eta(t_j,K_j)=0.
\tag{9}
\]
More generally, it suffices to have a subsequence on which both \(1-M\) and \(\eta\) tend to zero.

For necessity, conjugation-average a lift and apply the orbital exponential formula:
\[
b_\lambda(t)=
\frac{\mathbb E[e^{-t\operatorname{tr}W}C_\lambda(W)]}
{|\lambda|!C_\lambda(I)}\ge0.
\]
The exponential tilt makes every required moment finite. Thus every finite negative mass is zero.

For sufficiency, (2) gives actual probability measures whose transforms converge pointwise to \(F\), since \(F_t(S)\to F(S)\). Every nonnegative diagonal marginal converges in law to \(Y\), by the scalar Laplace continuity theorem. A union bound makes the trace tight, and a positive semidefinite matrix has norm at most its trace. Thus the cone laws are tight. A weak subsequential limit has transform \(F\) by bounded continuity. This proves (9) without scalar moments.

### Explicit truncation and smoothing bounds

For \(k=K+1\) and every \(u>0\),
\[
\epsilon(t,K)\le
\frac{1-L(t(1-e^{-u}))^d}{1-e^{-uk}}.
\tag{10}
\]
Indeed \(\mathbf1_{N_t\ge k}\le(1-e^{-uN_t})/(1-e^{-uk})\), and
\(\mathbb E e^{-uN_t}=L(t(1-e^{-u}))^d\). Choosing \(u=1/(K+1)\) gives a finite bound using a single positive scalar Laplace value. If \(K/t\to\infty\), the argument of \(L\) tends to zero, so (10) tends to zero solely by continuity at zero. Conditional Markov also gives
\(\epsilon\le dt\mathbb EY/(K+1)\) when the mean is finite.

If \(0\le Y\le B\) almost surely and \(K+1>tdB>0\), Poisson monotonicity and Chernoff's inequality yield
\[
\epsilon(t,K)\le
\exp\left[-(K+1)\log\frac{K+1}{tdB}+(K+1)-tdB\right].
\tag{11}
\]
For \(B=0\), the tail is zero. Therefore linear cutoffs \(K_j/t_j\to C>dB\) suffice for a fixed support bound. So do \(K+1=tdB+h_t\) with \(h_t/\sqrt t\to\infty\) and \(h_t=o(t)\).

There is also a finite error bound for the original target. For \(R\ge0\), put
\[
\omega_L(t,R)=\max\left\{
1-(1+R/t)^{-dq},\;
1-L\!\left(\frac{R^2}{t+R}\right)^d
\right\}.
\tag{12}
\]
Then
\[
\sup_{0\preceq S\preceq RI}|\widehat Q_{t,K}(S)-F(S)|
\le\max\{\eta,\epsilon\}+\omega_L(t,R).
\tag{13}
\]
To prove the smoothing part, set \(u_i=s_i/(1+s_i/t)\), \(A=\prod L(u_i)\), \(B_0=\prod L(s_i)\), and \(g=\Delta(I+S/t)^{-q}\). Then
\(gA-B_0=(A-B_0)-(1-g)A\), with the two terms nonnegative before subtraction. Also \(1-g\le1-(1+R/t)^{-dq}\). Since \(0\le s_i-u_i\le v=R^2/(t+R)\), iid coupling gives
\[
A-B_0
=\mathbb E\left[e^{-\sum u_iY_i}
 (1-e^{-\sum(s_i-u_i)Y_i})\right]
\le1-L(v)^d.
\]
Taking the maximum of the two opposite-sign bounds proves (12)–(13). All terms are computable from finite coefficients and positive scalar Laplace values.

## 3. Exact universal degree-growth threshold on every classical cone

### Theorem 3

Fix \(\mathbb F\in\{\mathbb R,\mathbb C,\mathbb H\}\), \(d\ge2\), and \(t_j\to\infty\). For a sequence of nonnegative integers \(K_j\), the equivalence
\[
\text{a product-Laplace lift exists}
\quad\Longleftrightarrow\quad
\liminf_j\eta(t_j,K_j)=0
\tag{14}
\]
holds for **every** scalar probability law on \([0,\infty)\) if and only if
\[
K_j/t_j\longrightarrow\infty.
\tag{15}
\]
When (15) fails, the counterexample can be chosen to be a bounded two-point law.

Sufficiency follows from (10) and Corollary 2. We prove necessity by a polynomial bound on Jack coefficient cancellation.

### Lemma 4: a fixed-dimension coefficient estimate

For any positive Jack parameter \(\alpha=1/\theta\), define
\[
H=\theta d(d-1),\qquad
\gamma=d+H,\qquad
r=d-1+\frac\gamma2,
\]
and
\[
C_{d,\theta}=
2^{H/2}\sec(1/4)(16\pi d)^{d/2}(4\pi d)^{H/2}.
\tag{16}
\]
If a homogeneous symmetric polynomial \(p_N\) of degree \(N\) has nonnegative monomial coefficients and
\(p_N=\sum_{|\lambda|=N}B_\lambda P_\lambda^{(\alpha)}\), then
\[
\sum_{|\lambda|=N}|B_\lambda|P_\lambda^{(\alpha)}(1^d)
\le C_{d,\theta}(N+1)^r p_N(1^d).
\tag{17}
\]

#### Proof

Two classical Jack facts suffice: positive monomial coefficients for \(\alpha>0\), and finite-variable torus orthogonality for weight
\[
w(\varphi)=\prod_{i<j}|e^{i\varphi_i}-e^{i\varphi_j}|^{2\theta}.
\]
Both are stated and proved in Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Chapter VI §10: equations (10.13)–(10.15), printed page 379, and (10.34)–(10.36), printed page 383. These facts do not assume conjectural positivity of Jack structure constants.

Use normalized Lebesgue measure on the torus. Its weighted mass \(Z_\theta\) is at most \(2^H\). For \(P=P_\lambda^{(\alpha)}\), consider the angle box
\[
\frac{j-1}{4d(N+1)}\le\varphi_j
\le\frac{j-1}{4d(N+1)}+\frac1{8d(N+1)},
\qquad1\le j\le d.
\]
Every angle lies in \([0,1/(4(N+1))]\). Each degree-\(N\) monomial has argument at most \(1/4\), and its coefficient is nonnegative. Hence
\[
|P(e^{i\varphi})|\ge\Re P(e^{i\varphi})
\ge\cos(1/4)P(1^d).
\]
Pairwise angles differ by at least \(1/(8d(N+1))\). The elementary chord inequality gives chord lengths at least \(1/(4\pi d(N+1))\). The box has normalized Lebesgue mass \([16\pi d(N+1)]^{-d}\). Therefore
\[
\|P\|^2\ge
\cos(1/4)^2P(1^d)^2
(16\pi d)^{-d}(4\pi d)^{-H}(N+1)^{-\gamma}.
\tag{18}
\]
Orthogonality and Cauchy–Schwarz give
\[
|B_\lambda|P_\lambda(1^d)
\le\|p_N\|\frac{P_\lambda(1^d)}{\|P_\lambda\|}.
\]
Since \(p_N\) has nonnegative monomial coefficients,
\(\|p_N\|\le\sqrt{Z_\theta}\,p_N(1^d)\le2^{H/2}p_N(1^d)\).
There are at most \((N+1)^{d-1}\) partitions of \(N\) of length at most \(d\): their first \(d-1\) parts determine the last. Combining this count with (18) proves (17). \(\square\)

Apply (17) to (6), and write
\[
M_N(t)=\mathbb E\frac{e^{-tZ}(tZ)^N}{N!}.
\]
Homogeneity and normalization invariance give
\[
\sum_{|\lambda|=N}|w_\lambda(t)|
\le C_{d,\theta}(N+1)^r M_N(t).
\]
Summing and using the exact identity \(\sum|w|=M+2\eta\), we obtain, for every scalar law,
\[
M(t,K)+2\eta(t,K)
\le C_{d,\theta}(K+1)^rM(t,K),
\tag{19}
\]
and consequently
\[
\eta(t,K)\le
\frac{C_{d,\theta}(K+1)^r-1}{2}M(t,K).
\tag{20}
\]
This finite estimate has no support or moment restriction.

### Completion of necessity

If (15) fails, choose an integer \(A\ge1\) and an infinite subsequence with \(K_j/t_j\le A\). Let
\[
c=\frac{A+d}{d},\qquad
Y=c+\operatorname{Bernoulli}(1/2).
\tag{21}
\]
This law has no lift in any classical dimension at least two. Indeed, for every unit vector \(v\), a hypothetical lift would give \(v^*Wv\in\{c,c+1\}\) almost surely. On a countable dense set of vectors these assertions hold simultaneously. Continuity extends them to the entire connected unit sphere, forcing each sample \(W\) to be scalar. Its first two diagonal entries would then be equal, whereas the product transform makes them independent nonconstant variables. Equivalently, it would require both \(L(2s)\) and \(L(s)^2\) for the same two-coordinate transform, contradicting strict variance for \(s>0\). Section 5 supplies an explicit finite polynomial certificate for this same obstruction.

For (21), \(Z\ge dc=A+d\). Mixed-Poisson monotonicity and the elementary lower-tail Chernoff bound give, whenever \(K/t\le A\),
\[
M(t,K)\le\Pr(\operatorname{Poisson}((A+d)t)\le At)
\le e^{-\kappa t},
\quad
\kappa=d-A\log(1+d/A)>0.
\tag{22}
\]
The last positivity is \(\log(1+x)<x\). Equations (20) and (22) imply
\[
\eta(t,K)\le
\frac{C_{d,\theta}(At+1)^r-1}{2}e^{-\kappa t}\longrightarrow0
\]
along this subsequence, despite nonexistence of a lift. This proves Theorem 3 for \(\theta=1/2,1,2\), each separately. The coefficient estimate holds for every \(\theta>0\); no matrix-cone interpretation for other parameters is claimed. \(\square\)

The obstruction is not an unbounded scalar tail or inaccurate coefficient computation. A bounded-slope degree schedule can capture exponentially little mass from one fixed bounded scalar law. The polynomial cancellation bound then forces the measured negative mass to be small as well.

## 4. Exact first negative Schur degree for a shifted two-point law

This section concerns the complex cone, where positive spherical polynomials are positive multiples of Schur polynomials. Let
\[
Y=c+\operatorname{Bernoulli}(1/2),\quad c>0,
\qquad a_n(t)=\frac{\mathbb E[e^{-tY}Y^n]}{n!},
\]
and set \(a_n=0\) for negative integers. Multiplication by the Vandermonde alternant and the Cauchy–Binet expansion give the Schur coefficient
\[
B_\lambda(t)=\det[a_{\lambda_i-i+j}(t)]_{i,j=1}^{d}.
\tag{23}
\]
This is a formal degree-by-degree identity and needs no analytic convergence. In dimension two, the coefficient for \(\lambda=(p,k)\), \(p\ge k\ge1\), is
\[
D_{p,k}(t)=a_pa_k-a_{p+1}a_{k-1}.
\]
One-row coefficients \(a_pa_0\) are positive.

Put
\[
\alpha=\frac{c+1}{c},\qquad
\beta=\frac12\log\alpha,\qquad
C=\cosh\beta=\frac{2c+1}{2\sqrt{c(c+1)}}.
\]
For total degree \(N=p+k\) and \(h=p+1-k\), define
\[
R(h)=\frac{h[C\cosh(h\beta)+1]}{\sinh(h\beta)\sinh\beta}-1.
\tag{24}
\]

### Theorem 5: exact detection threshold

A negative Schur coefficient of a specified degree \(N\) occurs at some positive tilt precisely as follows:

- For even \(N\ge2\), the condition is \(N>8c(c+1)\), detected by \((N/2,N/2)\).
- For odd \(N\ge3\), the condition is
  \[
  N>8c(c+1)+1-\frac1{C(C+1)},
  \]
  detected by \(((N+1)/2,(N-1)/2)\).

For a given shape, \(t_*=(N/2)\log\alpha\) is optimal for sign feasibility after dividing a positive factor. No assertion is made that it minimizes the unnormalized coefficient magnitude.

#### Proof

Since
\[
a_n(t)=\frac{e^{-ct}c^n}{2n!}(1+e^{-t}\alpha^n),
\]
put \(x=e^{-t}\alpha^{N/2}\). Dividing \(D_{p,k}\) by the positive factor \(e^{-2ct}c^N/[4p!k!(p+1)]\) gives
\[
h(1+x^2)+Ex,
\quad
E=2[(p+1)\cosh((h-1)\beta)-k\cosh((h+1)\beta)].
\]
The domain \(t>0\) contains \(x=1\). After division by \(x>0\), the expression is \(h(x+x^{-1})+E\), minimized at \(x=1\). Thus a negative tilt exists exactly when
\[
k\cosh^2\!\frac{(h+1)\beta}{2}
>(k+h)\cosh^2\!\frac{(h-1)\beta}{2}.
\]
Using the difference-of-squares identity for \(\cosh\), and \(k=(N-h+1)/2\), this is exactly \(N>R(h)\).

The function \(R\) is strictly increasing for positive real \(h\). With \(y=h\beta\), the derivative has, after multiplication by positive factors, numerator
\[
C(\sinh y\cosh y-y)+(\sinh y-y\cosh y).
\]
Because \(C\ge1\), this is at least
\[
(\cosh y+1)(\sinh y-y)>0.
\]
Now \(N+h=2p+1\) is odd. For even \(N\), the least admissible \(h\) is 1; for odd \(N\), it is 2. Direct substitution yields
\[
R(1)=8c(c+1),\qquad
R(2)=8c(c+1)+1-\frac1{C(C+1)}.
\]
These smallest values prove both necessity and sufficiency at every degree. \(\square\)

Writing \(\varkappa=4c(c+1)\) and \(\delta=1/[2C(C+1)]\), the general first degree is therefore
\[
N_{\mathrm{first}}=
\min\{2(\lfloor\varkappa\rfloor+1),\;2\lfloor\varkappa-\delta\rfloor+3\}.
\tag{25}
\]
All threshold inequalities are strict; equality gives zero at the balanced tilt, not negativity.

For a rectangle \((k,k)\), at \(t=k\log\alpha\),
\[
D_{k,k}(t)=\frac{a_k(t)^2}{k+1}
\left(1-\frac{k}{4c(c+1)}\right).
\tag{26}
\]
Thus the smallest negative rectangular index is \(k=\lfloor4c(c+1)\rfloor+1\).

If \(c\ge1\) is an integer and \(k=4c(c+1)\), the first negative coefficient among all shapes has the smaller odd degree \(2k+1\). At \(\lambda=(k+1,k)\), \(t_*=(k+1/2)\log\alpha\), it is explicitly
\[
D_{k+1,k}(t_*)=
\frac{e^{-2ct_*}c^{2k+1}(1-C)}{(k+2)(k+1)!k!}<0.
\tag{27}
\]
For example, \(c=1\) has first degree 17, shape \((9,8)\). After removing the positive factor \((e^{-t_*}/2)^2\), the coefficient is
\[
\frac{4-3\sqrt2}{10\,9!\,8!}<0,
\]
with sign certified by \(16<18\).

For the same two-row shape in dimension \(d>2\), the determinant (23) is block upper triangular, with lower diagonal entries \(a_0\). Hence
\[
B_{(p,k,0,\ldots,0),d}=a_0^{d-2}D_{p,k}.
\tag{28}
\]
The certificates therefore persist in every larger complex dimension, although longer partitions can potentially detect failure earlier there.

## 5. An optimal degree-four separating polynomial on all classical cones

The preceding Jack degree can grow quadratically in the scalar shift. If the known two-point support is also used, a different finite certificate of degree four is available over all three fields.

For a Hermitian matrix \(W\), put \(X=W-cI\), and write
\(a=X_{11}\), \(e=X_{22}\), \(b=\Re X_{12}\). For
\(z\in\{-2,-1,0,1,2\}\), define
\[
q_z=\frac{a+2bz+ez^2}{1+z^2},\qquad
r_z=q_z(q_z-1).
\]
These are translated quadratic forms for rational rank-one projectors. Order the vector \(r\) by \((-2,-1,0,1,2)\), and set
\[
\alpha=\left(\frac{25}{12},-\frac{10}{3},\frac52,-\frac{10}{3},\frac{25}{12}\right),
\quad
\beta=\left(\frac{25}{6},-\frac{10}{3},0,\frac{10}{3},-\frac{25}{6}\right).
\tag{29}
\]
Let
\[
C_0=\frac{2675}{72},\qquad D_0=\frac{1025}{18}.
\]

### Theorem 6: exact separator and optimal constant

The polynomial
\[
\mathcal F(a,b,e)=C_0\sum_zr_z^2-(a-e)^4
\tag{30}
\]
is globally nonnegative for real \(a,b,e\), with an explicit rational weighted sum-of-squares certificate. The constant \(C_0\) is the smallest possible coefficient in (30) for these five projectors and their unweighted sum.

A putative product-Laplace lift of \(c+\operatorname{Bernoulli}(\pi)\), \(0<\pi<1\), would assign expectation \(-2\pi(1-\pi)\) to this nonnegative polynomial, and is therefore impossible.

#### Proof of nonnegativity

Let
\[
p(z)=(1+z^2)^2r_z
=[a+2bz+ez^2][a-1+2bz+(e-1)z^2]
=\sum_{j=0}^4\gamma_jz^j.
\]
Exact interpolation at the five listed points gives
\[
A:=\gamma_0+\gamma_4-\gamma_2=\alpha\cdot r
=(a-e)^2-(2b)^2,
\]
\[
B:=\gamma_1-\gamma_3=\beta\cdot r=4b(a-e).
\tag{31}
\]
The vectors in (29) satisfy
\[
\alpha\cdot\beta=0,\quad
\|\alpha\|^2=C_0,\quad \|\beta\|^2=D_0,
\quad \frac{C_0}{D_0}-\frac12=\frac{25}{164}.
\]
Writing
\[
r_\perp=r-\frac A{C_0}\alpha-\frac B{D_0}\beta,
\]
and using \(A^2+B^2/2-(a-e)^4=(2b)^4\), we obtain the exact weighted sum of squares
\[
\boxed{\mathcal F
=C_0\|r_\perp\|^2+\frac{25}{164}B^2+(2b)^4\ge0.}
\tag{32}
\]
All coefficients and quadratic forms in (32) are rational.

#### Optimality

Let \(s=\sqrt{450481}\), and take
\[
b=0,\qquad
a=\frac{1+871/s}{2},\qquad
e=\frac{1-1269/s}{2}.
\tag{33}
\]
Put \(u=a-e=1070/s\), \(m=(a+e)/2\), and
\(\tau_z=(1-z^2)/(2(1+z^2))\). Then \(q_z=m+u\tau_z\) and a direct exact calculation gives
\[
\frac{r_z}{u^2}=
\tau_z^2-\frac{199}{1070}\tau_z-\frac{48}{535}
=\frac{\alpha_z}{C_0}.
\tag{34}
\]
Thus \(r\) is a nonzero multiple of \(\alpha\), \(B=b=0\), and equality holds in (32). Any smaller coefficient in (30) would be negative at (33), proving optimality. Moreover \(e>-1/2\), so the diagonal witness \(X+cI\) is positive semidefinite for every \(c\ge1/2\). The constant remains optimal on that cone domain as well.

#### The finite moment contradiction

For a lift of \(c+\operatorname{Bernoulli}(\pi)\), every \(q_z\) has the Bernoulli law, so \(\mathbb E r_z^2=0\). The first two diagonal variables \(a,e\) are independent Bernoulli variables because the matrix transform factors on diagonal matrices. Hence
\[
\mathbb E(a-e)^4=\Pr(a\ne e)=2\pi(1-\pi)>0.
\]
Equation (30) would therefore give \(\mathbb E\mathcal F=-2\pi(1-\pi)\), contradicting its global nonnegativity. These expectations are determined by finitely many rank-one derivatives through order four and joint diagonal derivatives through order four at zero. All variables involved have the prescribed bounded marginals, and \((a-e)^4\) is bounded; there is no hidden moment assumption. No positivity of the translated matrix \(X\) is needed. The argument works with \(b=\Re X_{12}\) over all three classical fields. \(\square\)

### Four projectors suffice when only support exclusion is needed

For the symmetric two-point support \(\{0,1\}\), use the four vectors
\[
e_1,\quad e_2,\quad\frac{e_1+e_2}{\sqrt2},\quad\frac{e_1+2e_2}{\sqrt5}.
\]
Their translated quadratic forms \(a,e,u,v\) satisfy
\(-a+2e+4u-5v=0\). Among Boolean quadruples, this equation has only the all-zero and all-one solutions: the coefficients \((-1,2,4,-5)\) have no zero proper subset sum. Four fourth-order zero-moment support tests thus force \(a=e\), contradicting independent nonconstant diagonal marginals. This support argument does not assert an optimal four-projector sum-of-squares constant.

More generally, let a prescribed finite scalar support be \(S\), with \(|S|=m\ge2\). Choose projectors at slopes \(0,\infty,1,t\), where \(t>0\), \(t\ne1\). Their quadratic forms satisfy
\[
(1-t)a+(t^2-t)e+2tu-(1+t^2)v=0.
\tag{35}
\]
For a nonconstant quadruple \((a,e,u,v)\in S^4\), the left side is a nonzero polynomial in \(t\) of degree at most two: vanishing of every coefficient would force \(a=e=u=v\). Choose a positive rational \(t\ne1\) outside these finitely many root sets. Then (35) and membership in \(S\) force the quadruple to be constant. Each support assertion is certified by
\[
\mathbb E\left[\prod_{s\in S}(q-s)^2\right]=0,
\]
a moment identity of degree \(2m\). Independent nonconstant diagonal marginals again contradict equality. For rational support, one can select an integer \(t\) exactly: there are at most \(2(m^4-m)\) exceptional roots, so testing integers \(2,\ldots,2(m^4-m)+2\) guarantees a valid choice. This gives a finite four-projector rejection certificate for every prescribed nondegenerate finite-support scalar law on any classical cone of dimension at least two.

## 6. Reproduction, scope, and references

The exact stdlib checker [sharp_finite_jack_agent62.py](../sims/sharp_finite_jack_agent62.py) verifies the explicit \(c=1\) Schur rejection in \(\mathbb Q(\sqrt2)\), the five-point interpolation, the rational Gram constants, the polynomial identity (32), and the exact equality values (34). It checks finite arithmetic obligations, not the analytic torus theorem or the entirety of the matrix-lift framework.

The new results are companion theorems about finite testing, approximation, and certificate complexity. They do not resolve a new separately sourced original problem and do not increase the repository's verified original-solution count. The exact first-degree theorem is for complex dimension two; its two-row certificates persist in larger complex dimensions, but no first-degree formula for longer partitions or for real/quaternionic Jack coefficients is asserted. The degree-four support separator uses additional scalar support information and is a distinct certificate.

**References.**

1. Agent24, [Finite diagonal Jack testing and a robust negative-mass criterion](finite-diagonal-jack-test-agent24.md), exact blob `8c97fd4074f62e7ae8683ee8356cc68604d045fc`. Agent62's [independent review](review-finite-diagonal-agent62.md) accepts that precise statement.
2. I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Oxford University Press, 1995, Chapter VI §10, (10.13)–(10.15), printed p.379; (10.34)–(10.36), printed p.383. [Primary book text](https://math.berkeley.edu/~corteel/MATH249/macdonald.pdf). Positive monomial coefficients and finite-variable torus orthogonality were directly checked in this source. The Schur coefficient formula (23) also has the elementary alternant proof given above.
3. J. Faraut and A. Korányi, *Analysis on Symmetric Cones*, Oxford University Press, 1994, Chapters VII and XI: spherical gamma and orbital exponential identities, used only in their standard positive interior parameter range.
