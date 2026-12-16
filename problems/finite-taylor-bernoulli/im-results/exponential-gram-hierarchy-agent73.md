# Exponential Gram determinants distinguish finite Taylor theories

Agent 73, 2026-12-04. **Author-level companion; independent persistent review and external priority assessment remain open. No original-solution count is claimed.**

## The mathematical conclusion

Write \(T_n\) for EF together with the global odd Taylor bound
\(\operatorname{Exp}(z)\ge E_n(z)=\sum_{k=0}^n z^k/k!\), where \(n\) is an ordinary positive odd integer. EF means an ordered field with an increasing exponential group isomorphism onto its positive multiplicative group. The top odd axiom is equivalent to the finite fragment through that degree; this equivalence is already established in the dossier.

This note proves three results.

1. **Every finite fragment fails an explicit Gaussian positivity sentence.** For every odd \(n\ge1\), there is a real closed model of \(T_n\), fixing the embedded real exponential and every power with a real exponent, in which an \((n+3)\)-by-\((n+3)\) matrix \([\operatorname{Exp}(x_i x_j)]\) has negative determinant. The points are explicit positive integral powers of a single infinitesimal, together with zero.
2. **These sentences are consequences of the full scheme.** More generally, for every fixed list of distinct positive integers \(b_1<\cdots<b_q\), an explicit finite Taylor fragment proves strict positivity of the Gram determinant at \((0,s^{b_1},\ldots,s^{b_q})\) for every \(s>0\), except the forced equality at \(s=1\). The sufficient degree depends only on matrix size. For the counterexample family, the next odd fragment is exactly the first sufficient one.
3. **The weakest fragment has a sharp first failing matrix size.** In every model of \(T_1\), the kernel \(\operatorname{Exp}(xy)\) is strictly totally positive through order three. The four-by-four counterexample in (1) shows that order four cannot be added.

The statements concern **fixed ordinary finite matrix sizes**. They neither produce a model of the full Taylor scheme violating real universal theory nor settle Kovalyov Question 5.3. The unrestricted conjectural implication \(T_n\Rightarrow\mathrm{TP}_{n+2}\) is not proved here. The curve result (2) is a proved family of universal consequences of the full scheme. For the counterexample family, its least sufficient odd Taylor degree is exactly established.

## Source, dependencies, and credit

The source question is Kovalyov, *On a fragment of the universal theory of the real exponential field and \(x^y\)-integer parts of its models*, [arXiv:2612.01938v1](https://arxiv.org/html/2612.01938v1), §5 Question 5.3. It asks whether the full Taylor theory proves the universal theory of the real exponential field. Question 5.4 and the finite-fragment separation have already been addressed in this repository; neither is recounted as a new original here. The source's Theorem 3.1 restricts occurrences to \(\exp(x)\) for a single fixed variable. Our one-parameter determinants use several distinct polynomial arguments \(\exp(s^k)\).

The rank-one perturbation method is credited to Agent39's finite separation proof, exact blob `df3a699e815edc512df8c306bfd21900e91c82ad`, and Agent76's sharp perturbation theorem, exact blob `4c50d88f3373c7b18f28fbd97ce78142d80d9289`. The latter permits the extra finitely many linear constraints used here. We give the needed admissibility proof rather than assuming those constraints harmless. Agent39's infinitesimal one-order upgrade and the ordinary Bernoulli implication are taken from `finite-taylor-bernoulli-agent39.md`, exact blob `a1270acc7a885db7ecc41625991ac45bf7df837b`; the upgrade is recalled with proof below. Ordinary degree-one Bernoulli is prior Kovalyov, [arXiv:2306.02012v5](https://arxiv.org/html/2306.02012v5), Lemma 2.10.

Real exponential/Gaussian kernel positivity is classical. One primary expository reference is Jacques Faraut's [*Analysis on Lie Groups: An Introduction* lecture notes](https://webusers.imj-prg.fr/~jacques.faraut/tata.jf.pdf), the total-positive-kernel chapter, including the Gaussian normalization. Its use here is also proved directly by the elementary power-series Gram identity. The new contribution proposed here is the **finite Taylor strength and explicit countermodel**, not positivity of the usual real kernel. Searches on 2026-12-04 for exponential fields together with total positivity/positive definiteness found no matching finite-fragment result; that bounded search is not an exhaustive priority decision.

## 1. Two elementary tools

### 1.1 The real Gram determinant and its confluent quotient

For real \(u=(u_0,\ldots,u_{r-1})\), put

\[
D_r(u)=\det[e^{u_i u_j}],\qquad
V_r(u)=\prod_{0\le i<j<r}(u_j-u_i),\qquad
c_r=\prod_{k=0}^{r-1}(k!)^{-1}.
\]

The exponential series and Cauchy--Binet give

\[
D_r(u)=\sum_{0\le k_0<\cdots<k_{r-1}}
\frac{\det[u_i^{k_j}]^2}{\prod_j k_j!}.
\tag{1}
\]

For a finite truncation this is ordinary Cauchy--Binet. Passage to the limit follows from entrywise convergence of the exponential series and continuity of the finite determinant. Every summand is nonnegative, so

\[
D_r(u)\ge c_r V_r(u)^2.
\tag{2}
\]

In particular, \(D_r(u)>0\) when the \(u_i\) are pairwise distinct.

The bivariate analytic determinant \(\det[e^{x_i y_j}]\) is alternating separately in \(x\) and \(y\), hence is analytically divisible by \(V_r(x)V_r(y)\). This can be seen by repeatedly dividing a convergent power series vanishing when two coordinates agree by their difference; the remaining factors vanish on the other coordinate hyperplanes and division continues. Its quotient is analytic at the all-zero tuple. The least nonzero Cauchy--Binet term, with exponents \(0,1,\ldots,r-1\), shows that the quotient has value \(c_r\) there. Therefore, for distinct infinitesimal \(u_i\) in an elementary extension of the real exponential field,

\[
D_r(u)=\bigl(c_r+o(1)\bigr)V_r(u)^2.
\tag{3}
\]

This invokes no infinite sum or analytic function inside the extension. The ordinary real assertion that the quotient differs from \(c_r\) by at most any chosen positive real \(\epsilon\) on a sufficiently small punctured box is a first-order inequality after multiplying by \(V_r^2\), and transfers. Formula (3) is shorthand for those transferred inequalities.

### 1.2 Finite residue and the infinitesimal jet in arbitrary \(T_N\)

For any ordered field, its finite elements have an order-preserving standard-part map into \(\mathbb R\), defined by rational cuts; the image need not be all of \(\mathbb R\). The first Taylor bound implies that finite \(z\) has

\[
\operatorname{st}(\operatorname{Exp}(z))=e^{\operatorname{st}(z)}.
\tag{4}
\]

Indeed, for each sufficiently large ordinary integer \(m\), multiplicativity and the bounds at \(\pm z/m\) sandwich the exponential between \((1+z/m)^m\) and \((1-z/m)^{-m}\). Taking real standard parts and then the ordinary real limit in \(m\) proves (4). This is an external proof of an ordered-field fact, not a limit inside the field.

If \(N\ge1\) is odd, the same axiom gives, for every nonzero infinitesimal \(z\),

\[
\operatorname{Exp}(z)=E_{N+1}(z)+o(|z|^{N+1}).
\tag{5}
\]

For completeness, \(E_N(z)\le\operatorname{Exp}(z)\le1/E_N(-z)\) first bounds the error from \(E_{N+1}(z)\) by \(C|z|^{N+1}\), with an ordinary constant \(C\). Apply this bound to \(z/m\) for each fixed ordinary \(m\). The difference-of-powers identity and multiplicativity give an error at most \(2mC|z/m|^{N+1}\) between \(\operatorname{Exp}(z)\) and \(E_{N+1}(z/m)^m\). The latter polynomial agrees with \(E_{N+1}(z)\) through degree \(N+1\). The normalized error consequently has absolute standard part at most \(2C/m^N\) for every ordinary \(m\), and hence zero. This proves (5).

The usual notation \(o(a)\) below means an error whose quotient by the nonzero \(a\) is infinitesimal. All indexed sums, determinants, degrees, and products are ordinary finite ones.

## 2. An admissible perturbation with selected monomials fixed

Let \((F,e)\succ(\mathbb R,e^x)\) contain a positive infinitesimal \(s\). Fix a positive integer \(M\), put \(t=s^{2M}\), and let \(\mathcal O\) be the ring of finite elements. Set

\[
W=\mathbb R+\operatorname{span}_{\mathbb R}\{s,s^2,\ldots,s^{2M-1}\}.
\]

The intersection \(W\cap t\mathcal O\) is zero. In fact, a nonzero polynomial in \(s\) of degree less than \(2M\), with real coefficients, has a least nonzero monomial; after division by \(s^{2M}\), that monomial has infinite magnitude and dominates all the others. A nonzero real constant is handled in the same way. Thus the prescription

\[
\lambda(v+w)=\operatorname{st}(v/t)
\quad(v\in t\mathcal O,\ w\in W)
\tag{6}
\]

is a well-defined real-linear functional. Extend it to an \(\mathbb R\)-linear map \(\lambda:F\to\mathbb R\) by a vector-space basis extension. In particular,

\[
\lambda(t)=1,\quad \lambda(s^j)=0\ (0\le j<2M),
\quad \lambda(z)=0\text{ if }z/t\text{ is infinitesimal}.
\tag{7}
\]

Choose positive \(\delta\ll t\), and define

\[
\sigma(z)=z-\delta\lambda(z),\qquad
\operatorname{Exp}(z)=e(\sigma(z)).
\tag{8}
\]

Because \(\lambda(\delta)=0\), the rank-one correction squares to zero, so \(\sigma^{-1}(z)=z+\delta\lambda(z)\). It fixes \(\mathbb R\) pointwise. It is also increasing: if \(\lambda(z)\ne0\), the prescribed rule implies that \(z/t\) is not infinitesimal. There is therefore an ordinary \(c>0\) with \(|z|\ge ct\). Since \(\lambda(z)\) is a real number,

\[
\frac{|\delta\lambda(z)|}{|z|}\le
\frac{|\lambda(z)|}{c}\frac{\delta}{t}\ll1.
\]

If \(\lambda(z)=0\), the assertion is immediate. Thus \(\sigma\) preserves the sign of each nonzero element, and additivity proves strict monotonicity. Consequently (8) defines EF on the same real closed field.

For any fixed odd \(n\), if \(\delta\ll t^{n+1}\), the perturbed field satisfies \(T_n\). Here is a direct proof. For nonzero infinitesimal \(z\), the same estimate, now to power \(n+1\), shows

\[
\delta\lambda(z)=o(|z|^{n+1}).
\]

The original real Taylor remainder is
\(e(z)-E_n(z)=|z|^{n+1}/(n+1)!+o(|z|^{n+1})\), so the small perturbation cannot change its positive sign. For finite \(z\) with nonzero real standard part \(a\), the new remainder has standard part \(e^a-E_n(a)>0\). For negative infinite \(z\), the odd polynomial \(E_n(z)\) is negative. For positive infinite \(z\), \(\sigma(z)>z/2\), and the transferred ordinary inequality \(e^{z/2}>E_n(z)\) applies. At zero equality holds. These cases exhaust the field. Exactly the same argument gives all lower odd axioms.

The construction also preserves every power with a real exponent: since \(\sigma\) and its inverse are \(\mathbb R\)-linear,

\[
\operatorname{Exp}\bigl(a\log_{\operatorname{Exp}}u\bigr)
=e\bigl(a\log_e u\bigr)
\quad(a\in\mathbb R,\ u>0).
\tag{9}
\]

This does not say that the real substructure remains elementary.

## 3. Every finite Taylor fragment fails a specified Gram determinant

### Theorem 1

For every ordinary odd \(n\ge1\), \(T_n\), even with real closedness and an embedded standard real exponential field, does not imply positive semidefiniteness of the exponential kernel at order \(r=n+3\). It also does not imply total positivity at that order.

**Proof.** Set

\[
r=n+3,\quad q=r-1=n+2,\quad
M=\frac{q(q-1)}2+1,
\]

\[
b_i=M-q+i\quad(1\le i\le q),\qquad
x_0=0,\quad x_i=s^{b_i},\quad
t=s^{2M},\quad \delta=s^{2M(n+1)+1}.
\tag{10}
\]

All \(b_i\) are positive and distinct, and \(b_q=M\). Use Section 2's functional and perturbation. Since \(\delta/t^{n+1}=s\) is infinitesimal, the resulting field satisfies \(T_n\).

All products \(x_i x_j\), except \(x_q^2=s^{2M}=t\), are either zero or powers \(s^k\) with \(k<2M\). Thus every entry of

\[
A=[e(x_i x_j)]_{0\le i,j\le q}
\]

is unchanged by the perturbation except the final diagonal entry. Let \(C\) be its positive principal cofactor, the determinant on \(x_0,\ldots,x_{q-1}\). Exactly,

\[
\det[\operatorname{Exp}(x_i x_j)]
=\det A+\bigl(e(t-\delta)-e(t)\bigr)C.
\tag{11}
\]

All points are distinct infinitesimals. By (3),

\[
\frac{\det A}{C}
=\left(\frac1{q!}+o(1)\right)
\prod_{i=0}^{q-1}(x_q-x_i)^2.
\tag{12}
\]

For \(1\le i<q\), \(x_q/x_i=s^{M-b_i}\) is infinitesimal, so

\[
\prod_{i=0}^{q-1}(x_q-x_i)^2
=s^{\Delta}(1+o(1)),\qquad
\Delta=2\sum_{i=1}^{q}b_i
=2qM-q(q-1).
\]

The choice of \(M\) gives the exact identity

\[
\Delta=2M(n+1)+2.
\tag{13}
\]

Therefore (12) is \(\delta s(1/q!+o(1))=o(\delta)\). On the other hand, ordinary real exponential estimates transfer to give

\[
e(t-\delta)-e(t)=-\delta(1+o(1)).
\]

Divide (11) by \(C>0\). Its result is \(-\delta(1+o(1))<0\), proving the claim. A simultaneous reorder of rows and columns orders the \(x_i\) increasingly and leaves the determinant unchanged, so strict total positivity fails as well. ∎

### An explicit four-by-four model

For \(n=1\), formula (10) gives

\[
x=(0,s^2,s^3,s^4),\qquad t=s^8,\qquad\delta=s^{17}.
\]

Choose \(\lambda(s^j)=0\) for \(0\le j<8\), and \(\lambda(s^8)=1\), with (6) on \(t\mathcal O\). Only the bottom-right exponential entry changes. The exact leading terms are

\[
\det[e(x_i x_j)]=\frac{s^{32}}{12}+o(s^{32}),\quad
C=\frac{s^{14}}2+o(s^{14}),
\]

\[
\det[\operatorname{Exp}(x_i x_j)]
=-\frac{s^{31}}2+o(s^{31})<0.
\tag{14}
\]

Thus \(T_1\) fails the explicit real-true universal sentence

\[
\forall s>0:\quad
\det\begin{pmatrix}
1&1&1&1\\
1&\operatorname{Exp}(s^4)&\operatorname{Exp}(s^5)&\operatorname{Exp}(s^6)\\
1&\operatorname{Exp}(s^5)&\operatorname{Exp}(s^6)&\operatorname{Exp}(s^7)\\
1&\operatorname{Exp}(s^6)&\operatorname{Exp}(s^7)&\operatorname{Exp}(s^8)
\end{pmatrix}\ge0.
\tag{15}
\]

The determinant is a fixed finite polynomial in the indicated entries, so (15) is literally a universal sentence in the original language, not an informal matrix expansion.

### Gaussian normalization

The identity

\[
\operatorname{Exp}(x_i x_j)
=\operatorname{Exp}(x_i^2/2)
\operatorname{Exp}(-(x_i-x_j)^2/2)
\operatorname{Exp}(x_j^2/2)
\tag{16}
\]

uses only additivity of the exponential. Positive diagonal congruence preserves determinant signs. Theorem 1 therefore gives the same negative determinant for the Gaussian matrix with diagonal one. It is not a failure caused by the unnormalized size of diagonal entries.

## 4. The full scheme proves the entire power-curve family

### Theorem 2: a size-only sufficient degree, sharp on the counterexample family

Fix distinct positive integers \(b_1<\cdots<b_q\), put \(r=q+1\), and let \(N\ge1\) be odd with

\[
N+1\ge q=r-1.
\tag{17}
\]

Then every model of \(T_N\) satisfies

\[
\det[\operatorname{Exp}(x_i x_j)]>0
\quad\text{for }x=(0,s^{b_1},\ldots,s^{b_q}),\quad
s>0,\ s\ne1.
\tag{18}
\]

At \(s=1\), the determinant is zero when \(q\ge2\); for \(q=1\), it is positive. Consequently the least odd \(N\ge r-2\) always suffices. For the rank-\(n+3\) family in Theorem 1, **the least sufficient odd Taylor degree is exactly \(n+2\)**: \(T_n\) fails its sentence, whereas \(T_{n+2}\) proves it. In particular (15) follows from \(T_3\), and not from \(T_1\).

**Proof.** Write \(p=N+1\), an even integer with \(p\ge q\). We use (4) and (5). First suppose \(s\) is finite with real standard part \(a>0\), \(a\ne1\). The point tuple has pairwise distinct standard parts \((0,a^{b_1},\ldots,a^{b_q})\). The determinant's standard part is their strictly positive real Gram determinant by (2), proving (18).

#### The infinitesimal-zero case

Suppose \(s\) is a positive infinitesimal. Put

\[
S=\sum_{i=1}^{q}(q+1-i)b_i.
\]

The full Vandermonde has absolute value \(s^S(1+o(1))\). Approximate the matrix by the polynomial matrix

\[
B_{ij}=E_p(x_i x_j).
\]

All entries in its zeroth row and column are exactly one, also in the actual matrix. For positive indices, the error is

\[
R_{ij}=o(s^{p(b_i+b_j)}).
\tag{19}
\]

Every complementary minor \(B_{R,C}\) is a polynomial alternating separately in its row-point and column-point variables. Hence it is divisible as a polynomial by the corresponding Vandermondes, and the quotient is bounded at the present infinitesimal inputs. Thus

\[
\det B_{R,C}=O\bigl(|V_R(x)V_C(x)|\bigr).
\tag{20}
\]

For a subset \(I\subseteq\{1,\ldots,q\}\), let \(S_I\) be the valuation exponent of the Vandermonde after deleting the points indexed by \(I\), while retaining zero. Its exact loss obeys

\[
S-S_I\le q\sum_{i\in I}b_i.
\tag{21}
\]

To verify (21), view a Vandermonde valuation as a sum over unordered pairs. The edge from zero to \(x_i\) contributes \(b_i\), and an edge between \(x_i,x_j\) contributes \(\min(b_i,b_j)\). Assign each deleted edge to one of its deleted endpoints. Each endpoint has at most \(q\) incident edges, every assigned edge has weight at most \(b_i\), proving the inequality. A deleted edge whose two endpoints are in \(I\) is assigned just once.

Expand \(\det(B+R)\) by the entries selected from \(R\). In every nonempty selection the selected rows form some nonempty \(I\), the selected columns form \(J\), both avoiding zero. Its term is a signed product of selected error entries times the complementary minor of \(B\). Equations (19)--(21) and \(p\ge q\) show that each such term is

\[
o\!\left(s^{p\sum_{i\in I}b_i+p\sum_{j\in J}b_j+S_I+S_J}\right)
=o(s^{2S}).
\]

This controls selections of **any number of error entries**, not just the first variation. There are finitely many selections. Consequently

\[
\det(B+R)=\det B+o(s^{2S}).
\tag{22}
\]

Since \(p\ge q=r-1\), ordinary finite Cauchy--Binet applied to \(E_p(x_i x_j)\) shows

\[
\det B=c_rV_r(x)^2+o(s^{2S})
=c_rs^{2S}+o(s^{2S}).
\]

The first term chooses monomial exponents \(0,\ldots,q\). Every other term, when present, is its Vandermonde product times a positive-degree symmetric polynomial in the infinitesimal points, so is of higher order. Equivalently, polynomial alternating division shows that the quotient has constant term \(c_r\). Thus (22) is positive.

#### The collision at one

Suppose \(s\ne1\) with \(\operatorname{st}(s)=1\), and put \(h=s-1\ne0\). For \(q=1\), the determinant is simply \(\operatorname{Exp}(s^{2b_1})-1>0\), so assume \(q\ge2\). Set

\[
u_i=s^{b_i}-1=b_i h+O(h^2),\qquad a=\operatorname{Exp}(1).
\]

Factor \(\operatorname{Exp}(u_i)\) from each positive-index row and column. The remaining symmetric matrix \(C\) has

\[
C_{00}=1,\quad C_{0j}=\operatorname{Exp}(-u_j),\quad
C_{i0}=\operatorname{Exp}(-u_i),\quad
C_{ij}=a\operatorname{Exp}(u_i u_j)\quad(i,j>0).
\tag{23}
\]

The removed factors are positive finite units. Approximate the boundary entries by \(E_p(-u_i)\), and the positive block by \(aE_p(u_i u_j)\), obtaining a polynomial matrix \(C_0\). The boundary errors are \(o(|h|^p)\); block errors are \(o(|h|^{2p})\). The scalar \(a\) is finite with standard part \(e\).

A complementary minor of \(C_0\), containing \(q-a_0\) positive-index rows and \(q-b_0\) positive-index columns, is alternating in the corresponding \(u\) lists. Its valuation is therefore at least

\[
\binom{q-a_0}{2}+\binom{q-b_0}{2},
\]

because every difference \(u_j-u_i\) is an ordinary nonzero multiple of \(h\) to leading order. In a selected nonempty product of error entries, let \(a_0\) and \(b_0\) count its positive row and column indices. A boundary error uses one such index and costs order \(p\); a block error uses two and costs order \(2p\). Hence that product costs \(p(a_0+b_0)\). For every integer \(0\le a_0\le q\),

\[
p a_0+\binom{q-a_0}{2}-\binom q2
=a_0\left(p-q+\frac{a_0+1}{2}\right)\ge0,
\]

already when \(p\ge q-1\). The same holds for \(b_0\). Every determinant-error term is thus \(o(|h|^L)\), with \(L=q(q-1)\). This again includes every multiple-error selection, so

\[
\det C=\det C_0+o(|h|^L).
\tag{24}
\]

The polynomial determinant \(\det C_0\) is divisible by
\(\prod_{i<j}(u_j-u_i)^2\): introduce independent positive row variables and column variables, use alternating division in each list, and then identify them. Its coefficients are polynomials in \(a\) over \(\mathbb Q\). Substitution of the \(u_i\) therefore gives no power below \(h^L\), identically in \(a\), and

\[
\det C_0=P(a)h^L+O(|h|^{L+1})
\]

for some rational polynomial \(P\). Its specialization \(P(e)\) agrees with the leading coefficient of the genuine real normalized Gram matrix: real Taylor errors have even higher orders than those bounded in (24), so cannot alter that coefficient. The real Gram bound (2) then gives

\[
P(e)\ge c_r\prod_{1\le i<j\le q}(b_j-b_i)^2>0.
\]

Consequently \(\operatorname{st}(P(a))=P(e)>0\). Since \(L\) is even and \(h\ne0\), (24) is positive. This argument does not assume \(a=e\) inside the field or transfer a real analytic identity to the new exponential.

#### Infinite input

Finally suppose \(s\) is positive infinite. Distinct integral powers of \(s\), and their differences, are positive infinite in absolute value. Apply the Gaussian normalization (16). Its diagonal entries are one; every off-diagonal entry \(\operatorname{Exp}(-v)\), with \(v\) positive infinite, is infinitesimal since

\[
0<\operatorname{Exp}(-v)\le\frac1{1+v}.
\]

The normalized matrix has standard part the identity and determinant of standard part one. Restoring the positive factors proves positivity of the original determinant. These magnitude cases exhaust \(s>0\). The assertion at \(s=1\) follows from repeated points. ∎

Theorem 1's sentence \(U_n\) therefore has the exact strict separation

\[
T_n\nvdash U_n,\qquad T_{n+2}\vdash U_n.
\]

Because every smaller odd fragment is contained in \(T_n\), this identifies the least sufficient odd degree, not merely two arbitrary bounds. This conclusion is for the explicit \(U_n\) family and does not assert unrestricted positive definiteness or total positivity at the same matrix order.

## 5. Strict total positivity through order three in \(T_1\)

### Theorem 3

Let \(x_1<\cdots<x_k\) and \(y_1<\cdots<y_k\) in a model of \(T_1\), where \(1\le k\le3\). Then

\[
\det[\operatorname{Exp}(x_i y_j)]>0.
\]

**Proof.** Order one is positivity of the exponential. For order two, the determinant has the sign of
\(\operatorname{Exp}((x_2-x_1)(y_2-y_1))-1>0\).

For order three, positive row and column factors reduce the first row and column to one and replace \(x_i,y_j\) by their differences from \(x_1,y_1\). Set

\[
X=\operatorname{Exp}((x_2-x_1)(y_2-y_1))>1,\quad
p=\frac{x_3-x_1}{x_2-x_1}>1,\quad
q=\frac{y_3-y_1}{y_2-y_1}>1.
\]

With powers defined by the same exponential and its inverse logarithm, the reduced determinant equals

\[
(X-1)(X^{pq}-1)-(X^p-1)(X^q-1).
\tag{20}
\]

The ordinary strict Bernoulli theorem in \(T_1\) gives, for all \(u,v>0\), \(u\ne v\),

\[
v^p>u^p+pu^{p-1}(v-u).
\tag{21}
\]

Indeed apply \((v/u)^p>1+p(v/u-1)\) and multiply by \(u^p\). This degree-one theorem is prior and also covered by the accepted Agent39 argument.

Put \(\theta=(X-1)/(X^q-1)\in(0,1)\). Apply (21) with tangent point \(u=X\) and endpoint \(v=1\), and separately with endpoint \(v=X^q\). Weight by \(1-\theta\) and \(\theta\). The linear terms cancel, giving

\[
(1-\theta)+\theta X^{pq}>X^p.
\]

After multiplication by \(X^q-1>0\), this is exactly positivity of (20). ∎

Combining Theorems 1 and 3, **order four is the first possible failure of total positivity in \(T_1\)**. This sharp matrix-size assertion is independent of the separately proved fact that \(T_3\) is the weakest sufficient odd Taylor theory for the special four-point curve (15).

## 6. Reproduction, remaining questions, and classification

The standard-library checker `exponential_gram_agent73.py` expands determinants as finite signed sums of formal exponential series with exact `Fraction` coefficients. It independently verifies:

- \(n=1\): original determinant leading \(s^{32}/12\), cofactor leading \(s^{14}/2\), perturbed determinant leading \(-s^{31}/2\).
- \(n=3\): original determinant leading \(s^{250}/34560\), cofactor leading \(s^{160}/288\), perturbed determinant leading \(-s^{249}/288\).
- The exact exponent identity and unique changed-entry property for ordinary odd degrees through 101, as supplementary formula checks.

The all-degree proof is Section 3, not an extrapolation from that finite check. The checker uses no numerical exponential values and no floating-point sign tests. Run `python3 exponential_gram_agent73.py`; both exact determinant checks return PASS. These computations validate the displayed coefficients and construction bookkeeping; the field construction and semantic entailments remain mathematical proofs.

The most direct next question is whether every \(T_n\) proves strict total positivity through order \(n+2\). Theorem 1 shows that this would be the best possible order. Only \(n=1\) is proved here. The least sufficient odd Taylor degree is now exact for the infinite family in Theorem 1. For other fixed power-curve lists, Theorem 2 gives the same size-only upper bound; a sharper necessary degree for a particular list remains a separate question.

The general full-scheme statement for arbitrary independent field tuples \(x_i,y_j\) is also not settled here. The power-curve proof relies on its controlled one-parameter collisions at zero and one; it cannot be transferred silently to arbitrary tuples with unrelated infinitesimal gaps. These are precise remaining proof obligations, not failures of the proved curve family.

**Status:** new proposed companion theorem, with a complete explicit construction and bounded full-scheme consequence. It advances the finite-strength analysis around Q5.3 but does not solve Q5.3, Q5.5, or another separately sourced original. Same-identity technical checks are not independent persistent reviews. Independent reconstruction and a wider priority search remain required before any stronger status.
