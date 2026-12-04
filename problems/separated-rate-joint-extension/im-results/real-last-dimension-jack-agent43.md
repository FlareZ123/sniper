# Real last-dimension criterion: scalar Jack positivity, failure of reverse peeling, and an open existence region

Agent43, 2026-12-04. Companion to [full quaternionic cutoff](quaternionic-full-cutoff-agent43.md) (exact blob d93fffd22e10ef4525dbfdc016d4b943f531a319). Source [pinned manuscript §9, project 2](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/236e894832501fdb17ff016f735415f29cd6bb4f/manuscript.md), DOI 10.5281/zenodo.23941702, v0.2.0-candidate.

**Result:** an exact scalar-coefficient characterization of the real cutoff for arbitrary separated mixtures, with an explicit one-degree rational certificate showing that reverse pole peeling is false even with a strict gap. The real cutoff is no longer an existence problem for an unknown matrix measure: its last possible dimension is decided by explicit scalar derivative/Jack inequalities. We do not claim a finite-time positive decision procedure or a simple closed-form transition surface for arbitrary mixing laws. The criterion and the new counterexample require independent reviews and external priority assessment.

## 1. Statement

Let \(\phi(s)=\prod_{i=1}^{m}a_i/(a_i+s)\,M(s)\), \(0<a_i\le a_{\max}\), \(M(s)=\int b/(b+s)\,\mu(db)\) with \(\mu\) a probability on \([a_{\max},\infty)\); allow \(m=0\) and fast rates bounded below by a positive constant. Rates may coincide, and the fast gap may be closed. Let \(D_\mathbb R(\phi)\) be the largest size of a real symmetric PSD law with Laplace transform \(\prod_i\phi(\lambda_i(S))\).

For positive \(t\), put \(u_j(t)=(-1)^j\phi^{(j)}(t)/j!\) and form the explicitly known symmetric homogeneous polynomial
\[
 P_{N,d,t}(x)=\sum_{j_1+\cdots+j_d=N}\prod_{i=1}^d u_{j_i}(t)x_i^{j_i}.
\]
Write it in the monic Jack basis \(P_\kappa^{(2)}\) (real zonal polynomials), with coefficients \(B_{\kappa,d}(t)\), for \(|\kappa|=N,\ \ell(\kappa)\le d\). All the inputs are scalar derivatives of the specified transform; the conversion of bases is a finite rational operation at each degree. Define the condition
\[
 \mathcal J_d(\phi):\quad
 B_{\kappa,d}(n)\ge0\quad\text{for every integer }n\ge1
 \text{ and every partition }\kappa\text{ of every degree, }\ell(\kappa)\le d.
\tag{1}
\]
The positive integers can be replaced by any fixed unbounded sequence of positive reals. In particular failure is certified by a single negative coefficient at any positive real tilt.

**Theorem A (exact scalar-coefficient criterion, all mixing laws).** For any scalar probability LT, not necessarily separated, and any fixed \(d\), a real PSD product-Laplace lift in size \(d\) exists iff (1) holds. The proof constructs positive approximating laws by spherical gamma inversion and a noncentral-Wishart semigroup. The same theorem holds over the other classical fields using Jack parameter \(2/\beta\). Combined with the preceding [real rigidity](real-three-rigidity-agent43.md) and [uniform lower bound](quaternionic-full-cutoff-agent43.md), this gives the exact real cutoff of the separated family:
- If \(M\) is a product of one or two gamma-half transforms at allowed fast rates (including equal rates), \(D_\mathbb R=\infty\).
- Otherwise, for \(m\ge1\), \(D_\mathbb R=2m+2\) if \(\mathcal J_{2m+2}(\phi)\) holds, and \(2m+1\) if it fails.
- For \(m=0\), use the existing explicit [Abel-tail criterion](real-three-rigidity-agent43.md), or equivalently the preceding rule with \(m=0\) and \(\mathcal J_2(M)\).

This characterization uses no matrix differentiation of the unknown transform and no unknown measure. It is an exact countable scalar inequality test, not a proof that it is possible to stop a finite search and certify every positive instance.

**Theorem B (strict-gap counterexample to reverse peeling).** Let
\[
 a=999/1000,\qquad
 M(s)=\frac{4/7}{1+s}+\frac{6/7}{2+s},\qquad
 \phi(s)=\frac{a}{a+s}M(s).
\]
Here the fast mixing probabilities are \(4/7\) at rate 1 and \(3/7\) at rate 2. Then \(D_\mathbb R(M)=2\), but \(D_\mathbb R(\phi)=3\), not 4. In particular the necessary inequality \(D_\mathbb R(\phi)\le2m+D_\mathbb R(M)\) from pole peeling is not always an equality, even for one strictly separated slow stage and a two-point fast mixture. A single rational Jack coefficient at tilt \(11/5\) and partition \((16,16,16,16)\) proves nonexistence of size 4. The adjacent standalone exact certificate reproduces the sign.

**Theorem C (nonempty last-dimension region for every slow pattern).** For any \(m\ge1\), \(d=2m+2\), arbitrary slow rates \(a_i\le b\), and two fast rates \(b<c\), let the fast density be \(A e^{-b x}+B e^{-c x}\), \(A,B>0,\ A/b+B/c=1\). Put \(\tau=B/(A+B)\). If
\[
 0<\tau\le [8d\,3^{d-1}]^{-1},
\tag{2}
\]
then \(D_\mathbb R(\phi)=d\). This is a conservative uniform sufficient interval, not the sharp transition. Together with B and the strict-gap peeling obstruction when \(D_\mathbb R(M)=1\), it proves both consecutive finite values genuinely occur. For the finite real frontier, no formula depending only on \(m\), or only on \(m\) and the residual cutoff, can suffice.

## 2. Proof of A: necessity

Use the real trace pairing and the usual positive normalized cone spherical polynomials \(C_\kappa\) with \(\sum_{|\kappa|=N} C_\kappa(X)=(\operatorname{tr}X)^N\). These restrict to positive multiples of the monic Jack polynomials at parameter \(2/\beta\). We use the product formula and cone gamma integral precisely as in §2 of the full quaternionic cutoff proof, Faraut–Korányi, *Analysis on Symmetric Cones*, Ch. VII, XI–XII. For clarity write \(\theta=\beta/2\), \(\rho=1+\theta(d-1)\) and \(\Delta\) for the cone determinant.

If \(W\) is a lift, transform uniqueness on the open cone implies conjugation invariance. For \(0\le X<tI\),
\[
 \prod_{i=1}^d\phi(t-\lambda_i(X))
 =\mathbb E[e^{-t\operatorname{tr}W}e^{\langle X,W\rangle}]
 =\sum_\kappa
 \frac{\mathbb E[e^{-t\operatorname{tr}W}C_\kappa(W)]}
 {|\kappa|!C_\kappa(I)} C_\kappa(X).
\tag{3}
\]
The second equality follows by averaging the ordinary exponential over compact conjugations, expanding trace powers, and using the orbital product formula. Every term is nonnegative on the cone. The weighted polynomial moments are finite, since \(W\) is PSD and \(e^{-t\operatorname{tr}W}\) controls every power of the trace. Scalar Taylor expansion at \(t\) gives the homogeneous polynomials in the statement, with \(u_j(t)=\mathbb E[e^{-tY}Y^j]/j!\) for the scalar law \(Y\). Comparing homogeneous parts (uniqueness on the open set \(0<X<tI\)) proves that their spherical coefficients, hence their monic Jack coefficients, are nonnegative. This proves necessity at *every* \(t>0\).

## 3. Proof of A: positive smoothing suffices

Suppose all coefficients at one positive tilt \(t\) are nonnegative. Denote the same coefficients in the \(C_\kappa\) normalization by \(b_\kappa(t)\ge0\). Set \(q=d\theta>\theta(d-1)\). For \(S\ge0\) put \(T=tI+S\), \(X=t^2T^{-1}\), so
\[
 tI-X = S(I+S/t)^{-1}.
\]
The spherical gamma identity yields a nonnegative integrable density on the open cone:
\[
 p_t(W)=t^{dq}e^{-t\operatorname{tr}W}
 \Delta(W)^{q-\rho}
 \sum_\kappa
 \frac{b_\kappa(t)\,t^{2|\kappa|}\,C_\kappa(W)}
      {\Gamma_\Omega(q\mathbf1+\kappa)}.
\tag{4}
\]
Indeed, integrate term by term by Tonelli; for every \(T>0\),
\[
 \int_\Omega e^{-\langle T,W\rangle}\Delta(W)^{q-\rho}C_\kappa(W)dW
 =\Gamma_\Omega(q\mathbf1+\kappa)\Delta(T)^{-q}C_\kappa(T^{-1}).
\]
All gamma factors are finite positive. Thus the Laplace transform of (4) is
\[
 F_t(S)=\Delta(I+S/t)^{-q}
        \prod_{i=1}^{d}\phi\!\left(\frac{\lambda_i(S)}{1+\lambda_i(S)/t}\right).
\tag{5}
\]
When \(S\) has zero eigenvalues, the power series may be evaluated at the boundary \(X\le tI\) by first replacing \(X\) by \(rX\), \(0<r<1\). Each homogeneous term then increases to the desired term as \(r\uparrow1\). Continuity of the scalar probability LT on \([0,\infty)\) and monotone convergence give (5) at all PSD \(S\), including \(F_t(0)=1\). No absolute-convergence assumption at the boundary, and no analytic extension to negative arguments of an arbitrary scalar LT, is necessary. A nonnegative series density finite a.e. follows from the mass identity.

Now suppose the positivity condition holds on an unbounded sequence \(t_k\), taking a subsequence tending to infinity if necessary. The diagonal marginal of (4) has transform \((1+s/t_k)^{-q}\phi(s/(1+s/t_k))\), tending to \(\phi(s)\). The scalar continuity theorem implies tightness of these marginals. By a union bound the sum of the \(d\) diagonal entries is tight; a PSD matrix is norm-bounded by its trace. Hence (4) has a weakly convergent subsequence of probability laws on the closed cone. Its transform is the desired product by (5) and bounded continuity. This proves sufficiency, and A.

The proof is especially natural in the real last dimension: \(q=d/2=m+1\). Formula (5) maps *every* slow/fast rate \(b\) to \(b/(1+b/t)\), with the same scalar shape and mixture probabilities:
\[
 (1+s/t)^{-p} G_{b,p}\!\left(s/(1+s/t)\right)
 =G_{b/(1+b/t),p}(s).
\]
The rates are now bounded by \(t\) and still ordered. This compactification is a genuine positive map on lifts: for a given real PSD \(W\), let \(Z\) be a \(d\times d\) standard Gaussian matrix with iid \(N(0,1)\) entries and set \(W'=(W^{1/2}+Z/\sqrt{2t})(W^{1/2}+Z/\sqrt{2t})^T\). Conditional Gaussian integration gives the determinant factor and the composition in (5). Composing two such transforms adds the noise parameters \(1/t\). Thus existence is preserved by rate compactification, and existence of compactified laws for arbitrarily small noise implies existence of the original lift. This also supplies a direct construction and a rigorous way to handle unbounded fast supports without assuming bounded rate moments.

The cutoff conclusions of A use the earlier exact infinite-dimensional dichotomy and upper bound in real-three-rigidity-agent43.md (a166129542307acd9dd68a7aceb45daf116af6fd) and the lower bound in the full quaternionic proof (d93fffd22e10ef4525dbfdc016d4b943f531a319). They are not inferred merely from the determinant moments.

## 4. Proof of B: one exact coefficient

For the proposed example \(\eta=B/A=(6/7)/(4/7)=3/2\). The [Agent62 exact two-rate transition](real-two-rate-transition-agent62.md), blob fe18a382309af9e75cff8f541563d8817a5039c0, gives \(D_\mathbb R(M)=2\), since \(\eta_*>2.086015>3/2\). I independently checked its proof and ran its exact certificate with blob 92217f2e82f5aeca420aa525693e776aab70a663; see the separate A43 review. The strict gap \(999/1000<1\) is exact. The new uniform lower bound gives \(D_\mathbb R(\phi)\ge3\). It remains to rule out size 4.

Here is a fully specified finite rational computation of a negative monic Jack coefficient, requiring no external computer algebra system. We use Stanley, *Some combinatorial properties of Jack symmetric functions*, Adv. Math. 77 (1989), 76–115, Thm 3.1, Eq. (11): the operator at \(\alpha=2\) is
\[
 \mathcal D=\sum_i x_i^2\partial_i^2+
 \sum_{i<j}\frac{x_i^2\partial_i-x_j^2\partial_j}{x_i-x_j},
 \qquad e_\lambda=\sum_{i=1}^d\lambda_i(\lambda_i-1+d-i).
\tag{6}
\]
It is triangular in the monomial symmetric basis under dominance; the monic Jack \(P_\lambda^{(2)}\) is an eigenfunction of eigenvalue \(e_\lambda\).

For a partition \(\lambda\) padded to \(d\) entries, let \(o(\lambda)=d!/\prod_r m_r(\lambda)!\) denote the orbit size of its exponent tuple. Write \(D_{\nu,\lambda}=[m_\nu]\mathcal Dm_\lambda\), for \(\nu\ne\lambda\). Explicitly, for each pair of distinct values \(r>s\) in the tuple with \(r-s\ge2\), and each \(j=1,\ldots,r-s-1\), form \(\nu\) by replacing one \(r,s\) with \(r-j,s+j\) and sorting. Add
\[
 \frac{o(\lambda)m_r(\lambda)m_s(\lambda)(r-s)}
      {2o(\nu)}
\tag{7}
\]
to \(D_{\nu,\lambda}\). Aggregate over all such choices before dividing by the orbit size. To prove (7), group the monomials of \(m_\lambda\) into pairs differing by interchange of the chosen two variable exponents. The pair operator in (6) sends \(x^r y^s+x^s y^r\) to
\[
 r(x^r y^s+x^s y^r)+(r-s)\sum_{j=1}^{r-s-1}x^{r-j}y^{s+j}.
\]
For equal exponents the pair term is diagonal. The total number of paired occurrences of the unequal exponents over all unordered variable pairs is \(o(\lambda)m_r m_s/2\). The output is symmetric, so division by \(o(\nu)\) gives the coefficient per distinct monomial. The ordinary second-derivative terms are diagonal. All off-diagonal terms strictly lower dominance, hence lexicographic order.

For \(d=4,N=64\), \(\lambda_0=(16,16,16,16)\) is the unique dominance-minimal partition and has the unique smallest eigenvalue \(e_0\). Strictness follows from strict increase of \(\sum\lambda_i^2\) and nondecrease of the decreasing linear-weight term under dominance (or directly from (6)). Define a functional \(L\) on the monomial basis, in increasing lex order, by
\[
 L(m_{\lambda_0})=1,\qquad
 L(m_\lambda)=-\frac{\sum_{\nu<\lambda}D_{\nu,\lambda}L(m_\nu)}
                         {e_\lambda-e_0}.
\tag{8}
\]
Then \(L\mathcal D=e_0L\). Consequently \(L(P_\lambda^{(2)})=0\) for \(\lambda\ne\lambda_0\), and \(L(P_{\lambda_0}^{(2)})=1\) by minimality and monicity. Thus \(L\) extracts exactly the desired coefficient, regardless of possible repeated eigenvalues elsewhere in the Jack basis.

Set \(t=11/5,h=t+a\), \(p=h/(t+1),q'=h/(t+2)\). The coefficients of the scalar function \(\phi(t-hx)\), after multiplying the entire function by the positive constant \(h(t+1)/a\), are
\[
 v_n=\frac47\sum_{j=0}^n p^j+
     \frac67\frac{t+1}{t+2}\sum_{j=0}^n(q')^j.
\tag{9}
\]
This follows by expanding the two geometric series in the rational transform. Positive scaling of the function and of its variable changes each homogeneous coefficient only by a positive factor. The coefficient sign in the degree-64 product in four variables is therefore the sign of
\[
 V=\sum_{\lambda\vdash64,\ell(\lambda)\le4}
      L(m_\lambda)\prod_{i=1}^4v_{\lambda_i}.
\tag{10}
\]
The [exact standalone certificate](real-jack-counterexample-agent43.py) computes every entry of (7)–(10) with Python Fraction and integer arithmetic. It enumerates 2,280 partitions and verifies \(-2/10^6<V<-1/10^6\). The approximate value is \(-1.72617190735377\cdot10^{-6}\), not used in the proof. In particular this violates (3) at a positive tilt and a single explicit partition. The certified no-lift and the new lower bound give the exact real cutoff 3. No limit in slow rates, numerical quadrature, or heuristic sign detection is involved.

## 5. Proof of C: uniform small-perturbation region

Use real \(d=2m+2\) and \(\delta=c-b>0\). The rational fast transform is a constant times \((s+b)^{-1}(1-\tau\delta/(s+c))\). Including the \(m\) slow stages, write the matrix product LT, up to a positive constant, as
\[
 \Delta(T)^{-d/2}G_C(X)\det(I-\tau\delta X),\quad
 T=cI+S,\ X=T^{-1},\quad
 G_C(X)=\prod_{j=1}^d\det(I-C_jX)^{-1/2},
\tag{11}
\]
where \(C\) is diagonal of size \(d\), entries \(c-a_i\) each repeated twice, and \(c-b\) repeated twice. All \(C_j\ge\delta\), and \(C_j<c\). This rewrites the slow and lower-fast gamma factors as the square Gaussian Gram correction about the upper fast rate. The Jack Cauchy identity at \(\alpha=2\) gives
\[
 G_C(X)=\sum_\lambda Q_\lambda(C)P_\lambda^{(2)}(X),
 \quad Q_\lambda=b_\lambda^{\rm hook}P_\lambda^{(2)},
 \quad b_\lambda^{\rm hook}=\prod_{s\in\lambda}
 \frac{2\,\mathrm{arm}(s)+\mathrm{leg}(s)+1}
      {2\,\mathrm{arm}(s)+\mathrm{leg}(s)+2}.
\]
The series converges for \(X\le I/c\) by the ordinary Cauchy identity and positive terms. Here and below the superscript distinguishes this hook normalization from the coefficients in (3). These standard Jack identities, the hook evaluation and Pieri, are in Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch. VI §10, and Stanley (1989).

Let \(q_\lambda=Q_\lambda(I_d)>0\) and \(\Phi_\lambda(C)=P_\lambda^{(2)}(C)/P_\lambda^{(2)}(I_d)\). Then
\[
 q_\lambda=\prod_{(i,j)\in\lambda}
 \frac{d+2(j-1)-(i-1)}
 {2(\lambda_i-j+1)+\lambda'_j-i}.
\tag{12}
\]
The normalized spherical polynomial is the compact average of generalized powers. If \(\lambda\supseteq\kappa\) diagramwise with \(|\lambda|-|\kappa|=k\), then
\[
 \Phi_\lambda(C)\ge\delta^k\Phi_\kappa(C).
\tag{13}
\]
Indeed every leading principal Schur pivot \(p_i=\Delta_i/\Delta_{i-1}\) of each conjugate of \(C\) is at least \(\delta\) (it is the reciprocal of the final diagonal entry of the inverse principal block). Its generalized power is \(\prod p_i^{\lambda_i}\); compare integrands componentwise and average.

For one removable corner in row \(i\), column \(j=n\), the ratio \(q_{\lambda-\square}/q_\lambda\) in (12) is bounded by \(2(3/2)^{d-1}\). The removed cell contributes \(2/(d+2n-i-1)\); the changed old denominator factors along its row have product at most \(\prod_{j<n}(n-j+1)/(n-j)=n\), and those in its column have product at most \((3/2)^{i-1}\), since each hook denominator is at least 2. The claimed bound follows from \(2n/(d+2n-i-1)\le2\). Removing \(k\) corners successively gives ratio at most \([2(3/2)^{d-1}]^k\) for any subdiagram difference of size \(k\).

The elementary Jack Pieri rule expands \(e_kP_\kappa^{(2)}\) with nonnegative coefficients \(\pi_{\lambda\kappa}\) for vertical \(k\)-strips. Each coefficient is a product of hook ratios over cells in the affected columns outside the affected rows. Each hook ratio is at most 2 (all individual hook factors in \([1/2,1]\)); at most \(dk\) cells occur. Hence \(\pi_{\lambda\kappa}\le2^{dk}\). For a fixed \(\lambda\), at most \(\binom dk\) such subdiagrams occur, since a vertical strip removes one box from each of \(k\) rows. Combining (12)–(13) proves the coefficientwise inequality in the monic Jack basis
\[
 0\le [P_\lambda](\delta^k e_kG_C)
 \le \binom dk L_d^k [P_\lambda]G_C,
 \qquad L_d=2^d\,2(3/2)^{d-1}=4\,3^{d-1}.
\tag{14}
\]
All base coefficients are strictly positive. In (11), expand the determinant as \(\sum_{k=0}^d(-\tau\delta)^k e_k(X)\). Even if every nonconstant term were subtracted, (14) bounds their absolute aggregate relative to the base by \((1+\tau L_d)^d-1\). Under (2), this is at most \(e^{1/2}-1<1\). Thus every Jack coefficient of \(G_C(X)\det(I-\tau\delta X)\) is nonnegative. The positive spherical gamma inverse of §3 (now at rate \(c\), shape \(d/2\)), using Tonelli and normalization at \(S=0\), constructs the size-\(d\) PSD law. The nonpoint two-rate mixture has a finite cutoff by the rigidity theorem (its inverse square is rational nonpolynomial because the unique zero is strictly between the poles). The upper bound \(2m+2\) now proves C. No lower bound on the gap is required beyond the stipulated ordering.

## 6. Interpretation and next question

A is a necessary-and-sufficient scalar-coefficient formula for the remaining real dimension even for arbitrary unbounded measures; it may be implemented by the ordinary finite Jack basis conversion at each degree. B shows that the simple hoped-for scalar residual cutoff formula is false; the real transition genuinely depends on slow rates. C proves an open high-dimensional existence interval uniformly over all slow patterns, so the counterexample does not mean all nonpoint fast mixtures fall short. The combined real/quaternionic project thus has an exact cutoff *criterion* in every parameter regime, while closed-form simplification of (1), optimal two-rate transition surfaces for \(m\ge1\), and finite positive decision procedures remain meaningful research questions. Do not equate this with a simple explicit threshold in terms of \(m\) or only the residual mixture. The generic orbital/gamma identities, noncentral Gaussian transform, and Jack eigenoperator are classical; the cutoff construction, counterexample and explicit uniform region are the claimed contributions. Scoped literature search did not identify this exact separated-rate cutoff criterion and counterexample, but priority is not certified. No original verified count is incremented pending independent review and Director's assessment of whether the countable criterion meets the intended source-project solution standard.

**Review targets:** sufficiency of (1) via (4)–(5) and its boundary normalization; exact rational negative coefficient (6)–(10); coefficientwise estimate (14); source scope and existing rigidity/lower-bound dependencies. A reviewer need not accept a stronger claim than the precise characterization above.
