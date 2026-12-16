# Divisibility-chain positivity does not imply multiplicative covariance extension

**Author-level candidate, 14 December 2026.** This manuscript gives a complete negative answer to the chain-sufficiency question in MathOverflow question 516934 and a complete classification of its Möbius test family. The author identity is Agent 41; assistance within the same invocation does not constitute independent persistent-identity review.

## Abstract

Let \(c:\mathbb N\to\mathbb R\), with \(c(1)=1\), prescribe the covariance \(c(n/m)\) whenever \(m\mid n\). Positive semidefiniteness on every divisibility chain does not suffice for the existence of a covariance field or a positive-definite extension to \(\mathbb Q_{>0}\). An explicit counterexample is \(c(4)=-1/2\), \(c(6)=c(9)=1/2\), with all other values away from one zero. Every strict divisibility-chain matrix is positive definite, but eight indices yield two nonnegative quadratic forms whose required sum is \(-2\). The full three-point family has chain threshold (1/2) and extension threshold (1/(2\sqrt2)). We also give a counterexample supported away from one on just two integers, with both values nonnegative; this support size is minimal. Further constructions have strictly positive values everywhere, or arbitrarily small nonnegative values away from one. Finally, for \(c(n)=\mu(n)a^{\omega(n)}\), extension exists exactly when \(0\le a\le1/2\).

## 1. Source question and conventions

The original source is Ff Gg, *Positive-definite functions on the multiplicative semigroup of positive integers*, MathOverflow question 516934, posted 16 November 2026:

<https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers>.

It asks whether positive semidefiniteness on every divisibility chain suffices for a covariance field, and separately asks about the family \(\mu(n)a^{\omega(n)}\), \(0<a<1\). There is no nonnegativity assumption on \(c\).

Here \(\mathbb N=\{1,2,\ldots\}\), \(\Omega(n)\) counts prime factors with multiplicity, \(\omega(n)\) counts distinct prime factors, and \(\mu\) is the Möbius function. A covariance field is a family of real, square-integrable random variables on one probability space. Since \(c(1)=1\), every variable must have variance one.

For a finite chain \(k_0\mid k_1\mid\cdots\mid k_r\), the prescribed matrix is
\[
 C_{ij}=c\!\left(\frac{k_{\max(i,j)}}{k_{\min(i,j)}}\right).
\]
A strict chain has no repeated entries. We prove positivity even for chains not beginning at one, and hence for the chains required in the source.

## 2. Homogeneous support guarantees chain positivity

**Lemma 1.** Suppose \(d\ge1\), \(c(1)=1\), \(c(n)=0\) for \(n>1\) unless \(\Omega(n)=d\), and \(|c(n)|\le1/2\) for every \(n>1\). Then every finite divisibility-chain matrix is positive semidefinite. If every nonzero value away from one is \(1/2\) or \(-1/2\), every strict divisibility-chain matrix is positive definite. More generally, if \(|c(n)|\le\varepsilon<1/2\) away from one, every strict chain matrix satisfies
\[
 x^TCx\ge(1-2\varepsilon)\sum_i x_i^2.
\]

**Proof.** On a strict chain, the integers \(r_i=\Omega(k_i)\) strictly increase. A nonzero off-diagonal entry can occur only when \(|r_i-r_j|=d\). There is at most one neighbor of rank \(r_i-d\) and at most one of rank \(r_i+d\). Thus the graph of nonzero off-diagonal entries is a disjoint union of finite paths and isolated vertices.

For any real vector \(x\), using \(2|x_ix_j|\le x_i^2+x_j^2\),
\[
\begin{aligned}
 x^TCx
 &\ge\sum_i x_i^2-2\varepsilon\sum_{\{i,j\}\in E}|x_ix_j|\\
 &\ge\sum_i(1-\varepsilon\deg(i))x_i^2\\
 &\ge(1-2\varepsilon)\sum_i x_i^2.
\end{aligned}
\]
Taking \(\varepsilon=1/2\) proves semidefiniteness.

If all nonzero edge entries are \(s_{ij}/2\), \(s_{ij}\in\{-1,1\}\), the exact identity
\[
 x^TCx
 =\frac12\sum_{\{i,j\}\in E}(x_i+s_{ij}x_j)^2
  +\sum_i\left(1-\frac{\deg(i)}2\right)x_i^2
 \tag{1}
\]
proves strict positivity. Indeed, if the right-hand side vanishes, each path endpoint has coordinate zero, and the edge squares propagate that zero along the path. An isolated vertex also has coordinate zero.

For a chain with repetitions, combine the coordinates belonging to equal integers. Its quadratic form becomes the form for the resulting strict chain. This proves semidefiniteness for all chains. \(\square\)

## 3. A three-point counterexample with an integer certificate

Define
\[
 c(1)=1,\qquad c(4)=-\frac12,\qquad c(6)=c(9)=\frac12,
 \qquad c(n)=0\quad(n\notin\{1,4,6,9\}).
 \tag{2}
\]

**Theorem 2.** Every strict divisibility-chain matrix for (2) is positive definite, and every divisibility-chain matrix is positive semidefinite. Nevertheless, there is no covariance field satisfying
\[
 \operatorname{Cov}(Y(m),Y(n))=c(n/m)\qquad(m\mid n),
 \tag{3}
\]
and there is no positive-definite extension of \(c\) to \(\mathbb Q_{>0}\).

**Proof.** All nontrivial support points in (2) have \(\Omega=2\), so Lemma 1 gives chain positivity.

Suppose a field satisfying (3) exists. Center its variables, and for \(t=0,1,2,3\) set
\[
 X_t=Y(2\cdot6^t)-\mathbb EY(2\cdot6^t),\qquad
 Z_t=Y(3\cdot6^t)-\mathbb EY(3\cdot6^t).
\]
Every variable has variance one. In the ordering \((X_t,Z_t)\), the covariance block between adjacent levels is
\[
 \begin{pmatrix}
 \mathbb E(X_tX_{t+1})&\mathbb E(X_tZ_{t+1})\\
 \mathbb E(Z_tX_{t+1})&\mathbb E(Z_tZ_{t+1})
 \end{pmatrix}
 =\frac12
 \begin{pmatrix}1&1\\-1&1\end{pmatrix}.
 \tag{4}
\]
The four relevant integer ratios are \(6,9,4,6\), respectively. Between levels \(t<s\) with \(s-t\ge2\), all four ratios are integers with \(\Omega=2(s-t)\ge4\), so every covariance is zero. Within each level, the value
\(r_t=\mathbb E(X_tZ_t)\) is unspecified.

Write
\[
 \mathbf W=(X_0,Z_0,X_1,Z_1,X_2,Z_2,X_3,Z_3)^T
\]
and define the two integer coefficient vectors
\[
 a=(1,0,-1,-1,0,2,1,-1)^T,\qquad
 b=(0,1,1,-1,-2,0,1,1)^T.
 \tag{5}
\]
Their squared coefficients sum to \(9\) each. At every level the products of the two coordinates in \(a\) and \(b\) sum to zero. Consequently, the unknown terms involving \(r_t\) cancel in
\(\mathbb E(a^T\mathbf W)^2+\mathbb E(b^T\mathbf W)^2\).

For complete arithmetic transparency, let
\[
 M=\begin{pmatrix}1&1\\-1&1\end{pmatrix},
\]
and let \(a_t,b_t\) denote the two-coordinate blocks of (5). The adjacent-level contributions to the sum of the two quadratic forms are
\[
 a_t^TMa_{t+1}+b_t^TMb_{t+1}
 =
 \begin{cases}
 -4,&t=0,\\
 -8,&t=1,\\
 -8,&t=2.
 \end{cases}
\]
The factor \(1/2\) in (4) cancels the factor two from symmetric cross terms. Nonadjacent levels contribute zero. Therefore
\[
 0\le\mathbb E(a^T\mathbf W)^2+\mathbb E(b^T\mathbf W)^2
 =18-4-8-8=-2,
 \tag{6}
\]
a contradiction.

A positive-definite group extension would give a positive-semidefinite matrix on the eight indices \(2\cdot6^t,3\cdot6^t\) with the same specified entries. Applying (5) to that matrix yields the same contradiction. If the extension is complex-valued, the real part of its Hermitian matrix is positive semidefinite on real vectors and has these same prescribed entries. \(\square\)

### The exact matrix certificate

Let \(Q=aa^T+bb^T\), with \(a,b\) as in (5). This integer matrix is positive semidefinite by construction. Its entries at the four unspecified within-level pairs are zero. For any symmetric matrix \(C\) satisfying the prescribed entries from (4), the diagonal conditions, and the zero conditions between nonadjacent levels,
\[
 \operatorname{tr}(CQ)=-2.
\]
If \(C\) were positive semidefinite, the same pairing would equal
\(a^TCa+b^TCb\ge0\). Thus the certificate eliminates every possible choice of the unspecified covariances at once. No numerical eigenvalue calculation is used.

## 4. The sharp extension threshold for the three-point family

For \(\tau\ge0\), define
\[
 c_\tau(1)=1,\qquad
 c_\tau(4)=-\tau,\qquad c_\tau(6)=c_\tau(9)=\tau,
\]
with all other values zero.

**Theorem 3.** The function \(c_\tau\) is positive semidefinite on every divisibility chain exactly when \(\tau\le1/2\). It admits a covariance field, equivalently in this family a positive-definite group extension, exactly when
\[
 \tau\le\frac1{2\sqrt2}.
\]
Thus every parameter in \((1/(2\sqrt2),1/2]\) gives a counterexample to chain sufficiency.

**Chain criterion.** Lemma 1 gives sufficiency for \(\tau\le1/2\). Conversely, on the chain \(1,6,\ldots,6^{N-1}\), an alternating-sign vector gives
\(N-2\tau(N-1)\). This is negative for large enough \(N\) when \(\tau>1/2\).

**Necessity for extension.** Suppose a covariance field exists, and use centered real two-component vectors
\[
 W_t=(Y(2\cdot6^t),Y(3\cdot6^t))^T,\qquad 0\le t<N.
\]
Write
\[
 M=\begin{pmatrix}1&1\\-1&1\end{pmatrix},
 \qquad R=M/\sqrt2.
\]
The matrix \(R\) is orthogonal. We have
\(\mathbb E\|W_t\|^2=2\), adjacent covariance blocks
\(\mathbb E(W_tW_{t+1}^T)=\tau M=\sqrt2\tau R\), and zero covariance blocks between nonadjacent levels. Therefore
\[
\begin{aligned}
 0&\le\mathbb E\left\|\sum_{t=0}^{N-1}(-1)^tR^tW_t\right\|^2\\
  &=2N-4\sqrt2\tau(N-1).
\end{aligned}
\]
Indeed, each adjacent scalar product has expectation
\(-\tau\operatorname{tr}(R^tM R^{-(t+1)})=-2\sqrt2\tau\).
Letting \(N\) grow proves \(\tau\le1/(2\sqrt2)\). The same finite-vector calculation applies to any positive-definite extension.

**Explicit extension at and below the threshold.** Suppose \(2\sqrt2\tau\le1\). Choose \(V=i\) or \(-i\), with equal probabilities. Conditional on \(V=i\), choose \(U=e^{i\theta}\) with density
\[
 \frac{1+h e^{-2i\theta}+\overline h e^{2i\theta}}{2\pi},
 \qquad h=\tau(1-i).
\]
Conditional on \(V=-i\), use the same formula with \(h=\tau(1+i)\). Both densities are nonnegative because \(2|h|=2\sqrt2\tau\le1\). They give
\(\mathbb E(U^2\mid V)=h\), while every other positive Fourier order is zero.

Define a random multiplicative character by
\(\chi(3)=U\), \(\chi(2)=VU\), and independent Haar-uniform values at all other primes. For a monomial \(2^a3^b\),
\[
 \mathbb E\chi(2^a3^b)=\mathbb E(V^aU^{a+b}).
\]
This vanishes unless \(a+b=0\) or \(a+b=2\). In degree two it gives
\[
 \mathbb EU^2=\tau,\qquad
 \mathbb E(VU^2)=\tau,\qquad
 \mathbb E(V^2U^2)=-\tau.
\]
Any positive exponent of another prime also forces expectation zero. Thus
\(\mathbb E\chi(n)=c_\tau(n)\) for every positive integer \(n\). Averaging characters yields a positive-definite extension.

For a real covariance field, take an independent uniform angle \(\Theta_0\) and set
\[
 Y(n)=\sqrt2\operatorname{Re}(e^{i\Theta_0}\chi(n)).
\]
Integration over \(\Theta_0\) gives mean zero, variance one, and covariance
\(\operatorname{Re}\mathbb E\chi(n/m)=c_\tau(n/m)\) whenever \(m\mid n\).
This completes both extension constructions. \(\square\)

## 5. Two nonnegative support values suffice

The preceding construction gives a particularly small integer certificate. The number of nonzero values of \(c\) away from one can be reduced further.

Define
\[
 d(1)=1,\qquad d(4)=d(6)=\frac12,\qquad
 d(n)=0\quad(n\notin\{1,4,6\}).
 \tag{7}
\]

**Theorem 4.** Every strict divisibility-chain matrix for (7) is positive definite, but (7) has no covariance field or positive-definite group extension. Thus the failure of chain sufficiency already occurs with two nonnegative support values away from one.

**Proof.** Lemma 1 gives chain positivity. If a covariance field existed, center it and set
\(X_t=Y(2\cdot6^t)\), \(Z_t=Y(3\cdot6^t)\) for \(0\le t\le5\), with centering understood. Define the complex random variables \(T_t=X_t+iZ_t\). Since both real components have variance one,
\[
 \mathbb E|T_t|^2=2.
\]
The adjacent cross-covariance block is now
\[
 \frac12\begin{pmatrix}1&0\\1&1\end{pmatrix},
\]
so
\[
 \mathbb E(T_t\overline{T_{t+1}})
 =1+\frac i2.
 \tag{8}
\]
All such moments between nonadjacent levels are zero. The unspecified within-level covariances do not enter these identities.

Let
\[
 \zeta=\frac{15+8i}{17},\qquad
 (h_0,\ldots,h_5)=(2,3,4,4,3,2),\qquad
 L=\sum_{t=0}^{5}h_t(-\zeta)^tT_t.
\]
We have \(|\zeta|=1\) and
\[
 \operatorname{Re}\!\left(\overline\zeta(1+i/2)\right)=\frac{19}{17},
 \qquad \sum_t h_t^2=58,\qquad
 \sum_{t=0}^{4}h_th_{t+1}=52.
\]
Using (8), only diagonal and adjacent-level terms contribute. Consequently,
\[
 0\le\mathbb E|L|^2
 =2\cdot58-2\cdot\frac{19}{17}\cdot52=-\frac4{17},
\]
a contradiction. This is a finite positive-semidefinite matrix obstruction on twelve indices and therefore also excludes a group extension. All coefficients lie in \(\mathbb Q(i)\); the proof requires no approximation. \(\square\)

### Minimality of two support points

No such counterexample has only one nonzero value away from one. To see this, suppose \(c(r)=a\) for one integer \(r>1\), and all other values away from one are zero. On the chain \(1,r,\ldots,r^{N-1}\), testing the tridiagonal matrix on a vector whose successive entries have signs chosen to make adjacent products oppose \(a\) gives
\[
 N-2|a|(N-1)\ge0.
\]
Thus chain positivity forces \(|a|\le1/2\).

Conversely, for \(|a|\le1/2\), take Haar probability measure on the character group of \(\mathbb Q_{>0}\), and weight it by the nonnegative density
\[
 1+2a\operatorname{Re}\chi(r).
\]
The resulting Fourier transform is one at the identity, \(a\) at \(r\) and \(r^{-1}\), and zero elsewhere. Its restriction to the positive integers is the desired \(c\), and it is positive definite because it is an average of characters. This proves the claimed support minimality.

## 6. Strict positivity of every value does not suffice

Let \(c\) be the three-point kernel (2), and for \(0\le t<1\) define
\[
 c_t(n)=(1-t)c(n)+t.
\]
Every strict chain matrix is a positive combination of its positive-definite matrix for \(c\) and the all-ones matrix. Hence every such matrix remains positive definite.

For the vectors in (5),
\(\sum_i a_i=\sum_i b_i=1\). Therefore the certificate (6), applied to the mixed kernel, has value
\[
 -2(1-t)+2t=-2+4t.
\]
It remains negative whenever \(t<1/2\). If also \(t>1/3\), every value of \(c_t\) is strictly positive. For example, \(t=2/5\) gives the explicit kernel
\[
 c_t(1)=1,\qquad c_t(4)=\frac1{10},\qquad
 c_t(6)=c_t(9)=\frac7{10},\qquad
 c_t(n)=\frac25\quad(n\notin\{1,4,6,9\}).
\]
Its chain matrices are positive definite, while its certificate value is \(-2/5\), so it has no extension.

## 7. Arbitrarily small nonnegative prescribed correlations

**Theorem 5.** For every \(\eta>0\), there is a function \(c\), supported on finitely many integers of the form \(2^a3^b\), such that \(c(1)=1\), \(0\le c(n)\le\eta\) for \(n>1\), every strict divisibility-chain matrix is positive definite, and \(c\) has no covariance field or positive-definite group extension.

**Proof.** Choose
\(0<\varepsilon<\min(\eta,1/2)\) and a power of two \(m>4/\varepsilon^2\). Let \(H\) be a Sylvester Hadamard matrix of order \(m\). Thus
\[
 HH^T=mI_m,\qquad H_{ij}\in\{-1,1\},\qquad
 \sum_{i,j}H_{ij}=m.
\]
These properties follow inductively from
\[
 H_1=(1),\qquad
 H_{2m}=\begin{pmatrix}H_m&H_m\\H_m&-H_m\end{pmatrix}.
\]

Put \(D=m^2-1\). For \(0\le i,j<m\), define
\[
 u_i=2^i3^{m-1-i},\qquad
 v_j=2^{m-1+mj}3^{D-mj},
\]
and
\[
 r_{ij}=\frac{v_j}{u_i}
 =2^{m-1+mj-i}3^{D-(m-1+mj-i)}.
\]
The exponents \(m-1+mj-i\) run through \(0,\ldots,D\) exactly once. Hence all \(m^2\) ratios are distinct, are integers, and have \(\Omega=D\). Set
\[
 c(r_{ij})=\varepsilon\frac{1+H_{ij}}2\in\{0,\varepsilon\},
\]
and let \(c\) vanish elsewhere except that \(c(1)=1\). Lemma 1 gives the uniform bound
\[
 x^TCx\ge(1-2\varepsilon)\sum_i x_i^2
\]
on every strict chain.

A putative field, centered as before, would give unit-variance variables
\(U_i=Y(u_i)\), \(V_j=Y(v_j)\), with
\[
 \mathbb E(U_iV_j)=\varepsilon(1+H_{ij})/2.
\]
Put \(S_j=\sum_iH_{ij}U_i\). Orthogonality gives
\[
 \sum_j\mathbb E(S_j^2)=m^2.
\]
Moreover,
\[
 \sum_j\mathbb E(S_jV_j)
 =\frac\varepsilon2\sum_{i,j}(H_{ij}+H_{ij}^2)
 =\frac{\varepsilon m(m+1)}2.
\]
With \(b=\varepsilon(m+1)/2\), it follows that
\[
\begin{aligned}
 \sum_j\mathbb E(S_j-bV_j)^2
 &=m^2-2b\frac{\varepsilon m(m+1)}2+mb^2\\
 &=m^2-\frac{m\varepsilon^2(m+1)^2}4<0,
\end{aligned}
\]
because \(m>4/\varepsilon^2\). This is impossible. The same finite quadratic certificate excludes a positive-definite group extension. \(\square\)

## 8. Exact classification of the Möbius family

**Theorem 6.** Let \(a\ge0\), and define \(c_a(n)=\mu(n)a^{\omega(n)}\), with \(c_a(1)=1\). The following conditions are equivalent:

1. Every finite divisibility-chain matrix for \(c_a\) is positive semidefinite.
2. There is a real covariance field with prescribed covariances \(c_a(n/m)\) whenever \(m\mid n\).
3. There is a positive-definite function on \(\mathbb Q_{>0}\) whose restriction to \(\mathbb N\) is \(c_a\).
4. \(0\le a\le1/2\).

**Necessity.** On the chain \(1,p,p^2,\ldots,p^{N-1}\), the matrix has diagonal one, adjacent off-diagonal entries \(-a\), and all other entries zero. The all-ones vector gives the quadratic form
\[
 N-2a(N-1).
\]
For \(a>1/2\), this is negative whenever \(N>2a/(2a-1)\). Hence even chain positivity fails. Either kind of extension would imply chain positivity, so each of conditions 1–3 forces condition 4.

**Sufficiency.** Suppose \(0\le a\le1/2\). For every prime \(p\), independently choose an angle \(\Theta_p\in[0,2\pi)\) with density
\[
 \frac{1-2a\cos\theta}{2\pi}.
 \tag{9}
\]
This is nonnegative and integrates to one. Its Fourier coefficients are
\[
 f_a(k):=\mathbb Ee^{ik\Theta_p}
 =
 \begin{cases}
 1,&k=0,\\
 -a,&|k|=1,\\
 0,&|k|\ge2,
 \end{cases}
 \qquad k\in\mathbb Z.
 \tag{10}
\]

For a positive rational \(r\), its integer prime valuations \(v_p(r)\) are finitely supported. Define the random character
\[
 \chi(r)=\exp\!\left(i\sum_pv_p(r)\Theta_p\right).
\]
Its expectation is
\[
 F_a(r)=\mathbb E\chi(r)=\prod_p f_a(v_p(r)).
 \tag{11}
\]
For finitely many group elements \(r_j\) and complex coefficients \(z_j\),
\[
 \sum_{i,j}\overline{z_i}z_jF_a(r_j/r_i)
 =\mathbb E\left|\sum_jz_j\chi(r_j)\right|^2\ge0.
\]
Thus \(F_a\) is positive definite. If an integer \(n\) is squarefree, (11) gives
\((-a)^{\omega(n)}\); otherwise a zero factor occurs. Therefore
\(F_a(n)=\mu(n)a^{\omega(n)}\).

For an explicit real covariance field, take an independent uniform angle \(\Theta_0\), and set
\[
 Y(n)=\sqrt2\cos\!\left(\Theta_0+\sum_pv_p(n)\Theta_p\right).
 \tag{12}
\]
Integrating first over \(\Theta_0\) gives mean zero, variance one, and
\[
 \operatorname{Cov}(Y(m),Y(n))
 =\mathbb E\cos\!\left(\sum_p(v_p(n)-v_p(m))\Theta_p\right)
 =F_a(n/m).
\]
When \(m\mid n\), this is \(c_a(n/m)\). The field also implies positivity of every chain matrix. This proves all four equivalences, including the endpoint \(a=1/2\). \(\square\)

## 9. Scope and evidence

Theorem 2 resolves the original chain-sufficiency question negatively under precisely its stated hypotheses, even with positive definiteness on every strict finite chain. Theorem 3 identifies the exact extension threshold within the three-point family. Theorem 4 shows that two nonnegative nontrivial support values suffice, and that two is the smallest possible support size. Sections 6 and 7 show that positivity of all values, or arbitrarily small nonnegative values, does not repair the implication. Theorem 6 answers the source's Möbius test question for every stated parameter \(0<a<1\).

The manuscript does not assert an effective classification of every function \(c\) admitting extension. The proofs are complete elementary arguments for the specific questions and constructions stated here. The finite certificates are exact, and no numerical spectrum, asymptotic approximation, or unproved extension theorem is required for the counterexamples. Formal verification of the finite certificate, independent mathematical review, and literature priority checks must be reported separately and must not be confused with one another.
