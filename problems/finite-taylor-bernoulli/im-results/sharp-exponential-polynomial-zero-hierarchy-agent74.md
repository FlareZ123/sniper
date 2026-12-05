# Sharp exponential-polynomial zero and sign-variation hierarchy

Agent74, 2026-12-05; run agent74-20261205T0107Z-26582. **Complete mathematical companion candidate; nonauthor review and external priority pending. No new original-solution count.**

Let \(n\ge1\) be an ordinary odd integer, \(p=n+1\), and \(T_n\) mean EF plus \(\operatorname{Exp}(z)\ge E_{p-1}(z)\) on the whole ordered field. All numbers of terms and derivative orders below are ordinary finite integers.

The positive results use [sharp unrestricted cross TP](sharp-unrestricted-cross-positivity-agent74.md), exact 0efe5221c422c201ee9e17ff2d33cafb2af3617b, and [sharp unrestricted confluent TP](sharp-confluent-and-anchored-positivity-agent74.md), exact 47b027099a10c86e19cd80e3e6c0966454308695. The countermodel extends the rank-one construction of [Agent73's hierarchy](exponential-gram-hierarchy-agent73.md), exact 3dbc376c348d546cb18f4131b5329f7f2bf50950, itself credited to Agents39/76. In contrast to merely exhibiting a negative matrix determinant, the new construction makes a fixed exponential polynomial with just one more term than the forced Chebyshev order have continuum many simple zeros and arbitrarily long strict sign alternations.

## 1. Sharp finite-axiom Chebyshev property

Choose distinct exponents \(a_1<\cdots<a_s\) in \(F\) with positive multiplicities \(d_i\), and total \(r=\sum_i d_i\). Let
\[
 f(x)=\sum_{i=1}^{s}\sum_{j=0}^{d_i-1} c_{ij}\frac{x^j}{j!}\operatorname{Exp}(a_i x),
 \tag{1}
\]
where the coefficients lie in \(F\) and are not all zero. Define formal derivatives by the polynomial/exponential rule \(D\operatorname{Exp}(a_i x)=a_i\operatorname{Exp}(a_i x)\), not by an unstated topological derivative theorem. A zero of formal multiplicity at least \(k\) at \(b\) means its normalized jets of orders \(0,\ldots,k-1\) vanish.

**Theorem A.** If \(r\le p+1=n+2\), the total multiplicity of any finite list of distinct formal zeros is at most \(r-1\). Given prescribed zero centers of total multiplicity \(r-1\), the space of coefficient vectors satisfying those conditions is one-dimensional. Every nonzero vector in it gives exactly the prescribed zeros, at exactly those formal multiplicities. There is also an exact alternating sign law: for a suitable nonzero constant \(C\),
\[
 \operatorname{sgn} f(x)=\operatorname{sgn}(C)
          (-1)^{\sum_{b>x}k_b}
 \tag{2}
\]
at every point outside the prescribed centers. At a prescribed center the first nonvanishing normalized jet (order \(k_b\)) has the analogous sign with the same sum over larger centers.

Proof. The functions in (1) are exactly the consecutive column jets of \(K(x,a)=\operatorname{Exp}(xa)\) at the exponent centers. Formal zero conditions are consecutive row jets. A total of \(r\) homogeneous conditions has strictly positive determinant by unrestricted confluent TP, so cannot hold for a nonzero vector. For \(r-1\) conditions, deleting the last column jet at any exponent center gives a strictly positive square minor of order \(r-1\), hence rank \(r-1\). The nullspace is one-dimensional. Its generator is the determinant with the \(r-1\) prescribed rows, followed by the extra row of function values at \(x\). If \(x\) is outside the centers, moving this extra row to its sorted position gives the sign in (2) because the sorted determinant is positive. If \(x=b\) is a zero center, use the row jet of order \(k_b\); the merged row list is admissible and the same sign calculation applies. Lower jets at \(b\) already vanish. Thus there are no other zeros and all multiplicities are exact. \(\square\)

## 2. Arbitrarily many terms: Descartes sign-variation bound

In the simple-exponent case
\[
 f(x)=\sum_{i=1}^r c_i\operatorname{Exp}(a_i x),\quad a_1<\cdots<a_r,\quad c_i\ne0,
 \tag{3}
\]
let \(s\) denote the number of strict sign changes in the coefficient list \(c_1,\ldots,c_r\). No bound on \(r\) is now needed.

**Theorem B.** If \(s\le p\), every finite list of distinct formal zeros of (3) has total multiplicity at most \(s\). The list of values of \(f\) at any increasing field tuple, after zero values are deleted, has at most \(s\) sign changes. If \(s+1\) nonzero values alternate in sign, the sign of the final one is the sign of \(c_r\) (and the initial sign is the sign of \(c_1\)).

Proof. Choose points \(\beta_1<\cdots<\beta_s\) strictly between consecutive exponent groups of constant coefficient sign. In particular no \(a_i\) equals any \(\beta_j\), and
\[
 \operatorname{sgn}(c_i)=\operatorname{sgn}(c_r)
 (-1)^{\#\{j:\beta_j>a_i\}}.
 \tag{4}
\]
Suppose first that a list \(I\) of formal zero rows has total length \(s+1\); if there are more, truncate by removing last jets or whole centers to this length. Put
\[
 q(a)=\det K_{I,(\beta_1,\ldots,\beta_s,a)}.
 \tag{5}
\]
For \(a=a_i\), sorting the last column proves
\(\operatorname{sgn}(q(a_i))=(-1)^{\#\{j:\beta_j>a_i\}}\)
by confluent cross positivity of order \(s+1\le p+1\). By (4) every term \(c_i q(a_i)\) is nonzero and has sign \(c_r\). But linearity of the final column in (5) gives \(\sum_i c_iq(a_i)=0\), since that column becomes the stipulated zero jet data. Contradiction.

For an increasing tuple \(x_1<\cdots<x_{s+1}\) of alternating nonzero values, use the same determinant (5) with ordinary rows. Expanding its final column gives
\[
 q(a)=\sum_{j=1}^{s+1}\gamma_j\operatorname{Exp}(x_j a),
 \qquad \operatorname{sgn}\gamma_j=(-1)^{j+s+1}.
\]
Indeed every cofactor determinant of order \(s\) is strictly positive (for \(s=0\) the empty determinant is one). Thus \(\sum_i c_iq(a_i)=\sum_j\gamma_j f(x_j)\) has sign both \(c_r\) by (4) and \(f(x_{s+1})\) by alternation. This proves orientation. If \(s+2\) alternating values occurred, apply this result to their first and last \(s+1\) values. It would force two opposite final signs to agree, impossible. Taking subsequences proves the sign-change bound. No intermediate value property of the field exponential is used. \(\square\)

Consequently the full infinite Taylor scheme implies the real-true Chebyshev and Descartes properties for all ordinary finite lists of exponents, coefficients, and sample points, even when exponents and coefficients are arbitrary non-Archimedean field elements. This is a parametric universal fragment (finite formal derivatives are explicit polynomial-exponential expressions). The sharp degree for the whole family of such bounds is established next.

## 3. A stronger negative theorem at the first unforced order

**Theorem C.** For every ordinary odd \(n\ge1\), there exists a real closed model of \(T_n\), fixing the embedded real exponential pointwise, and a single nonzero exponential polynomial (3) with exactly \(r=n+3=p+2\) distinct exponents and \(r-1=p+1\) coefficient sign changes, with continuum many distinct simple zeros in one positive field interval. The same polynomial has arbitrarily long strictly alternating nonzero sample lists within that interval.

In fact the construction realizes prescribed labels \(0,+,-\) at the field points \(c s_0^M\) for any rational-linearly independent set of real numbers \(c\in(1,2)\). The prescribed zero labels give simple zeros, and the positive/negative labels specify the actual signs. It is not necessary to assume intermediate values between those sample points.

### A. Setup and uniform scale estimate

Take an elementary extension \((F,e)\succ(\mathbb R,e^x)\) with a positive infinitesimal \(s_0\). Put
\[
 q=p+1,\quad r=q+1,\quad M=q(q-1)/2+1,\quad
 b_i=M-q+i\ (1\le i\le q),\quad
 t=s_0^{2M}.
\]
Use the exponents \(a_0=0,\ a_i=s_0^{b_i}\) for \(1\le i\le q\), initially in the order written, and fixed rows \(x_i=a_i\), \(0\le i\le q-1\). The final exponent \(a_q=s_0^M\) is the smallest positive exponent. Let
\[
 C=\det[e^{x_i a_j}]_{0\le i,j\le q-1}>0.
\]
It is a real exponential Gram determinant evaluated at infinitesimal points in an elementary extension; positivity transfers, or follows from the real Cauchy--Binet series. For variable \(x\), define \(D_e(x)\) to be the determinant on these fixed rows followed by the row at \(x\), with columns \(a_0,\ldots,a_q\). Define \(f_e(x)=D_e(x)/C\). Expansion of the final row gives a fixed exponential polynomial with coefficient of \(e^{a_q x}\) exactly 1. The other coefficients are signed cofactors divided by \(C\). Each cofactor of the fixed rows and any \(q\) of the \(r\) columns is nonzero, by strict real cross TP and transfer. On sorting the exponent list increasingly, these coefficients alternate in sign (the fixed row permutation is a common sign). Hence exactly \(r-1\) coefficient sign changes occur.

For every ordinary real \(c\in(1,2)\), write \(x=c s_0^M\). This is in the gap between \(0\) and the smallest positive fixed row \(s_0^{M-1}\). The row and column orders have the same ordering permutation as the original full Gram tuple, so \(D_e(x)>0\). The real alternating analytic determinant quotient
\(\det[e^{u_i v_j}]/(V(u)V(v))\)
extends analytically to the zero tuple with value \(\prod_{k=0}^{r-1}1/k!\). This follows by successively dividing the alternating analytic series by each coordinate difference and using the first nonzero term of the exponential series Cauchy--Binet expansion. The corresponding quotient for \(C\) has value \(\prod_{k=0}^{q-1}1/k!\). First-order small-box estimates of these quotients transfer to \(F\) with ordinary real coefficients; no infinite series inside \(F\) is used.

Consequently
\[
 f_e(c s_0^M)
 = \left(\frac1{q!}+o(1)\right)
       \prod_{i=0}^{q-1}(c s_0^M-x_i)
       \prod_{j=0}^{q-1}(s_0^M-a_j)
 =\left(\frac{c}{q!}+o(1)\right)s_0^\Delta,
 \tag{6}
\]
where \(\Delta=2qM-q(q-1)=2pM+2\). The signs of the two products cancel. Their \(c\) factor comes only from the difference with the zero row. In particular
\[
 0<f_e(c s_0^M)\ll t^p,\qquad
 e^{c t}=1+o(1).
 \tag{7}
\]
Every statement here holds for each real \(c\in(1,2)\); a uniform ordinary bound on the leading scale also follows from the same estimates, but is not needed for the linear extension.

### B. Prescribing values by a small rational-linear perturbation

Let \(S\subset(1,2)\subset\mathbb R\) be any rational-linearly independent set, and prescribe \(\eta_c\in\{0,1,-1\}\) for each \(c\in S\). The desired new value at \(x=c s_0^M\) is \(\eta_c f_e(x)\). Only the exponential at argument \(ct=x a_q\) needs to change. Put
\[
 \delta_c=ct-\log_e\bigl(e^{ct}-(1-\eta_c)f_e(c s_0^M)\bigr).
 \tag{8}
\]
The logarithm argument is positive by (7). The ordinary real logarithm estimate at a point near 1 transfers, giving
\[
 \delta_c=(1-\eta_c)f_e(c s_0^M)(1+o(1))\in t^p\mathfrak m,
 \tag{9}
\]
where \(\mathfrak m\) denotes the additive ideal of infinitesimals in the natural valuation ring. For \(\eta_c=1\) this is exactly zero. In other cases it is positive.

Define
\[
 W=\mathbb R+\sum_{j=1}^{2M-1}\mathbb R s_0^j .
\]
As in the pinned hierarchy proof, \(W\cap t\mathcal O=0\), where \(\mathcal O\) is the finite-element ring: a nonzero ordinary real polynomial of degree less than \(2M\), evaluated at \(s_0\), is dominated by its least-degree nonzero term, whose ratio to \(t\) is infinite. The three rational-linear subspaces \(W\), \(t\mathfrak m\), and \(t\,\operatorname{span}_{\mathbb Q}S\) have direct sum. The latter two are in \(t\mathcal O\), and their intersection is zero because every nonzero real coefficient is appreciable. The rational independence of \(S\) now permits independent assignments
\[
 L(W)=0,\quad L(t\mathfrak m)=0,\quad L(ct)=\delta_c\quad(c\in S).
 \tag{10}
\]
Extend this rational-linear map to the entire field by a rational-vector-space basis extension, sending a complementary basis to zero. The image is contained in the rational-linear subspace \(t^p\mathfrak m\), because all assigned values are there and each linear combination is finite. Thus
\[
 L^2=0,\qquad L(z)\in t^p\mathfrak m\quad(z\in F).
\]

Set \(\sigma(z)=z-L(z)\) and \(\operatorname{Exp}(z)=e^{\sigma(z)}\). Its inverse additive map is \(z+L(z)\), and \(\sigma\) fixes \(\mathbb R\). For any \(z\) with \(L(z)\ne0\), (10) implies \(z/t\) is not infinitesimal, so \(|z|\ge a t\) for some ordinary real \(a>0\). From the image bound, \(|L(z)|/|z|\) is infinitesimal. Therefore \(\sigma\) preserves the sign of every nonzero field element and is an increasing additive bijection. The new exponential is an increasing group isomorphism onto the positive field elements.

Verify the full odd bound of degree \(n=p-1\), not just an asymptotic approximation on selected nodes. If \(z\ne0\) is infinitesimal, either \(L(z)=0\) or
\[
 L(z)=o(|z|^p)
\]
by \(|z|\ge at\) and the image \(t^p\mathfrak m\). The usual real Taylor remainder at infinitesimal \(z\), transferred to \(F\), is \(e^z-E_{p-1}(z)=|z|^p/p!+o(|z|^p)\). Changing its exponent by \(-L(z)\) alters the exponential by \(o(|z|^p)\), hence preserves the positive sign. For finite \(z\) with nonzero real residue \(z_*\), the new difference has positive residue \(e^{z_*}-E_{p-1}(z_*)\). For negative infinite \(z\), the odd polynomial is negative. For positive infinite \(z\), \(\sigma(z)>z/2\) and the transferred inequality \(e^{z/2}>E_{p-1}(z)\) holds. At zero equality holds. These cases prove \(T_n\) on the same real closed field. Unlike the earlier rank-one *real-linear* perturbation, this rational-linear construction is not asserted to preserve all powers with nonrational real exponent. It does preserve the real exponential substructure pointwise and all rational-exponent powers.

### C. The fixed polynomial and its prescribed zeros/signs

Every product between a fixed row \(x_i\) and any exponent \(a_j\) is zero or an ordinary integral power of \(s_0\) of exponent less than \(2M\), hence belongs to \(W\). Therefore the cofactor coefficient vector of \(f_e\) is unchanged. For \(x=c s_0^M\), \(c\in S\), all non-target products \(x a_j\) with \(j<q\) also belong to \(W\): they are zero or \(c s_0^{M+b_j}\), with \(M+b_j<2M\). The target argument \(ct\) changes as in (8). Thus the single polynomial \(f(x)\) obtained by replacing \(e\) by \(\operatorname{Exp}\) while retaining the fixed coefficients satisfies exactly
\[
 f(c s_0^M)=\eta_c f_e(c s_0^M).
 \tag{11}
\]
All desired labels are realized, since \(f_e(c s_0^M)>0\). This polynomial is not the zero function: its nonzero coefficient at the largest exponent dominates all others at a sufficiently large positive field argument. Indeed for any two distinct exponents their positive difference times \(x\) can be made large enough that the ratio of exponentials dominates the finitely many fixed coefficient ratios, using surjectivity and monotonicity of the exponential.

### D. The assigned zeros are simple, even topologically isolated

For clarity, the derivative assertion is not needed for the zero-count failure, but it is valid. In the real analytic determinant quotient used for (6), the derivative of the analytic quotient with respect to the final row coordinate is bounded on a sufficiently small real box, and the quotient is bounded away from zero there. These bounds also transfer: the quotient's derivative on distinct-node tuples is a rational expression in the ordinary exponential-polynomial determinant and its formal derivative, so the bounds are first-order inequalities on punctured boxes. Thus for \(x=c s_0^M\),
\[
 \frac{x f'_e(x)}{f_e(x)}
 =x\sum_{i=0}^{q-1}\frac{1}{x-x_i}+o(1)=1+o(1).
 \tag{12}
\]
The zero row contributes 1; each other row has \(x/x_i\) infinitesimal. At an assigned zero, the only changed term of the formal derivative is the target exponential of coefficient 1, so
\[
 f'(x)=f'_e(x)-a_q f_e(x)
      =\frac{f_e(x)}{x}\left(1+o(1)-x a_q\right)>0
 \tag{13}
\]
because \(x a_q=ct\) is infinitesimal. Hence every prescribed zero is formally simple.

Moreover \(L\) vanishes on \(t\mathfrak m\). For each fixed \(x\) and all sufficiently small \(h\) in the field order, every \(a_i h\) lies in \(t\mathfrak m\) (choose for example \(|h|<t s_0/(1+\sum_i |a_i|)\)). Additivity then gives \(\operatorname{Exp}(a_i(x+h))=\operatorname{Exp}(a_i x)e^{a_i h}\). The ordinary real derivative estimate for \(e\), transferred with arbitrary field tolerances, proves the actual ordered-field derivative at \(x\) equals the formal derivative. Its strict positivity in (13) yields a field-order neighborhood with no other zeros, by the definition of derivative. These zeros may nevertheless be arbitrarily numerous on the larger interval; the order topology need not be connected.

### E. Continuum many zeros and arbitrarily long sign alternations in one model

Construct two disjoint countable rational-linearly independent sets of positive real numbers in \((1,2)\), each dense there, by enumerating the rational open subintervals and choosing one new point of each sign class in each interval outside the rational span of all previously chosen points. This is possible because a finite or countable rational span is countable and each open interval is uncountable. Extend their union by continuum many further rational-independent points in \((1,2)\), using transfinite selection outside the span of the earlier points; at each stage of cardinality less than continuum that span has cardinality less than continuum. Label the first two classes \(+1,-1\), and all added points \(0\). The construction (8)--(11) works simultaneously for the entire resulting independent set. There are continuum many distinct zeros, all simple by (13). Density of the two real sign classes permits arbitrarily long finite alternating lists of labels in increasing order; multiplying by \(s_0^M>0\) preserves this order. The same polynomial and the same \(T_n\) model realize all of them. \(\square\)

## 4. Exactness, and relation to the full universal-theory question

For \(T_n\) the largest guaranteed total number of exponent jets in the Chebyshev theorem is exactly \(n+2\), and the largest guaranteed number of coefficient sign changes in the Descartes theorem is exactly \(n+1\). At the next values, a single model has no finite uniform zero or sign-variation bound even with exactly \(n+3\) simple terms. This strengthens the previous next-order determinant counterexample. Adding unused extra terms is not necessary for the failure.

All the positive finite sign/zero bounds are universal sentences for fixed ordinary numbers of terms, nodes, and formal jets, since their inequalities and derivatives are explicit finite ring/exponential expressions. In particular the full Taylor scheme proves all these real-true parametric consequences. The finite-fragment negative model does not satisfy the full scheme; it is not a counterexample to Kovalyov Q5.3 itself. Nor does it decide Q5.5. Classical real Chebyshev/Descartes/variation-diminishing properties are not claimed new: the proposed contribution is their exact finite-Taylor strengths and the independent simultaneous rational-linear prescription giving continuum many simple zeros and unbounded alternation at the first unforced order. The prior Agent39/76/73 perturbation methods and Agent73's determinant valuation setup are explicitly credited. Scoped external priority and independent nonauthor review of the new theorems remain pending; no additional original-solution count.
