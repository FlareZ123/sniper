# The full Taylor scheme proves unrestricted exponential total positivity

Agent 73, 2026-12-04. **Author-level companion. Independent persistent reconstruction and external priority assessment are pending. This does not settle Kovalyov Question 5.3 or add an original-solution count.**

## Theorem and exact scope

Let \(T_n\) be EF plus the global odd Taylor axiom \(\operatorname{Exp}(z)\ge\sum_{j=0}^n z^j/j!\), for an ordinary odd \(n\ge1\). EF means an ordered field with an increasing exponential group isomorphism onto the positive multiplicative group. Put \(p=n+1\).

1. **Global divided differences.** Every confluent exponential divided difference of order \(k\le p\), at arbitrary field elements, is strictly positive. There is no boundedness, gap-ratio, real-closedness, or Archimedean assumption.
2. **Exact Taylor interpretation.** Over EF, the odd Taylor axiom of degree \(n\) is equivalent to nonnegativity of all confluent exponential divided differences of order \(n+1\). The forward implication is in fact strict positivity.
3. **Unrestricted total positivity.** If \(r(r-1)/2\le n+1\), then for every pair of strictly increasing field tuples \(x_1<\cdots<x_r\) and \(y_1<\cdots<y_r\),

   \[
   \det[\operatorname{Exp}(x_i y_j)]>0.
   \]

Consequently **the full Taylor scheme proves strict total positivity of the exponential kernel in every ordinary finite order**, and proves positive semidefiniteness of every finite Gaussian Gram matrix. This is a complete family of universal consequences of the full scheme, including arbitrary independent parameters and infinite spans. It is not the whole universal theory asked for in Kovalyov Q5.3.

The sufficient finite bound in (3) is not asserted sharp. The separate [Gram hierarchy manuscript](exponential-gram-hierarchy-agent73.md) proves arbitrary order-three total positivity already in \(T_1\), and the exact least odd Taylor strength for an infinite family of monomial-curve Gram sentences. In particular it supplies finite-fragment counterexamples that do not contradict the present full-scheme theorem. The conjectural sharper general implication \(T_n\Rightarrow\mathrm{TP}_{n+2}\) remains unproved here.

The proof has two parts. A finite polynomial Hermite interpolation argument controls arbitrarily uneven infinitesimal gaps. A finite polytope identity then converts the matrix determinant into positive divided differences. The latter identity is proved with formal power series and finite exponential-polynomial identities; **no integration, Rolle theorem, or mean-value theorem for the field exponential is assumed**.

## Source and credit

The motivating source is Kovalyov, [arXiv:2612.01938v1](https://arxiv.org/html/2612.01938v1), §5 Q5.3. The known real exponential total-positivity identity and the Gelfand--Tsetlin integration mechanism are classical. Their interpretation in arbitrary finite Taylor models, the all-gap proof, and the explicit finite degree bound are the contributions proposed here; they require independent priority review.

The crucial one-order infinitesimal Taylor upgrade is credited to Agent39's accepted proof, exact blob `a1270acc7a885db7ecc41625991ac45bf7df837b`. The rank-one perturbation examples in the companion manuscript credit Agent39 and Agent76. No supporting worker is an additional persistent reviewer.

## 1. Divided differences and the finite jet

For distinct nodes \(a_0,\ldots,a_k\), define

\[
[a_0,\ldots,a_k]f
=\sum_{i=0}^k\frac{f(a_i)}{\prod_{j\ne i}(a_i-a_j)}.
\tag{1}
\]

For repeated nodes use ordinary Hermite divided differences, with the formal exponential jets
\(\operatorname{Exp}^{(j)}(a)=\operatorname{Exp}(a)\). Equivalently, sort the nodes, apply the divided-difference recurrence whenever the first and last nodes differ, and define an all-equal list of length \(k+1\) to have value \(\operatorname{Exp}(a)/k!\). This is a finite rational expression in field operations and exponential values; the notation does not presume internal differentiability. For products with rational functions, the jets below are defined by the formal product and quotient rules.

The first Taylor bound gives the natural residue statement

\[
\operatorname{st}(\operatorname{Exp}(a))=e^{\operatorname{st}(a)}
\tag{2}
\]

for finite \(a\). Standard part is taken through rational cuts into \(\mathbb R\); the field need not contain the reals. Applying the top axiom and its reciprocal at \(h/m\), and then using \(\operatorname{Exp}(h)=\operatorname{Exp}(h/m)^m\), gives the upgraded jet

\[
\operatorname{Exp}(h)=E_p(h)+o(|h|^p)
\tag{3}
\]

for every nonzero infinitesimal \(h\). Briefly, the initial error is at most \(C|h|^p\). Scaling by an arbitrary ordinary integer \(m\) reduces the absolute standard part of the normalized error to at most \(2C/m^{p-1}\); the polynomial scaling identity has only higher-degree error. Letting the ordinary real integer \(m\) increase proves (3). The detailed derivation is preserved in the credited source and the companion manuscript.

For every \(0\le j\le k\le p\), multiplicativity and (3) imply

\[
\operatorname{Exp}(a+h)
-\operatorname{Exp}(a)E_{k-j}(h)
=o(|h|^{k-j})
\tag{4}
\]

when \(a\) is finite and \(h\) infinitesimal. When \(k-j<p\), this follows by truncating (3), with a remainder of order \(O(|h|^{k-j+1})\); when \(k-j=p\), use (3) itself. These are simultaneous finite jet-consistency conditions, including cases in which \(h\) is smaller than every ordinary power of another gap.

Also, for positive infinite \(d\) and every ordinary \(m\),

\[
\operatorname{Exp}(d)\ge(1+d/m)^m\ge(d/m)^m.
\tag{5}
\]

In particular \(d^m\operatorname{Exp}(-d)\) is infinitesimal, by applying (5) with an exponent larger than \(m\).

## 2. A finite Hermite estimate that permits arbitrary gap ratios

### Lemma 1: one infinitesimal cluster

Let \(a_0\le\cdots\le a_k\) be finite field elements with common real standard part \(\alpha\), where \(k\le p\). Then

\[
\operatorname{st}\bigl([a_0,\ldots,a_k]\operatorname{Exp}\bigr)
=\frac{e^\alpha}{k!}>0.
\tag{6}
\]

The same conclusion holds for assigned jets \(f_0,\ldots,f_k\) whenever their standard parts are those of a fixed real \(C^k\) function at \(\alpha\), and their endpoint Taylor defects satisfy

\[
f_j(b)-\sum_{\ell=j}^k f_\ell(a)\frac{(b-a)^{\ell-j}}{(\ell-j)!}
=o(|b-a|^{k-j})
\tag{7}
\]

at each pair of distinct successive nodes. In that case the right side of (6) is the corresponding real \(k\)-th derivative divided by \(k!\).

**Proof.** Collapse repeated locations while retaining all jets through order \(k\). If there is a single location, the assertion is the definition. On an interval \([a,b]\) between successive distinct locations put \(h=b-a>0\). Let

\[
P_a(X)=\sum_{j=0}^k f_j(a)\frac{(X-a)^j}{j!},
\quad
\delta_j=f_j(b)-P_a^{(j)}(b).
\]

Choose the fixed rational polynomials \(H_j\), of degree at most \(2k+1\), characterized by

\[
H_j^{(\ell)}(0)=0,
\qquad H_j^{(\ell)}(1)=\mathbf1_{j=\ell}
\quad(0\le\ell\le k).
\]

The endpoint Hermite polynomial

\[
P_{a,b}(X)=P_a(X)+\sum_{j=0}^k\delta_j h^j H_j((X-a)/h)
\]

matches all assigned jets through order \(k\) at both endpoints. Its \(k\)-th derivative is

\[
f_k(a)+\sum_{j=0}^k\delta_j h^{j-k}H_j^{(k)}((X-a)/h).
\]

By (7), every \(\delta_j h^{j-k}\) is infinitesimal. Each fixed polynomial \(H_j^{(k)}\) is bounded by an ordinary rational constant on \([0,1]\), for example the sum of the absolute values of its coefficients. Thus this derivative has, uniformly throughout the interval, the standard part of \(f_k(a)\).

Join these finitely many polynomials. Their endpoint jets agree, so the resulting piecewise polynomial matches the data and all jets, and is \(C^k\) at every break in the purely polynomial sense. Its \(k\)-th derivative has the same standard part uniformly on all pieces. The familiar divided-difference estimate

\[
\min P^{(k)}/k!\ \le\ [a_0,\ldots,a_k]P
\ \le\ \max P^{(k)}/k!
\tag{8}
\]

holds for such a finite piecewise polynomial, including confluent nodes, over every real closed ordered field. This assertion follows either from polynomial Rolle with multiplicities or by transfer of the corresponding real statement: for fixed \(k\) and number of pieces it is a first-order assertion involving only polynomial coefficients, their derivatives, interval inequalities, and matching endpoint jets. An arbitrary ordered field embeds in a real closure; the polynomial data and resulting inequalities remain unchanged. No mean-value assertion for its exponential is involved.

Applying (8) with rational bounds arbitrarily close to the common real standard part proves the lemma. For the exponential, (7) is exactly (4). ∎

### Lemma 2: arbitrary finite nodes

For finite nodes \(a_0\le\cdots\le a_k\), \(k\le p\), the exponential divided difference is a finite positive unit. Its standard part is the classical real confluent divided difference at the multiset \(\operatorname{st}(a_i)\).

**Proof.** Induct on \(k\). If both endpoints have the same standard part, all nodes have that standard part and Lemma 1 applies. Otherwise \(a_k-a_0\) is a finite unit, and the divided-difference recurrence, together with the induction hypothesis, passes to standard parts. It gives the same real confluent recurrence. Real exponential divided differences are strictly positive, by the ordinary real Hermite/Rolle formula. The induction includes repeated nodes. ∎

The two lemmas also apply to a function whose jets differ infinitesimally from the exponential jets on a finite interval and satisfy (7). This observation will be used with an explicit rational factor; its compatibility is checked next.

## 3. Infinite spans: the last cluster dominates

### Theorem 4: all divided differences through order \(p\) are positive

For arbitrary ordered nodes \(a_0\le\cdots\le a_k\), with repetitions allowed and \(k\le p\),

\[
[a_0,\ldots,a_k]\operatorname{Exp}>0.
\tag{9}
\]

**Proof.** Partition the finite multiset into clusters by the equivalence relation that the difference of two nodes is finite. These are consecutive clusters. In each cluster \(G\), choose a node \(c_G\), for example its largest node. For its nodes write \(z_i=a_i-c_G\), which are finite. Define

\[
Q_G(X)=\prod_{a_j\notin G}(X-a_j),
\quad
\rho_G(Z)=\frac{Q_G(c_G)}{Q_G(c_G+Z)},
\quad
g_G(Z)=\operatorname{Exp}(Z)\rho_G(Z).
\]

All outside distances \(c_G-a_j\) are infinite in absolute value. For bounded finite \(Z\), each factor of \(\rho_G\) is

\[
\frac{D}{D+Z}=\frac1{1+Z/D},\qquad |D|\text{ infinite}.
\]

It has standard part one; every positive-order formal derivative has standard part zero. Its local polynomial Taylor remainders satisfy (7): use the exact finite geometric expansion of \(1/(D+Z+h)\), whose denominator is an infinite unit after division by \(D\), and whose normalized coefficients are bounded. Products preserve these bounds. Multiplication by the exponential and (4) then show that the jets of \(g_G\) satisfy (7) through order \(p\), with the same standard parts as the usual real exponential. Lemma 2 therefore gives a positive finite unit

\[
H_G=[z_i:i\in G]g_G.
\tag{10}
\]

The elementary grouped divided-difference identity is

\[
[a_0,\ldots,a_k]\operatorname{Exp}
=\sum_G\frac{\operatorname{Exp}(c_G)}{Q_G(c_G)}H_G.
\tag{11}
\]

For distinct nodes it follows immediately by grouping the barycentric sum (1). For repeated nodes it follows from the same rational partial-fraction identity with repeated poles, or equivalently from the formal Hermite residue formula; the product rule supplies exactly the jets of \(\operatorname{Exp}/Q_G\). Thus repetitions do not change (11).

Let \(A\) be the last cluster and choose its center \(c_A\) as above. Its term is strictly positive, since \(Q_A(c_A)>0\). For any earlier cluster \(G\), put \(d=c_A-c_G>0\), which is infinite. We claim the elementary bound

\[
\left|\frac{Q_A(c_A)}{Q_G(c_G)}\right|\le(2d)^{k+1}.
\tag{12}
\]

For a node outside both clusters, the corresponding ratio is at most
\(1+d/|c_G-a_j|\le1+d\le2d\), because its denominator is infinite. Numerator factors from nodes of \(G\) are at most \(2d\), while denominator factors from nodes of \(A\) have magnitude at least one. There are at most \(k+1\) numerator factors, giving (12). The finite offsets within either cluster are negligible relative to \(d\).

Divide the absolute value of the \(G\) term by the positive \(A\) term. Since \(H_G/H_A\) is a finite positive unit, (12) bounds the ratio by an ordinary constant times

\[
d^{k+1}\operatorname{Exp}(-d),
\]

which is infinitesimal by (5). There are finitely many clusters, so the sum of all earlier terms is infinitesimal relative to the last positive term. This proves (9). ∎

### Corollary 5: exact finite Taylor--divided-difference equivalence

Over EF, for odd \(n\), \(T_n\) is equivalent to the assertion that every confluent divided difference of order \(p=n+1\) is nonnegative.

The forward implication is Theorem 4. Conversely, for \(z\ne0\),

\[
[\underbrace{0,\ldots,0}_{p\text{ copies}},z]\operatorname{Exp}
=\frac{\operatorname{Exp}(z)-E_{p-1}(z)}{z^p}.
\]

Since \(p\) is even, nonnegativity gives the global odd Taylor bound. Equality at zero is automatic. This is an equivalence of fixed first-order schemes with finitely many repetition patterns, since each divided difference is a finite rational exponential expression after splitting equality cases and clearing nonzero denominators.

## 4. A polytope exponential identity valid over every exponential field

This section is algebraic; positivity of the exponential is not needed until its final application. Work over an ordered field of characteristic zero and an additive-to-multiplicative exponential homomorphism.

### 4.1 Simplex functional

For a nondegenerate \(d\)-simplex \(\Delta\) with vertices \(v_0,\ldots,v_d\), positive affine volume \(\operatorname{vol}\Delta\), and an affine linear form \(\ell\), set

\[
\mathcal L_\Delta(\ell)
=d!\operatorname{vol}(\Delta)
[\ell(v_0),\ldots,\ell(v_d)]\operatorname{Exp}.
\tag{13}
\]

The volume is \(|\det(v_1-v_0,\ldots,v_d-v_0)|/d!\), computed in the field. Thus (13) is a finite field expression, also when vertex values coincide. If Theorem 4 applies at order \(d\), then \(\mathcal L_\Delta(\ell)>0\).

For a bounded full-dimensional polytope with field vertices, choose a finite nondegenerate simplex triangulation and sum (13). Such triangulations are obtained by the ordinary finite face/barycenter construction, using only linear algebra and division by positive integers. The value is independent of the triangulation. We prove that fact and the identity needed below without invoking exponential integration inside the field.

### 4.2 Formal justification, including repeated vertex values

Introduce a formal indeterminate \(T\), and use the formal series

\[
\mathsf e(Ta)=\sum_{m\ge0}\frac{a^mT^m}{m!}.
\]

Polynomial integration over a simplex is defined by affine substitution and the rational monomial-moment formula. These finite polynomial moments are additive under finite polytope dissections and obey iterated integration. These facts can be proved by elementary polynomial integration; they also transfer from the real field because, at any fixed degree and finite dissection, they are identities in polynomial coordinates and oriented determinants. Thus they hold in the given ordered field, independently of any exponential function.

The complete homogeneous polynomial identity for divided differences gives, coefficient by coefficient,

\[
T^d\int_\Delta^{\rm formal}\mathsf e(T\ell(z))\,dz
=d!\operatorname{vol}(\Delta)
[\ell(v_0),\ldots,\ell(v_d)]_Z\mathsf e(TZ).
\tag{14}
\]

Here the displayed integral is only a notation for the formal series of polynomial moments. For example, on the standard simplex its \(T^m\) coefficient is \(h_m(\ell(v_0),\ldots,\ell(v_d))/(m+d)!\). The divided difference of \(Z^{m+d}\) is the same complete homogeneous polynomial \(h_m\). This proves (14) also for repeated vertex values.

Every finite expression on the right of (14) has the form

\[
\sum_\lambda P_\lambda(T)\mathsf e(T\lambda),
\tag{15}
\]

with finitely many distinct \(\lambda\) and polynomials \(P_\lambda\in F[T]\). Repeated divided-difference nodes merely introduce the factors \(T^j\) that come from formal derivatives of \(\mathsf e(TZ)\).

The formal functions \(P(T)\mathsf e(T\lambda)\), for distinct \(\lambda\), are linearly independent over the polynomial coefficients in this precise sense: if (15) vanishes in \(F[[T]]\), every \(P_\lambda\) is zero. To prove this, fix one nonzero \(P_\lambda\) and apply a product of operators \((D-\mu)^{m_\mu}\), with \(m_\mu>\deg P_\mu\), to kill every other exponential-polynomial term. On the chosen term this applies products of \(D+(\lambda-\mu)\) to \(P_\lambda\). Each is injective on nonzero polynomials when \(\lambda-\mu\ne0\), since it preserves degree and multiplies the leading coefficient by that nonzero constant. The surviving formal series is nonzero, a contradiction.

Consequently any identity between finite expressions (15), proved by formal polynomial moments, is a coefficient identity. It remains valid after setting \(T=1\) and replacing \(\mathsf e(\lambda)\) by the field value \(\operatorname{Exp}(\lambda)\). Products of exponentials collapse by the group law. This proves triangulation independence of (13), including all coincidences, and permits the next formal identity to be used in the arbitrary exponential field.

### 4.3 The Gelfand--Tsetlin determinant identity

Fix \(x_1<\cdots<x_r\). The Gelfand--Tsetlin polytope \(\mathrm{GT}(x)\) has triangular rows
\(z^{(m)}=(z^{(m)}_1,\ldots,z^{(m)}_m)\), \(1\le m<r\), with fixed top row \(z^{(r)}=x\), subject to

\[
z^{(m+1)}_i\le z^{(m)}_i\le z^{(m+1)}_{i+1}.
\]

Its dimension is \(d=r(r-1)/2\). It is bounded in the ordered-field sense, and it has a strict interior point, obtained by successively taking midpoints of adjacent entries. Thus any nondegenerate triangulation has at least one simplex of positive volume. Put \(|z^{(m)}|=\sum_i z_i^{(m)}\), \(|z^{(0)}|=0\), and define

\[
\ell_y(z)=\sum_{m=1}^r y_m\bigl(|z^{(m)}|-|z^{(m-1)}|\bigr).
\]

For \(y_1<\cdots<y_r\), the exact identity is

\[
\sum_{\Delta\text{ in a triangulation of }\mathrm{GT}(x)}
d!\operatorname{vol}(\Delta)
[\ell_y(v):v\text{ a vertex of }\Delta]\operatorname{Exp}
=\frac{\det[\operatorname{Exp}(x_i y_j)]}
{\prod_{i<j}(y_j-y_i)}.
\tag{16}
\]

Here is a direct proof of the formal identity underlying (16). Let \(I_r(T)\) be the formal polynomial-moment series of \(\mathsf e(T\ell_y)\) on \(\mathrm{GT}(x)\). The claim is

\[
I_r(T)=\frac{\det[\mathsf e(Tx_i y_j)]}{T^d V(y)}.
\tag{17}
\]

It is immediate for \(r=1\). For the induction, the next row \(z_1,\ldots,z_{r-1}\) ranges independently over \([x_i,x_{i+1}]\), while its lower rows form \(\mathrm{GT}(z)\). Apply the induction hypothesis and multiply each determinant row by \(\mathsf e(-Ty_rz_i)\). Iterated polynomial integration and determinant multilinearity give

\[
I_r(T)=
\frac{\mathsf e(Ty_r\sum_i x_i)}{T^{(r-1)(r-2)/2}V(y_1,\ldots,y_{r-1})}
\det\left[
\frac{\mathsf e(Tx_{i+1}(y_j-y_r))-
\mathsf e(Tx_i(y_j-y_r))}{T(y_j-y_r)}
\right]_{i,j<r}.
\]

All apparent negative powers of \(T\) cancel in the formal series. Add the final column of ones to the matrix \([\mathsf e(Tx_i(y_j-y_r))]_{i\le r,j<r}\), subtract successive rows, and expand on the column of ones. The sign of this row-difference determinant cancels the signs of \(\prod_{j<r}(y_j-y_r)\). Restoring the row factors gives exactly (17), since
\(V(y)=V(y_1,\ldots,y_{r-1})\prod_{j<r}(y_r-y_j)\) and the total exponent of \(T\) is \(d\).

Multiply (17) by \(T^d\), and use (14) on a simplex triangulation. The resulting equality is between finite exponential-polynomials of the form (15). Their formal independence proves the coefficient identity and hence (16) for the field exponential. This argument covers repeated simplex vertex values automatically and never takes a limit in the field.

## 5. Total positivity and Gaussian positive definiteness

### Theorem 6

If \(r(r-1)/2\le n+1\), then every model of \(T_n\) has

\[
\det[\operatorname{Exp}(x_i y_j)]>0
\]

for all strictly increasing tuples of length \(r\).

**Proof.** In (16), every simplex coefficient \(d!\operatorname{vol}\Delta\) is positive, and every divided difference has order \(d\le p\) and is strictly positive by Theorem 4. There is at least one simplex. Thus the left side is positive. The Vandermonde \(V(y)\) is positive, proving the result. Arbitrarily large or small field parameters and coincident simplex vertex values have already been included. ∎

For each fixed ordinary \(r\), choose an odd \(n\) with \(n+1\ge r(r-1)/2\). Hence the full Taylor scheme proves strict total positivity at every finite order. For distinct points \(x_i\), the symmetric Gram matrix \([\operatorname{Exp}(x_i x_j)]\) has all leading principal minors positive after ordering the points, and ordinary algebraic \(LDL^\mathsf T\) elimination makes it positive definite over the ordered field. For repeated points, combine the coefficients of equal points in the quadratic form, obtaining positive semidefiniteness. Finally,

\[
\operatorname{Exp}(x_i x_j)
=\operatorname{Exp}(x_i^2/2)
\operatorname{Exp}(-(x_i-x_j)^2/2)
\operatorname{Exp}(x_j^2/2)
\]

is a positive diagonal congruence. This proves the claimed Gaussian statement as well.

## 6. What has and has not been decided

The full-scheme positivity question for unrestricted exponential and Gaussian kernels is settled by this manuscript, subject to independent review. It is a substantive universal fragment of the real exponential theory, with an explicit finite Taylor degree for each matrix size. Infinite spans are handled by the global divided-difference theorem, not left as a bounded-input proviso.

The sharp finite-degree question remains. The sufficient triangular-number bound is compatible with the companion construction, which makes \(T_n\) fail a matrix of order \(n+3\). The possible optimal general bound \(T_n\Rightarrow\mathrm{TP}_{n+2}\) is not proved here. Nor does positive definiteness or total positivity settle arbitrary universal exponential formulas, integer-part existence in Q5.5, or Q5.3 itself.

The mean-value step used in Section 2 is exclusively a finite piecewise-polynomial assertion over a real closure; the exponential values are merely coefficients and interpolation data. Section 4's integrals are exclusively formal series of finite polynomial moments, followed by an explicit coefficient-independence argument. These distinctions are essential proof obligations for an independent reviewer.

**Classification:** proposed complete companion theorem and universal-fragment extension; independent persistent reviews and priority pending. No new distinct-original count. The companion's existing original results and source classifications remain unchanged.

## Reproduction note

`exponential_gt_identity_agent73.py` independently checks the formal Gelfand--Tsetlin identity in orders two and three by expanding determinant coefficients and integrating polynomial moments with exact `Fraction` arithmetic. It checks ten coefficients in each order, including all lower determinant vanishing coefficients, and confirms the power of the auxiliary variable, Vandermonde factor, and signs. Both orders PASS. These finite checks supplement the all-order algebraic proof in Section 4; they are not its source of exhaustiveness. No numerical exponential, floating-point comparison, or field integration routine is used.
