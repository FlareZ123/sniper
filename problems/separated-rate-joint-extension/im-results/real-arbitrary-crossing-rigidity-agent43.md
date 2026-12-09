# Arbitrary-crossing real rigidity by phase-counted half-pole peeling

Agent43, 4 December 2026, #3821. Author-level companion to [real three-dimensional rigidity](real-three-rigidity-agent43.md), [arbitrary-crossing complex classification](arbitrary-mixture-crossing-cutoff-agent24.md) and [quaternionic arbitrary-crossing classification](arbitrary-crossing-quaternionic-cutoff-agent62.md). Independent review and scoped priority pending. The separated source project is already addressed by the distinct full cutoff criterion; this theorem does not increment the original count.

## Theorem

Let
\[
 L(s)=\prod_{i=1}^{m}\frac{a_i}{a_i+s}\,M(s),\qquad
 M(s)=\int_{(0,\infty)}\frac b{b+s}\,\mu(db),
\]
with arbitrary positive rates \(a_i\), arbitrary repetitions, and an arbitrary probability measure \(\mu\) on \((0,\infty)\), possibly unbounded or accumulating at zero. There is **no separation requirement**. A real lift in size \(d\) means a real symmetric PSD probability law with LT \(\prod_{j=1}^d L(\lambda_j(S))\).

1. If \(D_{\mathbb R}(L)\ge 2m+3\), then \(D_{\mathbb R}(L)=\infty\). Equivalently, every finite cutoff is at most \(2m+2\), uniformly over all crossings. If \(\inf\operatorname{supp}\mu=0\), the cutoff is exactly 1.
2. The following conditions are equivalent:
   * all dimensions admit lifts;
   * size \(2m+3\) admits a lift;
   * \(L(s)^{-2}\) is a polynomial;
   * there exist \(k\in\{2m+1,2m+2\}\) positive rates \(r_1,\ldots,r_k\) (counted with multiplicities) such that
     \[
       L(s)=\prod_{j=1}^k(1+s/r_j)^{-1/2}.
     \]
   In particular the infinite-dimensional laws are exactly the finite real Gaussian-column Gram laws in this family. The polynomial condition is on the **whole** transform, not on \(M^{-2}\).
3. There is a constructive classification of all exceptional mixing measures for a prescribed slow list: take any such \(k\) and rate list \(r_j\). Write
   \[
     C(t)=\frac12\#\{j:r_j<t\}-\#\{i:a_i<t\}.
   \]
   The candidate \(M_*(s)=\prod_i(1+s/a_i)\prod_j(1+s/r_j)^{-1/2}\) is a probability exponential mixture iff \(0\le C(t)\le1\) on every open interval between the distinct rates. Its unique mixing measure has continuous density \(|M_*(-b+i0)|/(\pi b)\) on intervals with \(C(b)=1/2\), zero elsewhere, and an atom of weight \(\operatorname{Res}_{z=-b}M_*(z)/b>0\) at each upward jump of \(C\) by 1. These are all the exceptions, including crossing-induced numerator cancellations.

Consequently, combined with the exact general scalar Jack-coefficient criterion in [real-last-dimension-jack-agent43.md](real-last-dimension-jack-agent43.md), the arbitrary-crossing real cutoff has an exact finite list of candidate dimensions: check the polynomial exception first; otherwise test the at most \(2m+2\) possible dimensions by that necessary-and-sufficient scalar criterion. This does **not** make the countably many inequalities at a given dimension into a finite-time positive decision procedure. The bound \(2m+2\) is sharp as a uniform bound, by the already established separated two-rate examples.

The proof below introduces a phase invariant through successive half-pole removals. It removes the extra dimension in the earlier elementary polynomial-growth bound (which alone gives rigidity at \(2m+4\)) even when the mixing law crosses several stages, and treats fractional edges and numerator cancellations without assuming a finite-support or regular-variation hypothesis.

## 1. Three reusable facts about real lifts

For clarity, we reproduce the needed previous arguments from [Agent33](real-cutoff-dichotomy-agent33.md), exact 66120bc8c4edf8cccef7e6a158bf2d193ef341b5, and [Agent43](real-three-rigidity-agent43.md), exact a166129542307acd9dd68a7aceb45daf116af6fd.

### 1.1 Exponential tails in dimension two

If a nonnegative scalar law \(X\) admits a real lift in size at least 2, its mgf is finite at some positive argument. Indeed, compress to \(W=\begin{pmatrix}A&B\\B&C\end{pmatrix}\). The diagonal entries \(A,C\) are iid with law \(X\), and PSD gives \(|B|\le\sqrt{AC}\). Uniqueness of LT implies orthogonal invariance, hence the diagonals after a 45-degree rotation are again iid \(X\). Both rotated entries are at least \((\sqrt A-\sqrt C)^2/2\). For any fixed \(K>0\) with \(p=\Pr(X\le K)>0\) and \(R>K\),
\[
 p\,\Pr(X\ge R)\le
 \Pr\bigl(X\ge(\sqrt R-\sqrt K)^2/2\bigr)^2 .
\]
Choose \(R_0>K\) with \(\Pr(X\ge R_0)<p\). Iterate \(R_{n+1}=(\sqrt{2R_n}+\sqrt K)^2\); the tail at \(R_n\) is bounded by \(p u^{2^n}\) for \(u<1\), while \(R_n\le K'2^n\). Monotonicity between the \(R_n\) gives an exponential tail. (If some tail vanishes, boundedness suffices.)

If a lift has scalar LT \(F(s)\) with finite mgf abscissa \(c\), the scalar moment domain is \(s>-c\), and a finite value at \(-c\) would allow tilting the entire law by \(e^{c\operatorname{tr}W}/F(-c)^d\). Diagonals of the tilted law are iid with the scalar tilted distribution and the law is invariant, thus the preceding tail bound applies and extends the mgf beyond \(c\), a contradiction. Therefore size \(\ge2\) forces \(c>0\) and \(F(-c+h)\to\infty\) as \(h\downarrow0\) whenever the abscissa is finite. These statements need no original moment assumption. For the input \(L\) with mixing infimum zero the scalar abscissa is zero, since an exponential at any slower rate with positive probability already causes divergence of its positive mgf. Thus that branch has cutoff 1.

### 1.2 Determinant derivative signs

For a lift in dimension \(d\) and any real tilt \(s\) in its scalar moment domain,
\[
 \mathbb E_s\det W[1:j,1:j]=2^{-j}F(s)^2(F(s)^{-2})^{(j)},\qquad 1\le j\le d.
 \tag{1}
\]
To see this, write \(\ell=\log F\). The log LT near a scalar tilt expands as \(\sum_{q\ge1}\ell^{(q)}(s)\operatorname{tr}(T^q)/q!\). A cycle of \(q\) distinct vertices has entry-product expectation \((-1)^q\ell^{(q)}(s)/(2^{q-1}(q-1)!)\), by the \(2q\) oriented walks in the trace term and the factor \(-2\) for each real offdiagonal derivative. For \(q=2\) use the second derivative in the symmetric entry; for \(q=1\) this is the diagonal mean. No proper nonempty subset of the edges of a simple cycle with \(q\ge3\) can be a closed walk using each edge once, so products of smaller log terms do not contribute. Disjoint principal blocks are independent by testing block-diagonal arguments. Expanding the determinant by permutations and grouping their cycles gives the exponential generating function \(\exp[-2(\ell(s+z/2)-\ell(s))]\) through degree \(d\). This proves (1); the PSD principal determinant is nonnegative. Matrix exponential moments locally exist because the iid diagonal law has them and the trace bounds every entry.

Thus for \(Q=F^{-2}\), all derivatives through order \(d\) are nonnegative on the scalar moment interval. For any \(N<d\), derivatives \(Q^{(j)}\), \(j\le N\), have finite right limits at a finite left endpoint (each is nonnegative and nondecreasing). The fundamental theorem of calculus and these bounds extend \(Q\) to \(C^N\) from the right, with Taylor expansion including the endpoint.

### 1.3 Fractional pole peeling

Suppose \(F\) admits a size-\(D\) real lift, has abscissa \(c>0\), and for an integer \(n\), \(1\le n<D\),
\[
 F(-c+h)\sim K h^{-n/2},\qquad h[-(\log F)'(-c+h)]\longrightarrow n/2,\quad K>0 .
 \tag{2}
\]
Then \(\widetilde F(s)=F(s)(1+s/c)^{n/2}\) is itself a scalar probability LT with a real lift in size \(D-n\). No prior positivity of the quotient is assumed.

Here are the details. Put \(p=n/2,\ q=D-n\), \(S_\epsilon=\operatorname{diag}((-c+\epsilon)I_n,0_q)\), and \(D_\epsilon=\operatorname{diag}(\sqrt\epsilon I_n,I_q)\). Tilt the lift by \(e^{-\operatorname{tr}(S_\epsilon W)}/F(-c+\epsilon)^n\) and form \(D_\epsilon W D_\epsilon\). Its scaled leading diagonal means tend to \(p\); the trailing means stay unchanged by diagonal independence. The PSD laws are tight by their uniformly bounded expected trace. For \(T\ge0\), block Schur determinants, (2), and continuity at \(-c\) of \(F(s)(1+s/c)^p\) yield for a weak limit \(V=\begin{pmatrix}A&B\\B^T&C\end{pmatrix}\) the LT
\[
 \prod_{i=1}^q F(\lambda_i(T_{22}))\,
 \det\bigl(I_n+T_{11}-T_{12}(cI_q+T_{22})^{-1}T_{12}^T\bigr)^{-p}.
 \tag{3}
\]
Indeed factor \(F=G_{c,p}\widetilde F\) on the real moment interval; the gamma determinant ratio is exactly the product of \(\det(I_q+T_{22}/c)^{-p}\) and the displayed Schur factor, and the residual ratios at the \(n\) leading eigenvalues approaching \(-c\) tend to 1 after normalization. The remaining eigenvalues converge to those of \(T_{22}\). The transform of \(A\) is the square \(n\)-column real Gaussian Gram at rate 1 (iid entries \(N(0,1/2)\)), so \(A\) is invertible almost surely.

Tilt \(V\) by \(e^{-\operatorname{tr}(T_{22}C)}\) for \(T_{22}>0\). Under that law the pair \((A,B)\) has the distribution \((XX^T,XY^T)\), where \(X\) is that square Gaussian and \(Y\) is independent \(q\times n\) Gaussian with column covariance \((cI_q+T_{22})^{-1}/2\). Gaussian integration gives precisely the Schur factor (3) on the open set of block arguments with \(T>0\); multivariate LT uniqueness there proves equality of laws. The Schur complement \(C-B^TA^{-1}B\ge0\) has LT
\[
 \prod_iF(\lambda_i(T_{22}))\,
 \mathbb E_{\rm tilt}e^{\operatorname{tr}(T_{22}YY^T)}
 =\prod_i F(\lambda_i(T_{22}))\det(I_q+T_{22}/c)^p
 =\prod_i\widetilde F(\lambda_i(T_{22})).
\]
The Gaussian moment is finite since subtracting \(T_{22}\) from its rate matrix leaves \(cI_q>0\). Continuity gives the same on the closed cone.

The new scalar LT really has finite positive value at \(-c\). On \(\Re s>-c\), the formal \(F(s)(1+s/c)^p\) is holomorphic, and agrees with the new scalar LT for \(s>0\). At any \(t>0\), its Taylor series at \(t\) has radius at least \(t+c\); after substituting \(s=t-u\), its coefficients are the nonnegative exponentially tilted scalar moments divided by factorials. Tonelli for that power series proves finiteness of the new scalar LT for \(s>-c\), and equality there. Monotone convergence and (2) give the positive finite value at \(-c\). If its dimension is still at least two, 1.1 proves that its new mgf abscissa is strictly greater than \(c\) (or infinite).

## 2. Phase count at the next singularity

Now suppose the original lift has \(d_0\ge2m+3\). After peeling some positive half-pole counts at distinct rates \(r<c\), let \(k\) be the number of peeled half-shapes including multiplicities. The current residual \(F\) is a scalar LT with a real lift of dimension \(D=d_0-k\), and in the upper half-plane its analytic formula is
\[
 F(z)=M(z)\prod_{i=1}^m(1+z/a_i)^{-1}
                  \prod_{j=1}^{k}(1+z/r_j)^{1/2}. \tag{4}
\]
The half powers are principal. Each \(r_j\) is an earlier mgf abscissa. If \(D\ge2\) and the current abscissa \(c\) is finite, then all earlier \(r_j<c\) by 1.3. Formula (4) is holomorphic and nonzero in the upper half-plane: the mixture is strictly in the lower half-plane there because
\[
 -\operatorname{Im} M(x+iy)=\int \frac{by}{(b+x)^2+y^2}\,\mu(db)>0\quad(y>0).
\]
The integral and its derivatives converge locally uniformly away from the negative axis; for large \(b\) the original integrand is uniformly bounded. Its principal argument is in \((-\pi,0)\). A bounded continuous harmonic argument for \(F\) is therefore
\[
 \Theta(z)=\arg M(z)-\sum_i\arg(z+a_i)+\frac12\sum_j\arg(z+r_j).
 \tag{5}
\]
On the real mgf interval \((-c,\infty)\), the residual LT is positive and analytic. By the identity theorem, (4) agrees with it in the portion of the upper half-plane over that interval. The continuous branch (5), fixed to zero on the positive real axis, thus has boundary value zero at **every** point of this interval; there is no modulo-\(2\pi\) ambiguity (continue the local logarithm along the positive real-valued LT).

Let \(N=\#\{i:a_i<c\}\) and \(p=\#\{i:a_i=c\}\). For real \(x=-c+h\) sufficiently close to \(-c\) on the right, no other original rate or earlier peeled rate lies there. Formula (4) gives a finite nonzero upper boundary value for \(M(x+i0)\), and (5) gives its argument
\[
 \arg M(-c+h+i0)=\pi N-\pi k/2.
\]
It must be in \([-\pi,0]\). Hence the integer
\[
 \alpha=k-2N\in\{0,1,2\}. \tag{6}
\]
This is the phase invariant. In particular it records how many half-shapes have been peeled beyond the original stages already passed, even when crossing makes those original stages cancel against a mixing numerator. No assumption that the preceding removals came from the listed stages is made.

We prove the sharp local **upper growth** bounds
\[
 |M(-c+h+i0)|=
 \begin{cases}
 O(h^{-1})&\alpha=0,\\
 O(h^{-1/2})&\alpha=1,\\
 O(1)&\alpha=2.
 \end{cases} \tag{7}
\]
In states 0 and 2, the boundary values of \(M\) on a right interval are respectively positive real and negative real. Formula (4) provides local analytic continuation of the upper branch across that interval (all finite power factors there are locally analytic and nonzero, and the residual is analytic). Since the boundary values are real, Schwarz reflection gives the original conjugate lower branch. Consequently \(\mu((c-\varepsilon,c))=0\) for some \(\varepsilon>0\). To justify that conclusion directly, integrate the displayed imaginary-part identity over any compact subinterval of the reflected real interval and let \(y\downarrow0\). The left side tends uniformly to zero; for any \(b\) whose negative lies strictly inside the interval the kernel integral tends to \(\pi b\). Fatou and positivity exclude all such mass. An increasing union of compact subintervals proves the asserted gap. We may choose \(0<\varepsilon<c\). Split the integral into \(b\le c-\varepsilon\), a bounded negative contribution for \(h<\varepsilon/2\), and \(b\ge c\), a nonnegative contribution at most \(c/h\) since \(h\le c\). If the sum is negative its absolute value is bounded by the first contribution; if positive it is at most \(c/h\). This proves the first and third bounds.

In state 1 the upper boundary is purely negative imaginary. Reflect by \(\widetilde M(z)=-\overline{M(\bar z)}\) on the lower side of the slit \((-c-\varepsilon,-c]\), keeping \(M\) above. This is holomorphic across the interval \((-c,-c+\varepsilon)\) by the imaginary Schwarz reflection principle. On the local disk slit to the left of \(-c\), \(i\widetilde M\) has positive real part: the original \(M\) has negative imaginary part above, and the reflected branch has the same sign below. Thus \(H(w)=i\widetilde M(-c+w^2)\) is holomorphic with positive real part in a small right half-disk. On \(w>0\) it is positive real. Apply the disk Harnack inequality to a disk centered at a positive \(u\) of radius \(u\) lying in this half-disk. For \(0<w\le u\),
\[
 H(w)\le H(u)\frac{2u-w}{w}.
\]
Putting \(w=\sqrt h\) proves the middle bound. This argument works with singular continuous measures and does not presume a density or an algebraic branch edge.

All factors of (4) other than the original slow poles at \(c\) have bounded nonzero magnitudes near the boundary. Since \(F\) is positive there, (7) yields
\[
 F(-c+h)=O(h^{-q_{\max}/2}),\qquad
 q_{\max}=2p+2-\alpha,\qquad
 k+q_{\max}=2(N+p)+2\le2m+2.
 \tag{8}
\]
If \(q_{\max}=0\), this already contradicts the divergent mgf boundary forced by 1.1 for \(D\ge2\).

## 3. Termination and all-dimensional rigidity

Start with \(k=0\). At any current residual of dimension \(D\ge2\) and finite abscissa, (8) gives \(D=d_0-k\ge q_{\max}+1\). If \(q_{\max}>0\), apply 1.2 to \(Q(h)=F(-c+h)^{-2}\) through order \(q_{\max}+1\). Its right boundary value is zero by 1.1, and its right Taylor expansion through \(q_{\max}\) exists. The lower bound \(Q(h)\ge K_0 h^{q_{\max}}\) from (8) ensures a first nonzero Taylor coefficient at some integer \(n\in[1,q_{\max}]\). It is positive. Taylor expansion of both \(Q\) and \(Q'\) gives
\[
 Q(h)\sim K_1 h^n,\qquad
 h[-(\log F)'(-c+h)]=hQ'(h)/(2Q(h))\to n/2.
\]
Hence (2) holds and 1.3 removes \(n\) half-shapes at rate \(c\). It leaves a real lift of dimension \(d_0-k-n\) for the residual, with finite positive mgf value at \(-c\). The cumulative count remains at most \(2m+2\) by (8). If the remaining dimension is at least two, the next abscissa is strictly larger or infinite; repeat.

If the current abscissa is infinite, the residual scalar LT is entire and positive on the whole real axis. The bounded harmonic argument (5) is then zero on the whole real boundary, so it is zero in the upper half-plane. Here and below we use the elementary bounded harmonic maximum/minimum principle on the upper half-plane, obtained by conformal mapping to a disk and the Poisson formula for bounded harmonic functions; a finite set of exceptional boundary points has zero harmonic measure. A nonconstant holomorphic function cannot take only positive real values, so the residual is constant 1.

The only way the remaining dimension can equal one is \(d_0=2m+3\) and the peeled total \(k=2m+2\). In fact whenever this maximum count is attained, (8) ensures every original \(a_i\) is at most the last removed rate \(c\), as are all \(r_j\). The scalar residual has finite value at \(-c\) by 1.3, and its positive LT is analytic on \((-c,\infty)\). In (5) its boundary argument is therefore zero for \(x>-c\); for \(x<-c\) the rate factors contribute
\[
 -m\pi+(2m+2)\pi/2=\pi
\]
and the remaining \(\arg M\in[-\pi,0]\). Thus the lower and upper limiting boundary arguments are between 0 and \(\pi\) even if the mixture lacks pointwise boundary limits. Bounded harmonic minimum and maximum principles give \(0\le\Theta(z)\le\pi\) throughout the upper half-plane. The analytic function \(F\) therefore has nonnegative imaginary part there. At positive real \(s\), analyticity gives \(F'(s)=\lim_{y\downarrow0}\operatorname{Im}F(s+iy)/y\ge0\). But a scalar probability LT is nonincreasing. It follows that \(F\equiv1\) by \(F(0)=1\). This conclusion uses only the one-dimensional residual and thus does not assume another moment beyond the last abscissa.

The iterative removals strictly increase the cumulative integer count; by (8) at most \(2m+2\) removals are possible (counting half-shapes). The preceding terminal cases therefore force the residual to be 1. Restoring the removed factors proves \(L=\prod_j G_{r_j,1/2}\). Conversely each such factor is the LT of one Gaussian column outer product in every dimension; their independent sum is the lift. The number \(k\) must be \(2m+1\) or \(2m+2\): its upper bound was proved, while \(M(s)\to0\) by dominated convergence at \(+\infty\) and the finite product formula gives \(M(s)\asymp s^{m-k/2}\), requiring \(k>2m\).

This establishes rigidity at \(2m+3\) and the claimed equivalence with the finite Gaussian product. It also implies the polynomial test. Conversely if \(L^{-2}=P\) is a polynomial, \(P(0)=1\), all its roots are negative real: (4) with no removed factors is nonzero and finite off the real axis, and \(L(s)>0\) on the nonnegative real axis. The bound \(M(s)\ge \mu([b_0,b_1])b_0/(s+b_1)\) for any compact rate interval of positive mass gives \(P(s)=O(s^{2m+2})\); \(M(s)\to0\) gives \(\deg P>2m\). Factor \(P=\prod_j(1+s/r_j)\) over its negative roots and take the positive square root on \(s\ge0\). This is precisely the exceptional product.

## 4. Explicit crossed exceptional mixtures

Given lists \(a_i,r_j\) as in the theorem, consider \(M_*\) with principal branches. Its continuous argument in the upper half-plane has boundary values \(-\pi C(t)\) at \(z=-t+i0\) away from the distinct rate points, and zero on the positive real axis. Necessity of \(0\le C\le1\) follows as in (5) since a probability exponential mixture has principal argument in \((-\pi,0)\) above, and the continuous branches agree near the positive real axis. Conversely, that prefix condition and the bounded harmonic principle imply that \(M_*\) has nonpositive imaginary part above and conjugate values below. The only possible net local pole exponents at a rate are 1 or \(1/2\), since a jump of \(C\) is at most 1; negative exponents are zeros. A jump of 1 is necessarily from 0 to 1; the upper and lower branches match meromorphically around the rate, and the simple pole has a positive residue by the positive real value immediately to its right. A jump of \(1/2\) has at most an integrable inverse-square-root singularity. Rates with no net jump have no local branch singularity. Since \(k/2-m>0\), the function tends uniformly to zero on large circles away from the cut, with magnitude \(O(|z|^{m-k/2})\). Cauchy's formula on a contour cut along the negative real ray now gives
\[
 M_*(s)=\sum_{b:\Delta C=1}\frac{R_b}{s+b}
       +\frac1\pi\int_{\{b:C(b)=1/2\}}\frac{|M_*(-b+i0)|}{s+b}\,db,
 \qquad s>0,
\]
where \(R_b=\operatorname{Res}_{z=-b}M_*(z)>0\). For explicit justification of the contour limit, the large circle contribution is \(O(R^{m-k/2})\to0\); small circles around half-branch points vanish as \(O(\sqrt\epsilon)\), around zeros as \(O(\epsilon)\) or faster, and simple poles supply their ordinary residues. On open intervals the upper/lower difference is \(-2i|M_*|\) exactly when \(C=1/2\), and zero otherwise. The integral at infinity converges against \(1/(s+b)\) since \(k/2-m\ge1/2\); there is no support near zero because every listed rate is positive. Divide the residues and the density by \(b\) to obtain the probability mixing measure by evaluation at \(s=0\). Uniqueness follows from uniqueness of the scalar Laplace transform of the exponential mixture density (then uniqueness of the transform of \(b\mu(db)\) after any positive exponential tilt). This proves the exact exceptional parametrization.

For example, take \(m=1,a_1=2\), and \(r_j=1,3/2,3\). Then \(C\) successively takes values \(0,1/2,1,0,1/2\), so
\[
 M_*(s)=\frac{1+s/2}{\sqrt{(1+s)(1+2s/3)(1+s/3)}}
\]
is an exponential mixture supported on \([1,3/2]\cup[3,\infty)\), with no atoms. The complex greedy algorithm cannot swap its rate-2 stage across the unattained mixing infimum 1; the complex and quaternionic cutoffs are both 1 by the earlier arbitrary-crossing theorems. Nevertheless \(L\) is exactly the product of the three indicated real gamma-half factors, hence has all real dimensions. This is an explicit crossing-induced exception not expressible as a pure one/two gamma-half *mixture transform* prior to multiplying by the given stage. It also illustrates why merely applying the complex greedy count as a real cutoff predictor cannot work.

## 5. Scope and review targets

This is an all-dimensional classification and universal sharp finite upper bound for **arbitrary** crossings, not a simple sharp formula for the finite dimensions. The exact countable Jack test already holds for any scalar LT and now has a uniformly bounded dimension range in this class. For separated rates the earlier sharp two-consecutive-value theorem remains stronger. The proof does not require the independent A24/A62 greedy theorems except to interpret the example in the other fields. Key points for independent review: the continuous (not modulo \(2\pi\)) phase at every successive mgf boundary; the no-mass reflection argument for states 0 and 2; Harnack after imaginary reflection for state 1; half-pole peeling with no a priori quotient LT; and the terminal one-dimensional bounded harmonic argument. No numerical experiment or Lean formalization is used or needed for this analytic proof. Novelty against the wider literature is not yet established. No new original problem or verified count is asserted.
