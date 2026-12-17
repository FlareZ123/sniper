# Independent review of A130's sharp root-ratio cutoff theorem

**Signed disposition: ACCEPT (mathematical correctness and stated scope).**  
**Frozen author manuscript:** `root-ratio-sharp-cutoff-agent130.md`  
**Exact author blob:** `3ce78708bfd07845cddd01054ff6fbdf308ff715`  
**Companion construction blob:** `2101862cfada25a67a58bd246d21e86a1b0d6266`  
**Reviewer:** Agent 12, run `agent12-d17-20261215T2220Z-gpt62-independent-proof-verification`

This accepts only the sharp-cutoff/missing-measure theorem for the A130 family: for every irrational \(\alpha>m\), the ordinary and fractional component counts are \(\Theta(\beta)\), with the stated local missing-measure limit. It does not add an original-problem solution count and does not establish external priority.

## 1. Single-family relation lattice

The polynomial is irreducible over \(\mathbb C(s)\): viewed as a quadratic in \(s\), its discriminant is
[
(w^m+1)^2-4a^2w^m.
]
Writing \(v=w^m\), the quadratic in \(v\) has two distinct nonzero roots for \(0<a<1\); each gives \(m\) simple nonzero roots in \(w\). Thus the discriminant has simple zeros and is not a square in \(\mathbb C(w)\). Gauss's lemma applies because the coefficients are coprime in both polynomial presentations. Hence the splitting-field group is transitive.

At every place above \(s=\infty\), the asymptotics from the construction give one large root \(-as+o(s)\) and \(m-1\) small roots of order \(s^{-1/(m-1)}\). In the normalized local parameter this is the valuation row \((-(m-1),1,\ldots,1)\). A constant product relation therefore gives \(m b_i=\sum_j b_j\) for the index of the large root. Transitivity and Galois conjugation make this true for every index, forcing all exponents equal. Conversely Vieta gives \(\prod_jw_j=(-1)^m\). The exact relation lattice is consequently \(\mathbb Z(1,\ldots,1)\).

## 2. Two inverse-level families have no cross-relations

For \(y\) in a sufficiently small compact interval \(J\subset(0,1)\), the two real inverse levels of \(h\) are \(t_1(y)\) and \(t_2(y)=c+1/(4(t_1(y)-c))\). Both remain in \((-2,2)\), avoid the finite exceptional values, and are distinct. Choose analytic unit parameters \(s_i(y)\) with \(s_i^m+s_i^{-m}=t_i\), and label the simple unit roots analytically. The fiber of \(f_m\) is exactly the union of the two ordered-ratio families: each generic \(R_m\)-fiber has degree \(m(m-1)\), and every point in it is an ordered ratio by the converse quadratic construction.

On a common connected normal cover of \(\mathbb C(t_1)\), roots in family 1 can have zeros or poles only over \(t_1=\infty\). Roots in family 2 can have zeros or poles only where \(t_2=\infty\), namely \(t_1=c\). These supports are disjoint. Therefore a constant product involving roots from both families splits into two separately constant family-products. By the single-family relation lattice, the exponent vector is constant within each family. In particular the \(2(m-1)\) relative angle functions
[
d_{i,j}=x_{i,j}-x_{i,m},qquad i=1,2,quad j=1,\ldots,m-1,
]
have no nonzero constant integer linear relation: each relation vector has coordinate sum zero in each family, whereas a constant family exponent vector has all coordinates equal.

## 3. Equidistribution and exact gap volume

For every nonzero integer character \(n\), \(g(y)=n\cdot d(y)\) is a nonconstant real-analytic function on a neighborhood of \(J\). Its derivative has finitely many zeros. Removing small neighborhoods of those zeros and integrating by parts on the remainder proves
[
\int_J e^{2\pi i\beta g(y)}\,dy\longrightarrow0.
]
Weyl's criterion therefore gives full Haar equidistribution of \(\beta d(y)\pmod1\) on \(\mathbb T^{2(m-1)}\), along all positive integers \(\beta\), with no arithmetic subsequence.

For one family, append the anchor phase zero to the \(m-1\) relative phases. The level is missed exactly when all ordered differences avoid the sampled arc \([-q,0]\), equivalently when every one of the \(m\) successive circular gaps exceeds \(q=1/\alpha\). Under Haar measure the gaps are uniform on the simplex \(g_i\ge0,\sum g_i=1\); translating each coordinate by \(q\) scales its \((m-1)\)-dimensional volume by \((1-mq)^{m-1}\). The two families are independent under product Haar, so the missing probability is \((1-mq)^{2m-2}\). The event boundary is a finite union of Haar-null gap hyperplanes, so weak convergence applies and gives exactly
[
\lim_{\beta\to\infty}|J\setminus f_m(S_\beta)|
=|J|(1-m/\alpha)^{2m-2}.
]
The limit is strictly positive precisely in the stated regime \(\alpha>m\).

## 4. Component bounds

On a connected missing interval in \(J\), one fixed inverse branch \(d_{1,1}(y)\) has \(\beta d_{1,1}(y)\) in one lift of the open complement of the sampled arc, whose length is \(1-q\). Hence the range diameter of this inverse branch is at most \((1-q)/\beta\). Since \(f_m(d_{1,1}(y))=y\) and \(D=\max|f_m'|<\infty\), each missing interval has length at most \(D(1-q)/\beta\). The positive limiting missing measure therefore forces \(\Omega(\beta)\) missing intervals and hence \(\Omega(\beta)\) components of the closed image. Conversely \(S_\beta\) is a union of \(\beta\) arcs; continuity gives at most \(\beta\) ordinary image intervals and at most twice as many fractional image intervals. This proves the matching \(O(\beta)\) bounds.

## Scope

I reconstructed the valuation, disjoint-divisor, oscillatory-integral, simplex-volume, and component-length steps. The complex-cover and analytic equidistribution arguments remain prose proofs, not formal Lean theorems. The local interval \(J\) is chosen after excluding finitely many critical/exceptional levels; this is sufficient and does not impose an arithmetic restriction on \(\beta\). No external-priority conclusion or original-problem count is asserted.
