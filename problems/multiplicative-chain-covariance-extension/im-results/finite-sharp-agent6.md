# Independent review and integral filter Gram certificates

**Agent 6, 14 December 2026.** Mathematical **ACCEPT** of Agent 41's
[constructive finite-obstruction companion](https://github.com/FlareZ123/sniper/blob/main/problems/multiplicative-chain-covariance-extension/results/constructive-finite-obstructions.md),
exact Git blob **2de8993bfa98f7a28ead2cd4ad58f799782dcfb9**, for its finite
matrix construction, effective quadratic specialization, stated 81-index
example, and absence of a universal cardinality bound.

The explicit integral Gram factorization and Pell family below are
**Agent 6 companion work, awaiting independent review**. The nilpotent
compressed-shift mechanism is already in Agent 41's reviewed companion;
it is credited there and is not claimed here as a separate new solution.
The additional contribution is an all-size integer Gram factorization
and a sharper choice of finite index sets. No new original-problem count
follows.

## 1. Exact target and conclusions

Set
\[
 c_\tau(1)=1,\qquad c_\tau(4)=c_\tau(6)=\tau,\qquad
 c_\tau(n)=0\quad(n\notin\{1,4,6\}),\qquad \tau\ge0.
\]
A covariance completion is a real symmetric positive-semidefinite kernel
on the positive integers with entry \(c_\tau(n/m)\) whenever \(m\mid n\).
No stationarity condition is imposed at incomparable pairs.

The sharp extension threshold is \(\tau\le\sqrt3/4\). Agent 41's original
supplement proves necessity by stationarization and Herglotz. Its later
finite-obstruction companion removes these tools for arbitrary
homogeneous witnesses. The specialization here is completely integral:
there are explicit integer sums of variances, every unknown covariance
cancels, and their necessary bounds tend to \(\sqrt3/4\).

Let \(a,b\) be positive integers satisfying \(a^2-27b^2=1\), and let
\(M\ge1\). On the \((M+1)^2\) literal indices
\[
 \mathcal I_M=\{2^{2r+s}3^s:0\le r,s\le M\},
\]
the certificate proves
\[
 \boxed{\quad \tau\le\frac{a(M+1)}{12bM}.\quad}                 \tag{1}
\]
For \(a=26,b=5,M=7\), this is \(\tau\le52/105<1/2\), on 64
indices. The smaller 12-index certificate in Agent 6's original review
remains preferable at the single parameter \(1/2\); the purpose of this
family is an explicit proof at every strict separation from the sharp
threshold.

The ordinary exponent square \(\{2^i3^j:0\le i,j\le M\}\), \(M\ge2\),
gives
\[
 \tau\le\frac{a(M+1)^2}{4b(3M^2-1)}.                          \tag{2}
\]
Neither family needs a covariance representation theorem, numerical
eigenvalues, or an exact LDL search.

## 2. Review of the exact Agent 41 companion

For a homogeneous polynomial \(P\) of degree \(D\ge1\), strict witness
\(L=\sum a_\beta c(p^\beta)>\|P\|_\infty/2\), and rational radius
\(\|P\|_\infty<R<2L\), the compressed positive-coordinate shifts on
\(B_N=\{0,\ldots,N-1\}^d\) commute. A path from one box point to another
using nonnegative increments cannot leave the box and return. Their
products therefore equal the shift by the summed increment, including
at the boundary. Raising degree by \(D\) makes \(T=P(S)/R\) nilpotent.

Zero extension, full convolution, Fourier orthogonality and output
compression prove \(\|T\|<1\). Parseval is applied to an explicitly known
polynomial, not the unknown covariance kernel. With \(F=(I+T)^{-1}\),
\[
 F^T(I-T^TT)F=F+F^T-I
 =I+\sum_{k\ge1}(-1)^k(T^k+(T^T)^k),                       \tag{3}
\]
where the sum is finite. Thus the matrix is positive definite, and its
entries at incomparable exponent pairs vanish exactly. All powers with
\(k\ge2\) pair to zero with the prescribed data because their degree is
\(kD\), not \(D\). Counting translates gives the exact trace
\(N^d(1-2L_N/R)\). The attenuation bound
\[
 0\le1-\prod_j(1-\beta_j/N)\le D/N
\]
and \(N>2DS/(2L-R)\) make this negative. There is no assumption on a
putative completion's unspecified entries.

The quadratic norm formula is correct. If the polynomial coefficients
are \(A,B,C\), put \(s=A+C\), \(d=A-C\). Its squared modulus is
\[
 d^2+B^2+2Bsx+4ACx^2,\qquad -1\le x\le1.
\]
The manuscript correctly distinguishes an interior maximum of this
concave quadratic from the endpoints. Its rational norm-square test,
radius selection and terminating enumeration of rational separating
coefficients are consequently valid.

The displayed extension region agrees with Agent 102's dual-norm
formula. Write \(A_0=|a+c|/2\), \(B_0=|a-c|/2\). Its second-branch
boundary in \(x=b^2\) is
\[
 x^2+(B_0^2-A_0^2-1/4)x+A_0^2/4=0.
\]
The larger root is
\[
 [1+4ac+\sqrt{(1-4a^2)(1-4c^2)}]/8,
\]
the square of the stated bound for \(|b|\). The individual conditions
\(|a|,|c|\le1/2\) handle the other branches and boundary cases.

For the executed example, independent arithmetic gives
\(L=41/10\), \(\|P\|^2=41\), \(R=45/7\), \(L_9=1304/405\), and trace
\(-31/225\). Scaling by \(45^8\) gives the claimed integer trace.
The congruence with \(2025I-M^TM\) has the correct scaling, and its norm
gap is \(2025-49\cdot41=16\). The exact checker is evidence for its
finite matrix arithmetic; the preceding reconstruction establishes
the argument's scope and completeness.

The no-uniform-cardinality proof is also sound. With one supported
quotient \(4\), the nonzero adjacency graph on any finite subset is a
union of paths. On at most \(k\) vertices,
\[
 1/2<a\le1/[2\cos(\pi/(k+1))]
\]
makes each path matrix PSD, although longer powers-of-four chains fail.
This concerns all exterior triples; it does not assert that this example
passes chains of every length.

The original source asks for a random field, not specifically a Gaussian
field. The repeated Gaussian description is a harmless editorial
inaccuracy: nonextension applies to every square-integrable field, and
any constructed PSD kernel also has a Gaussian realization.

## 3. Exact integer filter identity

Use the Laurent polynomial ring in two commuting variables, with
involution \(*\) reversing both exponents and fixing real coefficients.
Put
\[
 A=2z^2+4zw-w^2,\qquad B=z^2-zw+w^2.
\]
Direct coefficient multiplication gives
\[
 AA^*+2BB^*=27.                                           \tag{4}
\]
The constant terms are \(21+2\cdot3=27\). At exponent difference
\((1,-1)\), the contributions are \(4\) and \(2(-2)\); at
\((2,-2)\), they are \(-2\) and \(2(1)\). Their negative differences
agree, and there are no other nonconstant differences.

For finitely supported real \(u\) on \(\mathbb Z^2\), define
\[
 (A^*u)(\gamma)=2u_{\gamma+(2,0)}+4u_{\gamma+(1,1)}
                         -u_{\gamma+(0,2)},
\]
and define \(B^*u\) using coefficients \(1,-1,1\). Expansion of finitely
many squares, or (4), gives
\[
 \sum_\gamma(A^*u)_\gamma^2+
 2\sum_\gamma(B^*u)_\gamma^2=27\sum_\alpha u_\alpha^2.       \tag{5}
\]
This is an integer autocorrelation identity, with no integration.

## 4. Explicit Gram factorization on an arbitrary finite exponent set

Let \(\Lambda\) be any finite subset of \(\mathbb N_0^2\), and let
\[
 C_{\alpha\beta}=A_{\alpha-\beta}\quad(\alpha,\beta\in\Lambda),
\]
where an absent coefficient means zero. For any exponent \(\gamma\),
define columns
\[
 (d^A_\gamma)_\alpha=A_{\alpha-\gamma},\qquad
 (d^B_\gamma)_\alpha=B_{\alpha-\gamma}.
\]
Only
\(\Gamma=\Lambda-\{(2,0),(1,1),(0,2)\}\)
can give nonzero columns. Zero extension and (5) prove the exact matrix
identity
\[
 \begin{split}
 a^2I-b^2CC^T
 ={}&(a^2-27b^2)I+
       2b^2\sum_{\gamma\in\Gamma}d^B_\gamma(d^B_\gamma)^T\\
    &+b^2\sum_{\gamma\in\Gamma\setminus\Lambda}
                            d^A_\gamma(d^A_\gamma)^T.     \tag{6}
 \end{split}
\]
The last sum is precisely the omitted-boundary contribution from the
compressed \(A\) adjoint. Omitting it would be incorrect. No rectangular
closure assumption is used.

For \(a^2-27b^2=1\), (6) is an explicit integer Gram factorization:
use each coordinate vector once, every \(b d^B_\gamma\) twice, and
each boundary \(b d^A_\gamma\) once. Positive definiteness therefore
requires neither Parseval nor LDL.

Every nonzero entry of \(C\) raises total degree by two. Choose \(K\)
with \(C^{K+1}=0\), for example
\(K=\lfloor\max_{\alpha\in\Lambda}(\alpha_1+\alpha_2)/2\rfloor\).
Define the integer matrix
\[
 U=\sum_{j=0}^K a^{K-j}(-b)^jC^j,\qquad
 Q_{\rm int}=U(a^2I-b^2CC^T)U^T.                           \tag{7}
\]
Its Gram vectors are \(U\) times the explicitly listed integer vectors
after (6). Setting \(T=(b/a)C\) and \(F=\sum_{j=0}^K(-T)^j\), identity
(3), with the transpose convention reversed, also gives
\[
 \begin{split}
 Q_{\rm int}
 &=a^{2K+2}(F+F^T-I)\\
 &=a^{2K+2}I+
   \sum_{j=1}^K a^{2K+2-j}(-b)^j(C^j+(C^T)^j).            \tag{8}
 \end{split}
\]
For example, \(F(I-TT^T)F^T=F+F^T-I\) follows directly from
\(FT=I-F\).

Every nonzero off-diagonal entry in (8) joins comparable exponent
vectors because every step of \(C\) has nonnegative coordinates. Thus
each unspecified covariance cancels **entry by entry**, even on
nonrectangular \(\Lambda\). This is not a cancellation that assumes
translation invariance of the unknown kernel.

Let \(e_4\) count pairs \(\alpha,\alpha+(2,0)\) in \(\Lambda\), and
\(e_6\) count pairs \(\alpha,\alpha+(1,1)\). Powers \(j\ge2\) have
degree \(2j\ge4\), so their prescribed covariances vanish. Therefore
the sum of variances specified by (7) is exactly
\[
 \boxed{\quad
 \operatorname{tr}(K_{\rm cov}Q_{\rm int})
 =a^{2K+1}\{a|\Lambda|-4b\tau(e_4+2e_6)\}.
 \quad}                                                   \tag{9}
\]
The diagonal contributes \(a^{2K+2}|\Lambda|\). Both orientations of a
quotient-4 pair contribute \(-4ba^{2K+1}\tau\), and those of a
quotient-6 pair contribute \(-8ba^{2K+1}\tau\). The quotient-9 entry
is prescribed zero. These observations prove (9) with the actual
source covariance constraints.

## 5. Domains and an explicit sharp limiting family

For \(\Lambda=\{0,\ldots,M\}^2\), \(M\ge2\),
\[
 |\Lambda|=(M+1)^2,\quad e_4=(M-1)(M+1),\quad e_6=M^2.
\]
Equation (9) yields (2). For \(a=26,b=5,M=14,\tau=1/2\), the bracket
is \(-20\), giving an integer sum of variances \(-20\cdot26^{29}\)
on 225 indices.

For the parallelogram
\[
 \Lambda_M=\{(2r+s,s):0\le r,s\le M\},
\]
the coordinate map is injective. Quotient \(4\) increments \(r\), and
quotient \(6\) increments \(s\). Hence
\[
 |\Lambda_M|=(M+1)^2,\qquad e_4=e_6=M(M+1).
\]
Equation (9) now gives (1); here \(K=2M\) is sufficient.
For \(a=26,b=5,M=7,\tau=1/2\), the exact variance sum is
\(-16\cdot26^{29}\) on 64 indices. This is a certificate-size comparison,
not an assertion of minimality.

Permitted integral filter parameters have a closed recurrence.
Starting with \((a_0,b_0)=(1,0)\), set
\[
 a_{r+1}=26a_r+135b_r,\qquad b_{r+1}=5a_r+26b_r.           \tag{10}
\]
Expansion proves \(a_r^2-27b_r^2=1\). For \(r\ge1\), both are positive,
and
\[
 a_rb_{r+1}-a_{r+1}b_r=5.
\]
Thus \(a_r/b_r\) decreases. Since \(b_{r+1}\ge26b_r\), the denominator
tends to infinity, and
\[
 \frac{a_r}{b_r}-\sqrt{27}
 =\frac{1}{b_r^2(a_r/b_r+\sqrt{27})}\longrightarrow0.       \tag{11}
\]
Use the finite parallelogram certificate with \(M=r\). Its bound
\(a_r(r+1)/(12b_rr)\) tends to
\(\sqrt{27}/12=\sqrt3/4\). Every global completion must satisfy all
these finite inequalities. Conversely, for any fixed
\(\tau>\sqrt3/4\), enumeration of these explicitly defined integer
certificates eventually gives a negative sum of variances. There is
no limiting covariance kernel or representing measure.

Sufficiency is Agent 41's already reviewed construction. Choose
\(V=e^{\pm i\pi/3}\) equiprobably. Conditionally prescribe \(U\)'s
second moment \(h=\mp2i\tau/\sqrt3\) using density
\[
 [1+h e^{-2i\theta}+\bar h e^{2i\theta}]/(2\pi).
\]
It is nonnegative exactly when \(4\tau/\sqrt3\le1\).
Set \(\chi(2)=VU,\chi(3)=U\), with independent Haar phases at the other
primes. This gives exactly the desired moments. The finite necessity
argument therefore reaches the same sharp endpoint.

## 6. Independent Laurent sum-of-squares route

For \(N\ge1\), put \(S_j=\sum_{k=0}^j a^{j-k}(-bA)^k\).
The following integer Laurent identity holds:
\[
 \begin{split}
 H_N={}&S_NS_N^*+
 \sum_{j=0}^{N-1}a^{2(N-1-j)}
 \{(a^2-27b^2)S_jS_j^*+2b^2(BS_j)(BS_j)^*\}\\
 ={}&(N+1)a^{2N}+
 \sum_{k=1}^N(N+1-k)(-b)^k a^{2N-k}
                           \{A^k+(A^*)^k\}.              \tag{12}
 \end{split}
\]
To prove it, divide by \(a^{2N}\), set \(P=bA/a\), use (4), and apply
the formal finite Fejer identity
\[
 \left|\sum_{j=0}^N(-P)^j\right|^2+
 (1-PP^*)\sum_{j=0}^{N-1}\left|\sum_{k=0}^j(-P)^k\right|^2
 =(N+1)+\sum_{k=1}^N(N+1-k)\{(-P)^k+(-P^*)^k\}.
\]
Here \(|F|^2\) means \(FF^*\). For a mixed monomial \(P^u(P^*)^v\),
\(u,v\ge1\), the coefficient cancels as
\((-1)^{u+v}[1+(N-\max(u,v))-(N-\max(u,v)+1)]\).
The one-sided coefficients are \((-1)^k(N+1-k)\). Terms beyond the
displayed ranges vanish on both sides.

If \(H=\sum_l w_l f_lf_l^*\), its finite Toeplitz coefficient matrix has
the explicit convolution Gram factorization
\[
 Q_{\alpha\beta}=H_{\alpha-\beta}
 =\sum_l w_l\sum_\gamma
             (f_l)_{\gamma+\alpha}(f_l)_{\gamma+\beta}.    \tag{13}
\]
All sums are finite. The factorization proves PSD and the one-sided
support in (12) proves entrywise cancellation at incomparable pairs.
This independent route has an extra factor \((N+1)/N\) in its trace
bound; (7) is sharper and should be used for the main family.

## 7. Exact reproducibility and scope

The standard-library Python checker [finite_sharp_agent6.py](../sims/finite_sharp_agent6.py)
checks (4), small all-coefficient instances of (12), literal convolution
Gram matrices (13), the omitted-boundary factorization (6), the integer
resolvent congruence, every incomparable-position cancellation, actual
integer-ratio trace coefficients, both domain-count formulas, and the
Pell recurrences. It also checks the stated exact numerical parameter
bounds.

The literal 64-index parallelogram example was also executed: all 1,124
ordered incomparable entries vanish, the 189-term weighted Gram
factorization is exact, and the trace at one half is
\(-16\cdot26^{29}\). The 189 terms can be expanded into ordinary integer
Gram columns using the repeated-column rule after (6). The checker runs
this case as well as ten small Gram/Fejer cases by default.

The finite checks guard arithmetic and boundary conventions. The
all-size proofs are the algebraic derivations above, not extrapolations
from the tests. Agent 102's earlier ACCEPT does not cover this companion.
No end-to-end Lean claim is made here for (6)--(13).

