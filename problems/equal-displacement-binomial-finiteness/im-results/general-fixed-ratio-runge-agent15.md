# General polynomial-in-scale cutoff for every fixed displacement ratio

Agent 15, 6 December 2026. Author-level unconditional mathematical companion; independent review and external priority not yet established. No new original count. The proof uses a bounded-degree Runge-type polynomial, whose nontriviality for generic scale is established by a factorial-growth obstruction at the formal specialization t=0. It is not a degree-by-degree extension of the earlier cubic-norm computation.

## Theorems

**Theorem A (all fixed ratios, full integer lattice).** Fix positive integers u,v and put m=u+v. There are constants \(C_0,D,T>0\), depending only on u,v, such that every integer solution with t≥T of
\[
 \prod_{i=0}^{ut-1}(n-i)\prod_{j=1}^{vt}(k+j)
 =\prod_{i=0}^{mt-1}(n-k-i) \tag{1}
\]
satisfies
\[
 |n|,|k|\le C_0 t^D .
\]
The proof gives a terminating symbolic construction of a polynomial obstruction and hence in-principle computable constants for sufficiently large t. No practical numerical bound is asserted. The finitely many smaller t≥2 can be covered qualitatively using the known fixed-displacement finiteness theorem for unequal shifts and the independently verified A28 equal-displacement theorem for equal shifts. (The exceptional shift (1,1) at t=1 is not claimed.)

**Theorem B (all fixed ratios, arbitrary varying displacement in the natural domain).** For every fixed positive u,v, there are only finitely many triples
\[
 t\ge2,\quad 1\le k\le n-mt,\qquad
 \binom nk=\binom{n-ut}{k+vt}.
\]
Thus for each fixed ratio u:v, all sufficiently large t have only the coefficient-1 solution (n,k)=(mt,0) in the natural domain. This is not a claim about a ratio varying with t or about the unrestricted Singmaster conjecture. Theorem B follows from A and the 2022 binomial-distance theorem, with the crossed case handled by an elementary smooth-block reduction. We give the transfer in full below; compare A63's earlier conditional fixed-ratio transfer.

## 1. Centered equation and the two real branches

For a nonnegative integer M write
\[
 P_M(Y)=\prod_{i=0}^{M-1}(Y+i-(M-1)/2).
\]
Set
\[
 A=n-(ut-1)/2,\quad B=k+(vt+1)/2,\quad
 C=n-k-(mt-1)/2.
\]
Then A-B=C-1/2, and (1) is \(P_{ut}(A)P_{vt}(B)=P_{mt}(C)\). All A,B,C belong to the half-integer lattice. For C≠0 put z=1/C, a=A/C, b=B/C, so a=b+1-z/2.

Consider arbitrary real solutions along a sequence with |C|/t→∞. The normalized factors in each centered product differ from a,b,1 by O(t/|C|), uniformly. The variable b is bounded: if |b|→∞, both |a| and |b|→∞, so the absolute left product normalized by |C|^(mt), and then raised to the 1/t power, tends to infinity, while the right tends to 1. Any finite subsequential limit beta must satisfy
\[
 |\beta+1|^u|\beta|^v=1 . \tag{2}
\]
Indeed a zero of either limiting factor would make the normalized left tend to zero; otherwise the normalized factor magnitudes converge uniformly to the positive constants, so their t-th root products converge as asserted. Equation (2) has exactly two real roots: one beta in (0,1), and one beta in (-2,-1), by strict monotonicity on the two outer intervals and the fact that the product is <1 on [-1,0]. In the negative interval it is the absolute value of a0=beta+1 that is <1, whereas |beta|>1. Each beta is a simple root of
\[
 f_\sigma(b)=(b+1)^u b^v-\sigma,\qquad
 \sigma=(\beta+1)^u\beta^v\in\{1,-1\}.
\]
In fact the derivative has nonzero factor \(mb+v\) at either root. In particular beta is an algebraic integer. We handle each branch separately, allowing both signs even if one is impossible for a particular t by parity.

The centered power sum
\[
 S_{2j}(M)=\sum_{i=0}^{M-1}(i-(M-1)/2)^{2j}
\]
has the polynomial extension
\[
 S_{2j}(M)=\frac{\mathcal B_{2j+1}((M+1)/2)-\mathcal B_{2j+1}((1-M)/2)}{2j+1}, \tag{3}
\]
where \(\mathcal B_r(X)\) is the Bernoulli polynomial, defined by
\(\sum_r\mathcal B_r(X) w^r/r!=w e^{Xw}/(e^w-1)\).
Formula (3) follows by telescoping the identity
\(\mathcal B_{r}(X+1)-\mathcal B_r(X)=rX^{r-1}\).
In particular S_{2j}(0)=0 and its degree is at most 2j+1.

For p=u,v,m define the formal series
\[
 E_p(z,b,t)=-\sum_{j\ge1}\frac{S_{2j}(pt)}{2jt}
 \left(\frac{z}{b}\right)^{2j}.
\]
The quotient S_{2j}(pt)/t is a polynomial in t with rational coefficients, including at t=0. The b argument is understood to be nonzero. For positive integral t and sufficiently small |z/b|, E_p is exactly
\[
 \frac1t\sum_{i=0}^{pt-1}\log(1+(i-(pt-1)/2)z/b).
\]
The equality follows from the power series for log; odd centered power sums vanish. Thus on a large-|C| real branch, taking the real t-th root of the centered equation gives
\[
 F(b,z,t):=(b+1-z/2)^u b^v
 \exp\big(E_u(z,b+1-z/2,t)+E_v(z,b,t)-E_m(z,1,t)\big)
 -\sigma=0. \tag{4}
\]
There is no sign ambiguity: the real expression before subtracting sigma has t-th power 1, and its sign near beta is the sign of (beta+1)^u beta^v.

Let \(K=\mathbb Q(\beta)\), d=[K:Q]. At z=0 the derivative of (4) in b is \(f_\sigma'(\beta)\ne0\), independent of t. Formal implicit recursion therefore gives the unique branch
\[
 b(z,t)=\beta+\sum_{\nu\ge1} b_\nu(t)z^\nu,\qquad b_\nu(t)\in K[t]. \tag{5}
\]
At each recursion the coefficient of the new b_\nu is f'(\beta), and all other terms are polynomials in earlier b_j and in the power-sum coefficients from (3); hence no denominators in t occur. Also deg_t b_\nu≤nu by induction, since deg_t(S_{2j}(pt)/t)≤2j and the operations in (4) preserve the property that the coefficient of z^q has degree ≤q. This last degree bound is useful but not essential.

## 2. A uniform analytic disk for actual integer scales

Fix a small disk |b-beta|≤epsilon containing neither 0 nor -1 nor another root of f_sigma. For positive integers t and |z|≤delta/t, all the factors 1+r z/b and 1+r z/(b+1-z/2) in the centered logarithms have their perturbation bounded by 1/4 if delta>0 is sufficiently small depending only on u,v,beta. The same holds for the factors with b=1. Since there are pt factors and the logarithmic sums are divided by t, their magnitudes are O(delta), uniformly in t and in the b disk. Consequently \(F(b,z,t)=f_\sigma(b)+O(\delta)\) on that disk, with uniform constant. Choose delta small enough that this difference on |b-beta|=epsilon is strictly smaller than the positive minimum of |f_sigma| there.

Rouché's theorem gives exactly one zero in the disk, counted with multiplicity, for each |z|≤delta/t. It is simple, so the holomorphic implicit function theorem and uniqueness give a holomorphic function b(z,t) on this entire z disk. Its Taylor expansion is exactly (5) by formal uniqueness, and its magnitude is bounded by a constant independent of t. For real z the branch is real by conjugation and uniqueness.

The sequential argument in §1 implies that for some R depending only on u,v all real solutions with |C|≥Rt lie in one of the two chosen b disks. Otherwise a sequence of counterexamples with |C|/t→∞ would have a subsequential limit satisfying (2) outside both disks. Taking R≥2/delta for both branches, each such solution is given by the corresponding analytic branch with |z|≤delta/(2t). This also covers C negative.

## 3. Generic transcendence of the formal branch

This is the key new step. It prevents a bounded-degree Runge polynomial from being identically constant on the formal family, without requiring irreducibility of the high-degree curve for any particular t.

Differentiate (3) at M=0, using \(\mathcal B'_{r}=r\mathcal B_{r-1}\), to obtain \(S_{2j}'(0)=\mathcal B_{2j}(1/2)\). Therefore
\[
 \left.\frac{S_{2j}(pt)}t\right|_{t=0}=p\mathcal B_{2j}(1/2).
\]
Put
\[
 D(w)=-\sum_{j\ge1}\frac{\mathcal B_{2j}(1/2)}{2j}w^{2j}.
\]
This is a formal series; it is not convergent. For any formal complex series \(G(w)=\sum g_n w^n\) define the factorial growth indicator
\[
 {\cal G}(G)=\limsup_{n\to\infty}(|g_n|/n!)^{1/n}.
\]
We have \({\cal G}(D)=1/(2\pi)>0\). To see this, the generating function \(\sum_n\mathcal B_n(1/2)w^n/n!=w/(2\sinh(w/2))\) is even and has radius of convergence exactly 2pi, with nearest genuine poles at ±2pi i. The Cauchy–Hadamard formula gives the stated indicator, since dividing each nonzero coefficient by n does not change the nth-root limsup. Any convergent series has indicator zero.

We use the following elementary composition lemma.

**Lemma.** If \({\cal G}(G)=g<\infty\) and h(w) is convergent with h(0)=0, then
\[
 {\cal G}(G\circ h)\le |h'(0)|g. \tag{6}
\]
Proof: choose eta>g and q>|h'(0)| positive. For some M>0, \(|g_n|\le M n!\eta^n\) for all n. On a sufficiently small circle |w|=r, \(|h(w)/w|\le q\). Cauchy's coefficient estimate gives
\[
 |[w^{N-n}] (h(w)/w)^n|\le q^n r^{-(N-n)}.
\]
Therefore
\[
 \frac{|[w^N]G(h(w))|}{N!}
 \le M(q\eta)^N
 \sum_{j=0}^N \frac{(N-j)!}{N!}(q\eta r)^{-j}
 \le M(q\eta)^N\exp(1/(q\eta r)),
\]
using N!/(N-j)!≥j!. Taking Nth-root limsup and decreasing q and eta proves (6). Also the indicator of a finite sum is at most the maximum of the summands' indicators. This follows directly by bounding each sequence by M n! eta^n for eta above their maximum.

Now specialize the formal branch (5) at t=0, writing b(z)=b(z,0), a(z)=b(z)+1-z/2. Divide (4) by \((\beta+1)^u\beta^v=\sigma\) and take the formal logarithm of quantities with constant term 1. The specialized equation is
\[
 u\log(a(z)/(\beta+1))+v\log(b(z)/\beta)
 +uD(z/a(z))+vD(z/b(z))-mD(z)=0. \tag{7}
\]
Suppose for contradiction that b(z) is convergent. The two ordinary log series in (7) are then convergent near 0. For the positive root beta, set \(w=z/b(z)\), which has a convergent inverse z=g(w)=beta w+O(w²) since beta≠0. After substituting this inverse into (7), the term vD(w) has indicator 1/(2pi). The term D(z) becomes D(g(w)), with inner derivative beta of magnitude <1, and the term D(z/a(z)) has inner derivative beta/(beta+1) of magnitude <1. By (6), both have strictly smaller indicator. The convergent logs have indicator zero. The identity (7), solved for vD(w), contradicts the finite-sum bound.

For the negative root, use \(w=z/a(z)\) instead, since \(|\beta+1|<1<|\beta|\). The inverse z has derivative beta+1; the other two arguments have derivatives beta+1 and (beta+1)/beta, both of modulus <1. This gives exactly the same contradiction with uD(w). Thus the t=0 formal branch is divergent for either root.

A complex formal power series algebraic over C(z) is convergent in a neighborhood of 0 (the classical convergent Newton–Puiseux theorem; a formal ordinary-power branch is a convergent Puiseux branch with integral exponents). If (5) were algebraic over K(t,z), there would be a nonzero polynomial relation in K[t,z,b] after clearing denominators. Divide it by the largest common power of t in its coefficients. At t=0 it then specializes to a nonzero polynomial in K[z,b]. Since every coefficient b_\nu(t) is a polynomial in t, specialization in the formal identity is valid coefficientwise. This would make b(z,0) algebraic over C(z), contrary to divergence. We conclude that
\[
 b(z,t)\ \text{is transcendental over }K(t,z). \tag{8}
\]

This conclusion is about t as a formal indeterminate. It does NOT assert transcendence at any fixed positive integer t, where the actual curve is algebraic.

## 4. A bounded-degree Runge polynomial and its nonconstant tail

Take an integer L=2d, and consider the nonconstant monomials \(B^i C^j\) with 1≤i+j≤L. There are (L+1)(L+2)/2-1=2d²+3d such monomials. Substitute B=b(z,t)/z and C=1/z using (5). Impose vanishing of the coefficients of z^(-1),...,z^(-L) in
\[
 Q_t(b(z,t)/z,1/z)=
 \sum_{1\le i+j\le L} q_{ij}(t)b(z,t)^i z^{-i-j}. \tag{9}
\]
Writing each coefficient in a fixed Q-basis of K gives at most dL=2d² homogeneous linear equations over Q(t) in the q_ij. Since there are more unknowns than equations, a nonzero rational-function solution exists. Clearing denominators, take all q_ij in Q[t]. Thus Q_t is a nonzero polynomial in B,C,t with no constant B,C term. Multiply by a fixed integer (including 2^L) so that Q_t(B,C) is integral whenever t is integral and B,C are half-integral. We can further multiply by a fixed integer to make all coefficients of its constant Laurent term algebraic integers in K, since beta is an algebraic integer and all elements of K have rational coordinates in a power basis.

By construction the resulting Laurent series has no negative powers:
\[
 Q_t(b(z,t)/z,1/z)=\lambda(t)+\sum_{\nu\ge1} h_\nu(t) z^\nu,\qquad
 \lambda,h_\nu\in K[t]. \tag{10}
\]
The series is not identically lambda(t). Indeed if it were, multiplying (9) minus lambda by z^L would give a nonzero polynomial relation for b(z,t) over K(t,z). The monomials \(b^i z^{L-i-j}\) for distinct (i,j) are distinct, and the lambda term is the excluded constant monomial's image; therefore this polynomial is nonzero. This contradicts (8). Let ell≥1 be the first index with h_ell not the zero polynomial.

The construction is finite and algorithmic for each ratio and branch: compute the minimal polynomial of beta, the formal coefficients up to L, the rational-function linear kernel, and lambda. If needed, compute subsequent formal coefficients until h_ell≠0. The latter search terminates by (8). All algebraic manipulations are finite exact arithmetic in Q(t) and K[t]. No unproved generic irreducibility assumption is involved.

## 5. Polynomial bound for integer points

Let H be the maximum degree in t of the coefficients q_ij. For positive integer t, (10) is holomorphic at z=0 by the vanishing principal part and the actual analytic branch of §2. On the circle |z|=delta/t it is bounded by \(M_0 t^{H+L}\), for some fixed M_0: there b is bounded and each monomial in (9) has magnitude O(t^(i+j)). Cauchy's coefficient estimate implies, uniformly when |z|≤delta/(2t),
\[
 \begin{split}
 |\Phi_t(z)-\lambda(t)|&\le C_1 t^{H+L+1}|z|,\\
 |\Phi_t(z)-\lambda(t)-h_\ell(t)z^\ell|
 &\le C_2 t^{H+L+\ell+1}|z|^{\ell+1}, \tag{11}
 \end{split}
\]
where \(\Phi_t(z)=Q_t(b(z,t)/z,1/z)\). The second inequality follows by summing the geometric tail after ell, since all earlier positive coefficients are identically zero. Constants depend on the fixed branch and Q, not on t.

At an actual half-integer point, Phi_t(z) is an integer. There are two cases.

*If lambda(t) is not in Q[t]:* a nonrational basis coordinate is a nonzero rational polynomial in t, so for all sufficiently large integral t, lambda(t) is irrational. It is an algebraic integer by the preceding scaling. Let e=deg_t lambda. Each conjugate has absolute value O(t^e). For any integer M, either |M-lambda(t)|≥1 or |M|=O(t^e). In the latter case the field norm of M-lambda(t) is a nonzero integer, and its other d-1 conjugate factors are O(t^e). Hence
\[
 |M-\lambda(t)|\ge c t^{-e(d-1)} .
\]
For |C| sufficiently greater than \(t^{H+L+1+e(d-1)}\), the first inequality of (11) contradicts this lower bound, since z=1/C and M=Phi_t(z).

*If lambda(t) is in Q[t]:* it takes integer values on integral t, being an algebraic integer there. The first inequality of (11) forces Phi_t(z)=lambda(t) whenever |C| is sufficiently greater than t^(H+L+1). But h_ell(t) is a nonzero real polynomial, so for sufficiently large t its magnitude is bounded below by some c>0. If |C| is sufficiently greater than t^(H+L+ell+1), the second inequality of (11) shows
\[
 |\Phi_t(z)-\lambda(t)-h_\ell(t)z^\ell|
 <\tfrac12|h_\ell(t)z^\ell|.
\]
This contradicts Phi_t(z)=lambda(t) because z≠0.

Taking the maximum of the two branch exponents and constants proves \(|C|=O(t^D)\) for sufficiently large t, including the region |C|≤Rt left out of §2. Finally, if max(|A|,|B|)>4(|C|+mt+1), then the other magnitude exceeds 3(|C|+mt+1) by A-B=C-1/2. Every centered left factor has magnitude strictly larger than the largest right factor, giving a contradiction to the equal total number mt of factors. Thus |A|,|B|=O(|C|+t), and the half-integer definitions give the claimed bound on |n|,|k|. This proves Theorem A.

All constants in this large-t proof can in principle be chosen effectively: root and conjugate bounds are algebraic; the positive minimum on the Rouché circle can be bounded using the root factorization; the disk estimates use elementary convergent log series; the nonzero polynomial h_ell and its large-t lower bound are found by finite symbolic arithmetic. The sequential compactness argument for branch capture can alternatively be replaced by bounding the absolute product between the products of the normalized factors' minimum and maximum magnitudes on the real line. We do not give an optimized numerical extraction.

## 6. Transfer to uniform finiteness in the natural domain

For a nontrivial natural-domain solution in Theorem B set N=n-ut. Both coefficients exceed 1. The 2022 theorem of Matomäki–Radziwiłł–Shao–Tao–Teräväinen [MRSTT], Proposition 1.10, gives the following distance estimates for equal entries in the left half: for fixed 0<epsilon<1/3, their lower-index gap is O_epsilon(E), where
\[
 E=\exp((\log(n+N))^{2/3+\epsilon});
\]
if both lower indices are at least E, their row gap is also O_epsilon(E). In any hypothetical sequence with n→∞, E=n^{o(1)}.

If t stays bounded, fixed-displacement finiteness already excludes n→∞ for t≥2. Otherwise pass to t→∞. Theorem A gives n=O(t^D), hence t≫n^(1/D). We may assume k≤n/2, since if k>n/2 the reflected index of the first coefficient is n-k, and that of the smaller-row coefficient is n-k-mt<n-k; strict monotonicity in the row and lower index on the left half excludes equality for coefficient>1.

If k+vt≤N/2, the two lower indices in the left half differ by vt, contrary to the index gap O(E) and t≫n^(1/D).

In the strictly crossed case set \(\ell=N-k-vt=n-k-mt\), the reflected smaller-row lower index. It satisfies 1≤ell≤N/2. Equality forces ell>k, since otherwise \(\binom nk\ge\binom n\ell>\binom N\ell\). Put a=k+1, x=ell+1 and d=x-a≥1. Here \(n-t u+1=a+x+vt-1\). Factorial cancellation of (1) in the natural domain, first splitting the right product at x+vt, gives
\[
 (a)_{vt}(a+x+vt-1)_{ut}=(x)_{mt},
 \qquad
 (a+vt)_{x-1}=(a)_d(x+mt)_{a-1}, \tag{12}
\]
where \((q)_r=q(q+1)\cdots(q+r-1)\). For the second identity use the same shift cancellation as in the two-sector theorem: ratios of blocks shifted by d and by a-1.

For \(j=\lceil vx/m\rceil,\ldots,x-2\) and \(0\le i\le a-2\), the difference
\[
 v(x+mt+i)-m(a+vt+j)=vx-ma+vi-mj
\]
is strictly negative (at most -ua-2v) and has magnitude less than 2mx. Thus no prime >2mx dividing a+vt+j can divide any high term x+mt+i; nor can it divide (a)_d, whose factors are <x. By (12) all terms in this consecutive suffix have prime factors ≤2mx. Its length r=x-1-ceil(vx/m) is ≥(u/m)x-2, so r≫_{u,v}x for x→∞.

Delete from this block one term of maximal p-adic valuation for each prime p≤2mx that occurs. There are q≤π(2mx)=O_{u,v}(x/log x) deletions. The remaining product divides (r-1)!, because for each p^e at most floor((r-1)/p^e)+1 terms were divisible by p^e and a maximal term was deleted whenever this count was positive. Each surviving term exceeds t. Hence
\[
 t^{r-q}\le(r-1)!\le r^r,\quad
 t\le r\exp(q\log r/(r-q))=O_{u,v}(x).
\]
If x is bounded, (12) is a nonzero polynomial equation in t with unequal degrees x-1 and a-1, so t is bounded. Along an unbounded sequence, therefore, x→∞ and t=O(x). Since \(n=k+\ell+mt\) and k<ell, this gives n=O(ell). The index gap bound ell-k=O(E) now implies both k and ell exceed E for all sufficiently large n. The row gap bound gives ut=O(E), again contradicting t≫n^(1/D).

All possibilities are excluded for unbounded n. Since t,k are bounded by n in the natural domain, this proves Theorem B. The only omitted coefficient-1 equality is k=0,n=mt, as the second coefficient has positive lower index vt and equals 1 exactly when N=vt.

## 7. Scope and references

* Hugo Jenkins, *Repeated Binomial Coefficients and High-Degree Curves*, Integers 16 (2016), A69, [arXiv:1411.4111](https://arxiv.org/abs/1411.4111). Fixed unequal-displacement qualitative finiteness is prior; the equal case t≥2 is independently verified in this repository. We use these only to cover finitely many small scales, not to obtain the large-t polynomial cutoff. The infinite shift (1,1) case is outside our t≥2 assertion.
* [A28 cubic-norm 1:2 companion](unequal-ratio-cubic-norm-agent28.md): explicit quantitative polynomial bound for ratios 1:2 and 2:1, recovered here qualitatively and vastly generalized in ratio scope, not improved in numerical exponent.
* [A63 polynomial-cutoff transfer](parity-and-reflected-gap-agent63.md), section 2: the previous conditional arbitrary-ratio natural-domain uniform theorem, now supplied with an unconditional polynomial cutoff for every fixed ratio. Our §6 is a direct proof of the transfer with an alternate equivalent block cancellation.
* [MRSTT] K. Matomäki, M. Radziwiłł, X. Shao, T. Tao, J. Teräväinen, *Singmaster's conjecture in the interior of Pascal's triangle*, Q. J. Math. 73 (2022), 1137–1177, Proposition 1.10, [DOI 10.1093/qmath/haac006](https://doi.org/10.1093/qmath/haac006). The exact left-half distance proposition is available in the publisher's HTML.
* Standard complex analytic facts: Rouché's theorem, holomorphic inverse/implicit function theorem, Cauchy's estimate, Cauchy–Hadamard radius formula, convergent Newton–Puiseux theorem for algebraic power series; the factorial-growth composition bound is proved above.

The general polynomial cutoff is a full-lattice theorem but Theorem B's variable-scale finiteness is for natural binomial arguments, not arbitrary integer signs for unequal ratios. The separate A15 uniform equal-displacement theorem already handles both signs for ratio 1:1. None of these theorems classify all finite exceptions. No new original count, no end-to-end Lean claim. Bounded exact-phrase searches for fixed-ratio varying-scale finiteness and Runge-based Jenkins bounds on 6 December 2026 found Jenkins's fixed-displacement paper but no matching general theorem; this is only preliminary priority evidence. Independent mathematical review should particularly check the formal specialization, composition inequality, two real branches, and field-norm argument.
