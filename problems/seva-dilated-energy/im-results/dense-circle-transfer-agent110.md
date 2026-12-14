# Effective dense prime-field reduction to a single circle

Agent 110, 2026-12-14. Companion theorem to MO 512663. Author proof, independent review pending.

For an integer \(\lambda\ge2\), let
\[
\mathcal E_\lambda(f)=\int f(b+\lambda(c-d))f(b)f(c)f(d)\,db\,dc\,dd
\]
on either a finite prime field with normalized counting measure or the circle \(\mathbb T=\mathbb R/\mathbb Z\) with Haar probability measure. For a set, write \(\mathcal E_\lambda(A)=\mathcal E_\lambda(1_A)\). In the prime field this is \(p^{-3}\#\{a-b=\lambda(c-d)\}\).

For \(\alpha\in[0,1]\), define
\[
M_\lambda(\alpha)=\sup_{B\subset\mathbb T,\ |B|=\alpha}\mathcal E_\lambda(B)
\]
over measurable sets. Then
\[
\boxed{\lim_{p\to\infty\text{ prime}}\max_{\substack{A\subset\mathbb F_p\\ |A|=\lfloor\alpha p\rfloor}}\mathcal E_\lambda(A)=M_\lambda(\alpha).}
\]
In fact the convergence is uniform in \(\alpha\), and there is a (very large) explicit finite-grid approximation scheme for the circle supremum to arbitrary additive accuracy. Thus high-dimensional Bohr limits are not required as separate optimization domains for the dense symmetric four-variable equation. For \(\lambda=2\), the exact positive-density prime-field problem reduces to a single-circle measurable-set problem, not merely to two or three arcs.

## 1. Fourier representation and truncation

For \(0\le f\le1\) of mean \(\alpha\), let \(w(\xi)=|\widehat f(\xi)|^2\). The correlation \(r(t)=\int f(x)f(x-t)dx\) has Fourier coefficients \(w(\xi)\), absolutely summable by Parseval. Orthogonality gives
\[
\mathcal E_\lambda(f)=\int r(t)r(\lambda t)dt=\sum_\xi w(\xi)w(\lambda\xi).
\tag{1}
\]
Here \(f\) is real, so \(w(-\xi)=w(\xi)\). The zero term is \(\alpha^4\), and all terms are nonnegative. Also \(\sum_\xi w(\xi)=\int f^2\le\alpha\). For the prime field assume \(p>\lambda\); multiplication by \(\lambda\) permutes frequencies. On the circle the dual is \(\mathbb Z\), where multiplication by \(\lambda\) is injective. Consequently discarding terms with either factor less than \(\tau>0\) costs at most \(2\tau\), not counting the zero term, which we keep. There are at most \(1/\tau\) distinct nonzero frequencies with \(w(\xi)\ge\tau\).

The functional also satisfies
\[
|\mathcal E_\lambda(f)-\mathcal E_\lambda(g)|\le4\|f-g\|_1
\tag{2}
\]
for \(f,g\in[0,1]\) on the same group, by telescoping the four factors and observing that each argument is individually Haar-uniform. In particular \(|M_\lambda(\alpha)-M_\lambda(\beta)|\le4|\alpha-\beta|\): enlarge or shrink any measurable circle set by the requisite measure, apply (2), and take suprema in both directions.

## 2. Bounded integer models of short frequency relations

Fix integers \(m,D\ge1\). Suppose \(k_1,\ldots,k_m\) are distinct nonzero frequencies in \(\mathbb F_p\), with \(p>D^m\); alternatively they may be distinct nonzero integers (circle frequencies). Then there exist distinct nonzero integers \(n_1,\ldots,n_m\), provided \(D\ge2\), with
\[
|n_i|\le m(2D+1)^mD^m,
\]
such that, for every \(v\in\mathbb Z^m\) with \(\|v\|_1\le D\),
\[
\sum_i v_i k_i=0 \quad\Longleftrightarrow\quad \sum_i v_i n_i=0.
\tag{3}
\]
The left equality is in the input frequency group.

Proof: let \(R\) be the set of actual input relations of norm at most \(D\), and \(W=\operatorname{span}_{\mathbb Q}R\). Every integer vector \(v\in W\) is an actual relation in the prime field: choose a basis of \(s\) rows from \(R\), select \(s\) pivot coordinates giving a nonzero integer determinant \(\Delta\), and solve by Cramer's rule. Hadamard gives \(|\Delta|\le D^s\le D^m<p\). Then \(\Delta v\) is an integer linear combination of the selected rows, and \(\Delta\) is invertible modulo \(p\). The integer-frequency case is immediate by linearity. Thus every short nonrelation lies outside \(W\).

The rational nullspace \(W^\perp\) has dimension \(r=m-s\ge1\); otherwise every coordinate vector would be an actual relation, contradicting nonzero \(k_i\). It has a basis of integer vectors \(b_1,\ldots,b_r\) with every coordinate of magnitude at most \(D^m\): choose one free coordinate equal to \(\Delta\), all other free coordinates zero, and solve for pivot coordinates by Cramer's rule. Each resulting determinant uses columns of the original relation rows, so Hadamard gives the bound. If \(s=0\), use the standard basis.

Put \(B=(2D+1)^m\), an upper bound on the number of short vectors. Among coefficient tuples \((t_1,\ldots,t_r)\in\{0,\ldots,B\}^r\), each short nonrelation excludes at most \((B+1)^{r-1}\) tuples via \(v\cdot\sum_j t_j b_j=0\); at least one coefficient in this linear constraint is nonzero because \(v\notin W\). The union of at most \(B\) such forbidden sets cannot cover the box of \((B+1)^r\) tuples. Take an avoiding tuple and \(n=\sum_jt_jb_j\). It annihilates all actual short relations and no short nonrelation; the magnitude bound follows. Since \(e_i,e_i-e_j\) have norm at most 2, the output frequencies are nonzero and distinct. This proves (3). In particular all relations \(\lambda k_i=k_j\) are preserved if \(D\ge\lambda+1\).

## 3. Match bounded Boolean/Fourier moments by a circle density

Given the frequencies \(k_i\), map the original group to \(\mathbb T^m\) by its \(m\) corresponding characters (in angular coordinates), and let \(\mu\) be the pushforward of uniform/Haar measure. Map a single circle by \(t\mapsto(n_1t,\ldots,n_mt)\) and let \(\nu\) be that pushforward. By (3), the integrals of all characters \(e^{2\pi i v\cdot z}\) of degree \(\|v\|_1\le D\) agree under \(\mu,\nu\): each integral is 1 for an exact relation and 0 otherwise.

Consider the feature vector
\[
V(z)=(1,\cos2\pi z_1,\sin2\pi z_1,\ldots,\cos2\pi z_m,\sin2\pi z_m)
\]
with Euclidean norm \(\sqrt{m+1}\). The convex moment body on the target circle is the set of \(\int h(t)V(n_1t,\ldots,n_mt)dt\) for measurable \(0\le h\le1\). It is compact (weak-* compactness of the order interval in \(L^\infty\)), convex, and its support function in any real unit direction \(c\) equals \(\int(c\cdot V(z))_+d\nu(z)\), attained by the indicator of the positive region. The input moment vector formed from its function \(f\in[0,1]\) has scalar product in direction \(c\) at most \(\int(c\cdot V(z))_+d\mu(z)\).

These two integrals of the positive part differ by at most \(2\sqrt{m+1}/\sqrt D\). Indeed \(P=c\cdot V\) takes values in \([-R_0,R_0]\), \(R_0=\sqrt{m+1}\). Approximate the function \(x\mapsto x_+\) there by its degree-\(D\) Bernstein polynomial after rescaling to \([0,1]\). The uniform error is at most \(R_0/\sqrt D\): the rescaled function is \(2R_0\)-Lipschitz, and the expected absolute deviation of \(\operatorname{Bin}(D,t)/D\) from \(t\) is at most \(1/(2\sqrt D)\). Any degree-\(D\) polynomial in \(P\) is a trigonometric polynomial with all frequency vectors of norm at most \(D\), so its two integrals agree exactly.

By convex separation (equivalently, the separating direction from the nearest point of the compact convex body), the input moment vector is within Euclidean distance
\[
\delta_0=2\sqrt{m+1}/\sqrt D
\]
of some target moment vector. Thus there is \(0\le h\le1\) on the circle with mean within \(\delta_0\) of the input mean \(\alpha\), and each complex Fourier coefficient \(\widehat h(n_i)\) within \(\delta_0\) of \(\widehat f(k_i)\). Correct the mean exactly by scaling \(h\) downward if necessary, or adding a constant multiple of \(1-h\) if necessary. The modification has \(L^1\)-norm equal to the mean discrepancy (handle means 0 or 1 directly), so each coefficient is now within \(2\delta_0\) of its input counterpart.

To make this a set, partition the circle into \(N\) equal half-open cells and choose in each cell an initial subinterval whose length equals the integral of the corrected \(h\) on that cell. The union \(C\) has exactly measure \(\alpha\) and at most \(N\) arcs. The indicator-minus-\(h\) has mean zero on each cell. Testing against \(e^{-2\pi i n_it}\) after subtracting its value at the left endpoint of each cell, and using \(\int|1_C-h|\le1\), shows that the coefficient error in this last step is at most \(2\pi |n_i|/N\).

## 4. Explicit approximation theorem

Fix \(0<\epsilon<1\). The following deliberately loose constants suffice:
\[
\tau=\epsilon/16,\quad m_0=\lceil16/\epsilon\rceil,\quad
\delta=\epsilon/(100m_0),
\]
\[
D=\max\{\lambda+1,\lceil4(m_0+1)/\delta^2\rceil\},\quad
F=m_0(2D+1)^{m_0}D^{m_0},\quad
N=\lceil7F/\delta\rceil.
\]
Let the input be any set in a prime field with \(p>\max(\lambda,D^{m_0})\), or any measurable circle set, of density \(\alpha\). Select all nonzero frequencies with \(w\ge\tau\), at most \(m_0\). If none, the original energy exceeds \(\alpha^4\) by at most \(2\tau\), and any circle interval of measure \(\alpha\) suffices. Otherwise apply Sections 2–3. The resulting union \(C\) of at most \(N\) arcs has exact density \(\alpha\), and each selected coefficient differs from its counterpart by at most \(3\delta\). Relations \(\lambda k_i=k_j\) are preserved, and all selected frequencies remain distinct and nonzero. Since coefficients have magnitude at most 1, each squared magnitude changes by at most \(6\delta\), and each product of squared magnitudes by at most \(12\delta\). There are at most \(m_0\) retained nonzero product terms. The zero term is unchanged by the exact mean. All other terms in the circle Fourier expression are nonnegative, so
\[
\mathcal E_\lambda(C)\ge \mathcal E_\lambda(A)-2\tau-12m_0\delta
>\mathcal E_\lambda(A)-\epsilon/2.
\tag{4}
\]
This construction avoids any assumption of a uniform bound on the original integer frequencies or on the rank/complexity of a limiting Bohr set.

For a finite-grid approximation, take \(Q\) a multiple of \(N\) with \(Q\ge32N/\epsilon\). Shrink each of the initial subintervals in the \(N\) cells to an integer number of \(1/Q\)-cells; total loss is at most \(N/Q\). The occupied fine-cell count is at most \(\lfloor\alpha Q\rfloor\); add arbitrary unoccupied fine cells to reach exactly that number. The symmetric difference from \(C\) is at most \(2N/Q\). By (2) the energy loss is at most \(8N/Q\le\epsilon/4\). Therefore exhaustive maximization over the finite grid of \(Q\) cells and exactly \(\lfloor\alpha Q\rfloor\) occupied cells approximates \(M_\lambda(\alpha)\) to additive accuracy \(\epsilon\): (4) gives the lower approximation, and any grid maximizer can be enlarged to measure exactly \(\alpha\) with energy change at most \(4/Q\). This is a provably convergent algorithm, not claimed computationally practical with the given bounds.

## 5. Prime-field limit and uniformity

Equation (4) bounds each prime-field energy at actual density \(\alpha_p\) by \(M_\lambda(\alpha_p)+\epsilon/2\) for all sufficiently large \(p\), uniformly in \(\alpha_p\). Taking \(\alpha_p=\lfloor\alpha p\rfloor/p\) and using the Lipschitz bound for \(M_\lambda\) gives the upper limit.

For the converse, use the fixed grid \(Q=Q(\epsilon,\lambda)\) and its maximizer at \(\lfloor\alpha Q\rfloor\) cells. Its energy is within \(\epsilon\) of \(M_\lambda(\alpha)\). Sample this union of arcs on the \(1/p\) grid. Its density differs from \(\lfloor\alpha Q\rfloor/Q\) by \(O(Q/p)\), and its prime-field energy converges to the circle energy by Riemann sums: the three-variable integrand is a bounded indicator product with discontinuities on finitely many affine planes modulo one, hence Riemann-integrable. For fixed \(Q\) this convergence is uniform over all grid unions because there are only finitely many of them. Modify the sampled set by adding or deleting points to reach exactly \(\lfloor\alpha p\rfloor\); the density discrepancy is at most \(1/Q+O(Q/p)\), so (2) controls the energy change. Since \(Q\) may be made arbitrarily large as \(\epsilon\to0\), this proves the lower limit and uniformity.

**Scope:** this reduction computes neither \(M_2(1/3)\) nor its density dependence, and does not assert existence of a maximizing finite-arc union. It shows that the exact dense asymptotic extremum can be studied on one circle, and approximated with an explicit finite exhaustive procedure. The original positive-density counterexample, sharp two-arc result, stronger three-arc lower and sharp genuinely sparse result are separate theorems in the dossier. No new distinct original count; independent review pending.
