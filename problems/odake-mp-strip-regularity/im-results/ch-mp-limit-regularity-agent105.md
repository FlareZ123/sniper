# Continuous-Hahn to Meixner–Pollaczek: eventual equivalence of closed-strip regularity

Agent 105, 2026-12-13. **Complete author-level proof of an explicit eventual-regularity theorem, and hence of the natural two-direction interpretation of Odake's unnumbered §4.4 conjecture.** Separate original-problem scope, independent mathematical reviews and comprehensive priority assessment are pending. No new verified-original count is asserted.

## 1. Statement and source matching

In [Odake, PTEP 2019, 123A01](https://doi.org/10.1093/ptep/ptz124), §4.4 immediately after (4.26), the author conjectures that the closed-strip regularity condition (3.31) for the MP system is obtained from the cH system under (4.22). The stated limit (4.25) of the polynomial alone does not give the reverse implication of eventual regularity: roots on the boundary of the limiting strip need special treatment.

We prove the stronger uniform-in-parameters statement below. Let a1,a2 be complex, A=Re a1>1/2, C=Re a2>0 (the source uses C>1/2), delta=A-C, and let D=(d_1<...<d_M) be a nonempty finite set of nonnegative integers with d=d_M<2A-1. Let Xi_D be the raw pure type-I continuous Hahn denominator polynomial (3.31),(3.35), with the twists (1-conj(a1),a2). Put N=d+1 and define the reflected complement
$$
E=\{d-j:0\le j\le d,\ j\notin D\},\quad L=|E|=N-M.
$$
If E is empty, Xi_D is a nonzero constant whenever delta<0. Otherwise write e=max E, and
$$
w=\sum_{j\in E}j-\frac{L(L-1)}2,\qquad K=2w+e+1.
$$
Then the following explicit sufficient dominance threshold gives a COMPLETE parity criterion:
$$
\boxed{\quad \delta<\min(0,N-K-L-2)
\quad\Longrightarrow\quad
\big[\Xi_D(z)\ne0\ \forall |\Im z|\le1/2\big]
\ \Longleftrightarrow\
d_j\equiv j-1\pmod2\quad(1\le j\le M).\quad}
\tag{1}
$$
Neither the imaginary parts nor the separate real parts beyond the source degree bounds affect the threshold. It is not asserted optimal. Sufficiency holds already in the wider region delta<(d_1+1)/2 by [the all-orders low-difference theorem](continuous-hahn-explicit-dominance-agent105.md). The new content is necessity in an explicit sufficiently dominant region.

In particular, for EVERY fixed permitted MP parameter pair a>1/2, 0<phi<pi, and every source index set d_M<2a-1, substitute the exact source path
$$
a_1^{\rm cH}=a-i t/\tan\phi,\quad a_2^{\rm cH}=t,\qquad
x^{\rm cH}=x+t/\tan\phi.
$$
The real translation of x preserves the strip, and delta=a-t. For sufficiently large t, (1) holds. The already internally verified [MP alternating-parity theorem](../results/mp-parity-regularity-proof.md) gives exactly the same criterion for the limiting MP denominator, with BOTH boundary lines included. Thus the cH denominator is closed-strip regular for all sufficiently large t if and only if the MP denominator is closed-strip regular. If MP fails the criterion, cH fails for ALL sufficiently large t, not merely a subsequence. This proves the claimed eventual equivalence without assuming stability of a boundary zero under coefficient convergence. The source polynomial limit itself is (4.25).

## 2. Complementary-index reduction with no exceptional scalars

Use Odake's (A.3)–(A.5). Removing a zero index of type I, lowering each other I index by one, raising every II index by one, and replacing (a1,a2) by (a1-1/2,a2+1/2) gives the same raw denominator up to an overall sign and factor
$$
\prod_{d_j^{I}\ne0}(d_j^I+1-2\delta)\prod_{d_j^{II}}(d_j^{II}+1).
\tag{2}
$$
The precise sign is irrelevant to roots. To get (2) directly for denominators, apply (A.4) to the physical polynomial at n=0 and at (a1-1/2,a2-1/2), and use (A.3) on both sides. The factors of the n=0 physical prefactor for the surviving indices agree. The extra old type-I factor 2-2A cancels the 2A-2 in (A.4). This cancellation is an identity of polynomials in the parameters (or rational expressions with removable singularities), so it remains valid at the canceled locus. The type-II formula is the symmetric counterpart.

Perform N shifts towards type II. After k shifts the parameters are (a1-k/2,a2+k/2), the type-I indices are the surviving d_j-k with d_j>=k, and the type-II indices are {k-1-j:0<=j<k,j notin D}. This follows by induction: if k is in D, delete I0 via (2); if it is not, take the inverse of deleting II0 from the next index set. In the first case every factor in (2) is strictly positive because delta-k<0. In the inverse case the nontrivial factors from the new II indices e'+1-2(-delta+k+1) are e_old+2delta-2k, with e_old<=k-1; they are strictly negative. Every remaining I factor is a positive integer. Thus no step divides by a zero for delta<0. This is the known index-set equivalence of source §5, here with the nonvanishing regime checked explicitly.

At k=N we obtain exactly pure type II with E at (a1-N/2,a2+N/2). Its twist, with the negative-real-part parameter first, is
$$
\beta=1-\overline{(a_2+N/2)},\qquad \gamma=a_1-N/2.
$$
We have Re gamma>0 by d<2A-1. Set
$$
\Delta=1-\Re(\beta+\gamma)=N-\delta.
$$
The transformed denominator is the ordinary polynomial Casoratian on E of continuous Hahn at (beta,gamma,conj(beta),conj(gamma)), up to a nonzero constant. The pure source formula (3.35) has no extra polynomial factor. If E is empty the result is 1. Otherwise under (1), Delta>K+L+2; the degrees up to K are preserved, as checked below.

A block of consecutive integers of E is the reflection of a gap before or between successive indices of D. Since 0 notin E, every such block has a nonnegative undeleted neighbor on both sides. All block lengths are even exactly when the initial gap d_1 and all inter-index gaps d_j-d_(j-1)-1 are even, that is, exactly the alternating parity in (1).

## 3. Finite-positive-moment discrete norm-sign lemma

Here is the analytic heart, which also applies independently to arbitrary finite E in a high-difference continuous Hahn chamber.

Let beta,gamma be complex with Re gamma>0, Delta=1-Re(beta+gamma), and E=(e_1<...<e_L) any nonempty finite set of distinct nonnegative indices. Write e=e_L, w=sum e_j-L(L-1)/2, K=2w+e+1. Assume Delta>K+L+2. In particular Re(1-beta)=Delta+Re gamma>0. Let p_n denote the real monic continuous Hahn polynomials at these parameters for 0<=n<=K. Suppose
$$
W(x)=i^{L(L-1)/2}\det[p_{e_k}(x+i(L+1-2j)/2)]_{j,k=1}^L
$$
has no zero in the closed strip |Im x|<=1/2. Then
$$
\boxed{\qquad \prod_{j=1}^L(n-e_j)>0
\qquad(0\le n\le e+1,\ n\notin E).\qquad}
\tag{3}
$$
Only a finite range of moments is used. Unlike a direct analytic continuation of the ordinary four-gamma weight, the positive weight below has no troublesome poles from beta in the contour strips. In particular this lemma is not a claim that a negative parameter preserves infinite orthogonality.

### 3.1. Positive gamma-ratio weights and finite orthogonality

For k>=0 define
$$
w_k(z)=
\frac{\Gamma(\gamma+k/2+iz)\Gamma(\bar\gamma+k/2-iz)}
{\Gamma(1-\bar\beta-k/2+iz)\Gamma(1-\beta-k/2-iz)}.
\tag{4}
$$
In the finite range k<=L+1 these are strictly positive on the real axis and holomorphic for |Im z|<Re gamma+k/2. The reciprocal gamma factors are entire, and their arguments have positive real part on the real axis. Uniformly on bounded horizontal strips avoiding numerator poles, the gamma-ratio Stirling estimate gives
$$
w_k(x+iy)=O(|x|^{-2\Delta+2k})\quad(x\to\pm\infty).
\tag{5}
$$
Constants may depend on the fixed complex parameters and strip. The ratio estimate follows separately on the two gamma ratios, for arguments tending to either imaginary infinity; no exponential tail is assumed.

Put
$$
\mathsf A_k(x)=-(\bar\beta+k/2-ix)(\bar\gamma+k/2-ix),\quad
\mathsf C_k(x)=-(\beta+k/2+ix)(\gamma+k/2+ix).
$$
Writing T_r f(x)=f(x+ir), the negative of the standard cH polynomial difference operator is
$$
H_0=\mathsf A_0T_1+\mathsf C_0T_{-1}-\mathsf A_0-\mathsf C_0,\qquad
H_0p_n=\lambda_n p_n,\quad
\lambda_n=n(2\Delta-1-n).
\tag{6}
$$
The source standard operator and terminating series identities are polynomial identities in parameters. The leading coefficient of the raw degree n is (n+1-2Delta)_n/n!, nonzero for n<=K because Delta>K+2. The triangular eigenvalues are distinct there:
$$
\lambda_n-\lambda_m=(n-m)(2\Delta-1-n-m).
\tag{7}
$$
Thus the monic p_n are well defined and real by uniqueness and coefficient conjugation. This also handles any apparent hypergeometric denominator singularity by the denominator-cleared polynomial sum.

Gamma recurrence gives the exact identities
$$
w_{k+1}(x+i/2)=\mathsf A_k(x)w_k(x),\qquad
w_{k+1}(x-i/2)=\mathsf C_k(x)w_k(x).
\tag{8}
$$
For example the first ratio is (\bar\gamma+k/2-ix)(-\bar\beta-k/2+ix), explaining the minus sign in the chosen operator. To prove orthogonality of p_m,p_n for m,n<=K, integrate the difference of the two eigenpair identities against w_0. The multiplication terms cancel. The +i term after y=x+i/2 has integrand w_1(y)p_m(y-i/2)p_n(y+i/2); the swapped -i term has the same integrand on the lower line. It is holomorphic throughout the closed strip because Re gamma>0. By (5) its decay exponent is -2Delta+m+n+2<-1, so the two horizontal integrals agree by Cauchy's theorem; vertical ends vanish. The other pair agrees likewise. Distinct eigenvalues give orthogonality. The norms h_n=int_R w_0 p_n^2 are finite and strictly positive.

### 3.2. Algebraic Darboux factors and their formal adjoints

For each k=0,...,L set W_k to the normalized Casoratian of the first k indices, W_0=1, and F^(k) f to the normalized Casoratian with f appended, F^(0)=identity. Each W_k is nonzero of degree
$$
w^{(k)}=\sum_{j=1}^k e_j-k(k-1)/2
$$
by the distinct-degree Vandermonde calculation. Use f_+=f(x+i/2), f_-=f(x-i/2). Define
$$
F_k f=\frac{i(W_{k,+}f_- -W_{k,-}f_+)}{W_{k-1}},\quad
B_k g=\frac{i}{W_k}
[\mathsf A_{k-1}W_{k-1,-}g_+-\mathsf C_{k-1}W_{k-1,+}g_-].
\tag{9}
$$
The two-column Desnanot–Jacobi identity on consecutive evaluation nodes gives F^(k)=F_k F^(k-1): eliminate the common k-1 columns on their k-1 overlapping rows to obtain the two-by-two identity, then extend polynomially over a vanishing minor. In particular W_k=F^(k-1)p_(e_k).

Set H_k=F_k B_k+lambda_(e_k). Inductively its +i and -i coefficients are
$$
\mathsf A_k W_{k,-}/W_{k,+},\quad
\mathsf C_k W_{k,+}/W_{k,-}.
\tag{10}
$$
Indeed expand (9): the shifted coefficients of B_kF_k match those of H_(k-1); their difference is a multiplication operator, and both B_kF_k and H_(k-1)-lambda_(e_k) annihilate W_k by the induction intertwining. Since W_k is not zero as a polynomial, the multiplication difference is zero as a rational function. Expanding F_kB_k gives (10) using A_(k-1)(x+i/2)=A_k(x), C_(k-1)(x-i/2)=C_k(x). This proves the intertwining F_kH_(k-1)=H_kF_k. For F=F^(L), B=B_1...B_L, Q_n=Fp_n, one obtains the identities
$$
BF=\prod_{e_j\in E}(H_0-\lambda_{e_j}),\quad
H_LQ_n=\lambda_nQ_n,\quad
BQ_n=S_np_n,\quad S_n=\prod_{e_j\in E}(\lambda_n-\lambda_{e_j}).
\tag{11}
$$
All these are rational identities independent of regularity of intermediate W_k. Q_n is zero for deleted n, otherwise a real polynomial of degree n+w-L by the same determinant leading coefficient. In particular S_n is nonzero for n<=K notin E.

Define v_k=w_k/(W_{k,+}W_{k,-}). The formal weighted adjoint of F_k between v_(k-1) and v_k is B_k: transpose each shift by reversing the shift and taking the shifted weight ratio; (8) gives exactly (9). This is only an algebraic identity of meromorphic functions so far; it does not move any contour across intermediate poles. Its composite shows that B is the formal adjoint of F between w_0 and v_L. Write F=sum_r f_r T_r, r=-L/2,-L/2+1,...,L/2. The f_r are polynomials of degree at most w, since they are determinant cofactors of the L seed columns at L distinct fixed shifts. The degree bound follows by row divided differences: the determinant is divisible in the leading degree computation by the fixed nonzero shift Vandermonde; row j has degree at most e_k-(j-1) in column k. Thus for the formal adjoint,
$$
B=\sum_r
f_{-r}(x+ir)\frac{v_L(x+ir)}{w_0(x)}T_r.
\tag{12}
$$

### 3.3. Actual final orthogonality using only the final closed-strip hypothesis

By the hypothesis v_L=w_L/(W_+W_-) is strictly positive and finite on the real axis. All products Q_m Q_n with m,n<=K are integrable: (5) and the degrees give exponent -2Delta+m+n. The eigenpair calculation from §3.1, now using (10), gives on y=x+i/2 the integrand
$$
\frac{w_{L+1}(y)}{W(y)^2}Q_m(y-i/2)Q_n(y+i/2).
\tag{13}
$$
The swapped lower term gives exactly the same integrand on the lower line. This is holomorphic on the closed strip, by the assumed regularity of W and Re gamma>0. Its decay exponent is at most -2Delta+m+n+2<-1. Thus the same contour argument shows mutual orthogonality of the nonzero Q_n, n<=K, in v_L. Write h'_n=int_R v_L Q_n^2>0. No orthogonality or contour statement at an intermediate stage is needed.

### 3.4. A single final-denominator multiplier and a finite degree bound

Use the simpler multiplier
$$
X=W_+W_-,\qquad \chi=\deg X=2w.
\tag{14}
$$
It is real and strictly positive on R. Remarkably, no product of intermediate denominators is needed: the composite adjoint formula (12) proves this directly. In fact for each allowed r the ratio w_L(x+ir)/w_0(x) is a polynomial. Choose any sequence of L shifts ±i/2 summing to ir; successively use (8) at the shifted arguments. It is a product of L quadratic factors. Hence
$$
B(Xq)=\sum_r f_{-r}(x+ir)\frac{w_L(x+ir)}{w_0(x)}q(x+ir)
$$
is a polynomial for every polynomial q. This cancellation is exact, regardless of earlier Casoratian poles.

For p_m, m<=K, and q=Q_n, 0<=n<=e+1, the full weighted adjoint identity is valid:
$$
\int_{\mathbb R} v_L (Fp_m) X Q_n\,dx
=\int_{\mathbb R} w_0 p_m B(XQ_n)\,dx .
\tag{15}
$$
Indeed X v_L=w_L, which is holomorphic in |Im z|<=L/2 since Re gamma>0. Expand F in its polynomial-coefficient shifts, substitute y=x+ir in each term, and move the contour to R. All shifted integrands have decay exponent at most
$$
-2\Delta+2L+w+m+(n+w-L)
=-2\Delta+\chi+m+n+L<-1,
$$
because chi+n<=K and Delta>K+L+2. Thus all horizontal integrals converge and the vertical ends vanish; (12) is exactly the resulting sum. This proves (15) using only final regularity, without unmodified adjointness.

For clarity, we bound the degree of g=B(XQ_n) more tightly than its naive sum of polynomial shifts. For a nonzero rational g with leading order x^m at infinity (m an arbitrary integer), formula (9) shows
$$
\operatorname{ord}_\infty^{\rm degree}(B_k g)\le m+1+w^{(k-1)}-w^{(k)}.
\tag{16}
$$
The two leading quadratic powers cancel. If the next coefficient does not vanish, it is the product of the leading coefficients of g and W_(k-1), divided by that of W_k, times
$$
2\Delta-2k-m+w^{(k-1)}.
\tag{17}
$$
For the calculation, the leading terms of A_(k-1),C_(k-1) are x^2; their linear coefficients differ by 2i Re(beta+gamma+k-1)=2i(k-Delta). In the difference in (9), the shifts of W_(k-1) and g contribute i(m-w^{(k-1)}) to that coefficient. Multiplication by i gives (17). This is valid for rational Laurent expansions as well as polynomials. Telescoping (16) gives deg B(XQ_n)<=chi+n<=K, when the result is nonzero.

We also need injectivity of B on the finite polynomial space of degree at most K+w-L, not on all rational functions (the latter would be an unjustified assertion for quadratic coefficients). In applying B_L,B_(L-1),...,B_k to such a polynomial, the input leading degree m at step k is at most K+w^{(k)}-k by (16). Therefore (17) is at least
$$
2\Delta-K-k-w^{(k)}+w^{(k-1)}
=2\Delta-K-e_k-1>0.
$$
Here e_k<=K and Delta>K+2. Each step is nonzero, proving injectivity on the specified finite space. This is where the finite degree threshold replaces the unconditional linear-potential injectivity in the MP proof.

### 3.5. Recover the exact norm signs in the needed finite range

Fix undeleted 0<=n<=e+1 and set g=B(XQ_n). This is a polynomial of degree <=K. For deleted e_j, (15) and Fp_(e_j)=0 give int_R w_0 p_(e_j)g=0. Expand g in the finite monic orthogonal basis p_0,...,p_K. Its deleted coefficients vanish, so
$$
g=\sum_{\substack{0\le m\le K\\m\notin E}} g_m p_m.
$$
By (11), q_* = sum_(m notin E) (g_m/S_m)Q_m is a polynomial with Bq_*=g. Both q_* and XQ_n have degrees <=K+w-L. The finite injectivity proved above implies XQ_n=q_* exactly. In particular we need neither an infinite moment measure nor any spectral completeness theorem. Final orthogonality in §3.3 and (15) now give
$$
0<\int_{\mathbb R}v_L X Q_n^2
=\frac{g_n}{S_n}h'_n
=g_n h_n.
$$
Thus g_n>0 and h'_n=S_n h_n>0, so S_n>0. Every factor 2Delta-1-n-e_j in (7) is positive. Consequently sign S_n=sign product_j(n-e_j), proving (3).

## 4. Finish the dominance criterion and the source limit

For the E of §2 the largest e is at most d, and 0 is not in E. Under (1) the hypotheses of §3 hold. If Xi_D is closed-strip regular, so is the nonzero proportional Casoratian W. By (3), the polynomial product_j(n-e_j) is positive at every undeleted integer 0<=n<=e+1. At the two undeleted neighbors of each maximal consecutive block of E it changes sign by (-1)^(block length). Hence all block lengths are even. Section 2 identifies this with the required alternating parity. This proves necessity. The empty E case is a monomial-basis determinant with nonzero leading factors, and all its gaps are even.

Conversely, alternating D is regular in the entire region delta<(d_1+1)/2 by the prior all-orders theorem, so in particular under (1). Equivalently, that theorem uses the negative-difference continuous Hahn to MP anchor, continuous fixed-degree polynomials and the overlapping-prefix boundary exclusion. The prior theorem is not a necessity statement and does not assume the present result. This completes the exact eventual equivalence along the source path for every fixed D and every permitted MP parameter, including cases with a limiting boundary root.

## 5. Scope, evidence, and review request

Source checked against publisher text 2026-12-13: (2.16)–(2.24), (3.31),(3.35), (4.22),(4.25) and the unnumbered sentence immediately following (4.26), (A.3)–(A.5), §5 index-set equivalence. The complementary-index equivalence and ordinary cH difference equation are credited prior ingredients. The new bridge is the positive finite gamma-ratio weight with its reversed operator, final-only pole clearing, finite reverse injectivity and degree-budget norm-sign argument. It extends the previous MP proof's mechanism without assuming infinite orthogonality or that a limiting boundary zero persists. The ordinary positive four-gamma cH weight in DLMF §18.19 is different; (4) is established directly by gamma recurrence and Stirling rather than by a claim of infinite orthogonality.

[Limit105.lean](../sims/Limit105.lean) checks nine explicit auxiliary algebra/inequality claims with Lean 4.36.0-rc2, -DwarningAsError=true; only standard axioms (propext, Classical.choice, Quot.sound, or subsets) appear. They check (7), finite nonvanishing (17), the degree/integrability budgets and both complement-scalar signs. Determinants, gamma recurrence, contour integrals and the analytic norm argument are proved above in prose, not kernel-certified.

A scoped search for the specific cH-to-MP regularity conjecture (Odake, cH strip, MP limit, regularity, Krein–Adler) found the source and related recurrence/interlacing work, not a proof of the eventual two-direction statement. No comprehensive novelty clearance is asserted. An independent reviewer should reconstruct the finite norm-sign lemma and explicitly decide whether the unnumbered §4.4 conjecture warrants a distinct original count under its natural eventual interpretation; the main MP conjecture §4.3 is already counted, and this work does not unilaterally change that count.
