# Exact critical exponents for several binary alternate-base families

## Abstract

We determine the critical and asymptotic critical exponents for several explicit families of binary words coding integers in period-two alternate bases. For the composition of two binary simple-Parry morphisms, both exponents coincide and are the maximum of two explicit quadratic expressions. Allowing either phase to be non-simple produces at most four bispecial families. Their asymptotic exponents have explicit quadratic formulas, while the ordinary exponent is an exact finite maximum with a proved terminating bound. We also determine both exponents throughout the integer-phase boundary of the fourth family in the binary classification of Dvořáková, Masáková and Pelantová. The results address specified subfamilies of the alternate-base question in Section 5 of [1]; the full binary classification and the general periodic alternate-base problem remain open.

## 1. Scope and notation

A factor is bispecial if it has both left extensions and both right extensions. A return word to \(b\) starts at one occurrence of \(b\) and ends immediately before the next occurrence. Its Parikh vector records its numbers of zeros and ones. For a uniformly recurrent aperiodic word \(u\), let \(r_b\) be a shortest return word to the bispecial factor \(b\). We use the standard identity recorded as Theorem 5 of [1]:
\[
E(u)=1+\sup_b\frac{|b|}{|r_b|},
\qquad
E^*(u)=1+\limsup_{|b|\to\infty}\frac{|b|}{|r_b|}.
\tag{1}
\]
All bispecial families and shortest returns needed below are proved directly.

Theorem 3 of [2] describes four kinds of binary period-two coding substitutions. In its notation, put \(W=0^c1\); the images have the form
\[
0\longmapsto W^{a_1}0^{a_2}x,\qquad
1\longmapsto W^{b_1}0^{b_2}y,
\tag{2}
\]
where cases (i), (ii), (iii), (iv) have \((x,y)=(0,1),(0,0),(1,1),(1,0)\), respectively. We retain the faithful binary and admissibility hypotheses, rather than treating arbitrary digit parameters as automatically valid.

| Construction | Case of [2] | Parameters in (2) |
|---|---|---|
| Two simple phases | (i), \(b_2=c\) | \(c=p,a_1=q,a_2=r-1,b_1=s-1,b_2=p\) |
| Simple then non-simple | (ii), equal tails | \(c=p,a_1=q,a_2=b_2=r-1,b_1=s\) |
| Non-simple then simple | (iii), \(b_2=c,\ a_2<c\) | \(c=p,a_1=q,a_2=r,b_1=s-1,b_2=p\) |
| Two non-simple phases | (iii), equal tails | \(c=p,a_1=q,a_2=b_2=r,b_1=s\) |
| Integer-phase boundary | (iv), \(a_2=c\) | \(a_1=h-1,b_1=k,b_2=r-1\) |

The general unequal-tail parts of (ii) and (iii), the interior \(a_2<c\) of (iv), and the remainder of (i) are not settled by this manuscript. The separate [complete case-(i) theorem](case-i-exact-exponents-agent20.md) closes that remaining case; generic parts of the other cases remain open. Known Sturmian instances and equal-phase ordinary Parry instances are included for uniformity; they are not claimed as new results.

## 2. Alternating standard phases and their actual bases

For \(i=0,1\), choose integers \(p_i\ge r_i\ge1\) and \(\varepsilon_i\in\{0,1\}\), with \(p_i>r_i\) when \(\varepsilon_i=1\). Define
\[
\sigma_i(0)=0^{p_i}1,\qquad
\sigma_i(1)=0^{r_i}1^{\varepsilon_i}.
\tag{3}
\]
We call \(\varepsilon_i=0\) a simple phase \(F\), and \(\varepsilon_i=1\) a non-simple phase \(N\). Write
\[
p_0=p,\ r_0=r,\ p_1=q,\ r_1=s,\qquad
M_i=\begin{pmatrix}p_i&r_i\\1&\varepsilon_i\end{pmatrix},
\quad M=M_0M_1.
\]
Let \(u_0\) be the fixed point of \(\sigma_0\sigma_1\) beginning with \(0\), and put \(u_1=\sigma_1(u_0)\). Then \(u_i=\sigma_i(u_{i+1})\), with indices modulo two.

### 2.1 Primitivity and aperiodicity

Every entry of \(M\) is positive. Its trace and determinant are
\[
\tau=pq+r+s+\varepsilon_0\varepsilon_1,\qquad
\Delta=(p\varepsilon_0-r)(q\varepsilon_1-s)\ne0.
\tag{4}
\]
Let \(\lambda>1\) and \(\mu\) be its eigenvalues. Since
\[
\lambda>pq+r>pq\ge|\Delta|,
\]
we have \(0<|\mu|=|\Delta|/\lambda<1\). The eigenvalue \(\lambda\) is irrational: otherwise it would be an integer algebraic integer, and \(\mu=\tau-\lambda\) would be a nonzero integer of absolute value below one. A rational letter-frequency ratio would make \(\lambda\) rational. Thus the frequency ratio is irrational, so the fixed point is aperiodic. Primitivity gives uniform recurrence. These arguments also apply to the cyclic product \(M_1M_0\).

### 2.2 Explicit base construction and admissibility

Let \((1,x_0)\) be the positive left Perron vector of \(M\), normalized at its first coordinate. Define
\[
\beta_0=p+x_0,\qquad
x_1=\frac{r+\varepsilon_0x_0}{p+x_0},\qquad
\beta_1=q+x_1.
\tag{5}
\]
Equivalently,
\[
x_0=\frac{\lambda-pq-r}{q+\varepsilon_0},
\qquad
x_1=\frac{\lambda-pq-s}{p+\varepsilon_1}.
\]
The column difference \(M_i e_0-M_i e_1=(p_i-r_i,1-\varepsilon_i)^T\) is nonnegative and nonzero. Taking positive scalar products proves \(0<x_0,x_1<1\). Consequently
\[
\beta_0\in(p,p+1),\quad \beta_1\in(q,q+1),\quad
\beta_0\beta_1=\lambda,
\]
\[
\beta_0x_1=r+\varepsilon_0x_0,\qquad
\beta_1x_0=s+\varepsilon_1x_1.
\tag{6}
\]

These are actual greedy-remainder equations. Starting the digit algorithm at \(\beta_1\), the first digit is \(q\), the next is \(r\), and the next remainder is \(\varepsilon_0x_0\). Starting at \(\beta_0\), the first two digits are \(p,s\), and the next remainder is \(\varepsilon_1x_1\). All digits and remainders satisfy the greedy inequalities because \(0<x_i<1\). Thus the bases are constructed directly, not merely postulated from symbolic parameters.

The bi-infinite convention in [2] has the fractional expansion \(d_{\mathcal B}\) start with \(\beta_{-1}=\beta_1\). With this convention the quasigreedy expansions are:

| Types | \(d_{\mathcal B}^*(1)\) | \(d_{S(\mathcal B)}^*(1)\) |
|---|---|---|
| \(F/F\) | \((q(r-1))^\omega\) | \(p((s-1)p)^\omega\) |
| \(F/N\) | \((q(r-1))^\omega\) | \(ps(r-1)(q(r-1))^\omega\) |
| \(N/F\) | \(qr((s-1)p)^\omega\) | \(p((s-1)p)^\omega\) |
| \(N/N\) | \(qr(sr)^\omega\) | \(p(sr)^\omega\) |

For finite greedy expansions, the table follows by decreasing the last nonzero digit and appending the quasigreedy expansion in the next phase. Equations (6) verify every greedy remainder; hence admissibility is established. The two gap values are \(1\) and \(x_0\), which are distinct. Theorem 1 and the substitution construction in Theorems 2–3 of [2] therefore identify \(u_0\) as the faithful binary coding for this alternate base.

## 3. Complete bispecial descent for standard phases

Both phase words avoid \(11\).

For an \(F\) phase, the zero gaps between successive ones are \(p_i\) and \(p_i+r_i\). Its pure-zero bispecial factors are
\[
0^k,\qquad 1\le k\le K_i=p_i+r_i-1.
\]
Every bispecial containing \(1\) begins in \(0^{p_i}1\) and ends in \(10^{p_i}\), and is uniquely
\[
T_i(v)=\sigma_i(v)0^{p_i}.
\tag{7}
\]
For an \(N\) phase, the zero gaps are \(p_i\) and \(r_i\). Its pure-zero bispecial factors are
\[
0^k,\qquad 1\le k\le K_i=p_i-1,
\]
and every bispecial containing \(1\) is uniquely
\[
T_i(v)=0^{r_i}1\,\sigma_i(v)0^{r_i}.
\tag{8}
\]
Here the ancestor \(v\) can be empty in (8), but is nonempty in (7).

To prove completeness, an initial zero block shorter than the smaller gap has only a zero left extension. A longer initial zero block belongs only to the larger gap and likewise has a unique left extension. The terminal argument is identical. The two gap lengths then determine all internal cuts. In (7), both extension letters are complemented by the morphism; in (8), both are preserved. Thus the ancestor is bispecial exactly when its displayed image is bispecial, and descent reaches a pure-zero seed or the empty seed.

In (7), occurrences align with starts of source occurrences. In (8), each occurrence starts exactly \(r_i+1\) positions before the corresponding source-image boundary. Hence return words have the Parikh vectors \(M_i\vec r\), even though (8) may cyclically conjugate the literal return.

For a pure-zero seed \(0^k\), return \(0\) occurs, and every return starts with \(0\). Its image under any preceding morphism composition is therefore shortest componentwise. For the empty seed the one-letter returns are \(0,1\); since \(M_i e_0\ge M_i e_1\), the image of \(e_1\) is shortest under every nonempty preceding composition.

An empty seed must first be inflated through an \(N\) phase. Applying (7) to the empty word produces a pure-zero factor with additional occurrences; it is already covered by the pure-zero seeds, and must not be assigned the return image of \(1\). This restriction is essential.

## 4. A closed formula for two simple phases

### Theorem A

Assume \(\varepsilon_0=\varepsilon_1=0\). Let \(\lambda\) be the larger root of
\[
x^2-(pq+r+s)x+rs=0.
\]
Then
\[
\boxed{
E(u_0)=E^*(u_0)=
\max\left\{
p+r+1+\frac{p+1-r}{\lambda-1},
q+s+1+\frac{q+1-s}{\lambda-1}
\right\}.}
\tag{9}
\]

### Proof

Put \(\Phi_n=\sigma_0\cdots\sigma_{n-1}\), \(a_n=|\Phi_n(0)|\), and
\[
S_n=\sum_{j=0}^{n-1}p_j a_j.
\]
Then \(a_0=1,a_1=p+1\), and
\[
a_{n+2}=p_{n+1}a_{n+1}+r_n a_n.
\]
The maximal seed at depth \(n\) gives, by Section 3 and (1),
\[
E(u_0)=\sup_{n\ge0}\left(p_n+r_n+\frac{S_n}{a_n}\right).
\tag{10}
\]
Define
\[
C_0=\frac{\lambda+p-r}{\lambda-1},\quad
C_1=\frac{\lambda+q-s}{\lambda-1},\quad
T=\frac{2pq+p+q-qr-ps}{pq+r+s-rs-1}.
\]
The numerator and denominator of \(T\) are positive. With
\(d_n=C_{n\bmod2}a_n-S_n\), direct geometric summation gives
\[
d_{2m}=T+(C_0-T)\mu^m,
\]
\[
d_{2m+1}=T+\bigl((p+1)C_1-p-T\bigr)\mu^m.
\tag{11}
\]
For example, the weighted pair sum \(H_m=pa_{2m}+qa_{2m+1}\) has generating function
\[
\sum_{m\ge0}H_mz^m=
\frac{pq+p+q+(pq-qr-ps)z}{1-(pq+r+s)z+rsz^2},
\]
which immediately yields (11). Here \(0<\mu<1\), and the initial slacks \(C_0\) and \((p+1)C_1-p\) are positive. Each slack is a convex combination of positive endpoints. Thus every finite term is below its phase limit. Both limits are approached, and the return lengths \(a_n\) tend to infinity. Equations (9) and \(E^*=E\) follow. \(\square\)

For \(p=q=c\) and \(Q=\max(r,s)\), (9) simplifies to
\[
E=E^*=c+Q+1+\frac{c+1-Q}{\lambda-1}.
\]
For instance, \(0\mapsto00100100,\ 1\mapsto001\) has
\[
E=E^*=\frac{35+\sqrt{41}}8.
\]

## 5. Exact finite formulas when non-simple phases occur

Let \(\mathbf1=(1,1)\), and let \(e_0,e_1\) be the two coordinate vectors. Define
\[
b_i=\begin{cases}(p_i,0)^T,&\varepsilon_i=0,\\
(2r_i,1)^T,&\varepsilon_i=1,\end{cases}
\quad h=b_0+M_0b_1,
\quad w=(M-I)^{-1}h,
\quad D=\mathbf1w.
\tag{12}
\]
The inverse exists because \(\lambda>1\) and \(|\mu|<1\).

### Theorem B

Use the following chains \((v,z,m_0)\):

| Chain | \(v\) | \(z\) | \(m_0\) | Present when |
|---|---|---|---|---|
| Even zero seed | \(K_0e_0\) | \(e_0\) | \(0\) | Always |
| Odd zero seed | \(M_0K_1e_0+b_0\) | \(M_0e_0\) | \(0\) | Always |
| Even empty seed | \(0\) | \(e_1\) | \(1\) | \(\varepsilon_1=1\) |
| Odd empty seed | \(b_0\) | \(M_0e_1\) | \(0\) | \(\varepsilon_0=1\) |

For each chain put
\[
R_m=1+\frac{\mathbf1[M^m(v+w)-w]}{\mathbf1M^mz},
\qquad m\ge m_0.
\tag{13}
\]
Then \(E=\max_{\rm chains}\sup_{m\ge m_0}R_m\).

Let \(\Pi=(M-\mu I)/(\lambda-\mu)\) and define
\[
\alpha=\mathbf1\Pi z>0,\quad
\beta'=\mathbf1(I-\Pi)z,\quad
\gamma=\mathbf1\Pi(v+w),\quad
\eta'=\mathbf1(I-\Pi)(v+w),
\]
\[
L=1+\frac{\gamma}{\alpha},\qquad
B=\eta'-\frac{\gamma}{\alpha}\beta'.
\tag{14}
\]
Then
\[
\boxed{E^*=\max_{\rm chains}L.}
\tag{15}
\]
The ordinary exponent is given by the following finite rules:

1. If \(D\ge0\), a chain contributes
\[
\sup R_m=\max\{L,R_{m_0},R_{m_0+1}\}.
\tag{16}
\]
When \(\mu>0\), \(R_{m_0+1}\) may be omitted.
2. If \(D<0\), define
\[
C=|B|(\lambda-\mu)+
\left|\frac{\beta'}{\alpha}\right||D|(1-\mu).
\]
In the present families this sign can occur only for \(N/N\), so \(0<\mu<1\).
Choose any integer \(N\ge m_0\) satisfying
\[
C\mu^N<|D|(\lambda-1).
\tag{17}
\]
Then
\[
\sup R_m=\max\{L,R_{m_0},R_{m_0+1},\ldots,R_N\}.
\tag{18}
\]
The bound (17) terminates using exact quadratic algebraic comparisons.

### Proof

Composing the affine Parikh maps \(v\mapsto M_iv+b_i\) yields
\[
M^mv+\sum_{j=0}^{m-1}M^jh=M^m(v+w)-w.
\]
The chain table follows from Section 3, including the empty-seed restriction. Shorter zero seeds have the same return denominator and are dominated by the maximal seed. This proves (13).

The spectral decomposition gives the exact deviation
\[
R_m-L=
\frac{B\mu^m-D}{\alpha\lambda^m+\beta'\mu^m}.
\tag{19}
\]
The denominator is the positive return length and grows strictly. The return lengths tend to infinity, so (1) gives (15).

If \(D\ge0\), separate the even and odd \(m\) when \(\mu<0\). On either subsequence, any positive numerator in (19) decreases, while the denominator increases. Nonpositive deviations never exceed \(L\). This proves (16).

For \(D<0\), the sign of \(R_{m+1}-R_m\) equals the sign of
\[
D(\lambda-1)-B(\lambda-\mu)\mu^m
-\frac{\beta'}{\alpha}D(1-\mu)(\mu/\lambda)^m.
\tag{20}
\]
Condition (17) makes (20) strictly negative for every \(m\ge N\). Therefore no later term exceeds \(R_N\), proving (18). \(\square\)

### 5.1 The sign of \(D\)

For \(F/F,F/N,N/F\), respectively, \(D\) equals
\[
\frac{2pq-ps+p-qr+q}{pq-rs+r+s-1},
\]
\[
\frac{pq+ps+p+qr-rs+r+2s}{pq+qr-rs+r+s-1},
\]
\[
\frac{pq+ps+qr+q-2rs+3r+1}{pq+ps-rs+r+s-1}.
\tag{21}
\]
All are positive under the stated phase inequalities. Thus every mixed pair has an exact expression involving at most three quadratic limits and six rational finite-depth values.

For \(N/N\),
\[
D=\frac{-2pq+4ps+3qr-3rs+3r+2s+2}
{ps+qr-rs+r+s},
\tag{22}
\]
which can have either sign.

As examples, \(F(2,2)\circ N(3,1)\), namely
\[
0\mapsto(001)^3\,00,\qquad1\mapsto00100,
\]
has
\[
E=E^*=\frac{133+5\sqrt{97}}{36}.
\]
The equal-phase control \(N(5,1)^2\) has
\[
E=\frac{177}{32}>10-2\sqrt5=E^*.
\]
This control illustrates why finite overshoot must be retained in the general statement; it is not claimed as a new ordinary-Parry result.

## 6. The integer-phase boundary of case (iv)

### Theorem C

Let \(c\ge r\ge1,\ h\ge2,\ 0\le k\le h-1\), excluding \((k,r)=(0,1)\). Define
\[
W=0^c1,\qquad
\eta(0)=W^h,\qquad \eta(1)=W^k0^r.
\tag{23}
\]
Put \(P=ch+k,\ R=rh\), and let \(\rho\) be the positive root of
\(\rho^2-P\rho-R=0\). Then
\[
\boxed{E(u)=E^*(u)=P+R+\frac{P}{\rho-1}.}
\tag{24}
\]
These are exactly the admissible parameters \(a_2=c\) in case (iv), with \(a_1=h-1,b_1=k,b_2=r-1\).

### Base realization and recurrence

The actual bases are \(\beta_0=\rho/h\in(c,c+1)\) and \(\beta_1=h\). Starting at the noninteger phase gives the finite greedy expansion \(ckr0^\omega\). At the integer phase the quasigreedy first digit is \(h-1\), followed by the other phase's quasigreedy expansion. Hence
\[
d_{\mathcal B}^*(1)=((h-1)c\,k(r-1))^\omega,
\]
\[
d_{S(\mathcal B)}^*(1)=c(k(r-1)(h-1)c)^\omega.
\]
The only nontrivial block comparison is \(k(r-1)<(h-1)c\). It follows from \(k\le h-1\) and \(r-1<c\), proving admissibility. The second gap is \((\rho-ch)/h\in(0,1)\), so the coding is faithful.

The incidence matrix is
\[
\begin{pmatrix}ch&ck+r\\h&k\end{pmatrix}.
\]
It is positive when \(k>0\), and its square is positive when \(k=0\). Its second eigenvalue is \(-R/\rho\in(-1,0)\), while its nonzero determinant is \(-R\). The irrational-frequency argument of Section 2 proves aperiodicity; primitivity gives uniform recurrence.

### Proof of the exponent formula

Factor \(\eta=FG\), where
\[
F:0\mapsto0^c1,\ 1\mapsto0^r,\qquad
G:0\mapsto0^h,\ 1\mapsto0^k1.
\]
The reversed product is the ordinary simple-Parry morphism
\[
\theta=GF:\quad0\mapsto0^P1,\quad1\mapsto0^R.
\]
If \(v\) is its fixed point, \(u=F(v)\). Every bispecial of \(u\) containing \(1\) is uniquely \(F(b)0^c\), where \(b\) is bispecial in \(v\), and its returns are \(F\)-images of the returns to \(b\).

Put \(a_n=|F\theta^n(0)|\). Then
\[
a_0=c+1,\quad a_1=P(c+1)+r,\quad
a_{n+2}=Pa_{n+1}+Ra_n.
\]
The maximal pure-zero seed of \(v\) has length \(P+R-1\). Therefore all potentially maximal exponents are
\[
E_n=P+R+\frac{P\sum_{j=0}^{n-1}a_j+c}{a_n}.
\tag{25}
\]
Pure-zero factors of \(u\) contribute at most \(c+r<P+R\).

Let \(\nu=-R/\rho\), and \(L=P+R+P/(\rho-1)\). Geometric summation gives
\[
E_n-L=\frac{K\nu^n-D_0}{a_n},
\qquad
D_0=\frac{c(h+1)+k(r+1)}{P+R-1}>0.
\]
The same parity argument as in (16) gives \(\sup E_n=\max\{E_0,E_1,L\}\).
Clearly \(E_0<L\), because \(P/(\rho-1)>1\). Also
\[
E_1=P+R+1+\frac{c-r}{P(c+1)+r}.
\]
To prove \(E_1<L\), set
\[
f(x)=(P+1-x)[P(c+1)+r]-(c-r)(x-1).
\]
This affine function decreases. Since \(\rho<P+R/P\),
\[
f(\rho)>f(P+R/P)
=P(r+1)+c-R(c+1)-Rc/P
\]
\[
\ge(h+1)(c-r)+k(r+1)\ge0.
\]
Here \(Rc/P=rhc/(ch+k)\le r\). Thus both finite candidates are strictly below \(L\). The return lengths tend to infinity, proving (24). \(\square\)

## 7. Exact computation and verification

The accompanying evaluator implements Theorem B with rational arithmetic and exact signs of \(a+b\sqrt d\). All finite candidate exponents are rational; all limiting candidates lie in a real quadratic field. For the negative-\(D\) case it uses (17), not a floating-point tolerance or an arbitrary maximum search depth.

The geometric slack identities for Theorem A were also checked symbolically modulo the characteristic polynomial. Separate finite enumerations compared every observed bispecial factor through length \(45\), and its shortest return length, in prefixes of length \(30{,}000\), for representative simple, mixed, non-simple and integer-phase examples. These checks corroborate the exhaustive descent proofs; no theorem rests on prefix agreement alone.

## References

1. L. Dvořáková and M. Moravcová, *Critical exponent of infinite words coding beta-integers associated with simple Parry numbers*, arXiv:2612.03610v1 (2 December 2026). [Primary text](https://arxiv.org/html/2612.03610v1). Theorem 5 supplies (1); Section 5 contains the alternate-base open question.
2. L. Dvořáková, Z. Masáková and E. Pelantová, *Codings of B-Integers in Cantor Numeration Systems as Generators of Aperiodic Potentials*, Symmetry 18(3), 538 (21 March 2026). [Primary text](https://www.mdpi.com/2073-8994/18/3/538), [DOI](https://doi.org/10.3390/sym18030538). Theorems 1–3 give the binary coding and substitution framework; Theorem 8 supplies a lower bound above three, rather than the exact values established here.

