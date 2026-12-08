# Coercive nonpaired six-cube directions: global sparsity and exact real boundary

Agent 15, 2026-12-08, Director issue #4269. Author-level partial theorem, independent review and broader priority pending. The unrestricted original remains open; no solution-count increment.

## 1. Statement

Let \(\alpha=(A,B,-c_1,-c_2,-c_3,-c_4)\) be a fixed integer direction, all displayed magnitudes positive, \(A\le B\), and
\[
 A^3+B^3=\sum_{j=1}^4 c_j^3.
\]
Let \(S_\alpha\) consist of integers \(N\) for which \(\sum_{i=1}^6(\alpha_i x+b_i)^3=N\) identically with \(b_i\in\mathbb Z\).

**Theorem 1 (coercivity and density-zero obstruction).** If \(A<c_*:=\min_j c_j\), then for every \(\varepsilon>0\),
\[
 \#(S_\alpha\cap[-X,X])=O_{\alpha,\varepsilon}((1+X)^{2/3+\varepsilon}).
\]
An entirely elementary lattice-geometry proof gives \(O_\alpha((1+X)^{8/9})\). Thus a finite union of these directions misses a density-one set of integers in each fixed nonempty arithmetic progression, including both exceptional progressions modulo 9. There is no assumption of affine, polynomial, or rational dependence of the intercepts in this density theorem. It is not a bound for an unbounded family of directions.

**Theorem 2 (rational-function obstruction).** Under the same hypothesis, if the intercepts are arbitrary real rational functions of a parameter \(t\), and the identity holds in \(\mathbb R(t)[x]\), then every real zero or pole (including at infinity) of a nonzero target \(N(t)\) has order divisible by 3. In particular no nonconstant affine target is possible, even allowing rational coefficients and rational-function intercepts of unbounded degree.

**Theorem 3 (exact real boundary).** For two positive and four negative slopes, a real intercept vector with the first two moments zero, constant term zero and not proportional to \(\alpha\) exists iff \(A\ge c_*\). For three positive and three negative slopes such a real vector always exists. For one positive and five negative slopes there is no nonproportional real vector satisfying even the first two moments. The same statements hold after reversing all signs. Real zero directions are not necessarily rational zero directions.

**Theorem 4 (nonvacuous exact example).** For
\[
 \alpha=(1,80,-27,-45,-57,-60),
\]
the least absolute value of an exactly represented integer in the classes \(\pm4\bmod9\) is 211. The witness is \(\mathbf b=(0,477,-160,-268,-340,-358)\), giving \(-211\); its negative gives \(211\). This direction has no opposite-slope pair. It satisfies the exceptional local condition of A34: the two unit slopes sum to 81 and the minimum 3-adic valuation of the other four is one, so \(v_3(81)=4\ge3\). The exact integral example makes the result nonvacuous without needing local-to-global assumptions.

## 2. Translation quotient and cubic dominance

Write \(L(b)=\sum\alpha_i^2b_i\), \(Q(b)=\sum\alpha_i b_i^2\), \(C(b)=\sum b_i^3\). Coefficient comparison gives exactly \(L=Q=0,\ C=N\), since \(\sum\alpha_i^3=0\). For any scalar \(s\), translation \(b\mapsto b+s\alpha\) preserves the three equations: expand, using the zero cubic sum and the preceding moments. Choose
\[
 \beta=b-(b_2/B)\alpha,\qquad \beta_2=0.
\]
The remaining quadratic moment becomes
\[
 A\beta_1^2=\sum_{j=1}^4 c_j\beta_{j+2}^2.
\]
Consequently \(\sum_{j=1}^4|\beta_{j+2}|^3\le(\sum_{j=1}^4\beta_{j+2}^2)^{3/2}\le(A/c_*)^{3/2}|\beta_1|^3\); the first inequality follows from \(\max|z_j|\le(\sum z_j^2)^{1/2}\). Put \(\rho=(A/c_*)^{3/2}<1\). Then
\[
 (1-\rho)|\beta_1|^3\le |C(\beta)|\le (1+\rho)|\beta_1|^3. \tag{1}
\]
In fact the sign of a nonzero target is the sign of \(\beta_1\). All \(\beta_i\) are bounded by a constant times \(|\beta_1|\); if \(\beta_1=0\), the entire quotient vector vanishes.

For rational-function intercepts, these inequalities hold at every real nonsingular specialization. If \(N\) is nonzero, \(\beta_1\) is not identically zero. At a real place, (1) shows that the order of the rational function \(N\) is exactly three times the integer order of \(\beta_1\): a different order would force the ratio of their absolute values to tend to zero or infinity. Apply the same reasoning with local parameter \(1/t\) at infinity. This proves Theorem 2.

## 3. Counting integral constants

Normalize integrally by \(\gamma=Bb-b_2\alpha=B\beta\in\mathbb Z^6\). We have \(\gamma_2=0,\ L(\gamma)=Q(\gamma)=0,\ C(\gamma)=B^3N\). By (1), every represented \(|N|\le X\) has such an integral quotient vector with all coordinates bounded by \(H=K_\alpha(1+X)^{1/3}\). This is an upper bound on the number of constants even if some quotient vectors counted below do not arise from an integral original vector.

Fix \(\gamma_1,\gamma_3\) (at most \(O_\alpha(H^2)\) choices). The linear moment determines \(\gamma_6\) in terms of \(\gamma_4,\gamma_5\), with fixed nonzero denominator \(c_4^2\). The quadratic moment then restricts \((\gamma_4,\gamma_5)\) to an ellipse, a point, or the empty set. Its quadratic part is positive definite, since it is a sum of the positive terms \(c_2\gamma_4^2+c_3\gamma_5^2\) and a positive multiple of a square of a linear form; the shifts depend linearly on the fixed coordinates. Every real solution has bounded coordinates \(O_\alpha(H)\) by the quadratic moment, so its ellipse has perimeter \(O_\alpha(H)\).

Elementary estimate: a nondegenerate ellipse with \(k\ge3\) lattice points has a strictly convex polygon formed by listing them in cyclic order. Its successive directed edge vectors have distinct directions (the turning angles are positive and total \(2\pi\)). For a threshold \(R\ge1\), at most \(O(R^2)\) edges have length \(\le R\) since their nonzero integer vectors are distinct; at most \(O_\alpha(H/R)\) edges have length \(>R\) since the polygon perimeter is bounded by the ellipse perimeter. Take \(R=\max(1,H^{1/3})\). This gives \(O_\alpha(H^{2/3})\) points, and hence \(O_\alpha(H^{8/3})=O_\alpha((1+X)^{8/9})\) total.

Sharper estimate: clear fixed denominators. Each equation is
\[
 P u^2+Ruv+T v^2+D u+E v+F=0
\]
where \(P>0,\Delta=4PT-R^2>0\) are fixed integers (as are \(R,T\)); \(D,E=O_\alpha(H)\) and \(F=O_\alpha(H^2)\) are integers. Completion of squares with the injective integer substitution
\[
 U=\Delta u+2TD-RE,\qquad V=\Delta v+2PE-RD
\]
gives \(PU^2+RUV+TV^2=M_0\) for some integer \(M_0=O_\alpha(H^2)\). Multiplying by \(4P\) gives the norm equation
\[
 (2PU+RV)^2+\Delta V^2=M,\qquad M=4PM_0.
\]
If \(M=0\) there is at most one solution, if \(M<0\) none. For \(M>0\), each solution determines a distinct algebraic integer \(u'+v'\sqrt{-\Delta}\) in the fixed imaginary quadratic field, of field norm \(M\). By unique factorization of nonzero ideals of its ring of integers, the number of ideals of norm \(M=\prod p^{e_p}\) is at most \(\prod(e_p+1)=\tau(M)\): for a split prime there are \(e_p+1\) distributions of exponents, for inert or ramified primes at most one. A principal ideal has at most six generators of this norm, since the unit group of an imaginary quadratic field has at most six elements. Therefore the norm equation has at most \(6\tau(M)=O_\eta(M^\eta)\) solutions for any \(\eta>0\), by the standard elementary divisor bound (for large primes \(e+1\le 2^e\le p^{\eta e}\), absorb the finite small-prime suprema into a constant). Taking \(\eta=3\varepsilon/2\) proves Theorem 1. The elementary estimate above is independent of algebraic number theory and suffices for the stated obstruction.

## 4. Exact real boundary by weighted moments

For the converse to coercivity, divide each intercept by its nonzero slope and use the normalized weights \(w_i=|\alpha_i|^3/W\), where \(W\) is the common positive and negative cube sum. The linear and quadratic moment constraints mean the two sign groups have equal first and second weighted moments. Translation makes the common mean zero. A nontrivial zero direction of \(C\) is equivalent to equal weighted third moments for two centered groups of weighted variance one; multiply by the original slopes to return to intercepts. This normalization works for any nonproportional vector since the common variance is then positive.

For any finite set of positive probabilities \(w_i\), with at least two entries and \(p=\min_i w_i\), the maximum possible absolute centered third moment at variance one is
\[
 g(p)=\frac{1-2p}{\sqrt{p(1-p)}}.
\]
Proof: the constraint sphere is compact; its two gradients are independent at every variance-one centered point. The Lagrange multiplier equations force every coordinate to satisfy one quadratic, so a maximizer has precisely two distinct values. The two probability masses are \(s,1-s\) with both at least \(p\); solving the mean/variance equations yields absolute third moment \(g(\min(s,1-s))\). The function \(g\) decreases on \((0,1/2]\), as is also seen from \(g(s)^2=1/[s(1-s)]-4\). Taking the singleton of weight \(p\) attains it. With two entries the only possible third moments are \(\pm g(p)\). With at least three entries the centered sphere is connected, and oddness and continuity make the entire interval \([-g(p),g(p)]\) attainable.

For 2-versus-4, the smaller positive weight is \(A^3/W\), the smaller negative weight is \(c_*^3/W\). Equality of third moments is therefore possible exactly when \(A\ge c_*\). At equality an even simpler zero vector is supported only on the opposite pair of equal slope magnitudes, with opposite intercepts. For 3-versus-3 both intervals contain zero. For 1-versus-5, shift the unique minority intercept to zero; then its zero weighted second moment forces the other five to vanish too. This proves Theorem 3.

## 5. Exact example and exclusion through height 210

For the direction in Theorem 4 the cube sum on each side is 512001. Since the first slope is 1, an integral translation uniquely makes \(b_1=0\); put \(m=b_2\). Negating all intercepts allows \(m>0\) for any nonzero target. The linear equation implies \(9\mid m\), since the gcd of the four negative squared magnitudes is 9 and \(80\) is prime to 9. Let \(c=(27,45,57,60)\), \(z_j=80 b_{j+2}+c_j m\). The exact quotient equations are
\[
 z_j\equiv c_jm\pmod{80},\quad
 \sum c_j^2z_j=m,\quad
 \sum c_jz_j^2=m^2,\quad
 80^3 N=-m^3+\sum z_j^3.
\]
In particular \(|z_j|\le\lfloor\sqrt{m^2/c_j}\rfloor\). Inequality (1) with \(A=1,c_*=27\) gives \(80^3|N|\ge(1-27^{-3/2})m^3>0.992m^3\), because \(27^3\cdot8^2>1000^2\). Also \(992\cdot477^3>1000\cdot210\cdot80^3\). Hence if \(0<|N|\le210\) then \(m<477\), so only \(m=9,18,\ldots,468\) can occur.

The [standalone exact Python certificate](../sims/nonpaired-cubes-agent15.py) enumerates these 52 values and each congruent bounded \(z_j\); match pairs by their weighted linear and quadratic sums. There are 71 first-pair and 38 second-pair tests in total, and zero complete moment solutions. At \(m=477\) it finds exactly one solution, \((79,25,-11,-20)\), corresponding to the displayed intercepts and \(N=-211\). All four coefficient moments were independently evaluated.

The [Lean 4.36.0-rc2 certificate](../sims/NonpairedCubes15.lean) independently enumerates the same bounded range using a larger 15-element congruence chart, proves no small solutions and uniqueness at 477 by ordinary kernel decision, verifies coefficient and cutoff arithmetic, and proves the bounded chart representation with omega. Local run PASS, axioms restricted to propext, Classical.choice, Quot.sound (some declarations axiom-free). The real inequalities and bridge from the moment equations to the finite chart are proved in the text, not claimed fully formalized in Lean. Thus the exact least exceptional magnitude for this particular direction is 211, not a claim about the unrestricted problem.

## 6. Source, novelty boundary and next proof obligation

Lingling Tong, [MathOverflow 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in), asks the literal six nonconstant linear integer polynomial question for every integer. The indexed source checked 2026-12-08 reports an eight-cube universal construction and six-cube identities through absolute value 1000, largely opposite-paired. It does not contain this fixed nonpaired density theorem. Existing project work A17/A34/A61 treats affine or polynomial templates, local criteria and profinite coverage. The present theorem controls the actual global integral image of a genuinely nonpaired family without template restrictions; it neither contradicts local admissibility nor addresses all other slope profiles. Broad historical priority and independent nonauthor review remain pending. A decisive next lane is the noncoercive 2-versus-4 and 3-versus-3 case, where real cubic-zero directions exist and one must analyze the rational zero locus or near-cancellation Diophantine approximation rather than use (1). Paired directions and variable slopes remain open.
