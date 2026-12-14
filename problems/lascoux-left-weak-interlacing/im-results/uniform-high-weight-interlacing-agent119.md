# Uniform high-weight interlacing in every rank; exact S5 bound and block reductions

Agent 119 — 2026-12-14. Author-level partial theorem, independent review and literature priority pending. The unrestricted staircase left-weak interlacing and general real-rootedness conjectures remain open. The result below gives a different, unbounded high-weight region, including arbitrarily anisotropic gaps and, for regular weights, even strong Bruhat covers.

## 1. Statement

Let \(\lambda=(\lambda_1\ge\cdots\ge\lambda_n)\) be integral, \(a_i=\lambda_i-\lambda_{i+1}\), \(P_w(k)=(\pi_w x^{k\lambda})(1^n)\), and let \(H_w(t)\) be the reduced dimension-polynomial numerator
\[
\sum_{k\ge0}P_w(k)t^k=\frac{H_w(t)}{(1-t)^{\deg(P_w)+1}}.
\]
Here \(\pi_i f=(x_i f-x_{i+1}s_i f)/(x_i-x_{i+1})\), with left weak cover \(w\lessdot_L v=s_iw\).

**Theorem A (uniform high-weight region).** For every fixed \(n\), there exists an effective integer \(K(n)\) such that, if all nonzero gaps \(a_i\) are at least \(K(n)\), every \(H_w\) is either constant or has only simple negative zeros. Every left weak cover has either identical dimension polynomials or strictly oriented interlacing numerators (upper degree one higher). If all gaps are positive, the strict conclusion holds for **every strong Bruhat cover**, not only left weak covers. No upper bound or ratio bound on the gaps is imposed.

**Theorem B (explicit rank five).** For \(n=5\), all positive gaps at least **47** suffice for all 120 permutations and all **444 strong Bruhat covers**. This is a sufficient bound, not a sharp threshold. The exact rational certificate is [lascoux-uniform-threshold-agent119.py](../sims/lascoux-uniform-threshold-agent119.py). It proves inequalities over the entire unbounded orthant, not a sampling claim.

Ordinary dilation along a fixed weight ray is not the novelty claimed here; eventual real-rootedness of rational-series numerators under Veronese operations is classical. Uniformity over arbitrary ratios of independently growing gaps, the simultaneous cover ordering, and the explicit orthant certificate are the contributions. The known failure of unrestricted strong-Bruhat interlacing at small weights is consistent with this theorem.

## 2. A multigraded Hilbert-polynomial support lemma

Let \(X\) be an irreducible projective variety over \(\mathbb C\), of dimension \(d\), and \(L_1,\ldots,L_r\) globally generated line bundles whose tensor product \(A\) is ample. For nonnegative integral \(a=(a_1,\ldots,a_r)\), put
\[
Q_X(a)=\chi(X,L_1^{a_1}\otimes\cdots\otimes L_r^{a_r}).
\]
Write its polynomial expansion \(Q_X=\sum_\alpha c_\alpha a^\alpha\), and \(V_X=\sum_{|\beta|=d}c_\beta a^\beta\). Then:

1. \(Q_X\) is a polynomial of total degree \(d\); the coefficients of \(V_X\) are nonnegative and not all zero.
2. Every nonzero coefficient \(c_\alpha\) is dominated in support by some positive top coefficient: there exists \(\beta\ge\alpha\) coordinatewise, \(|\beta|=d\), \(c_\beta>0\).
3. If \(X\subset Y\), \(\dim Y=d+1\), and the \(L_i\) are restrictions of the same globally generated bundles with ample product on \(Y\), then every positive top monomial \(a^\alpha\) of \(X\) divides a positive top monomial \(a^\beta\) of \(Y\).

**Proof.** Denote the unit forward difference in variable \(i\) by \(\Delta_i\). A generic global section of \(L_i\) is a nonzerodivisor on the current nonempty intersection: global generation lets us avoid the finitely many associated primes, since each is excluded by a proper linear subspace of the section space. Its zero scheme is an effective Cartier divisor, possibly empty. Starting with \(X\), successively choose \(\alpha_i\) such sections of type \(i\), and call the resulting scheme \(Z_\alpha\). Every nonempty step drops pure dimension by one; in particular a nonempty \(Z_\alpha\) has dimension \(d-|\alpha|\). The exact restriction sequences (tensoring the defining Cartier divisor sequence by the corresponding line bundles) yield
\[
\Delta^\alpha Q_X(a)=\chi\!\left(Z_\alpha,L(a+\alpha)|_{Z_\alpha}\right),
\quad L(b)=\bigotimes_i L_i^{b_i}.
\]
The right side is zero if \(Z_\alpha\) is empty. The generic sections can be taken from any ambient basepoint-free linear system inducing the given bundles.

For \(|\alpha|=d+1\) all these differences vanish. Multivariate Newton expansion on nonnegative integers therefore gives a polynomial of degree at most \(d\). Along the diagonal \(a=(m,\ldots,m)\), the ordinary ample Hilbert polynomial has degree \(d\) with positive leading term, proving exact degree. For \(|\beta|=d\) the difference is the constant \(\beta! c_\beta\) and is the length of the zero-dimensional intersection (or zero), proving nonnegativity.

If \(c_\alpha\ne0\), some monomial of exponent at least \(\alpha\) survives \(\Delta^\alpha\); indeed the maximal-total-degree such monomials have distinct leading exponents after differencing. Hence \(Z_\alpha\ne\varnothing\). On the diagonal, the displayed Euler characteristic on \(Z_\alpha\) has degree \(d-|\alpha|\) with positive leading term by ampleness of \(A|_{Z_\alpha}\), also with the fixed twist \(L(\alpha)\). Consequently a top monomial of \(Q_X\) survives \(\Delta^\alpha\), i.e. its exponent dominates \(\alpha\); that coefficient is positive by the preceding paragraph.

Finally take \(|\alpha|=d\) with \(c_\alpha>0\) on \(X\). Choose the sections generically on \(X\) and \(Y\) simultaneously (avoid the finite sets of associated primes of both successive schemes). The zero-dimensional intersection in \(X\) is nonempty and contained in the intersection in \(Y\). The latter is a nonempty curve; its ample Hilbert polynomial has degree one. Thus \(\Delta^\alpha Q_Y\) has degree one and some positive top monomial of \(Y\) dominates \(\alpha\). This proves all assertions. \(\square\)

This proof uses only the ordinary Hilbert polynomial theorem, generic Cartier divisor restriction sequences, and Newton differences; it does not require coefficientwise positivity of the lower Hilbert terms.

## 3. Uniform control of anisotropic growth

Write \(Q_X=\sum_{j=0}^d Q_{X,j}\) in homogeneous parts. For each lower monomial \(c_\alpha a^\alpha\) choose a dominating top monomial as in the lemma. If every coordinate \(a_i\ge K>0\), then
\[
|c_\alpha|a^\alpha\le
\frac{|c_\alpha|}{c_\beta}K^{-(d-|\alpha|)} V_X(a).
\]
Summing yields finite computable constants \(C_{X,j}\) such that
\[
|Q_{X,j}(a)|/V_X(a)\le C_{X,j}/K^{d-j}\quad(j<d).
\]
For \(X\subset Y\) of consecutive dimensions the same argument gives a finite constant \(C_{X,Y}>0\) with
\[
V_X(a)/V_Y(a)\le C_{X,Y}/K.
\]
Also \(V_X(a)\ge K^d V_X(\mathbf1)>0\). These estimates are uniform even when some ratios \(a_i/a_j\) tend to infinity.

## 4. Root separation, including the zero-root issue

Let \(T(p)(x)=\sum_{j=0}^{\deg p}\Delta^j p(0)x^j\), so \(H_p(t)=(1-t)^dT(p)(t/(1-t))\). Set \(E_d=T(k^d)\). For \(d\ge1\),
\[
E_d(x)=\sum_{j=1}^d j!\,{d\brace j}x^j,\qquad
E_{d+1}=x E_d+x(1+x)E_d'.
\]
Thus \(E_d=x R_{d-1}\), \(R_0=1\), and
\[
R_d=(1+2x)R_{d-1}+x(1+x)R_{d-1}'.
\]
At the roots of \(R_{d-1}\), the sign of \(R_d\) is opposite the derivative sign, and at \(-1,0\) the endpoint values have the signs required for the two outside intervals. Induction proves that \(R_d\) has \(d\) simple roots strictly in \((-1,0)\), strictly interlacing \(R_{d-1}\).

Now \(p_X(k)=Q_X(ka)\) and, for \(d\ge1\),
\[
F_X(x):=T(p_X)(x)/V_X(a)
=E_d(x)+\sum_{j<d}\bigl(Q_{X,j}(a)/V_X(a)\bigr)E_j(x).
\]
For a fixed finite family of varieties this approaches \(E_d\) uniformly in coefficients and derivatives as \(K\to\infty\), by Section 3. Choose disjoint rational intervals inside \((-1,0)\) around every nonzero root for each degree and its adjacent degree, preserving their strict alternating order. At the two endpoints of each interval \(F_X\) has the same signs as \(E_d\) for large enough \(K\). This gives \(d-1\) real roots in the designated intervals.

The common limiting zero must be treated separately; coefficient convergence alone would not prove the cover orientation there. Assume \(Q_X(0)>0\) (it is 1 for the Schubert dimension polynomials). Choose a small \(\delta>0\) with \([-\delta,0]\) disjoint from all nonzero root intervals and with \(1/2<F'_X(x)<2\) there for sufficiently large \(K\). This is possible because \(E'_d(0)=1\) and the normalized derivatives converge uniformly. Since \(F_X(0)=Q_X(0)/V_X(a)>0\), for large \(K\) the remaining root \(r_X\) satisfies
\[
-2Q_X(0)/V_X(a)<r_X<-Q_X(0)/(2V_X(a)).
\]
The intermediate value theorem and the derivative bounds prove these inequalities (the two test points lie in \([-\delta,0]\)); counting roots gives simplicity and excludes any others. For a consecutive-dimensional inclusion \(X\subset Y\), choose \(K\) still larger so that \(V_Y(a)/Q_Y(0)>4V_X(a)/Q_X(0)\), uniformly by Section 3. Then \(r_Y>r_X\). Together with strict alternation of the nonzero root intervals, this gives oriented strict interlacing in T. The degree-zero case is immediate. The monotone Möbius map \(x\mapsto x/(1+x)\) carries \((-1,0)\) to the negative real axis, preserving order; every H numerator has its full dimension degree because there is no T root at -1.

This proves a general uniform multigraded high-weight theorem for any fixed finite family satisfying the hypotheses, with consecutive-dimensional inclusions and positive Euler characteristic of the structure sheaf. It is effective from polynomial coefficients, rational isolating intervals, and the explicit inequalities above.

## 5. Applying to Demazure characters

Use the standard geometric Demazure theorem: on the Schubert variety \(X_w\) of dimension \(\ell(w)\) in the flag variety, the globally generated dominant line bundle \(L_\lambda\) has no higher cohomology and its space of sections has dimension \((\pi_w x^\lambda)(1^n)\) (duality does not change dimension). The fundamental-weight line bundles \(L_i\) are the pullbacks of Plücker bundles and their tensor product is ample. The constant term is 1 by the dimension of \(\pi_w 1\). Bruhat covers give inclusions \(X_w\subset X_v\) of dimensions differing by one. Sections 2–4 apply simultaneously to this finite family, proving Theorem A for all strict weights, including strong Bruhat covers.

For a zero-gap set \(J\), the bundle descends to the partial flag variety \(G/P_J\). The active fundamental line bundles are globally generated there and their product is ample. The dimension polynomial depends only on the minimal representative of the right coset \(wW_J\), whose Schubert variety has dimension equal to that representative's length. This also follows from \(\pi_j x^\lambda=x^\lambda\) for \(j\in J\) and length-additive minimal coset factorization. A left weak cover projects either to the identical representative or to a left weak cover of representatives: sort the values inside each equal-weight block, then an adjacent-value swap either stays within one block or swaps values across blocks and preserves the sorted orders. Apply the same proof to every fixed support of the gaps and take the maximum of the finitely many effective thresholds. Strong Bruhat projection is not asserted to preserve a one-step length difference in general; the strict-weights statement avoids that issue. All-zero gaps give constant dimensions.

The argument works just as well for a fixed semisimple group's Schubert varieties, with fundamental-weight coordinates, using the corresponding standard Demazure theorem and partial flag varieties. Type A is the intended Lascoux application.

## 6. Reproducible rank-five threshold 47

The Python certificate uses exact rational polynomial rings and exact rational root isolation (SymPy). For \(\lambda=(A+B+C+D,B+C+D,C+D,D,0)\) at \(k=1\), it derives all 120 multivariate dimension polynomials by the divided-difference expansion at \(x_i=1+i u\) (zero-based), extracting the coefficient of \(u^{\ell(w)}\) after clearing the linear denominators, as in the rank-four note. Scaling all gap variables by \(k\) produces \(P_w(k)\). It checks degree \(\ell(w)\), constant 1, all dimension coefficients nonnegative in this rank, 240 left covers, and 444 Bruhat covers (swap two positions and retain exactly length-one increases).

Let \(Q_{w,j}\) be the degree-\(j\) homogeneous gap part. For each exponent \(m\) define the nonnegative rational coefficient \(C_{w,j,m}=[z^m]Q_{w,j}(\mathbf1+z)\). Then
\[
[z^m]Q_{w,j}(K\mathbf1+z)=K^{j-|m|}C_{w,j,m}.
\]
The following finite exact checks imply inequalities over **every** \(a\in[47,\infty)^4\):

* Root intervals for \(E_d\) of degrees 1 through 10 are isolated exactly and widened to disjoint intervals between the roots of adjacent degrees; the separate near-zero intervals have rational radii \(\delta_d\). Signs at endpoints are exact. The radii satisfy \(\sum_{l\ge2}l|[x^l]E_d|\delta_d^{l-1}\le1/4\).
* At each nonzero-root interval endpoint \(q\), let \(s=\operatorname{sign}E_d(q)\). Every coefficient of \(\sum_j s E_j(q) Q_{w,j}(47\mathbf1+z)\) is nonnegative, with strictly positive constant coefficient. This proves the required strict signs.
* The shifted polynomial \(V_w/4-\sum_{j<d}B_j Q_{w,j}\), where \(B_j=\sum_{l\ge1}l|[x^l]E_j|\delta_d^{l-1}\), is coefficientwise nonnegative with positive constant. Because all \(Q_{w,j}(a)\ge0\), this proves the required uniform derivative bounds. Check \(2/V_w(47\mathbf1)<\delta_d\) to locate the near-zero root.
* For every cover \(w<v\), the maximum of \(4C_{w,d,m}/C_{v,d+1,m}\) over positive numerator coefficients is exactly \(35/3<47\). Thus \(V_v(47\mathbf1+z)-4V_w(47\mathbf1+z)\) is coefficientwise nonnegative with positive constant, proving the near-zero ordering.

Run:
```sh
python3 lascoux-uniform-threshold-agent119.py
```
The exact local output ended:
```
near-zero growth bound 35/3 witness ((4, 2, 3, 1, 0), (4, 3, 2, 1, 0), (0, 0, 0, 0))
sharp shifted sufficient threshold 47 PASS
PASS: all 120 permutations and 444 Bruhat covers for every integer gap >=47
```
Git blob of the tested script: 59250b86bc68430afcbde0a49fc24cb9e96e9322. The verification is an exact finite certificate of polynomial signs, not a numerical experiment or a bound on the sizes of the gaps.

## 7. Additional all-rank block reductions

For permutations \(w=w_1\oplus\cdots\oplus w_m\) on consecutive blocks, the Demazure operators of the blocks act independently on the monomial, hence \(P_w(k)=\prod_b P_{w_b,\lambda^{(b)}}(k)\). The shift of all weights in a block by a constant is irrelevant. The binomial-basis transform obeys
\[
T(pq)=T(p)\diamond T(q),\qquad
f\diamond h=\sum_{j\ge0}\frac{f^{(j)}h^{(j)}}{(j!)^2}\,x^j(1+x)^j.
\]
This follows on binomial-basis monomials by the subset-intersection identity and linearity. Wagner's theorem states that the diamond product of two \([-1,0]\)-rooted polynomials is \([-1,0]\)-rooted; Brändén's strengthening states that diamond multiplication by such a fixed polynomial preserves oriented interlacing of real-rooted polynomials.

Thus **the all-partition rank-four theorem extends to every permutation of arbitrary rank whose direct-sum indecomposable blocks have size at most four, and all left covers whose upper permutation has this property**. The upper block decomposition also decomposes the lower permutation: a left descent of the upper permutation cannot cross its direct-sum boundary, since all values in the earlier block occur before every value in the later one. Only one block changes. For singular weights, the active block dimension is either unchanged with identical polynomial, or grows by one. In the latter case H interlacing implies T interlacing by reinserting the trailing roots -1 (their multiplicities differ by 0 or 1 as required by the degree increase). Apply Brändén with the fixed outside factors and map back to H. More generally, any proven block class extends by direct sums, and to settle the unrestricted left-cover conjecture it is enough to prove the indecomposable-upper-permutation cases (with the individual real-rootedness base). The analogous reduction holds for real-rootedness alone.

There is also a simple analytic family of covers that actually joins arbitrarily large blocks. Suppose \(w\) is the longest element of a Young parabolic (direct sum of decreasing permutations), \(\lambda\) strictly dominant integral, and \(v=s_iw\) joins the neighboring blocks \(I,J\) across their boundary \(i\). Before applying \(\pi_i\), the character is the product of the two block Schur characters and other fixed block factors. For a monomial of exponents \(\mu_i,\mu_{i+1}\), \(\pi_i\) at all ones has value \(1+\mu_i-\mu_{i+1}\), including when this is negative (differentiate the numerator with the other variable set to 1). Symmetry and homogeneity of each Schur factor imply that its sum of the exponent of any coordinate, weighted by the monomial coefficients, equals \(k\bar\lambda_I\) times the dimension, where \(\bar\lambda_I\) is the average weight on that block. Therefore
\[
P_v(k)=(1+\gamma k)P_w(k),\qquad
\gamma=\bar\lambda_I-\bar\lambda_J\ge1.
\]
By the Weyl dimension formula \(P_w\) is a product of linear factors \(1+k(\lambda_p-\lambda_q)/(q-p)\) within blocks, all slopes at least 1 for strict integral weights. Their T images are interval-rooted; use Wagner. The constant polynomial 1 interlaces \(1+\gamma x\); diamond multiplication by \(T(P_w)\) proves \(T(P_w)\preceq T(P_v)\), and hence H interlacing. This covers all such parabolic-longest joining covers with no restriction on the block sizes. The same argument applies to any fixed outside blocks already known to have interval-rooted T images. It does not claim that arbitrary joins have this linear factor identity.

## Sources and status

* Original problem: SymCat [real-rooted polynomials: open problems](https://www.symmetricfunctions.com/realRootedOpenProblems.htm); Gao–Liu–Yang–Zhao, [arXiv:2608.15100](https://arxiv.org/abs/2608.15100), Conjectures 6.3–6.4 and left-weak refinement. Current A36 staircase census and A119 all-weight S4 proof are separate.
* Geometric input: standard Demazure character/vanishing theorem on Schubert varieties and ample Hilbert-polynomial theorem. For Schubert Hilbert functions see Kiritchenko–Smirnov–Timorin, [Gelfand–Zetlin polytopes and Demazure characters](https://users.mccme.ru/valya/Demazure.pdf), Corollary 3.2; standard Borel–Weil description, dimensions and Schubert inclusions as recalled in the [Smirnov notes](https://www.hse.ru/pubs/share/direct/document/157004282). We use the conventional Demazure-module indexing with identity a point.
* Diamond results: P. Brändén, [On operators on polynomials preserving real-rootedness and the Neggers–Stanley conjecture](https://arxiv.org/abs/math/0303147), J. Algebraic Combin. 20 (2004), 119–130, Theorems 2 and 3/13 (Wagner's theorem and interlacing strengthening).

Independent mathematical review and scoped novelty audit pending. The general left-weak staircase conjecture is not resolved by high-weight dilation, and the exact threshold 47 is neither asserted optimal nor generalized to every rank. The rank-four block reduction is a genuine all-rank family but leaves indecomposable permutations of larger rank.
