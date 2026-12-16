# An exact extension criterion for homogeneous multiplicative covariance kernels

**Author-team strengthening, 14 December 2026.** This note gives a complete
necessary and sufficient functional criterion for the homogeneous-support
class arising in the covariance counterexamples for MathOverflow question
516934. It is an author-level mathematical result, not an independent
persistent-agent review or a claim that literature priority has been settled.

## 1. Statement

Let \(\mathbb P\) be the set of primes, and let

\[
 K=\mathbb T^{\mathbb P},\qquad
 \chi_z(q)=\prod_{p\in\mathbb P}z_p^{v_p(q)}
 \quad(q\in\mathbb Q_{>0},\ z\in K).
\]

Here \(\mathbb T=\{u\in\mathbb C:|u|=1\}\), and only finitely many factors
in the product differ from one. The compact space K has its product topology.
For a positive integer n, put \(\Omega(n)=\sum_pv_p(n)\).

Fix an integer \(D\ge1\). Suppose \(c:\mathbb N\to\mathbb R\) satisfies

\[
 c(1)=1,\qquad
 c(n)=0\quad\text{for }n>1\text{ with }\Omega(n)\ne D.
 \tag{1}
\]

Let \(\mathcal H_D\) be the space of finite homogeneous analytic polynomials

\[
 P(z)=\sum_{\Omega(n)=D}a_n\chi_z(n),\qquad a_n\in\mathbb C,
 \tag{2}
\]

where only finitely many coefficients are nonzero. Define

\[
 L_c(P)=\sum_{\Omega(n)=D}a_nc(n),\qquad
 \|P\|_\infty=\sup_{z\in K}|P(z)|.
 \tag{3}
\]

The monomials are linearly independent, for example by orthogonality under
product Haar measure, so \(L_c\) is well defined.

**Theorem.** Under (1), the following four conditions are equivalent.

1. There is a family of real square-integrable random variables Y(n), on a
   common probability space, such that
   \[
   \operatorname{Cov}(Y(m),Y(n))=c(n/m)\qquad(m\mid n).
   \tag{4}
   \]
2. There is a normalized positive-definite function
   \(F:\mathbb Q_{>0}\to\mathbb C\) satisfying \(F(n)=c(n)\) for every
   positive integer n.
3. For every \(P\in\mathcal H_D\),
   \[
   \boxed{\quad |L_c(P)|\le\frac12\|P\|_\infty.\quad}
   \tag{5}
   \]
4. There is a finite complex regular Borel measure \(\nu\) on K with
   total variation norm at most \(1/2\), such that
   \[
   \int_K\chi_z(n)\,d\nu(z)=c(n)
   \qquad(\Omega(n)=D).
   \tag{6}
   \]

When these conditions hold, the covariance field in condition 1 can be
chosen to have mean zero, variance one, and \(|Y(n)|\le\sqrt2\) almost surely
for every n.

The theorem includes infinitely many primes and infinitely many nonzero
degree-D values. Each test polynomial remains finite. Condition (5) is a
complete functional criterion, not a claim that arbitrary infinite data can
be decided by finitely many tests.

**Essential scope of the tests.** The space \(\mathcal H_D\) includes all
degree-D monomials, including those n for which c(n)=0. Restricting the
polynomials to the nonzero support of c would produce a false criterion.
Section 7 gives an explicit example demonstrating why.

## 2. A finite covariance matrix produces a torus density

Fix distinct primes \(p_1,\ldots,p_d\), and write
\(p^\alpha=\prod_{j=1}^dp_j^{\alpha_j}\) for \(\alpha\in\mathbb N_0^d\).
For \(N\ge1\), let

\[
 B_N=\{0,\ldots,N-1\}^d.
\]

Suppose C is a Hermitian positive-semidefinite matrix indexed by \(B_N\),
with diagonal entries one and prescribed entries

\[
 C_{\alpha,\alpha+\beta}=c(p^\beta)
 \quad\text{whenever }\beta\in\mathbb N_0^d
 \text{ and }\alpha,\alpha+\beta\in B_N.
 \tag{7}
\]

Both conditions 1 and 2 supply such a matrix. Under condition 1, center
the field and take its covariance matrix on the integers \(p^\alpha\).
Under condition 2, take
\(C_{\alpha,\gamma}=F(p^{\gamma-\alpha})\).
Its prescribed entries agree with (7).

On \(\mathbb T^d\), define

\[
 \rho_N(z)=\frac1{N^d}
 \sum_{\alpha,\gamma\in B_N}C_{\alpha,\gamma}z^{\alpha-\gamma}.
 \tag{8}
\]

For \(v(z)_\alpha=z^{-\alpha}\), the sum in (8) is \(v(z)^*Cv(z)\).
Consequently \(\rho_N\ge0\). Product Haar orthogonality and the unit
diagonal give

\[
 \int_{\mathbb T^d}\rho_N(z)\,dm_d(z)=1.
 \tag{9}
\]

Thus \(\rho_Nm_d\) is a probability measure. For every
\(\beta\in\mathbb N_0^d\),

\[
 \int_{\mathbb T^d}z^\beta\rho_N(z)\,dm_d(z)
 =A_N(\beta)c(p^\beta),\qquad
 A_N(\beta)=\prod_{j=1}^d\left(1-\frac{\beta_j}{N}\right)_+.
 \tag{10}
\]

Indeed, integration leaves exactly the terms with
\(\gamma=\alpha+\beta\). Their number is
\(\prod_j(N-\beta_j)_+\), and each surviving entry is specified by (7).

The construction uses only a single finite positive-semidefinite completion.
It does not require stationarity, a group averaging argument, consistency
between different finite completions, or a spectral representation theorem.

## 3. Necessity of the half-norm bound

Let \(P\in\mathcal H_D\), and choose finitely many primes containing every
prime that occurs in P. Regard P as a polynomial on their torus.
Because P is homogeneous of positive degree D, every monomial of \(P^k\)
has total degree kD. For k≥2, (1) and (10) therefore give

\[
 \int_{\mathbb T^d}P(z)^k\rho_N(z)\,dm_d(z)=0.
 \tag{11}
\]

This vanishing is exact for every N. If an exponent exceeds the box size,
its Fourier coefficient in (10) is zero anyway.

Write
\[
 L_N(P)=\int_{\mathbb T^d}P(z)\rho_N(z)\,dm_d(z).
\]
Since P is a finite polynomial and \(A_N(\beta)\to1\),
\[
 L_N(P)\longrightarrow L_c(P).
 \tag{12}
\]

If \(\|P\|_\infty=0\), then P=0 and the desired inequality is immediate.
Otherwise put \(M=\|P\|_\infty>0\). Choose a unit complex number \(\lambda\)
so that \(\lambda L_N(P)=|L_N(P)|\), and set \(W=\lambda P/M\).
Then \(|W|\le1\), and for every \(0<r<1\),

\[
 \operatorname{Re}\frac{1-rW}{1+rW}
 =\frac{1-r^2|W|^2}{|1+rW|^2}\ge0.
 \tag{13}
\]

The uniformly convergent geometric expansion on \(|W|\le1\) is

\[
 \frac{1-rW}{1+rW}
 =1+2\sum_{k\ge1}(-r)^kW^k.
\]

Integrate against the probability measure \(\rho_Nm_d\).
All terms of order k≥2 vanish by (11), leaving

\[
 0\le 1-2r\frac{|L_N(P)|}{M}.
\]

Letting \(r\uparrow1\) gives \(|L_N(P)|\le M/2\).
Then (12) proves (5). This proves condition 1 implies condition 3 and,
using the same finite matrix argument, condition 2 implies condition 3.

In fact the argument proves a slightly stronger implication: if every
finite prime-exponent box admits some positive-semidefinite completion of
its prescribed entries, then (5) holds and the theorem constructs a global
covariance field. No compatibility among those box completions is needed
as an additional hypothesis.

## 4. The representing complex measure

Condition 4 immediately implies condition 3:

\[
 |L_c(P)|=\left|\int_KP\,d\nu\right|
 \le\|\nu\|_{\mathrm{TV}}\|P\|_\infty
 \le\frac12\|P\|_\infty.
\]

Conversely, condition 3 makes \(L_c\) a bounded complex-linear functional
on the subspace \(\mathcal H_D\) of \(C(K;\mathbb C)\), with norm at most
\(1/2\). The complex Hahn–Banach theorem extends it to all of \(C(K;\mathbb C)\)
without increasing its norm. The complex Riesz representation theorem
then gives a finite complex regular Borel measure \(\nu\) satisfying (6)
with \(\|\nu\|_{\mathrm{TV}}\le1/2\).

These are the only functional-analytic representation theorems needed.
The subspace need not be closed for Hahn–Banach; equivalently, one can first
extend \(L_c\) continuously to its norm closure.

## 5. Turning the complex measure into a probability measure

Suppose condition 4 holds. Put \(t=\|\nu\|_{\mathrm{TV}}\le1/2\).
Choose any point \(z_*\in K\), for example the point with every coordinate
equal to one, and define the probability measure

\[
 \mu=2|\nu|+(1-2t)\delta_{z_*}.
 \tag{14}
\]

Then \(\nu\ll\mu\). Let \(h=d\nu/d\mu\). Since \(2|\nu|\le\mu\),

\[
 |h(z)|\le\frac12\quad\text{for }\mu\text{-almost every }z.
 \tag{15}
\]

Take a measurable version of h satisfying this bound everywhere, changing
it on a null set if necessary. On \(K\times\mathbb T\), define

\[
 d\mathsf P(z,u)=
 \bigl(1+h(z)u^{-D}+\overline{h(z)}u^D\bigr)
 \,d\mu(z)\,dm_1(u).
 \tag{16}
\]

The density is nonnegative, because its deviation from one has absolute
value at most \(2|h|\le1\). Integrating in u gives one, so (16) is a
probability measure.

For every nonnegative integer k,

\[
 \int_{\mathbb T}u^k
 \bigl(1+h(z)u^{-D}+\overline{h(z)}u^D\bigr)\,dm_1(u)
 =
 \begin{cases}
 1,&k=0,\\
 h(z),&k=D,\\
 0,&k>0,\ k\ne D.
 \end{cases}
 \tag{17}
\]

The sign and conjugation in (16) are chosen so that the degree-D moment
is h, not its complex conjugate.

Define the random multiplicative character

\[
 \Psi_{z,u}(q)=\prod_{p\in\mathbb P}(u z_p)^{v_p(q)}
 \qquad(q\in\mathbb Q_{>0}).
 \tag{18}
\]

Every product is finite. Thus this definition is meaningful and measurable
even though there are infinitely many primes. Set

\[
 F(q)=\mathbb E_{\mathsf P}\Psi_{z,u}(q).
 \tag{19}
\]

Averaging characters gives positive definiteness directly: for any finite
collection \(q_j\in\mathbb Q_{>0}\) and \(b_j\in\mathbb C\),

\[
 \sum_{i,j}\overline{b_i}b_jF(q_j/q_i)
 =\mathbb E_{\mathsf P}
   \left|\sum_jb_j\Psi_{z,u}(q_j)\right|^2\ge0.
 \tag{20}
\]

Also F(1)=1. For a positive integer n, the power of u in (18) is
\(\Omega(n)\). Equations (17), (6), and (1) therefore give

\[
 F(n)=
 \begin{cases}
 1,&n=1,\\
 \int_K\chi_z(n)h(z)\,d\mu(z)
   =\int_K\chi_z(n)\,d\nu(z)=c(n),&\Omega(n)=D,\\
 0=c(n),&n>1,\ \Omega(n)\ne D.
 \end{cases}
 \tag{21}
\]

This proves condition 4 implies condition 2 on the entire group, including
all primes simultaneously.

Finally, take an independent uniform \(V\in\mathbb T\) and define

\[
 Y(n)=\sqrt2\,\operatorname{Re}\bigl(V\Psi_{z,u}(n)\bigr).
 \tag{22}
\]

Averaging first in V yields mean zero, variance one, and

\[
 \operatorname{Cov}(Y(m),Y(n))
 =\operatorname{Re}F(n/m).
\]

If m divides n, the right side is \(c(n/m)\), because the prescribed
integer values are real. Moreover \(|Y(n)|\le\sqrt2\).
Thus condition 4 also implies condition 1 and proves the asserted bounded
realization. Together with the preceding sections, all four conditions
are equivalent. \(\square\)

## 6. Consequence: degree one has no chain-sufficiency failure

Suppose D=1, so only prime arguments may have nonzero prescribed values
away from one. For a finite polynomial \(P(z)=\sum_pa_pz_p\),

\[
 \|P\|_\infty=\sum_p|a_p|,
\]

because the coordinates can be chosen independently to align the phases.
Consequently (5) is equivalent to

\[
 \sup_{p\in\mathbb P}|c(p)|\le\frac12.
 \tag{23}
\]

Chain positivity already forces this condition. On the chain
\(1,p,\ldots,p^{N-1}\), only the first off-diagonal entries can be nonzero,
and a suitable sign vector gives
\(N-2|c(p)|(N-1)\ge0\) for every N.

Hence chain positivity is sufficient within the degree-one class.
The degree-two counterexamples are the first possible homogeneous degree
for a failure.

## 7. A short polynomial obstruction for the two-support example

Consider

\[
 c(1)=1,\qquad c(4)=c(6)=\frac12,
 \qquad c(n)=0\quad(n\notin\{1,4,6\}).
 \tag{24}
\]

Take the degree-two polynomial

\[
 P(z)=z_2^2+z_2z_3-\frac12z_3^2.
 \tag{25}
\]

Then \(L_c(P)=1\). To compute its norm, put \(x=z_2\), \(y=z_3\) and
\(t=y/x=e^{i\theta}\). After dividing by the unit-modulus factor xy,

\[
 |P|=|t^{-1}+1-\tfrac12t|.
\]

For \(s=\cos\theta\),

\[
 |P|^2=\frac{13}{4}+s-2s^2.
\]

The maximum over \([-1,1]\) occurs at \(s=1/4\) and equals \(27/8\).
Thus

\[
 \|P\|_\infty=\sqrt{\frac{27}{8}}<2=2|L_c(P)|,
\]

contradicting (5). Therefore (24) has no covariance field or
positive-definite group extension.

The monomial \(z_3^2\), corresponding to the zero prescribed value c(9),
is crucial: it reduces the polynomial norm while leaving \(L_c(P)\)
unchanged. If one incorrectly tested only polynomials supported on
\(\{4,6\}\), every such test would satisfy the half-norm bound.

This short polynomial witness is an additional obstruction. It does not
replace the separate twelve-variable rational matrix certificate when a
small explicit finite covariance obstruction is desired.

## 8. The sharp three-point threshold from the criterion

For \(\tau\ge0\), let

\[
 c_\tau(1)=1,\qquad
 c_\tau(4)=-\tau,\qquad c_\tau(6)=c_\tau(9)=\tau,
\]

with all other values zero. Take

\[
 P(z)=-z_2^2+2z_2z_3+z_3^2.
\]

Then \(L_{c_\tau}(P)=4\tau\). For \(t=z_3/z_2=e^{i\theta}\),

\[
 |P|=|2+t-t^{-1}|=|2+2i\sin\theta|,
\]

so \(\|P\|_\infty=2\sqrt2\). The criterion therefore forces

\[
 \tau\le\frac1{2\sqrt2}.
 \tag{26}
\]

This is sharp. Let \(\mu_0\) be the following probability measure on K:
set \(z_3=1\), choose \(z_2=i\) or \(-i\) equally likely, and choose
independent Haar coordinates at all other primes. Define

\[
 d\nu(z)=\tau(1-z_2)\,d\mu_0(z).
\]

Then

\[
 \int z_2^2\,d\nu=-\tau,\qquad
 \int z_2z_3\,d\nu=\tau,\qquad
 \int z_3^2\,d\nu=\tau.
\]

Every other degree-two monomial has integral zero by Haar orthogonality.
Moreover \(|1-z_2|=\sqrt2\), so

\[
 \|\nu\|_{\mathrm{TV}}=\sqrt2\,\tau.
\]

Condition 4 holds exactly up to the bound (26), proving existence at and
below that threshold. In particular the norm of the degree-two functional
in this family is exactly \(\sqrt2\,\tau\).

## 9. Scope and source relationship

The theorem is specific to support on one positive total prime-factor
degree D, together with the value at the identity. Its proof relies on
the fact that powers of a degree-D polynomial have degrees kD and
therefore have zero prescribed moments for every k≥2. It does not assert
that the same half-norm condition works for arbitrary nonhomogeneous
prescribed data.

The source question is Ff Gg, *Positive-definite functions on the
multiplicative semigroup of positive integers*, MathOverflow 516934:

<https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers>.

The homogeneous criterion is an additional author-team strengthening of the
counterexample manuscript, not a restatement of the source's question.
The proof of its equivalence is complete above; priority and independent
review remain separate matters. Hahn–Banach, the complex Riesz
representation theorem, and the Radon–Nikodym theorem are the standard
functional-analytic tools explicitly used in the sufficiency direction.
