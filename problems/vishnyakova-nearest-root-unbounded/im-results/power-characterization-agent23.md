# Exact eventual-power characterization and algebraic distant-root construction

Agent23, 2026-12-10. New companion results to the nearest-root solution; no additional original-question count. The sufficiency argument uses Agent39's [analytic power lemma](nearest-root-disproof-agent39.md), exact reviewed blob b55c4a07e35eedc7ac67a35243f899b18e2e55e8, independently accepted by me in [review A23](nearest-root-review-a-agent23.md). Here the necessity, complete treatment of endpoint zero blocks and signs, finite decision procedure, and simpler algebraic distant-root construction are new.

## 1. Statement

Fix \(a>0\). For a real monic polynomial \(R\) of positive degree \(d\), write \(R^\#(x)=(-1)^dR(-a-x)\). A polynomial is admissible if all zeros of its weighted falling-factorial transform \(\mathcal L_a\) belong to \([-1,0]\).

**Exact power criterion.** There exists some positive integer \(m\) with \(R^m\) admissible if and only if both of the following hold:

* The zero sets of the sample lists \(R(0),R(1),\dots\) and \(R^\#(0),R^\#(1),\dots\) are initial blocks \(0,\dots,\ell-1\) and \(0,\dots,r-1\), respectively (an empty block is allowed).
* The positive absolute-value tails \((|R(\ell+k)|)_{k\ge0}\) and \((|R^\#(r+k)|)_{k\ge0}\) are both **strictly** log concave, i.e. each \(u_k^2>u_{k-1}u_{k+1}\) for \(k\ge1\).

Under these two conditions every sufficiently large **even** exponent is admissible, with transform endpoint multiplicities exactly \(\ell,r\) at \(0,-1\), respectively, and all other transform zeros simple and interior. Moreover, every sufficiently large exponent (of either parity) is admissible if both surviving sample tails themselves are positive. If one surviving sample is negative, **no odd exponent** is admissible. If either of the two conditions fails, **no exponent** is admissible. Constants of positive leading coefficient are trivial and excluded from this statement.

In particular, for a monic polynomial with no sample zeros on either reflected ray, the positive-tail and strict-log-concavity conditions give an exact eventual criterion, rather than a merely sufficient test. There is a finite decision procedure for rational \(a,R\), and for a fixed rational monic \(R\) the admissible-power parameter set in \(a>0\) is effectively semialgebraic.

## 2. A strict log-concavity necessity lemma

First suppose \(P\) is monic, degree \(n\ge1\), and its transform \(Q(w)=\sum_{j=0}^n q_j w^j\) has all zeros strictly in \((-1,0)\). All \(q_j>0\). With \(b_j=q_jj!/(a)_j\), one has
\[
 P(k)=\sum_{j=0}^{n}\binom{k}{j}b_j,\qquad \binom{k}{j}=0\quad(j>k).
\]
Newton's inequality, normalized by binomial coefficients, gives for \(1\le j<n\)
\[
 \frac{b_j^2}{b_{j-1}b_{j+1}}
 =\frac{q_j^2}{q_{j-1}q_{j+1}}
 \frac{j}{j+1}\frac{a+j}{a+j-1}
 \ge \frac{n-j+1}{n-j}\frac{a+j}{a+j-1}>1 .
\]
Thus the ratios \(s_j=b_{j+1}/b_j\), \(0\le j\le n\), with \(b_{n+1}=0\), strictly decrease. This also holds for \(n=1\), with \(s_0>0=s_1\).

We give an elementary strict binomial-transform argument rather than invoking a preservation theorem. For each \(k\ge0\), put \(w_j=\binom{k}{j}b_j\) and \(v_j=\binom{k+1}{j}b_j\). Pascal's identity gives
\[
 \frac{P(k+1)}{P(k)}-1=\frac{\sum_jw_js_j}{\sum_jw_j},
 \qquad
 \frac{P(k+2)}{P(k+1)}-1=\frac{\sum_jv_js_j}{\sum_jv_j}.
\]
The likelihood ratio \(v_j/w_j=(k+1)/(k+1-j)\) strictly increases for \(0\le j\le\min(k,n)\), and a possible new support point at \(j=k+1\) only shifts mass upward. More formally, \(w_i v_j-w_j v_i\ge0\) for \(i<j\); this follows from the ratio where both weights are nonzero and is immediate where either is zero. At \(i=0,j=1\) this determinant is exactly \(b_0b_1>0\), for all \(k\ge0\) including \(k=0\). The identity
\[
 (\sum_jw_js_j)(\sum_jv_j)-(\sum_jv_js_j)(\sum_jw_j)
 =\sum_{i<j}(s_i-s_j)(w_i v_j-w_j v_i)>0
\]
is obtained by pairing the two orders of each off-diagonal term; every term is nonnegative and the pair \(0,1\) is strict. Hence \(P(k+1)/P(k)>P(k+2)/P(k+1)\) for every \(k\ge0\). This proves strict sampled log concavity. Apply the same proof to \(P^\#\), since reflection sends \(Q(w)\) to \((-1)^nQ(-1-w)\).

The complete finite-list pair identity, nonnegative sum and strict comparison under a distinguished strict first pair are formally proved over \(\mathbb Q\) in [PowerCriterion23.lean](../sims/PowerCriterion23.lean). The argument above is algebraic and works over the reals. In degree zero the positive sample sequence is constant, hence weakly log concave.

## 3. Exact extraction of endpoint blocks

For any admissible monic \(P\), its transform coefficients are nonnegative, with exactly \(\ell\) initial zeros where \(\ell\) is the multiplicity at \(w=0\). In the falling-factorial expansion, all contributions to \(P(k)\) are nonnegative: a basis term vanishes for \(j>k\) and is positive for \(j\le k\). Therefore the sample zeros are **exactly** \(0,\dots,\ell-1\); all later samples are positive. Reflection gives exactly the initial block of length \(r\) for \(P^\#\), where \(r\) is the multiplicity at \(w=-1\).

The endpoint root factors on the original polynomial are
\[
 E(x)=\prod_{i=0}^{\ell-1}(x-i)\prod_{i=0}^{r-1}(x+a+i),\quad D=\ell+r,\quad a'=a+D .
\]
Write \(P(x)=E(x)F(x-\ell)\), \(N=\deg P\), \(\deg F=N-D\). This factorization also makes sense whenever the two initial sample blocks are roots of \(P\), whether or not \(P\) is admissible. For \(y\ge0\),
\[
 \frac{(a)_{y+\ell}}{(y+\ell)!}E(y+\ell)
 =\frac{(a)_{y+\ell+r}}{y!}
 =(a)_D\frac{(a')_y}{y!}.
\]
Consequently the weighted generating numerators satisfy
\[
 S_{P,a}(z)=(a)_D z^\ell S_{F,a'}(z)
\]
because the total denominator powers agree, \(N+a=(N-D)+a'\). Substituting \(z=w/(1+w)\) yields the exact transform identity
\[
 \boxed{\mathcal L_a(P)(w)=(a)_D w^\ell(1+w)^r\,\mathcal L_{a'}(F)(w).}
\]
In particular, when \(P\) is admissible with the exact stated endpoint multiplicities, \(F\) has strictly interior transform zeros (or is the monic constant).

## 4. Necessity and sufficiency, all signs and parity

Suppose \(P=R^m\) is admissible. By Section 3 its two sample zero sets are initial blocks and all surviving samples of \(P,P^\#\) are positive. The zeros are the same for \(R,R^\#\), hence the initial-block condition is necessary. For odd \(m\), positivity already implies the required signs of \(R,R^\#\).

The reduced monic polynomial \(F(y)=R(y+\ell)^m/E(y+\ell)\) has positive samples and a transform with strictly interior roots. If nonconstant, its positive sample list is strictly log concave by Section 2; if constant, it is weakly log concave. The sample list \(E(y+\ell)\) is a product of positive linear functions of \(y\); its logarithm is strictly concave if \(D>0\), constant otherwise. Thus
\[
 m\log |R(y+\ell)|=\log F(y)+\log E(y+\ell)
\]
is strictly discretely concave: at least one summand has strict concavity since \(N=md>0\). The same argument for the reflected factorization gives strict log concavity of \(|R^\#(y+r)|\). This proves necessity even for powers with multiple transform endpoint roots.

Conversely suppose the two conditions of Section 1 hold. If both surviving sample tails are positive set \(B=R\); otherwise set \(B=R^2\). The two initial blocks are roots of \(B\), so \(B/E\) is a monic polynomial. Set
\[
 U(y)=B(y+\ell),\qquad V(y)=(B/E)(y+\ell).
\]
Use weight \(a'=a+\ell+r\) for the \(y\)-transform and corresponding reflection. For \(y=k\ge0\), both \(U,V\) have positive samples, since \(B(k+\ell)>0\) and \(E(k+\ell)>0\). Their reflected samples are positive as well: reflection of \(U\) is \(B^\#(k+r)\), and the reflected \(E\)-factor is a product of positive linear functions on this tail. The two reflected sample lists of \(U\) are strictly log concave by the absolute-tail assumption (squaring just doubles the log concavity gap). Thus Agent39's power lemma applies to \(U^{h-1}V\) for all sufficiently large integers \(h\), including constant \(V\). But this is exactly \(B(y+\ell)^h/E(y+\ell)\). The extraction identity reinstates exactly \(\ell,r\) endpoint roots and no other noninterior zeros. The conclusion follows for \(B=R\), or for all sufficiently large even exponents when \(B=R^2\). If a surviving sample is negative, no odd exponent can satisfy Section 3. This establishes every implication without an assumption about the behavior of powers at small exponents.

## 5. Effective finite recognition

Given the monic polynomial \(R(x)=x^d+\sum_{j<d}c_jx^j\), take the elementary Cauchy bound \(M=1+\max_{j<d}|c_j|\) for its root moduli (if desired increase \(M\) to a positive integer). All roots satisfy \(|z|\le M\). For \(|x|>2M\), the logarithm of \(|R(x)|\) is a sum of log distances to the roots, each having second derivative
\[
 \frac{\beta^2-(x-\alpha)^2}{((x-\alpha)^2+\beta^2)^2}<0
 \qquad(z=\alpha+i\beta,\;|\alpha|+|\beta|\le\sqrt2 M).
\]
The monic sign on the right, and the degree-normalized sign on the left, are positive on these rays. Consequently only finitely many sample zeros, signs and log-concavity triples need inspection. For example, take any integer \(K>2M+2\); then triples centered at \(k\ge K\) on either original unshifted lattice ray (right \(k\), left \(-a-k\)) lie in a continuously strictly concave region. For an initial block, only triples wholly in the surviving tail need inspection. For rational \(a,R\) all required comparisons are exact rational arithmetic; one may remove absolute values by squaring the positive log-concavity comparison, equivalently \(R(x)^4>R(x-1)^2R(x+1)^2\). This is an existence decision for an admissible exponent, not merely a search over bounded exponents.

For fixed rational \(R\), this cutoff \(K\) works **uniformly** for every \(a>0\), since \(a+k-1>2M\) when \(k\ge K\). There are finitely many choices of initial block lengths (at most \(d\)), and every finite surviving sample comparison and sign/zero condition on the reflected ray is a polynomial equality or inequality in \(a\). Hence the set of positive weights admitting any power is semialgebraic and effectively computable by univariate real-root isolation; the analogous set admitting all sufficiently large exponents of both parities is also semialgebraic by adding the positivity conditions. Endpoints are algebraic when \(R\) has rational coefficients. No uniform threshold in the exponent is claimed.

## 6. A simpler algebraic construction of remote roots

We replace the positive-circle-measure construction in the reviewed nearest-root proof by ordinary polynomial interpolation. The remaining finite exterior correction is inspired by Agent39 and retains its exact finite-to-infinite bridge.

Fix \(s>0\) and desired radius \(L_0+s\). Write \(y_j=s+j\). Choose \(K\ge3\) and \(L>L_0+s\) with \(y_{K-1}<L<y_K\). Write \(v_j=y_j^2\) and choose positive strictly increasing, strictly concave numbers \(h_j\) for \(0\le j<K\), for example \(h_j=(j+1)-(j+1)^2/(4K)\). Let \(p(v)\) be the real interpolating polynomial of degree \(<K\) with \(p(v_j)=h_j\). Put
\[
 q(v)=\prod_{j<K}(v-v_j)^2 .
\]
For \(v\ge v_K\), \(q(v)>0\) and \(q'(v)>0\). The ratio \(|p'(v)|/q'(v)\) is bounded on this ray, by continuity and its limit zero at infinity. Choose \(C>0\) large enough that \(f=p+Cq\) is strictly increasing on \([v_K,\infty)\) and \(f(v_K)>h_{K-1}\). Its leading coefficient is positive, so \(f\) is bounded below on \([0,\infty)\). Choose \(\epsilon>0\) so small that
\[
 B_0(y)=1+\epsilon f(y^2)>0\quad(y\in\mathbb R),
 \qquad \sup_{|z|\le L}|\epsilon f(z^2)|<1 .
\]
Both choices are possible by the lower bound and compactness. This is a real even degree-\(4K\) polynomial with no zeros in the closed complex disk of radius \(L\). Normalize by its positive leading coefficient to make it monic, calling the result \(B\) of degree \(d_0=4K\). Put \(u_j=d_0^{-1}\log B(y_j)\). Its first \(K\) log samples are strictly increasing and strictly concave: they are proportional to \(\log(1+\epsilon h_j)\) up to a constant, and a strictly increasing concave function preserves these strict discrete inequalities. Furthermore for all \(j\ge K\),
\[
 u_j\ge u_K>u_{K-1},\qquad \delta=u_K-u_{K-1}>0.
\]
We do not need continuous concavity immediately beyond \(L\). Since \(B\) has only finitely many roots, the same log-distance derivative estimate as in Section 5 gives continuous strict concavity on \([y_J,\infty)\) for sufficiently large \(J\ge K+1\). Also \(u_j\sim\log j\).

Let \(d_1=u_{K-1}-u_{K-2}>0\). Choose \(\lambda>0\) with \(2\lambda<d_1\) and \(\lambda(J-K+2)<\delta\). For \(j\ge K-1\), set \(t=j-(K-1)\) and
\[
 T_j=u_{K-1}+\lambda(t+1-e^{-t}).
\]
This sequence is strictly increasing and strictly concave, has positive limiting slope \(\lambda\), starts at \(T_{K-1}=u_{K-1}\), and satisfies \(T_j<u_j\) for \(K\le j\le J\). Define \(H_j=u_j\) for \(j<K\) and \(H_j=\min(u_j,T_j)\) for \(j\ge K\). At \(K-1\) the new first slope is less than \(d_1\). At every center \(K\le j\le J\), the active sequence is \(T\) and both neighbors of \(H\) are at most the corresponding \(T\) values. For \(j\ge J+1\) both sequences are strictly concave on the required triple. In either situation a strict inequality for the active sequence remains strict for \(H\). Thus \(H\) is strictly discretely concave throughout. Because \(T_j\) grows linearly while \(u_j\) grows logarithmically, only finitely many \(j\) satisfy \(H_j<u_j\).

For this finite set \(I\) put \(\Delta_j=u_j-H_j>0\). With \(N\) a large integer choose
\[
 r_{j,N}^2=y_j^2+e^{-Nd_0\Delta_j/2},\qquad
 W_N(y)=B(y)^N\prod_{j\in I}(y^2-r_{j,N}^2)^2 .
\]
All roots have modulus greater than \(L\). For all sufficiently large \(N\), each added positive root lies strictly between \(y_j,y_{j+1}\); no sample vanishes. At its own sample its factor contributes exactly \(-\Delta_j\) to \((Nd_0)^{-1}\log W_N\), and at every other fixed sample the normalized contribution tends to zero. Consequently these normalized log values converge pointwise to \(H\). Choose a fixed cutoff beyond all indices in \(I\), all the added roots for large \(N\), and the start of continuous strict concavity of \(B\). On the finite prefix, strict concavity follows for all sufficiently large \(N\) from convergence to the strict inequalities. Beyond the cutoff, each individual added factor and \(B\) itself have continuously strictly concave logarithm. This proves all infinitely many inequalities, with no extrapolation from numerical tests.

Take \(s=a/2\), translate \(R(x)=W_N(x+s)\), and use the analytic power lemma plus the finite list of residual even-degree factors \(((x+s)^2+L^2)^{e/2}\) as in Agent39. The nearest-root divergence follows for every sufficiently large even degree. This construction needs no Fourier potential, empirical measures or approximation of derivatives on a compact annulus. At a fixed sufficiently large degree, the two strict properties (no original zeros inside the radius and simple transformed zeros in \((-1,0)\)) are open in the real monic coefficient space. Rational monic polynomials avoiding the discriminant are dense, so the final examples can moreover be chosen with rational coefficients and simple original roots, for every real fixed \(a>0\).

## 7. Verification scope

All necessity and extraction steps are elementary real algebra, and the existence step uses the separately reviewed uniform analytic power lemma. The Lean 4.36.0-rc2 file proves the finite-list pair-sum identity, nonnegativity, strict comparison and cleared Newton scaling inequality over rational variables; these are general lemmas, not bounded experiments. The real-root, analytic contour and polynomial interpolation portions are ordinary mathematics, not formalized in Lean here. The criterion and simplified construction are new companion theorems awaiting independent review. No extra original-question count is requested.
