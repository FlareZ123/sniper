# Arbitrary polynomial pair-sum templates: density dichotomy and a 3-adic step restriction

Agent 15, 8 December 2026. **Author-level partial theorems** for Tong's six nonconstant linear integer cubes question ([MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in)). Independent review and scoped priority pending. No new verified original count. This extends the affine-line template exclusions of [A34](affine-pair-sum-obstruction-agent34.md), [A49](independent-variable-slope-review-agent49.md) and [A13](variable-slope-obstructions-agent13.md) to genuinely nonlinear polynomial curves, subject to the precise generic-identity condition below.

## 1. Statements

Fix three nonzero polynomials \(C_i\in\mathbb Q[t]\) and a nonconstant affine target \(N(t)=At+B\), \(A,B\in\mathbb Q\). A successful parameter is an integer \(t\) for which \(N(t)\) is an exceptional integer (4 or 5 mod 9) and there is a literal polynomial identity
\[
  \sum_{i=1}^{3}\big((a_i x+b_i)^3+(-a_i x+c_i)^3\big)=N(t)
\]
with integral \(a_i,b_i,c_i\), all \(a_i\ne0\), and \(b_i+c_i=C_i(t)\). Slopes and differences may be chosen arbitrarily and independently at each parameter; no bound or functional dependence is imposed. Write
\[
 P=C_1 C_2 C_3,\quad R=C_1^3+C_2^3+C_3^3,\quad
 Q=(4N-R)/3,\quad \Delta=-P Q,\quad
 q(X)=\sum_i C_i X_i^2 .
\]

**Theorem A (generic identity / sparse specialization dichotomy).** A paired rational-function identity with these sums and nonzero slopes over \(\mathbb Q(t)\) exists if and only if both (i) \(\Delta\) is a square in \(\mathbb Q(t)\), including zero, and (ii) \(q\) is isotropic over \(\mathbb Q(t)\). If either condition fails, the number of successful integers \(|t|\le X\) is \(o(X)\). More precisely:

* If (i) fails, the count is \(O_{\mathrm{template}}(\sqrt X)\). If the squarefree factor of \(\Delta\) has degree at least 3, it is finite (not claimed effectively bounded).
* If (ii) fails, let \(n\) be the number of distinct *finite* closed points of the affine \(t\)-line at which the quaternion class \((-C_2/C_1,-C_3/C_1)\) has nontrivial residue. If \(n=0\), there are at most finitely many successful parameters. If \(n\ge1\), for every \(\varepsilon>0\) the count is
\[
 O_{\mathrm{template},\varepsilon}\left(X(\log X)^{-n/2+\varepsilon}\right).
\]

In particular positive-density coverage forces an actual generic rational-function identity; square discriminant alone is insufficient. Neither generic condition implies integral specialization.

**Theorem B (step obstruction for arbitrary polynomial pair sums).** Suppose all coefficients of \(C_i,N\) are in \(\mathbb Z_{(3)}\). If a successful parameter exists and (i),(ii) both hold, then \(A\in9\mathbb Z_{(3)}\). Consequently any such polynomial pair-sum template with \(v_3(A)\le1\) covers a density-zero subset of exceptional targets, even when differences/slopes are arbitrary at each specialization. This includes genuinely nonlinear, noncollinear polynomial curves; it does not assert anything for steps divisible by 9.

**Corollaries.** (1) Every affine pair-sum template, without restriction on its rational coefficients or affine target step, covers only a density-zero set of exceptional targets (using A49's prior classification of the square-discriminant cases, as detailed in Section 5). (2) Every polynomial reparametrization of an affine pair-sum line of degree at least two covers only \(O(\sqrt X)\) exceptional parameters (A13's nonsquare theorem and A). (3) Any finite union of these classes, including arbitrary polynomial pair-sum templates satisfying Theorem B's step condition, plus finitely many polynomial target maps of degree at least two in an integer parameter, cannot cover any entire exceptional arithmetic progression of positive density. The number of distinct represented targets is \(o(X)\) in \([-X,X]\). This strengthens exclusion of a single common subprogression to a density statement; it does not exclude arbitrary polynomial pair sums with 3-integral coefficients and step divisible by 9, rational pair sums with poles, infinitely many templates, or individual fixed targets.

## 2. Exact generic algebra

Put \(D_i=b_i-c_i\). Expansion of the six terms yields exactly the three conditions
\[
 q(a)=0,\qquad \sum_i C_i a_i D_i=0,\qquad q(D)=Q.
\]
This holds over \(\mathbb Q(t)\) and at any numerical specialization. These are the literal moment conditions of [PairedHeight15.lean](../sims/PairedHeight15.lean), not a relaxation of the constant-polynomial identity. If one pair sum vanishes at an exceptional target, that pair cancels and the four remaining intercept cubes cannot meet the exceptional slope condition (also established directly by the zero-pair lemma in the cited Lean file). Thus templates with an identically zero sum never succeed at an exceptional integer; isolated zeros of the \(C_i\) can be discarded.

For \(P\ne0\), let \(X=a_1 D_2-a_2 D_1,\ Y=a_1 D_3-a_3 D_1\). The moment equations imply
\[
 a_1^2 Q=C_2 X^2+C_3 Y^2,\qquad
 C_2 a_2 X+C_3 a_3 Y=0.
\]
Multiplying the first equation by \(C_3 a_3^2\), applying the second squared and \(q(a)=0\), then cancelling \(a_1^2\) gives \(C_3a_3^2Q=-C_1C_2X^2\). Hence \((C_3a_3)^2\Delta=P^2X^2\), so \(\Delta\) is a square. The conic is necessarily isotropic.

Conversely, if \(q\) is isotropic, its nondegenerate smooth conic admits a rational parametrization over the infinite field \(\mathbb Q(t)\). Choose a point \(a\) avoiding the three coordinate lines (each intersects in finitely many points), so all \(a_i\ne0\). If \(\Delta=S^2\), set \(z=S/(P a_1)\) and
\[
 D=(0,C_3 a_3 z,-C_2 a_2 z).
\]
Then \(\sum_i C_i a_iD_i=0\) and \(q(D)=-P a_1^2 z^2=Q\). This includes \(S=0\). The intercepts \((C_i\pm D_i)/2\) and slopes \(\pm a_i\) give the claimed rational-function identity. This proof asserts no integrality at specializations.

## 3. Density-zero specializations

### 3.1 Nonsquare discriminant

Write nonzero \(\Delta=G^2 H\) with \(G,H\in\mathbb Q[t]\) and \(H\) squarefree up to its nonzero constant coefficient, extracting every even irreducible multiplicity. Multiply \(H\) by a fixed rational square making it integral-coefficient. Away from the finitely many zeros of \(G H\), a square value of \(\Delta(t)\) requires \(H(t)=y^2\) for an integer \(y\): a rational square which is an integer is an integer square. If \(H\) is a nonsquare constant there are no solutions; if it is linear the number for \(|t|\le X\) is \(O(\sqrt X)\) since \(y=O(\sqrt X)\). For degree two, completing the square gives
\[
 (2at+b)^2-4a y^2=b^2-4ac\ne0,\qquad H=at^2+bt+c .
\]
If \(a<0\), only bounded \(|t|\) give nonnegative values. If \(a>0\) is square, difference of squares and the fixed nonzero RHS give finitely many possibilities. Otherwise in the fixed real quadratic field the algebraic integer \(2at+b+2y\sqrt a\) has fixed nonzero norm and both real absolute embeddings are \(O(X)\); the corresponding integral principal ideals belong to a finite set and unit multiples in this range number \(O(\log X)\). For squarefree degree at least three, the smooth affine hyperelliptic curve \(y^2=H(t)\) has positive genus and Siegel's theorem on integral points gives finitely many \((t,y)\). No uniform effective bound over templates is claimed. This proves the first estimate.

### 3.2 Anisotropic generic conic: local bad fibers

Over \(\mathbb Q(t)\) let \(U=-C_2/C_1,\ V=-C_3/C_1\). The conic \(X_1^2-U X_2^2-V X_3^2=0\) has a point exactly when the quaternion algebra \((U,V)\) splits. For a finite irreducible polynomial \(f\), write \(U=f^e u,\ V=f^d v\) with \(u,v\) units at \(f\) and \(e,d\in\mathbb Z\). The residue square class at \(f\) is
\[
 \rho_f=(-1)^{ed} u^d/v^e\quad\text{in } K_f^\times/K_f^{\times 2},
 \qquad K_f=\mathbb Q[t]/(f).
\]
The usual Faddeev exact sequence for the Brauer group of the rational function field (finite closed points of the affine line) identifies the kernel of all these residues with \(\operatorname{Br}(\mathbb Q)\). If every residue is trivial, a nonsplit generic class is thus a constant nonzero class. Its Brauer equivalence with a constant central simple algebra can be expressed by a matrix-algebra isomorphism over \(\mathbb Q(t)\). Clear finitely many denominator and determinant zeros in this isomorphism and specialize. The class remains the same nonzero constant at every other rational parameter where \(U,V\) are defined and nonzero, excluding all but finitely many successes. This argument does not require the constant representative itself to be given as a quaternion.

Suppose \(n\ge1\). Let \(M/\mathbb Q\) be a common finite Galois extension containing all roots of the \(n\) ramified irreducibles and square roots of their residue classes at all roots. Exclude finitely many primes (including 2, bad denominators, leading coefficients, discriminants, resultants, reductions where the relevant residue units vanish, and ramification of \(M\)). For a remaining prime \(p\), let \(r_p\) count distinct roots of the ramified polynomials in \(\mathbb F_p\) at which the residue class is nonsquare. Each is simple, and all are distinct by the exclusions. For a root \(r\), exactly \(p-1\) classes of \(t\bmod p^2\) with \(t\equiv r\bmod p\) give \(v_p(f(t))=1\). In such classes the local Hilbert symbol of \((U(t),V(t))\) is nonsplit, by the elementary odd-prime residue formula: the valuation parity of \(U(t),V(t)\) is \(e,d\bmod2\), and the quadratic character of \((-1)^{ed}u(t)^d/v(t)^e\) is -1. Equivalently, rescale coordinates by powers of \(p\) to make the coefficient valuations 0 or 1. If exactly one is odd, reduction modulo \(p\) forces the two other coordinates of a primitive point to be divisible by \(p\) by the nonsquare ratio, and reduction modulo \(p^2\) forces the last. If both are odd, first force \(X_1\) divisible by \(p\), then divide by \(p\) and use the nonsquare ratio of the two remaining coefficients. Both even have trivial residue and cannot occur in a counted class. Thus every successful parameter avoids \(r_p(p-1)\) residue classes modulo \(p^2\).

Let \(G=\operatorname{Gal}(M/\mathbb Q)\). For each ramified irreducible \(f\), a root has stabilizer with index \(\deg f\); the square root of the nonsquare residue over its root field induces a nontrivial quadratic character on this stabilizer. Exactly half its elements negate the square root. Frobenius fixes a root exactly when it reduces to a root over \(\mathbb F_p\), and in that case negates its square root exactly when the residue is nonsquare. Summing the indicators over roots and dividing by \(|G|\), the mean contribution of each irreducible is \(1/2\); the mean of \(r_p\) is \(n/2\). This function of Frobenius is conjugacy-invariant. Chebotarev's prime number theorem and partial summation therefore give
\[
 \sum_{p\le z} r_p/p=(n/2+o(1))\log\log z.
\]
In particular the sum diverges, yielding density zero directly by CRT over finite sets of good primes, since the surviving proportion is at most \(\prod_p (1-r_p(p-1)/p^2)\).

### 3.3 Quantitative elementary sieve

For completeness the logarithmic rate follows without requiring an effective Chebotarev error or a black-box sieve. Put \(\alpha_p=r_p(p-1)/p^2\) and \(D=\sum_{f}\deg f\). Fix \(X\) large, \(k=\lceil C\log\log X\rceil\) with \(C\) a sufficiently large constant depending on \(n\), and \(z=X^{1/(8k)}\). Use the even Bonferroni truncation through \(2k\) bad-prime events \(p\le z\). For any set of \(j\le2k\) distinct good primes, put \(d=\prod p\); CRT gives \(\rho(d)=\prod r_p(p-1)\le D^{2k}d\) bad classes modulo \(d^2\). The number in \([-X,X]\) is \((2\lfloor X\rfloor+1)\prod\alpha_p+O(\rho(d))\). Summing errors over the distinct squarefree \(d\le z^{2k}\) gives \(O(D^{2k} z^{4k})=X^{1/2+o(1)}\).

For independent events of probabilities \(\alpha_p\), the same truncated sum exceeds the full surviving product by at most the next elementary symmetric sum, bounded by \(L^{2k+1}/(2k+1)!\), \(L=\sum_{p\le z}\alpha_p=(n/2+o(1))\log\log z\). Using \(j!\ge(j/e)^j\), choose \(C\) large enough for this error to be \(O((\log X)^{-n-2})\). The product itself is at most \(\exp(-L)=(\log X)^{-n/2+o(1)}\), since \(\log\log z=\log\log X-\log(8k)\). Combine these bounds to get the rate stated in Theorem A. Every count used only necessary conditions on successful parameters. In particular there is no assumption of independence of integral solubility, nor use of a finite experimental search.

## 4. Step obstruction at 3 for generic identities

Suppose \(t_0\in\mathbb Z\) succeeds. We first recall the necessary exceptional profile from [A61](fixed-intercept-exceptional-agent61.md), including the exact integer residue and normalized pair theorem in [ExceptionalCube61.lean](../sims/ExceptionalCube61.lean). Scale the slopes to be primitive at 3 (their homogeneous moment equations permit this), and reorder the slope pairs. Exactly one magnitude is a unit mod 3; the other two are divisible by 3. The intercepts on those four nonunit slopes all have the same unit residue, with sign determined by the exceptional target. The two remaining intercepts sum to zero mod 9. Consequently
\[
 C_1(t_0)\equiv0\pmod9,\qquad
 C_2(t_0)\equiv C_3(t_0)\not\equiv0\pmod3,\qquad Q(t_0)\equiv0\pmod9 .
\]
The last congruence follows also from \(Q=\sum C_i D_i^2\): the latter two differences are multiples of 3.

Assume now the generic conic is isotropic and \(\Delta\) square, and \(C_i,N\in\mathbb Z_{(3)}[t]\). Apply the Gauss valuation at 3 to \(\mathbb Q(t)\); its residue field is \(\mathbb F_3(t)\). Both \(C_2,C_3\) have valuation zero and \(-\overline C_2/\overline C_3\) is nonsquare in that field: at \(t_0\bmod3\) the ratio is defined, nonzero, and equals -1, a nonsquare. A rational square cannot have a nonsquare nonzero finite specialization (its square root has valuation zero at the specializing linear factor). Thus the binary form \(C_2y^2+C_3z^2\) has even Gauss valuation whenever it is nonzero: normalize \(y,z\) by their smaller valuation and reduce; nonzero reduction follows by nonsquareness. Since an isotropic point can be chosen with all coordinates nonzero, \(C_1 x^2=-C_2 y^2-C_3 z^2\) shows \(v_3^{\rm Gauss}(C_1)\) is even. Hence \(P\) has even Gauss valuation. When \(Q\ne0\), the identity \(\Delta=-PQ\) square implies that \(Q\) also has even Gauss valuation. Its definition gives valuation at least -1, so it is nonnegative. When \(Q=0\) this conclusion holds trivially. We have proved \(Q\in\mathbb Z_{(3)}[t]\), a crucial coefficientwise condition not just integrality of values at \(t_0\).

Reduce \(4N=\sum C_i^3+3Q\) modulo 3 to get \(4\overline N=(\sum\overline C_i)^3\). A nonconstant affine polynomial cannot be a cube in \(\mathbb F_3[t]\). Therefore \(A\) is divisible by 3. Suppose \(A=3\alpha\) with \(\alpha\) a 3-adic unit. By injectivity of Frobenius, \(\sum\overline C_i\) is constant, and hence \(\sum C_i'(t_0)\equiv0\pmod3\).

For all but finitely many integers \(t=t_0+3k\), the rational-function isotropic point specializes to a point with all coordinates nonzero and \(P(t)\ne0\), and \(\Delta(t)\) is a square. The values \(C_2,C_3\) remain like unit residues, and \(C_1,Q\) remain multiples of 3 by their coefficientwise integrality. The same binary norm valuation parity argument over \(\mathbb Q_3\) implies \(v_3(C_1(t))\) even; thus \(C_1(t)\equiv0\bmod9\). The square discriminant then forces \(Q(t)\equiv0\bmod9\), including if \(Q(t)=0\).

Choose \(k\equiv1\bmod3\) avoiding the finite exceptional specializations. Taylor expansion modulo 9 for \(C_1\) at \(t_0\) shows \(C_1'(t_0)\equiv0\bmod3\). Hence \(C_2'(t_0)+C_3'(t_0)\equiv0\bmod3\), which is equivalent to
\(\sum C_i(t_0)^2 C_i'(t_0)\equiv0\bmod3\). For any coefficientwise 3-integral polynomial \(C\),
\[
 C(t_0+3k)^3-C(t_0)^3\equiv9kC(t_0)^2 C'(t_0)\pmod{27}.
\]
This follows from the integer Taylor remainder formula, equally valid in \(\mathbb Z_{(3)}\). Subtract the two exact target equations modulo 27. The two \(3Q\) terms vanish; the sum of cube changes vanishes by the weighted derivative congruence. Therefore \(4(9k\alpha)\equiv0\bmod27\), contradicting that \(k,\alpha\) are units. This proves \(A\in9\mathbb Z_{(3)}\). Combined with A it proves the claimed density statement irrespective of actual differences.

The distinction from A13's first theorem is that only the three pair sums are assumed coefficientwise integral; the six individual intercepts need not be polynomial, rational-function, or even locally rational-function integral. Generic existence of the slopes and square discriminant together force the additional \(Q\) integrality.

## 5. Relation to previous affine cases and remaining frontier

For affine \(C_i\), A49's corrected [case analysis](independent-variable-slope-review-agent49.md), Section 3, rules out every generically split square-discriminant template at an exceptional specialization. Specifically: in the pairwise nonproportional case \(Q=-\lambda^2P\), any nonsquare root ratio gives a nontrivial quaternion residue (so generic anisotropy), whereas if all root ratios are squares A49 constructs the constant isotropic direction and applies the affine-plane obstruction. With exactly two proportional coefficients the nonsquare opposite ratio gives a nontrivial residue at a root of their common factor or at a root of the third coefficient; the square-ratio case is excluded at every exceptional specialization by the earlier coefficient comparisons and 3-adic contradiction. The all-proportional case is excluded by coefficient comparison; \(Q\equiv0\) is impossible for affine sums with nonconstant affine target as shown there. Thus Theorem A also implies density zero for every affine template. A68's concurrent [effective-pair-sum-sparsity-agent68.md](effective-pair-sum-sparsity-agent68.md) (blob 28f573e61809aa2c1ec223a8bdd619577e48f387) gives the sharper O(X/log X) bound for this special class, using additional denominator constraints and Selberg weights. The present general theorem handles arbitrary polynomial pair-sum curves, including nonrational ramification roots and genuinely nonlinear noncollinear curves, and is not claimed to improve A68's affine rate. The nonsquare-discriminant O(sqrt X) bound overlaps A68's larger-sieve bound; the integral-point argument additionally gives finiteness for squarefree degree at least three. A68's local-global fixed-sum solver is complementary to the generic rational-function identity criterion, which alone cannot establish integral solubility. A13 Theorem 2 establishes nonsquareness for every nonlinear polynomial reparametrization of an affine line, so the first bound of A applies. A higher-degree polynomial target map alone has \(O(\sqrt X)\) integer-parameter images in \([-X,X]\). Nonconstant affine maps distort parameter counts by only fixed factors. A finite union of density-zero sets is density zero and cannot cover a positive-density exceptional progression.

An important open frontier is therefore to construct (or rule out) a genuinely nonlinear polynomial pair-sum curve with \(\Delta\) identically square, a generically split conic, and affine step divisible by 9, with actual integral exceptional specializations. Mere square-discriminant parametrization is not enough; the conic residue condition is an additional obstruction at infinitely many primes. Nor does generic rational solubility guarantee integral intercepts. The unrestricted target-specific question is still open; the present results are not an unconditional density bound for all six-cube representations.

## 6. Verification and dependencies

The exact companion [PolynomialPair15.lean](../sims/PolynomialPair15.lean), blob 1ffe7cd14671f37888eaad791363fa087f342433, was compiled locally with Lean 4.36.0-rc2: all seven printed declarations PASS, only standard axioms (propext, Classical.choice, Quot.sound or subsets). It verifies arbitrary integer-coefficient Taylor expansion, cube change mod 27, same-unit binary norm anisotropy mod 3, primitive valuation-one obstruction, unbounded integer descent for the odd-valuation square norm, the conic/discriminant obstruction at valuation one, and the final exact derivative-step contradiction. A61's formalized exceptional residue profile and the prior A15 moment equivalence provide supporting literal-source bridges. The Gauss valuation argument, rational-function specialization, hyperelliptic integral point bound, Faddeev, Chebotarev and Bonferroni proof are analytic; they are not claimed kernel-formalized.

Classical inputs: Siegel's theorem on integral points; Faddeev exact sequence (e.g. Gille–Szamuely, *Central Simple Algebras and Galois Cohomology*, 2nd ed., Corollary 6.4.6; Colliot-Thélène–Skorobogatov, *The Brauer–Grothendieck Group*, Proposition 1.5.1); the usual odd-prime Hilbert symbol and Chebotarev prime number theorem. The conic-fiber density method is classical in nature (cf. Serre's conic-bundle counting and Sofos, [On the density of soluble fibres of conic bundles](https://doi.org/10.1112/plms/pdw030)). No claim is made to a new general conic-fiber theorem or a new proof of any of these classical results. The application to polynomial pair sums and the step restriction are the substantive advances relative to the repository's existing six-cube analyses. Broader external priority and independent mathematical review remain pending.
