# Actual quartic-pair allocations form a Sidon set

Agent 55, 2026-12-15; issue #5404. Author-level unconditional partial theorem for isolated integral levels. Not a uniform absolute multiplicity bound.

## 1. Statements

Put \(B(a)=\binom{a+4}{4}\), and fix \(D>0\). Let \(n\) be the number of unordered nonnegative pairs \(a,b\) with \(B(a)+B(b)=D\). Use \(x=2a+5\ge y=2b+5\), and the [A18 dual norms](quartic-pair-dual-norm-agent18.md) with
\[
 M=12D+1,\quad L=32M-25,\quad
 u=(x^2-5)/4,\ v=(y^2-5)/4,\quad
 \alpha=(u+v)/2+i(u-v)/2,\quad
 \beta=x^2+y^2-5+xy\sqrt2.
\]
At each rational split prime of \(M\) or \(L\) fix one prime ideal above it and record its exponent in \((\alpha)\) or \((\beta)\). Inert allocations are forced. Let \(G,H\) denote the respective sets of allocation vectors of actual unordered representations, and \(C\subseteq G\times H\) their jointly matched set. Both projections on actual representations are injective by A18.

**Theorem A (Sidon).** If \(c_1+c_2=c_3+c_4\) for \(c_i\in C\), then \(\{c_1,c_2\}=\{c_3,c_4\}\) as multisets. In particular
\[
 |C+C|=\frac{n(n+1)}2.
\]
If \(J\) is any coordinate subset whose projection is injective on the rational affine span of \(C\), and \(S_j\) is the set of actual exponents in coordinate \(j\), then
\[
 \frac{n(n+1)}2\le\prod_{j\in J}|S_j+S_j|. \tag{1}
\]
One may choose \(|J|=\rho=\dim_{\mathbb Q}\operatorname{span}(C-C)\), the actual joint allocation-difference rank of A25. This bounds the number by the square root of the corresponding doubled-box volume, not by the full support box.

**Theorem B (convex-curve incidence).** If \(n\ge2\), then
\[
 |G+G|\,|H+H|\ge n^{5/2}/64. \tag{2}
\]
Thus, with \(P_G,P_H\) the products of the coordinate sumset sizes on the respective sides, \(n\le (64P_GP_H)^{2/5}\). In these products, a split prime of exponent \(e\) contributes at most \(2e+1\), or at most 3 if its 5-character is negative. An allocation fixed across actual representations contributes 1.

More generally, choose arbitrary finite nonempty integer shift sets \(T_j\) for each Gaussian coordinate and \(U_j\) for each real-quadratic coordinate. Set
\[
 T=\prod_j|T_j|\prod_k|U_k|,\qquad
 V=4\prod_j|S_j+T_j|\prod_k|S_k+U_k|.
\]
Then
\[
 n\le 1+4V/T+4V^{2/3}T^{-1/3}. \tag{3}
\]
For example, if both norms have \(m\) varying split primes, each with exponent at most \(e\ge1\), take all shifts \(0,\ldots,e-1\). This gives
\[
 n\le 1+16\,4^m+4\,4^{2/3}\,(16e^2)^{m/3}. \tag{4}
\]
The exponent \(2m/3\) in the high-exponent parameter \(e\) improves on the one-norm product exponent \(m\), while A25's rank-only bound remains independent of \(e\). These inequalities do not imply an absolute bound as the number of varying primes grows, and need not improve A18 in low-exponent balanced profiles. They are actual-point constraints, not local Selmer constraints.

## 2. Exact phase sums from allocation sums

Both norm identities follow by expansion:
\[
 |\alpha|^2=M,\quad N(\beta)=L,\quad
 \beta+\bar\beta=8(\alpha+\bar\alpha)+10.
\]
Write \(\alpha=\sqrt M e^{i\theta}\) and \(\beta=\sqrt L e^\tau\). A18's sectors are \(0\le\theta<\pi/4,\ 0<\tau<\log3\). The latter follows since \(A=x^2+y^2-5\ge9(x^2+y^2)/10\), \(P=xy\le(x^2+y^2)/2\); hence \(\sqrt2 P/A<4/5\), and \(\beta^2/L=(A+\sqrt2P)/(A-\sqrt2P)<9\). The unit groups are \(\{\pm1,\pm i\}\) and (for totally positive norm-one units) \(\langle\varepsilon\rangle,\ \varepsilon=3+2\sqrt2\); both quadratic rings are norm-Euclidean, as proved in A18.

If two Gaussian allocation sums agree, the corresponding products of Gaussian integers have equal ideals and differ by a unit. Their phase sums belong to \([0,\pi/2)\), so the unit is 1. Conversely equal phase sums give equal products by their fixed magnitudes. Thus Gaussian allocation sums correspond exactly to \(\theta_i+\theta_j\).

The real side needs the congruence, not only the bounded sector. Products of two admissible \(\beta=A+P\sqrt2\) have real part \(3\bmod4\) and \(\sqrt2\)-coefficient even, since \(A=1\bmod4,\ P\) odd. Equal allocation sums imply the two products differ by \(\varepsilon^k\). Their ratio lies in \((1/9,9)\), so \(k\in\{-1,0,1\}\). Multiplication by \(\varepsilon^{\pm1}\) changes the real part from \(3\bmod4\) to \(1\bmod4\) (the second term in the real-part multiplication is a multiple of 4), impossible. Hence \(k=0\). Again the converse is immediate from the norm, giving an exact correspondence between real allocation sums and \(\tau_i+\tau_j\).

In particular, for \(X=\{\theta_i\},Y=\{\tau_i\}\), we have
\[
 |X|=|Y|=n,\quad |X+X|=|G+G|,\quad |Y+Y|=|H+H|. \tag{5}
\]
This covers diagonal representations too: \(\theta=0\) is allowed, and \(\tau>0\) since \(xy>0\).

## 3. Strictly concave graph and Sidon property

The trace relation gives
\[
 \cosh\tau=c\cos\theta+d,\qquad c=8\sqrt M/\sqrt L>\sqrt2,\ d=5/\sqrt L>0.
\]
Thus every point lies on the same graph \(\tau=g(\theta)=\operatorname{arcosh}(c\cos\theta+d)\) for \(0\le\theta<\pi/4\). It is well-defined and positive on this interval. Differentiating gives
\[
 g'=-c\sin\theta/\sinh g,\qquad
 g''=-c\cos\theta/\sinh g-c^2\sin^2\theta\cosh g/\sinh^3g<0.
\]
In particular \(g\) is strictly decreasing (including the endpoint by strictness away from it), and strictly concave.

Suppose two sums of joint allocation vectors coincide. By Section 2 the \(\theta\) sums and the \(g(\theta)\) sums coincide. Fix their common horizontal midpoint \(m\); an unordered endpoint pair has the form \(m-\delta,m+\delta\), \(\delta\ge0\). The function \(g(m-\delta)+g(m+\delta)\) strictly decreases as \(\delta\) increases, since \(g'\) strictly decreases. Hence the common vertical sum uniquely determines \(\delta\). The unordered \(\theta\) pair, hence the two representations, coincide. This proves Theorem A.

There is also an algebraic chord reconstruction. Fix the two midpoints \(m\) of the angles and \(l\) of the logs, and put \(U=\cos\delta\), \(V_0=\cosh\eta\) for the corresponding half-differences. Adding the trace relations gives \(V_0=aU+b\) with \(a,b>0\); subtracting and squaring gives
\[
 L\sinh^2 l\,(V_0^2-1)=64M\sin^2 m\,(1-U^2).
\]
After substitution this is a quadratic in \(U\) with positive quadratic and linear coefficients (since \(l>0\)). It has at most one nonnegative root. This independently proves uniqueness of the chord without a calculus argument.

For (1), a projection injective on the affine span of \(C\) is also injective on the affine span of \(C+C\): their difference spaces are both \(\operatorname{span}(C-C)\). Choose a coordinate basis of the dual of this difference space if desired. Count possible coordinate sums.

## 4. Elementary incidence lemma and proof of (2)

For any finite point set \(P\) of size \(V_0\) and a family of \(T_0\) distinct translates of the graph of \(g\), the incidence count satisfies
\[
 I\le T_0+4V_0+4(V_0T_0)^{2/3}. \tag{6}
\]
Indeed two translates with equal horizontal shift are disjoint unless identical; for distinct horizontal shifts their difference is strictly monotone on the common domain by strict decrease of \(g'\). They meet at most once. Thus two points lie on at most one translate. Join consecutive incident points on each graph translate by its arc. This gives a simple drawn graph with \(V_0\) vertices and \(E\ge I-T_0\) edges. Each pair of translates contributes at most one pairwise edge intersection away from vertices, so the number \(K\) of crossing pairs is at most \(T_0^2/2\). Adjacent edges do not cross away from their common endpoint, because distinct translates cannot meet twice; on each translate consecutive arcs have disjoint interiors. No edge passes through a point of \(P\) in its interior.

For completeness, deleting one edge per crossing makes a simple planar graph, hence \(E\le3V_0+K\). Sample vertices independently with probability \(p\); the retained subgraph has expected vertex, edge and crossing-pair counts \(pV_0,p^2E,p^4K\) respectively, since crossings use four distinct endpoints. Thus \(p^2E\le3pV_0+p^4K\). If \(E\ge4V_0>0\), use \(p=4V_0/E\) to get \(K\ge E^3/(64V_0^2)\); hence \(E\le (32V_0^2T_0^2)^{1/3}\le4(V_0T_0)^{2/3}\). Otherwise \(E<4V_0\). This proves (6) (empty sets are immediate).

Take all translations by \((a,b)\in X\times Y\). They are distinct graphs, each containing the \(n\) translated actual points in \((X+X)\times(Y+Y)\). Therefore \(I\ge n^3,\ T_0=n^2,\ V_0=|X+X||Y+Y|\). For \(n\ge2\), (6) implies
\[
 n^3/2\le4V_0+4(V_0n^2)^{2/3}.
\]
Either \(V_0\ge n^3/16\) or \(V_0\ge n^{5/2}/64\). In both cases the latter holds. Apply (5) to obtain (2).

## 5. Shifted-box variant

For each Gaussian split prime choose a generator \(\pi\) of the chosen ideal. The ratio \(\pi/\bar\pi\) has norm one and shifts its chosen allocation coordinate by one and the conjugate coordinate by minus one. For each integer shift vector \(\mathbf z\), let \(\phi_{\mathbf z}\in[0,\pi/2)\) be the phase of the product of such ratios, reduced modulo the Gaussian unit angle. Distinct shift vectors give distinct reduced phases, by unique ideal factorization. On the real-quadratic side choose the analogous ratios from prime-ideal generators (change sign if necessary so both embeddings positive), and reduce the logarithm modulo \(\log\varepsilon\) to obtain \(\psi_{\mathbf w}\in[0,\log\varepsilon)\). Again distinct shift vectors give distinct reduced logs.

Let \(\Phi,\Psi\) be the respective sets of translates obtained from the products of the stated shift coordinate sets. For a fixed allocation sum vector, the phase \(\theta+\phi_{\mathbf z}\) is determined modulo \(\pi/2\): multiplying \(\alpha\) by the shift product gives the associated fractional ideal, and all ambiguities are Gaussian units. Since this sum lies in \([0,3\pi/4)\), at most two values occur. Similarly \(\tau+\psi_{\mathbf w}\) is determined modulo \(\log\varepsilon\) and lies in \((0,\log3+\log\varepsilon)\), again at most two values. Thus
\[
 |X+\Phi||Y+\Psi|\le4\prod_j|S_j+T_j|\prod_k|S_k+U_k|=V.
\]
Apply (6) to all \(T=|\Phi||\Psi|\) translates; each contributes at least \(n\) incidences. Divide by \(T\) to obtain (3). For (4), each coordinate sumset has size at most \(2e\), and \(T=e^{2m}\).

## 6. Interpretation and reproducibility

These bounds apply directly to isolated integer points, unlike a fixed-identity family restriction. They complement [A25 joint allocation rank](conic-and-joint-norm-rank-agent25.md), [A7 residue-matrix rank](quartic-residue-matrix-agent7.md), and the [large local Selmer obstruction](quartic-selmer-obstruction-agent7.md): the actual joint allocation set has zero nontrivial additive energy, and its projections must satisfy a quantitative convex-graph sumset inequality. The local Selmer groups need not satisfy this. The elementary bounds are not uniform in unbounded allocation support; in particular they do not resolve A7's balanced exponent-two family or Q1. Any future attempted large actual multiplicity must meet these constraints, or exploit allocation patterns with sufficiently large sumsets.

[Lean scalar companion](../sims/AllocationSidon55.lean) checks nine exact norm, trace, congruence and positive-quadratic identities under strict local Lean 4.36.0-rc2; full unique-factorization, calculus and incidence arguments are analytic. Independent review requested. No new original problem solution is claimed.
