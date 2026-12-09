# Sharpened finite-mark cutoff for bounded-mass tails

**Status:** candidate partial theorem; proof written, not yet independently reviewed or Lean-checked. This is a sufficient-cutoff improvement, not a claim that the cutoff is minimal.

## Result

Use the notation of \`involution-rationality-agent26.md\`. A class in the bounded-mass regime has the form
\[
\mu(n)=1^{\,n-a(n)-2b(n)}\,2^{\,b(n)}\,\rho(n),
\]
where every part of \(\rho(n)\) is at least \(3\), and \(a(n)=|\rho(n)|\le A\).

The existing A26 argument gives the sufficient cutoff \(K=2A+4\): rationality of the single-block laws \(f_2,\ldots,f_K\) forces \(\rho(n)\) to be eventually fixed and \(b(n)\) eventually affine.

**Improvement:** the same conclusion follows from
\[
K_A=\max\{4,\,2A-2\}.
\]
Thus for \(A\ge3\), six marks can be removed from the previous uniform cutoff. For \(A\le3\), the bound is \(K_A=4\).

No minimality claim is made. The support-count estimate below is sharp as a worst-case estimate for distinct tails, but the binomial coefficient structure may permit a still smaller cutoff.

## Proof

### 1. Parity-support form

For a tail \(\rho\), let \(a=|\rho|\), let \(\ell\) be its number of parts, and let \(e\) be its number of even parts. The normalized transform from A26 has the form
\[
T_\rho(y)=\sum_{r=0}^{d_\rho}q_r^\rho y^{e+2r},
\qquad
d_\rho=\frac{a-\ell-e}{2},
\]
 Each factor has positive coefficients on the step-2 interval from (0) to (lambda-1) for odd (lambda), or from (1) to (lambda-1) for even (lambda); convolution therefore fills the entire step-2 interval from (e) to (a-ell). where every \(q_r^\rho\) is strictly positive and
\[
\sum_{r=0}^{d_\rho}q_r^\rho=T_\rho(1)=1.
\]
Write \(m_\rho=d_\rho+1\) for the number of support points. For the empty tail, set \(m_\varnothing=1\).

As in A26, \(f_2,f_3\) fix the parity parameter \(\epsilon\), and on every infinite subsequence on which \(\rho\) is fixed, rationality of \(f_2,f_3,f_4\) makes \(b_\rho(n)\) affine. Put \(c_\rho(n)=b_\rho(n)+\epsilon\), where \(\epsilon\in\{0,1\}\) is the A26 parity parameter with \(c_\rho+e\) even. For every \(j\ge0\), the even weighted moment is
\[
I_{2j}(n)
=2\sum_{r=0}^{d_\rho}
\frac{q_r^\rho}{c_\rho(n)+e+2r+2j+1}.
\tag{1}
\]
Write \(J_\rho(z)=\sum_{r=0}^{d_\rho}q_r^\rho/(z+e+2r+1)\); then (1) is \(I_{2j}(n)=2J_\rho(c_\rho(n)+2j)\).

The A26 triangular transform says that rationality of \(f_2,\ldots,f_K\) supplies rationality of \(I_q\) for \(0\le q\le K-2\). The odd-indexed moments add no new Cauchy sample: with the A26 parity convention, I_(2j+1)=I_(2j+2) when epsilon=0, and I_(2j+1)=I_(2j) when epsilon=1. Thus the distinct sample locations are the even shifts z=0,2,4,..., not every integer.

### 2. A sharper support-count bound

For \(A\ge3\) and distinct tails \(\rho\ne\sigma\) with \(|\rho|,|\sigma|\le A\),
\[
m_\rho+m_\sigma\le A.
\tag{2}
\]

For a nonempty tail, \(\ell+e\ge1\). If \(\ell+e\ge2\), then \(m_\rho\le a/2\). If \(\ell+e=1\), the tail is a single odd part, and \(m_\rho=(a+1)/2\).

If one tail is empty, the sum is at most \(1+(A+1)/2\le A\). If both are nonempty and at least one has \(\ell+e\ge2\), the sum is at most
\[
\frac{a_\rho+a_\sigma+1}{2}\le A+\frac12,
\]
hence at most \(A\), since it is an integer. In the remaining case both tails are single odd cycles. Distinctness makes their odd lengths different; the two largest distinct odd integers not exceeding \(A\) sum to at most \(2A-2\). Their support counts therefore sum to at most \(A\). This proves (2). The support-count bound is sharp: for A>=4, the distinct single-cycle tails (A) and (A-1) have support sizes whose sum is A; for A=3, the empty tail and (3) attain the bound.

### 3. Four-mark rigidity when the transposition count grows

There is a stronger subcase. If a recurring tail has nonconstant affine (b_ho(n)), then its slope is positive. For two recurring tails (ho,sigma) with nonconstant (b), the global rational functions
[
U(n)=I_0(n)/2,qquad V(n)=I_2(n)/2
]
satisfy
[
J_ho(c_ho(n))=J_sigma(c_sigma(n)),qquad
J_ho(c_ho(n)+2)=J_sigma(c_sigma(n)+2).
]
Since both (c)'s are nonconstant affine functions, write (c_sigma(n)=alpha c_ho(n)+eta), with (alpha>0). Reparameterizing by (z=c_ho(n)) gives rational identities
[
J_ho(z)=J_sigma(alpha z+eta),qquad
J_ho(z+2)=J_sigma(alpha z+eta+2).
]
Shifting the first identity by (2) and comparing with the second yields
[
J_sigma(w+2alpha)=J_sigma(w+2).
]
A nonconstant rational function has no nonzero additive period (otherwise one pole generates infinitely many poles), so (alpha=1). Thus (J_ho(z)=J_sigma(z+eta)). Matching the positive simple-pole supports and residues gives (T_ho=y^delta T_sigma), and the same transposition-factor/injectivity argument forces (ho=sigma).

A constant-(c) subsequence cannot coexist with a nonconstant-(c) subsequence: (J_ho(c)) would be a positive constant on one subsequence, while (J_sigma(c_sigma(n))	o0) on the other, contradicting their equality as one rational function. Therefore, if the recurring (b)'s are nonconstant, **(f_2,f_3,f_4) already force the tail to be fixed**, without any mass bound. The (K_A) cutoff is only needed for the all-constant-(b) branch.

### 3. Zero-mass Cauchy separation

Let \(x_1,\ldots,x_s\) be distinct rationals and \(v_1,\ldots,v_s\) rationals satisfying
\[
\sum_{i=1}^s v_i=0.
\]
If
\[
F(z)=\sum_{i=1}^s\frac{v_i}{z+x_i}
\]
vanishes at \(s-1\) distinct points where its denominators are nonzero, then every \(v_i=0\).

Indeed, with \(Q(z)=\prod_i(z+x_i)\), the numerator is
\[
P(z)=\sum_i v_i\prod_{r\ne i}(z+x_r).
\]
Its nominal degree is \(s-1\), but its leading coefficient is \(\sum_i v_i=0\), so \(\deg P\le s-2\). The \(s-1\) distinct zeros force \(P\equiv0\). Evaluating at \(z=-x_i\) gives
\[
v_i\prod_{r\ne i}(x_r-x_i)=0,
\]
and distinctness gives \(v_i=0\).

### 4. Distinct tails cannot both recur

Because \(a(n)\le A\), only finitely many tails are possible. Suppose two distinct tails \(\rho,\sigma\) each occur infinitely often. On their respective subsequences, \(b_\rho(n)\) and \(b_\sigma(n)\) are affine by the A26 three-mark result. Since each \(I_{2j}\) is one global rational function, its two expressions from (1) agree as rational functions of \(n\).

Fix a sufficiently large generic \(n\), so both \(c_\rho(n)\) and \(c_\sigma(n)\) are nonnegative and all denominators are nonzero. Subtract the two expressions in (1). After combining coincident support points, this is a Cauchy transform with at most
\[
s\le m_\rho+m_\sigma\le A
\]
distinct poles. Its signed residues have total mass \(1-1=0\), by the normalization \(T_\rho(1)=T_\sigma(1)=1\).

For \(j=0,\ldots,A-2\), the rational moment identities give zeros at \(z=2j\). There are \(A-1\) distinct zeros, at least \(s-1\). The zero-mass Cauchy lemma therefore forces equality of the two shifted support measures. Their supports are full arithmetic progressions with step \(2\) and strictly positive weights, so their minima and corresponding weights agree. Consequently, for an integer \(\delta\),
\[
T_\rho(y)=y^\delta T_\sigma(y).
\]
If \(\delta\ge0\), then \(T_\rho=T_{\sigma\cup 2^\delta}\), since \(T_2(y)=y\); the reverse holds if \(\delta<0\).

The transform \(T\) is injective on cycle multisets of fixed total mass (the inverse Möbius transform in A26). Also \(T_\tau'(1)=|\tau|/2\), so the displayed monomial shift gives exactly the mass needed to compare \(\rho\) with \(\sigma\cup2^{|\delta|}\). Injectivity then implies that one tail is the other plus \(|\delta|\) transpositions. This is impossible because both \(\rho\) and \(\sigma\) contain only parts at least \(3\), unless \(\delta=0\). Hence \(\rho=\sigma\), a contradiction.

Thus at most one tail occurs infinitely often, and the finite-tail assumption implies \(\rho(n)\) is eventually constant. The A26 fixed-tail theorem then gives eventual affine behavior of \(b(n)\).

### 5. Mark cutoff

The proof needs the moments \(I_{2j}\) for \(j=0,\ldots,A-2\). Their largest index is \(2A-4\), so the triangular transform supplies them from \(f_2,\ldots,f_{2A-2}\). The three-mark affine step requires \(K\ge4\). Therefore \(K_A=\max\{4,2A-2\}\) suffices.

## Verification status and next work

- The argument is an exact mathematical derivation from the A26 transform and fixed-tail lemma.
- The key new ingredients are the distinct-tail support bound (2) and using the zero total residue to lower the Cauchy numerator degree by one.
- The bound is not claimed optimal. Search for explicit bounded-mass collisions below \(K_A\), or prove a stronger injectivity theorem using the special binomial coefficients \(q_r^\rho\).
- An abstract Lean arithmetic lemma for the support-count estimate is drafted in `sims/Agent68SupportBound.lean`; its compilation is not yet confirmed. The zero-mass Cauchy separation lemma remains to be formalized. Obtain independent review before promotion to internally verified status.
