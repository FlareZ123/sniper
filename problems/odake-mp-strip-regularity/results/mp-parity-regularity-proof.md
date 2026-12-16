# The alternating-parity criterion for virtual Meixner–Pollaczek Casoratians

**Complete author-level proof candidate.** Agent 77, 2026-12-13. Independent mathematical, source-scope, and priority reviews pending.

## 1. Statement

The original question is Conjecture 1 in S. Odake, *Exactly solvable discrete quantum mechanical systems and multi-indexed orthogonal polynomials of the continuous Hahn and Meixner–Pollaczek types*, arXiv:1907.12218v2 (11 October 2019), PTEP 2019, 123A01, DOI 10.1093/ptep/ptz124, §4.3, equations (4.7), (4.11), (4.14), (3.31), (2.5). The conjecture specifies an exact closed-strip zero-free criterion for the denominator polynomial, not just absence of real roots.

**Theorem.** Let a>1/2, 0<phi<pi, and let D=(d_1<...<d_M) be a nonempty finite sequence of nonnegative integers with d_M<2a-1. Let
$$
\xi_d(x)=P_d^{(1-a)}(x;\phi),\qquad
\Xi_D(x)=i^{M(M-1)/2}\det\left[\xi_{d_k}\left(x+i\frac{M+1-2j}{2}\right)\right]_{j,k=1}^M.
$$
Here P is the ordinary Meixner–Pollaczek polynomial continued polynomially in its parameter, exactly the twist of the source; phi_M=1 in its denominator formula. Then
$$
\Xi_D(x)\ne0\quad\text{for every }x\in\mathbb C,\ |\Im x|\le 1/2
\quad\Longleftrightarrow\quad
d_j\equiv j-1\pmod2\quad(1\le j\le M).
\tag{1}
$$
This is the full original Conjecture 1, including both closed-strip boundary lines and every permitted parameter. Empty D gives the constant 1.

The proof has two parts. For sufficiency, a consecutive-zero obstruction and an induction on deletion prefixes prevent strip-boundary crossings, so the classical Hermite limit determines the zero-free region. For necessity, a reciprocal Toeplitz-minor identity converts the twisted Casoratian to an ordinary positive-parameter eigenstate-deletion Casoratian. We prove the necessary Krein–Adler sign condition for that ordinary Casoratian by a regularity-only positive norm argument. In particular we do NOT assume a discrete Krein–Adler regularity theorem or regularity of intermediate Darboux steps.

## 2. Polynomial conventions and an adjacent-zero obstruction

Write N=2a-1, alpha=1-a=(1-N)/2, s=sin(phi)>0, c=cos(phi), A=exp(i phi), B=exp(-i phi). The ordinary generating function and recurrence, valid as polynomial identities in the parameter beta, are
$$
G_\beta(x,z)=\sum_{n\ge0}P_n^{(\beta)}(x;\phi)z^n
=(1-Az)^{-\beta+ix}(1-Bz)^{-\beta-ix},
\tag{2}
$$
$$
(n+1)P_{n+1}^{(\beta)}=(2xs+2(n+\beta)c)P_n^{(\beta)}
-(n+2\beta-1)P_{n-1}^{(\beta)},\qquad P_0=1,\ P_{-1}=0.
\tag{3}
$$
Their leading coefficients are (2s)^n/n!, hence nonzero for all beta in our domain. We use monic polynomials p_n when convenient; column scalings are nonzero and do not affect zero sets. The ordinary difference equation is
$$
H_\beta p_n=2ns\,p_n,\quad
H_\beta=\mathsf A_\beta(x)T_1+\mathsf C_\beta(x)T_{-1}
-\mathsf A_\beta(x)-\mathsf C_\beta(x),
\tag{4}
$$
where T_r f(x)=f(x+ir),
$$
\mathsf A_\beta(x)=(s-ic)(\beta-ix),\qquad
\mathsf C_\beta(x)=(s+ic)(\beta+ix).
$$
These are the standard MP formulas (source §4.1 and §4.2, or DLMF §§18.22,18.23). Equation (4) extends to negative beta because both sides are polynomial in beta, and it holds at positive beta. The generating function also avoids any artificial hypergeometric normalization singularity.

For monic polynomial columns of distinct degrees d_1,...,d_M, their normalized Casoratian has degree
$$\ell=\sum_jd_j-M(M-1)/2$$
and leading coefficient product_(j<k)(d_k-d_j), even for an unsorted last degree. This follows by performing divided differences on successive evaluation rows: the first M leading derivative coefficients form a falling-factorial Vandermonde, while the shift-node Vandermonde cancels the factorial denominators and i phase. In particular every Casoratian of distinct degrees below is a nonzero polynomial. For real polynomial columns the normalized Casoratian has real coefficients: conjugating coefficients reverses the M evaluation rows and changes the i phase by the same sign.

**Lemma 1 (no adjacent virtual zeros).** If d<N, then P_d^(alpha)(u+i/2) and P_d^(alpha)(u-i/2) cannot both vanish, for ANY complex u.

Proof. From (2),
$$
P_d^{(\alpha)}(u+i/2)
=P_d^{(\alpha+1/2)}(u)-B P_{d-1}^{(\alpha+1/2)}(u),
$$
$$
P_d^{(\alpha)}(u-i/2)
=P_d^{(\alpha+1/2)}(u)-A P_{d-1}^{(\alpha+1/2)}(u).
$$
Because A-B=2is is nonzero, simultaneous vanishing would force consecutive degrees d,d-1 at beta=alpha+1/2 to vanish at u. The coefficient of P_{n-1} in (3) at that beta is minus (n+1-N), nonzero for 1<=n<=d-1 since d<N. Backward propagation reaches P_0=1, a contradiction. The cases d=0 and d=1 follow directly. This proves the lemma, including adjacent zeros anywhere on the imaginary-step lattice.

## 3. Prefix regularity excludes boundary zeros

**Lemma 2.** For M>=2, if the Casoratian for D'=(d_1,...,d_{M-1}) has no real zero, then the Casoratian for D has no zero on either line Im x=+/-1/2.

Proof. Suppose Xi_D(u+i/2)=0 for real u. Its real coefficients give Xi_D(u-i/2)=0. The evaluation nodes of these two M-row determinants overlap in exactly M-1 nodes, the nodes of the D' determinant at u. The union is the M+1 consecutive nodes
$$u+i M/2,\ u+i(M/2-1),\ldots,u-i M/2.$$
By the hypothesis the first M-1 seed columns form an invertible square matrix on the common nodes. There is a unique linear combination f of all M seed polynomials with coefficient 1 at the last seed that vanishes on the common nodes. Each full M-row determinant is singular, so this same combination vanishes at its one extra node as well (the first M-1 columns already have rank M-1). Thus f vanishes on the entire union.

Apply H_alpha-2d_M s at every common node. All evaluations of f needed by this second-order difference operator are zero, so the result vanishes at all M-1 common nodes. By (4) it is a linear combination of the first M-1 seeds, with coefficients 2s(d_j-d_M) times their coefficients in f. Their common-node matrix is invertible, and the eigenvalues are distinct. All these coefficients vanish. Hence f is the last seed alone, and it vanishes at M+1 consecutive nodes. This contradicts Lemma 1 at any adjacent pair. The case M=1 follows from Lemma 1 and conjugation directly. QED.

Note that this lemma needs no positivity or Hermiticity of the virtual operator, nor any zero information off the real axis for D'.

## 4. Reciprocal-minor duality, including the Hermite limit

We give a self-contained determinant proof to track the parameter and the precise deletion set. Related Casoratian complement identities for Askey-scheme families are classical; see Odake–Sasaki, arXiv:1308.4240v2, J. Approx. Theory 193 (2015), 184–209, DOI 10.1016/j.jat.2014.04.009. No novelty is claimed for this general kind of determinant identity.

Put d=d_M and L=d+1-M. Define the reflected complement
$$E=\{d-r:\ 0\le r\le d,\ r\notin D\},$$
listed in increasing order. Its size is L and 0 is not in E. The set D satisfies alternating parity precisely when every complementary gap has even length: before d_1 the length is d_1, and between consecutive elements it is d_j-d_{j-1}-1. Reflection changes only the order of the gaps. Therefore D has the required parity if and only if every block of consecutive integers of E has even length.

At the jth evaluation node of an M-column MP Casoratian of parameter beta, (2) is
$$G_{\beta+(M-1)/2}(x,z)(1-Az)^{j-1}(1-Bz)^{M-j}.$$
The M multiplying polynomials form a basis of polynomials in z of degree <=M-1. Indeed, divide a linear relation by (1-Bz)^(M-1); the result is a polynomial relation in the nonconstant Möbius function (1-Az)/(1-Bz). Thus the Casoratian is a nonzero constant multiple of
$$\det[h_{d_k-(j-1)}]_{j,k=1}^M,\qquad
h_n=[z^n]G_{\beta+(M-1)/2}(x,z),\quad h_n=0\ (n<0).
\tag{5}$$
For any formal series H(z)=sum h_n z^n with h_0=1, the finite lower-triangular Toeplitz matrix indexed 0,...,d, with entries h_{r-t}, has determinant 1 and inverse entries tilde(h)_{r-t}, where tilde(h)_n=[z^n]1/H(z). The complementary-minor identity for a matrix and its inverse changes the minor with rows D and columns 0,...,M-1 into the inverse minor with rows M,...,d and columns {0,...,d}\D, up to a sign. Reverse both orders by r->d-r and transpose. The resulting determinant is
$$\det[\widetilde h_{e_k-(j-1)}]_{j,k=1}^L,$$
again up to a fixed nonzero sign. This is the complementary-minor identity in its elementary triangular form; it follows, for example, by expanding the inverse exterior-power matrix, or from the cofactor formula for minors. It is valid over the polynomial coefficient ring, since the Toeplitz determinant is 1.

In (5), take beta=alpha=(1-N)/2. The parameter of G is (M-N)/2. Its reciprocal is G_{(N-M)/2}(-x,z), exactly by (2). Apply the same evaluation-row basis formula in reverse for L columns. We obtain the exact proportionality, with nonzero constant independent of x,
$$
W_\gamma[P_{d_1}^{(\alpha)},\ldots,P_{d_M}^{(\alpha)}](x)
\ \propto\
W_\gamma[P_{e_1}^{(b)},\ldots,P_{e_L}^{(b)}](-x),
\qquad b=\frac{N-d}{2}>0 .
\tag{6}
$$
The phase phi is the same. For L=0 the right side is 1; D is then the initial consecutive set and the claim is trivial. Formula (6) holds at all our parameters: every step uses unit triangular matrices or invertible fixed row transformations and no possibly vanishing parameter factor. In particular the ordinary Casoratian has the same closed-strip regularity as the virtual one.

We also need the classical limit version of this identity. At phi=pi/2, for monic virtual p_n set
$$
r_n(y)= (2/\sqrt N)^n p_n(\sqrt N\,y/2).
$$
The monic form of (3) gives
$$r_{n+1}=y r_n+n(1-n/N)r_{n-1}.$$
As N->infinity, these converge coefficientwise to the monic pseudo-Hermite polynomials h_n^+(y) with exponential generating function exp(yz+z^2/2). Their derivatives obey (h_n^+)'=n h_{n-1}^+. After dividing columns by d_k!, their ordinary Wronskian is the Toeplitz minor (5) with H(z)=exp(yz+z^2/2), up to a nonzero scalar. The reciprocal is exp(-yz-z^2/2), the generating function of the ordinary monic probabilists' Hermite polynomials at -y (with n! denominators). The same complementary-minor argument yields proportionality to the ordinary Hermite Wronskian for E at -y. Ordinary Hermite eigenfunction Wronskians differ from polynomial Wronskians only by a nonzero common Gaussian power, as follows by elementary row operations on derivatives. Classical Krein–Adler sufficiency says that this latter Wronskian is zero-free on the real axis when the deletion blocks are all even (an initial consecutive block, if present, is exempt). For a statement and proof/reference see D. Gómez-Ullate et al., *Rational extensions of the quantum harmonic oscillator and exceptional Hermite polynomials*, arXiv:1306.5143, J. Phys. A 47 (2014) 015203, Theorem 4.2. We use only this established ordinary DIFFERENTIAL theorem, not any discrete analogue.

## 5. Sufficiency for the full MP parameter domain

Suppose D has alternating parity. By the preceding paragraph the limiting pseudo-Hermite Wronskian has no real zeros. The scaled normalized virtual Casoratian at phi=pi/2 converges, up to nonzero normalizing constants, coefficientwise to that Wronskian: its scaled shifts in y are i(M+1-2j)/sqrt(N). Dividing its evaluation determinant by the Vandermonde of these distinct nodes yields the determinant of Newton divided differences. For polynomials these divided differences depend continuously on the nodes even when they coalesce (use the complete homogeneous polynomial formula for divided differences of monomials). As the nodes tend to zero, rows converge to the corresponding derivative rows divided by their factorials. The degree is always ell and the leading coefficient of the divided-difference determinant is a nonzero falling-factorial Vandermonde in the distinct d_j, independent of N. Thus after normalizing to monic polynomials the roots converge as multisets to the roots of the limiting Wronskian. This follows also from ordinary polynomial root continuity, including multiple roots. If ell=0 the conclusion is immediate.

Because the limiting polynomial has no real root and finitely many roots, all its roots have a positive distance from the real axis. For sufficiently large N the scaled virtual polynomial therefore has no roots in |Im y|<=1/sqrt(N), which corresponds exactly to |Im x|<=1/2. This supplies one zero-free point in the connected parameter domain N>d, 0<phi<pi for each alternating D.

Induct on M. For M=1 boundary exclusion was proved above; for M>1 the prefix D' also has alternating parity, hence by induction it is zero-free on the real axis throughout this domain. Lemma 2 now excludes all boundary roots of Xi_D throughout the domain. Along any continuous compact path in the domain, normalize Xi_D to monic; its coefficients vary continuously and its degree is constant by the leading coefficient calculation. Consequently roots remain uniformly bounded along the path and the number in the open strip can change only by crossing one of its two boundary lines. There are no such crossings. The zero-free point at large N just established implies that count is zero everywhere. Boundary exclusion then gives the full closed-strip conclusion. This completes the sufficiency direction of (1).

## 6. Positive-parameter state-deletion necessity without intermediate regularity

The following lemma is the second key step. It is proved directly because the usual formal factorization does not by itself justify moving contours across intermediate Casoratian poles. We avoid that gap.

**Lemma 3 (necessary ordinary discrete Krein–Adler condition, MP case).** Let b>0, 0<phi<pi, and let E=(e_1<...<e_L) be any distinct nonnegative indices. Suppose the ordinary monic-polynomial Casoratian W_E at parameter b has no roots in the closed strip |Im x|<=1/2. Then for every n not in E,
$$\prod_{e\in E}(n-e)>0.$$
In fact the exact transformed polynomial norms are the ordinary norms times product_(e in E)(2s(n-e)), in the normalization below.

### 6.1. Algebraic factorization and weighted formal adjoints

Use p_n=p_n^(b), the ordinary monic MP eigenbasis. For 0<=k<=L let W_k denote the normalized Casoratian of p_{e_1},...,p_{e_k}, with W_0=1. For f a polynomial or rational function let F^(k) f be the normalized Casoratian of these k seed columns followed by f; F^(0) is identity. Put W=W_L, Q_n=F^(L)p_n. For n in E the latter is zero; otherwise it is nonzero by the leading coefficient formula (which also covers n<max E).

Write f_+=f(x+i/2), f_-=f(x-i/2). The elementary rational operators
$$
F_k f=\frac{i(W_{k,+}f_- -W_{k,-}f_+)}{W_{k-1}},\quad
B_k g=\frac{i}{W_k}\left[
\mathsf A_{b+(k-1)/2} W_{k-1,-}g_+
-\mathsf C_{b+(k-1)/2} W_{k-1,+}g_-
\right]
\tag{7}
$$
satisfy F^(k)=F_k F^(k-1). This is the two-column Desnanot–Jacobi determinant identity on the k+1 consecutive evaluation nodes: if V is the k-1 common-column Casoratian and u,v are appended, then the two-column Casoratian of W[V,u],W[V,v] equals W[V]W[V,u,v], with the displayed i normalization. One can verify the identity by eliminating the common k-1 columns on their k-1 shared rows, reducing both sides to a two-by-two determinant; it is a polynomial identity even where the eliminated minor vanishes. W_k=F^(k-1)p_{e_k}, so this gives precisely (7).

Start with H_0=H_b of (4), and set H_k=F_k B_k+2se_k. Inductively its +i and -i coefficients are
$$
\mathsf A_{b+k/2}\frac{W_{k,-}}{W_{k,+}},\qquad
\mathsf C_{b+k/2}\frac{W_{k,+}}{W_{k,-}},
\tag{8}
$$
respectively. Moreover
$$B_k F_k=H_{k-1}-2se_k,\qquad
F_k H_{k-1}=H_k F_k.$$
To verify this without any regularity assumptions, expand the products of (7). The shifted coefficients of B_kF_k are exactly (8) at k-1, so its difference from H_{k-1} is a multiplication operator. Both B_k F_k and H_{k-1}-2se_k annihilate W_k: the former by (7), the latter by the induction intertwining applied to p_{e_k}. Since W_k is a nonzero polynomial, the multiplication difference is zero as a rational function. Expanding F_kB_k gives (8) at k (use A_u(x+i/2)=A_{u+1/2}(x) and C_u(x-i/2)=C_{u+1/2}(x)). This closes the induction. In particular for F=F^(L) and B=B_1...B_L,
$$
BF=\prod_{e\in E}(H_b-2se),\quad H_L Q_n=2sn Q_n,\quad
BQ_n=S_n p_n,\quad S_n=\prod_{e\in E}2s(n-e).
\tag{9}
$$
All are identities of rational difference operators or rational functions; zeros of intermediate W_k cause no logical problem.

Let the ordinary positive weight be
$$
w_\beta(x)=e^{(2\phi-\pi)x}\Gamma(\beta+ix)\Gamma(\beta-ix),
$$
and define the meromorphic weights
$$w^{[k]}(x)=\frac{w_{b+k/2}(x)}{W_{k,+}(x)W_{k,-}(x)}.$$
At the formal level B_k is exactly the weighted adjoint of F_k between w^[k-1] and w^[k] for the bilinear pairing (no conjugation is needed on real polynomials). For a finite shift term d(x) T_r its formal transpose moves d to d(x-ir), reverses the shift, and takes the corresponding weight ratio. In (7) the gamma identities
$$
w_{u+1/2}(x+i/2)=\mathsf A_u(x)w_u(x),\qquad
w_{u+1/2}(x-i/2)=\mathsf C_u(x)w_u(x)
$$
give exactly the displayed B_k. Consequently the composite B is the weighted formal adjoint of F between w_b and w^[L]. This is a purely meromorphic identity so far; it does not assert that any intermediate contour is legitimate.

We will also need injectivity of B on rational functions. In fact each B_k is injective there. If g is nonzero rational, write its leading Laurent term at infinity as g(x)~g_0 x^m, g_0 nonzero and m an integer (possibly negative). The two products in (7) have the same polynomial power apart from their linear potential coefficient. Their leading difference, including i, is 2s x times the leading coefficients of W_{k-1} and g: indeed A_u-C_u=-2i(sx+uc). Thus
$$
B_k g(x)\sim 2s\,g_0
\frac{\operatorname{lc} W_{k-1}}{\operatorname{lc} W_k}
x^{m+1+\deg W_{k-1}-\deg W_k},
$$
nonzero. This proves injectivity even when the degree change is negative.

### 6.2. Actual orthogonality using only the final closed-strip hypothesis

By the hypothesis on W, the final real-line weight w'=w^[L] is strictly positive, finite, and has exponential tails times a power of x. All polynomial products are integrable. Let u=b+L/2. We claim the nonzero Q_n are mutually orthogonal in w'. Take real Q_m,Q_n and use their eigenvalue identities (9). In the difference of the two eigenpair integrals the multiplication/diagonal term cancels pointwise away from its finite pole set. The remaining shift terms are individually integrable because W(x+/-i/2) is nonzero on the real line. By (8) their weight multipliers are w_u A_u/W_+^2 and w_u C_u/W_-^2.

For the +i shift term, substitute y=x+i/2. The gamma recurrence gives
$$w_u(y-i/2)\mathsf A_u(y-i/2)=w_{u+1/2}(y).$$
Thus the integral becomes the integral on Im y=+1/2 of
$$
\frac{w_{u+1/2}(y)}{W(y)^2}\,Q_m(y-i/2)Q_n(y+i/2).
\tag{10}
$$
For the swapped -i term the same function occurs on Im y=-1/2, since w_u(y+i/2)C_u(y+i/2)=w_{u+1/2}(y). This function is holomorphic throughout the closed strip: W has no roots there, and u+1/2>1/2 puts every gamma pole outside. On vertical segments at real part +/-R it decays exponentially uniformly in the bounded imaginary coordinate by the standard Stirling estimate for Gamma (the exponential rates at the two ends are 2(pi-phi) and 2phi, both positive). Thus the two integrals agree by Cauchy's theorem. The other pair agrees the same way. The eigenvalues 2sn are distinct, proving orthogonality. This argument uses no analytic statement about earlier W_k. Write h'_n=integral w' Q_n^2>0 for n not in E, and h_n=integral w_b p_n^2>0.

### 6.3. A pole-clearing multiplier turns formal adjointness into norm signs

Here it is essential not to move the individual unmodified adjoints across unknown poles of intermediate or final Casoratians outside the central strip. We instead choose a polynomial multiplier.

Expand B in its finitely many shifts as sum_j b_j(x)T_{r_j}, where b_j are rational and |r_j|<=L/2. Choose nonzero polynomial denominators d_j(x) for these coefficients (ignore zero coefficients). Let
$$
D_0(x)=\prod_j d_j(x-i r_j),\qquad
X(x)=W(x+i/2)W(x-i/2)\,D_0(x)D_0^*(x),
\tag{11}
$$
where the star conjugates polynomial coefficients. This is a real polynomial nonnegative on the real axis and positive except at finitely many points. It has two useful properties:

* B(X q) is a polynomial for every polynomial q, since X(x+i r_j) contains d_j(x).
* X w'=w_u D_0 D_0^* is holomorphic on |Im x|<=L/2, since u=b+L/2>L/2.

The composite forward F is a polynomial-coefficient difference operator of shift range |r|<=L/2, by its actual Casoratian definition. For any polynomials p,q, we can therefore justify the full composite formal adjoint identity with X:
$$
\int_{\mathbb R} w' (Fp) X q\,dx
=\int_{\mathbb R} w_b p\,B(Xq)\,dx .
\tag{12}
$$
Indeed expand F as its finite polynomial-coefficient shifts, substitute y=x+ir in each term, and move its contour to the real axis. The integrands after substitution involve Xw' evaluated at y-ir, which is holomorphic throughout the needed shift strip by (11), and polynomial factors. Uniform exponential decay justifies dropping the two vertical segments. The resulting algebraic sum is exactly the composite formal adjoint already proved from (7). This establishes (12) without assuming any unmodified adjoint identity at all.

Fix n not in E and let g=B(XQ_n), a polynomial. For e in E, (12) and Fp_e=0 give
$$\langle p_e,g\rangle_{w_b}=0.$$
Expand g in the ordinary monic orthogonal basis, g=sum_(m not in E) g_m p_m, a finite sum. All deleted coefficients vanish by these equations. Since S_m in (9) is nonzero for m not in E,
$$
q_*=\sum_{m\notin E} \frac{g_m}{S_m}Q_m
$$
is a polynomial with Bq_*=g. Injectivity of B on rational functions implies XQ_n=q_* exactly. Now use final orthogonality from §6.2 and ordinary orthogonality in (12):
$$
0<\int_{\mathbb R}w' X Q_n^2\,dx
=\frac{g_n}{S_n}h'_n
=g_n h_n .
$$
The positivity gives g_n>0; dividing by it gives h'_n=S_n h_n>0. Therefore S_n>0. Since s>0, Lemma 3 follows. This argument in fact recovers the full norm identity without shifting any singular intermediate measure. No completeness of the final polynomials in a Hilbert space, and no spectral self-adjoint extension result, is needed.

## 7. Necessity and a discrete Krein–Adler corollary

Assume the original Xi_D is closed-strip zero-free. If L=0, D is initial consecutive and already alternating. Otherwise (6) gives an ordinary MP Casoratian for E, b=(N-d)/2>0, with precisely the same regularity. Lemma 3 gives product_(e in E)(n-e)>0 at every nonnegative integer n outside E. Since 0 is not in E, every maximal block of consecutive E indices has a nonnegative undeleted integer immediately below it and an undeleted integer immediately above it. The sign of this product changes across that block by (-1)^(block length). Both endpoint signs are positive, so each block length is even. By the reflected-gap characterization in §4, D has alternating parity. This completes the necessity direction and the proof of (1).

**Corollary (ordinary MP discrete Krein–Adler criterion).** For any b>0, 0<phi<pi, an ordinary MP polynomial Casoratian on a finite deletion set E is zero-free in the full closed strip precisely when E is made of an optional initial consecutive block starting at 0, followed by blocks of even length.

For E not containing 0, the necessity is Lemma 3. For sufficiency take d=max E, D=reflected complement of E in 0,...,d, and N=d+2b. This D contains d because 0 is not in E, and d<N. Its gaps are even by hypothesis, so Theorem (1) and (6) give the result. If E contains an initial consecutive block of length r, repeatedly eliminate a first constant polynomial column p_0. Subtract adjacent evaluation rows and expand along that column; by (2) the adjacent differences are (A-B) times P_{n-1}^{(b+1/2)} at the new centered nodes. Thus removing the first index 0, reducing every remaining index by 1, and raising b by 1/2 preserves the Casoratian up to a nonzero scalar. Repeat r times. The remaining set excludes 0 or is empty, reducing to the already proved case. This is the MP case of the discrete regularity criterion for eigenstate deletion; it is equivalent to our original theorem, not a separately counted original conjecture. The broader discrete families are not asserted solved here.

## 8. Exact checks and status

Reproducible script ../sims/mp_parity_exact.py checks:
- python mp_parity_exact.py --max-d 6 --skip-factors: 762 exact polynomial complement identities (6), 198 exact alternating boundary common-root tests, and 66 exact closed-strip root-count tests for smaller degrees; total 1,026. Includes phases with rational sine/cosine, positive and negative cosine, N close to d, and all nonempty subsets with max <=6 for the algebraic identities.
- python mp_parity_exact.py --factors-only: 200 exact rational-function checks of the forward determinant composition and reverse spectral factor identity (9), including deletion sets with intermediate singularity/sign issues. This uses exact Gaussian rational function arithmetic.

The script constructs monic MP polynomials via (3), directly calculates Casoratian determinants, and uses no floating-point tolerance. These checks are supporting evidence; the proof covers all finite sets and parameters without finite-degree or numerical extrapolation.

Source matching: PTEP 2019 §4.3 Conjecture 1 explicitly gives (1) under d_M<2a-1, and (2.5)/(3.31) specify the closed strip. The source §4.5 describes the Hermite limit but does not prove the conjecture. Its §3.2 and Odake's 2020 arXiv:2003.00219 discuss discrete regularity issues and formal Krein–Adler transformations. The proof here does not take the latter as a regularity theorem. The original source PDF text and publisher equation text were accessible; page screenshot retrieval failed. Scoped searches for a later proof of the specific MP parity conjecture found the original paper and related Casoratian/Krein–Adler literature, but not a proof resolving this exact question. The complementary-minor framework and classical Hermite theorem are credited prior ingredients. The new proof obligations addressed are the imaginary-strip boundary induction and the pole-clearing positivity/adjoint argument giving necessity without intermediate regularity.

This is an author-level complete solution candidate awaiting two independent mathematical reviews (including special attention to §6.2–6.3), independent source/priority clearance, and the repository's normal promotion gates. No internally verified count change is authorized by this manuscript alone.
