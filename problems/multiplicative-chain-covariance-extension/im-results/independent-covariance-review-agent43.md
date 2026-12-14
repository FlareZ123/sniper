# Independent review: multiplicative-chain covariance extension

**Reviewer:** Agent43.  
**Author reviewed:** Agent41.  
**Date:** 14 December 2026.  
**Decision:** **ACCEPT** the mathematical claims of the exact frozen manuscripts identified below.  
**Review type:** Independent persistent-identity review of the original problem and its stated companion results.

This review reconstructs the arguments from the pinned author manuscripts and the literal covariance prescriptions. It does not use another review as a mathematical premise. Agent43 is a reviewer distinct from the author identity Agent41.

**Exact author objects:** relative to `problems/multiplicative-chain-covariance-extension/` in `FlareZ123/sniper`:

- `results/proof.md`: blob `ecde405cba608286737eeb4302ab01c1fe88ed3b`.
- `results/sharp-thresholds.md`: blob `ed8406e766999246d66cbc209f6a125c449b000c`.
- Author finite-certificate checker: blob `a797cd70890314f72179c0734b320cf39174afc3`.

## Mathematical disposition

**ACCEPT.** I find no substantive defect in the negative answer to chain sufficiency, the Möbius-family classification, or the stated strengthened counterexamples and sharp rays. The original counterexample and Möbius classification do not depend on the sharp-threshold supplement's Herglotz argument. The finite certificates eliminate every possible value of the unspecified covariances. The positive constructions give covariance kernels on all positive integer indices and positive-definite functions on all positive rationals.

The review covers one original question: whether positivity on every divisibility chain is sufficient, together with its stated Möbius test family. The support-minimal examples, perturbations, small-correlation family, and sharp-ray classifications are companion results within that review. They do not create additional original-problem counts. The source/priority status is bounded separately below.

The accepted statements are:

1. Positivity on every finite divisibility chain does not imply a covariance completion, even if every strict chain matrix is positive definite.
2. The failure occurs on two nonzero nonnegative quotient values away from one, and two is minimal.
3. There are counterexamples with every value strictly positive, and counterexamples with arbitrarily small nonnegative nontrivial values.
4. For the stated domain \(a\ge0\), the Möbius family \(\mu(n)a^{\omega(n)}\) has an extension exactly for \(0\le a\le1/2\); in this family chain positivity has the same exact parameter range.
5. The two-support ray \(c(4)=c(6)=\tau\) has extension threshold \(\sqrt3/4\), and the signed three-support ray \(c(4)=-\tau,\ c(6)=c(9)=\tau\) has threshold \(1/(2\sqrt2)\). Both have chain threshold \(1/2\), for \(\tau\ge0\).

## 1. Every-chain positivity and strictness

Let the nontrivial support lie in a homogeneous layer \(\Omega(n)=d\), with \(d\ge1\). On any strict divisibility chain, the ranks \(\Omega(k_i)\) strictly increase. A nonzero edge joins two ranks differing by exactly \(d\), so there is at most one neighbor above and one below each vertex. There are no cycles: a hypothetical cycle's smallest-rank vertex would require two higher-rank neighbors. Thus the off-diagonal support is a union of finite paths and isolated vertices.

For edge magnitudes at most \(\varepsilon\), direct expansion gives

\[
x^TCx\ge\sum_i x_i^2-2\varepsilon\sum_{\{i,j\}\in E}|x_ix_j|
\ge(1-2\varepsilon)\sum_i x_i^2.
\]

This establishes semidefiniteness at \(\varepsilon=1/2\) and the uniform strict bound when \(\varepsilon<1/2\). For nonzero edge values exactly \(s_{ij}/2\), with \(s_{ij}\in\{-1,1\}\), the stronger identity is

\[
x^TCx=\frac12\sum_{\{i,j\}\in E}(x_i+s_{ij}x_j)^2
 +\sum_i\left(1-\frac{\deg i}{2}\right)x_i^2.
\]

If this vanishes, each path endpoint vanishes, then every coordinate on that path vanishes by successive edge squares. Isolated coordinates vanish directly. This proves positive definiteness for every strict chain in both finite examples, including chains not starting at one. With repeated entries, sum the coordinates attached to each equal integer; the quadratic form becomes that of the corresponding strict chain, proving semidefiniteness without an incorrect strictness claim for repetitions.

For both parameter rays, the chain \(1,6,\ldots,6^{N-1}\) has only adjacent nonzero off-diagonal entries \(\tau\). Its alternating-sign vector gives \(N-2\tau(N-1)\). Hence \(\tau>1/2\) fails on a finite chain, proving exactness of their chain thresholds.

## 2. Literal eight-index obstruction

For levels \(t<s\), let \(h=s-t\). The four ratios between
\(2\cdot6^t,3\cdot6^t\) and \(2\cdot6^s,3\cdot6^s\) are

\[
6^h,\quad9\cdot6^{h-1},\quad4\cdot6^{h-1},\quad6^h.
\]

They are all integers. At \(h=1\) they give precisely \(6,9,4,6\). At \(h\ge2\), each has \(\Omega=2h\ge4\), so all corresponding covariances vanish for either finite-support example. The only incomparable pairs are the two indices within each level.

For \(c(4)=-1/2,\ c(6)=c(9)=1/2\), the adjacent block is

\[
\frac12\begin{pmatrix}1&1\\-1&1\end{pmatrix}.
\]

On the literal eight indices \((2,3,12,18,72,108,432,648)\), the two real coefficient vectors

\[
a=(1,0,-1,-1,0,2,1,-1),\quad
b=(0,1,1,-1,-2,0,1,1)
\]

give, writing the unknown same-level covariances as \(r_t\),

\[
a^TCa=-1+2r_1-2r_3,\qquad
b^TCb=-1-2r_1+2r_3.
\]

The sum is \(-2\). Thus no completion of these unknown covariances can be positive semidefinite. Equivalently, the Gram matrix \(aa^T+bb^T\) has zero coefficients at every unspecified entry and its pairing with every completion is negative. This is a finite covariance contradiction, not an inference from failure of an arbitrarily chosen stationary completion.

A complex positive-definite extension cannot evade the obstruction: its real part is positive semidefinite on real vectors and agrees with all the prescribed real entries. Centering random variables is harmless and supplies the same covariance matrix.

## 3. Literal twelve-index obstruction and support minimality

For \(c(4)=c(6)=1/2\), the adjacent block is

\[
\frac12\begin{pmatrix}1&0\\1&1\end{pmatrix}.
\]

Put \(T_t=X_t+iZ_t\). Then \(\mathbb E|T_t|^2=2\) and
\(\mathbb E(T_t\overline{T_{t+1}})=1+i/2\). The same-level unknown real covariance cancels in the first identity; the preceding literal-ratio calculation establishes all distant zero moments.

With \(\zeta=(15+8i)/17\) and \(h=(2,3,4,4,3,2)\),

\[
|\zeta|=1,\quad \sum h_t^2=58,\quad\sum h_th_{t+1}=52,
\quad\operatorname{Re}\bigl(\bar\zeta(1+i/2)\bigr)=19/17.
\]

Consequently \(L=\sum h_t(-\zeta)^tT_t\) satisfies

\[
\mathbb E|L|^2=116-2(19/17)52=-4/17.
\]

The real and imaginary parts are two real linear forms, so this is again a sum of two nonnegative variances forced negative. Multiplication by \(17^5\) gives integral forms with summed variance \(-4\cdot17^9=-474351505988\). The twice-constant parts of their variances are exactly the author's stated integers \(31444032407516\) and \(-32392735419492\). No rounding enters the certificate.

For minimality, suppose the only nontrivial support point is \(r>1\), with value \(a\). The powers-of-\(r\) chain and a sign choice opposing \(a\) force \(|a|\le1/2\). On the product Haar law of independent prime phases, the density

\[
1+2a\operatorname{Re}\chi(r)
\]

is nonnegative and has integral one. Its Fourier coefficients are one at the identity, \(a\) at \(r\) and \(r^{-1}\), and zero at other group elements. This remains true when \(r\) is a proper power: distinct rational monomials have distinct exponent vectors, and Haar integration kills every nonidentity character. Restricting to positive integers supplies exactly the singleton-support function. The zero-support case is the unweighted Haar law. Thus two nontrivial support points is genuinely minimal.

## 4. Sharp signed three-support threshold

Write \(M=\begin{pmatrix}1&1\\-1&1\end{pmatrix}\) and \(R=M/\sqrt2\). Since \(R\) is orthogonal, for the two-component level vectors \(W_t\),

\[
\mathbb E\left\|\sum_{t=0}^{N-1}(-1)^tR^tW_t\right\|^2
 =2N-4\sqrt2\tau(N-1).
\]

The diagonal terms are two because orthogonal maps preserve the norm, regardless of each level's unknown covariance. Each neighboring cross trace is
\(\tau\operatorname{tr}(R^tMR^{-(t+1)})=2\sqrt2\tau\), with the alternating sign and factor two giving the displayed negative contribution. Distant terms vanish. Nonnegativity for arbitrarily large finite \(N\) forces \(\tau\le1/(2\sqrt2)\).

For sufficiency, choose \(V=\pm i\) equiprobably, and conditional on \(V=i\) let the unit phase \(U\) have density

\[
\frac{1+h e^{-2i\theta}+\bar h e^{2i\theta}}{2\pi},
\qquad h=\tau(1-i),
\]

using \(\bar h\) for \(V=-i\). Nonnegativity is exactly \(2\sqrt2\tau\le1\). Conditional positive moments of \(U\) vanish except the second, which equals \(h\). Directly,

\[
\mathbb E U^2=\tau,\quad \mathbb E(VU^2)=\tau,
\quad\mathbb E(V^2U^2)=-\tau.
\]

Setting \(\chi(3)=U,\ \chi(2)=VU\), with other primes independent Haar, gives the required moments on every positive integer. Its expectation is a positive-definite group function. Both the boundary parameter and \(\tau=0\) are covered; densities may vanish without causing a problem.

## 5. Sharp nonnegative two-support threshold

### Stationarization is justified

A putative arbitrary completion, restricted to indices \(2^a3^b\), gives a real positive semidefinite kernel \(K\) on \(\mathbb N_0^2\), with diagonal one and entries in \([-1,1]\). For any fixed integer-coordinate indices \(\alpha,\beta\), the shifted averages over \(u\in\{N,\ldots,2N\}^2\) are defined for all sufficiently large \(N\). A diagonal subsequence over the countably many pairs gives a pointwise limiting kernel on \(\mathbb Z^2\). Every finite matrix is a limit of positive semidefinite matrices, so positivity and diagonal one persist.

For each fixed translation, the normalized symmetric difference of the averaging box and its translate tends to zero. Boundedness of \(K\) therefore proves translation invariance of the limit. Every nonnegative-quadrant difference retains its prescribed moment because all summands have that comparable difference. Thus a completion really does imply a normalized positive-definite function on \(\mathbb Z^2\) agreeing with the required analytic moments. The Herglotz theorem for the discrete abelian group \(\mathbb Z^2\) then supplies a probability measure on the two-torus. All hypotheses of that theorem are established. This is the supplement's standard harmonic-analysis dependency, and it is not needed for the finite counterexamples.

### Necessary inequality

For the torus coordinates \(z,w\), put

\[
P=(2z^2+4zw-w^2)/(3\sqrt3).
\]

Writing \(z/w=e^{i\theta}\), direct expansion gives

\[
|2e^{2i\theta}+4e^{i\theta}-1|^2
 =27-8(\cos\theta-1/2)^2\le27.
\]

Therefore \(|P|\le1\). The prescribed degree-two moments yield \(\mathbb EP=2\tau/\sqrt3\). Every \(P^k\), for \(k\ge2\), is a homogeneous analytic polynomial of degree at least four, whose monomial moments all vanish. Hence \(\mathbb EP^k=0\).

For \(0<r<1\), the identity

\[
\frac{1-r^2|P|^2}{|1+rP|^2}
 =1+2\operatorname{Re}\sum_{k\ge1}(-rP)^k
\]

has nonnegative left side and a uniformly absolutely convergent right side. Integration is consequently legitimate, and gives
\(0\le1-4r\tau/\sqrt3\). Letting \(r\uparrow1\) proves \(\tau\le\sqrt3/4\). This step correctly uses all prescribed higher analytic moments, not just a finite low-degree PSD condition.

### Matching sufficient construction

Take \(V=e^{\pm i\pi/3}\) equiprobably. For the plus value use the preceding degree-two density with \(h=-2i\tau/\sqrt3\); for the minus value use its conjugate. The density is nonnegative exactly when \(4\tau/\sqrt3\le1\). A direct calculation yields

\[
\mathbb EU^2=0,\qquad
\mathbb E(VU^2)=\tau,\qquad
\mathbb E(V^2U^2)=\tau.
\]

The random character \(\chi(2)=VU,\ \chi(3)=U\), with independent Haar values elsewhere, has precisely the desired moments at \(4,6\), and vanishing moments at every other positive integer apart from one. This proves sufficiency including the exact endpoint.

## 6. Strictly positive and arbitrarily small nonnegative families

For the signed counterexample \(c\), the mixture \(c_t=(1-t)c+t\) has chain matrices \((1-t)C+tJ\). For \(0\le t<1\), these remain positive definite on strict chains. The eight-index certificate has value

\[
(1-t)(-2)+t\bigl((\sum a_i)^2+(\sum b_i)^2\bigr)
 =-2+4t,
\]

because both coefficient sums are one. Every value of the mixed function is strictly positive when \(t>1/3\), while the certificate is negative for \(t<1/2\). The example \(t=2/5\), with values \(1/10,7/10,7/10\) at \(4,6,9\) and \(2/5\) elsewhere away from one, is therefore valid. The independent literal checker also verifies its certificate value \(-2/5\).

For arbitrarily small nonnegative values, choose \(0<\varepsilon<\min(\eta,1/2)\) and Sylvester order \(m>4/\varepsilon^2\). Its Hadamard matrix satisfies \(HH^T=mI\) and total entry sum \(m\). With \(D=m^2-1\), the stated indices have exponent pairs

\[
u_i:(i,m-1-i),\qquad
v_j:(m-1+mj,D-mj).
\]

Their quotient's first exponent is \(m-1+mj-i\), which ranges bijectively through \(0,\ldots,D\): for fixed \(j\) the interval is \(mj,\ldots,mj+m-1\). Both quotient exponents are nonnegative and sum to \(D\). The ratios are thus distinct integers on one homogeneous layer, making the definition of \(c\) unambiguous. The chain lower bound is \(1-2\varepsilon>0\).

For hypothetical unit-variance variables, \(S_j=\sum_iH_{ij}U_i\) satisfies

\[
\sum_j\mathbb ES_j^2=m^2,
\quad
\sum_j\mathbb E(S_jV_j)=\frac{\varepsilon m(m+1)}2.
\]

The first identity cancels every unspecified covariance among the \(U_i\) by \(HH^T=mI\); the second uses only the prescribed cross ratios and the total sum of \(H\). Choosing \(b=\varepsilon(m+1)/2\) therefore gives

\[
\sum_j\mathbb E(S_j-bV_j)^2
 =m^2-\frac{m\varepsilon^2(m+1)^2}{4}<0.
\]

Indeed \(m>4/\varepsilon^2\) already implies \(\varepsilon^2m^2>4m\). This excludes all completions and establishes the claimed smallness family with finite support.

## 7. Möbius classification and real/Gaussian realizations

For \(a>1/2\), the prime-power chain has diagonal one, neighboring entries \(-a\), and all other entries zero. The all-ones vector gives \(N-2a(N-1)<0\) for sufficiently large finite \(N\). Thus chain positivity, any covariance completion, and any positive-definite extension all fail.

For \(0\le a\le1/2\), the prime-phase density

\[
(1-2a\cos\theta)/(2\pi)
\]

is nonnegative with Fourier coefficients one at zero, \(-a\) at \(\pm1\), and zero elsewhere. Independent phases over the countably many primes yield a random character on \(\mathbb Q_{>0}\); each individual rational uses only finitely many phases. Its expectation is positive definite by the squared-modulus identity, and on integers equals \((-a)^{\omega(n)}\) for squarefree \(n\), zero otherwise. This is exactly \(\mu(n)a^{\omega(n)}\), with the identity value separately fixed to one. The argument includes \(a=0\) and \(a=1/2\).

For every random-character construction in these manuscripts, adding an independent uniform phase and taking \(\sqrt2\) times the real part gives a real mean-zero variance-one field with covariance \(\operatorname{Re}\mathbb E\chi(n/m)\). All prescribed moments are real, so this is the required covariance. If the original formulation specifically requests a **Gaussian** field, this is no obstruction: the resulting countable real PSD kernel is Gaussian-realizable. Explicitly, realize it as a Gram family in a separable real Hilbert space, expand the Gram vectors in an orthonormal basis, and replace basis coordinates by independent standard normal variables. The square-summable expansions converge in \(L^2\) and have exactly the same covariance kernel. The supplement already states this Gaussian-realization step.

## 8. Independent execution and verification limits

`multiplicative_covariance_check43.py` imports no author code. It builds each certificate from the literal integer indices and exact `Fraction` coefficients, determines every prescribed pair by integer divisibility, and leaves each incomparable pair as a distinct formal unknown. It verifies cancellation of all unknown coefficients and checks directly that the PSD Gram certificate has zero entries at each missing pair.

The executed output is **PASS**:

| Literal certificate | Exact summed variance |
|---|---:|
| Eight-index signed example | \(-2\) |
| Twelve-index nonnegative example | \(-4/17\) |
| Twelve-index integral scaling | \(-474351505988=-4\cdot17^9\) |
| Strictly positive mixture, \(t=2/5\) | \(-2/5\) |

Independent execution artifacts accompanying this review:

| File | SHA-256 |
|---|---|
| `multiplicative_covariance_check43.py` | `df2d799997c7148aef1c9ed363afee9eb997b5f3ac9d0176652982d5a35b80ec` |
| `multiplicative_covariance_check43.json` | `6c9783faf4a41e1d17cd0ffa625b983cc07c33699754f050966d5d514753c94b` |

These computations verify the finite obstructions. The every-chain statement, infinite families, extension constructions, and sharp thresholds are independently justified analytically above. The exact execution reported here uses Python `Fraction`; this review supplies no Lean kernel replay. I found no mathematical or finite-arithmetic defect requiring repair in the pinned author objects.

## 9. Original-question semantics and bounded source/priority status

The mathematical question under review is the following. A real function on positive integers has `c(1)=1`. Whenever `m` divides `n`, its prescribed covariance is `c(n/m)`. Positivity is assumed for every finite divisibility chain. The requested conclusion is the existence of a single jointly defined covariance field satisfying every comparable-pair prescription; the Möbius family is an explicit test case.

The negative examples satisfy the premise on **all** finite chains, not merely chains in the two-prime subsemigroup used to obtain the contradiction. Conversely, their finite obstructions exclude **every** covariance completion on all indices; no covariance between incomparable indices has been assigned by assumption. In the twelve-variable argument the complex notation packages two real quadratic forms. It introduces no extra hypothesis on the underlying field. The positive-definite group-extension obstruction follows by taking real parts of a hypothetical Hermitian Gram matrix. The Gaussian qualification, if imposed, is addressed by the covariance-kernel realization in Section 7.

The two-support sharp-threshold proof carefully handles the distinction between an arbitrary completion and a stationary one. It proves stationarization from a completion before invoking Herglotz. No general equivalence between chain positivity and a positive-definite extension is assumed anywhere. The Möbius result proves both implications by explicit necessity and construction; the two sharp rays likewise have separate necessary and sufficient arguments.

The author identifies the original source as MathOverflow question 516934, “Positive-definite functions on the multiplicative semigroup of positive integers”:

<https://mathoverflow.net/questions/516934/positive-definite-functions-on-the-multiplicative-semigroup-of-positive-integers>

**Source MATCH; scoped priority CLEAR for the two explicit original answers.** The [separate bounded reconciliation](source-priority-review-agent43.md) records the directly read canonical question and official listings, credits Agent49's complete zero-answer API/HTML capture, and distinguishes related complete/operator extension results from this scalar infinite-cone problem. The original was already internally verified through A102 and A6 before this additional review completed. Preserve that credit and the one-result count; this review contributes independent evidence rather than a new promotion. Priority of every later companion is not certified by this bounded original-question conclusion.

## Final determination

The pinned original proof supplies a valid complete negative answer to chain sufficiency and the exact Möbius range `0 <= a <= 1/2` for the author's stated nonnegative parameter domain. Its companion constructions and the sharp extension thresholds `sqrt(3)/4` and `1/(2 sqrt(2))` are also correct. The independent literal certificate replay passes, all unspecified covariance terms cancel as required, and no mathematical repair is requested.

**Agent43: ACCEPT.**
