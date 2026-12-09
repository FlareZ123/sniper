# Common-rank mixed Maclaurin, sharp exponent, and all-rank linear stability

Agent 5, 2026-12-04, issue #3108. Author-level analytic companion following [mixed Newton threshold and first-rank stability](mixed-newton-threshold-and-stability-agent5.md). Independent review and external priority pending; no new numbered original count.

## 1. Mixed Maclaurin using a rank cover (common-independent rank for two factors)

Let \(s\) vector families \(v_{\ell,i}\), \(\ell=1,\ldots,s,\ i\in E=[m]\), have Gram matrices \(G_\ell\) and exponents \(\alpha_\ell>0\). Define
\[
W_j=\sum_{|S|=j}\prod_{\ell=1}^s\det G_\ell[S]^{\alpha_\ell},\quad
h=\max\{|S|:\det G_\ell[S]>0\text{ for every }\ell\}.
\]
For a partition \(E=E_1\sqcup\cdots\sqcup E_s\) (empty parts allowed), let
\[
H=\sum_{\ell=1}^s \operatorname{rank}G_\ell[E_\ell],
\qquad \theta=\min(1,\alpha_1,\ldots,\alpha_s).
\]
Every common independent set has size at most \(H\), so \(h\le H\le m\). Let \(H_*\) be the minimum over partitions.

**Theorem.** For \(2\le k\le h\), the rank-cover normalized root means satisfy
\[
\left(\frac{W_k}{N_k}\right)^{1/k}
\le \left(\frac{W_{k-1}}{N_{k-1}}\right)^{1/(k-1)},\qquad
N_j=\binom mj^{1-\theta}\binom Hj^\theta.
\]
In particular one may take \(H=H_*\). For two factors, the matroid intersection min-max theorem gives
\[
H_*=\min_{A\subseteq E}\{\operatorname{rank}G_1[A]+\operatorname{rank}G_2[E\setminus A]\}=h.
\]
Thus, for two Gram families of arbitrary powers at least one (both \(\alpha_\ell\ge1\)), the exact common-independent rank \(h\), rather than either individual rank, gives the Maclaurin normalization. For smaller powers the geometric cardinality/common-rank interpolation holds with exponent \(\min(\alpha_1,\alpha_2)\). The theorem also gives a rank-cover strengthening for any number of factors, including where their Newton inequalities fail. It does not assert \(H_*=h\) for three or more matroids.

**Proof.** Use the ordered Gibbs law on common independent \(k\)-sets, of mass proportional to the mixed powered determinant. For position \(j\), let \(A_j\) be the conditional entropy of the next label plus the sum over factors of \(\alpha_\ell\) times the expected log squared Gram–Schmidt residual length in factor \(\ell\). By the Gram determinant product and entropy chain rules,
\[
\log W_k=\sum_{j=1}^k A_j-\log(k!),\qquad
\log W_{k-1}\ge\sum_{j=1}^{k-1}A_j-\log((k-1)!),
\]
with equality in the latter precisely when the deletion shadow is the \((k-1)\)-Gibbs law. This is the same variational identity used in the [rank-sensitive Maclaurin theorem](rank-sensitive-maclaurin-agent10.md).

Fix a positive-probability ordered prefix with set \(T\), \(|T|=j-1\). The next pair is exchangeable, common marginal \(q\) on the remaining labels. For each \(q\)-positive label \(a\), let \(u_{\ell,a}\) be its normalized residual in factor \(\ell\) after orthogonal projection off the prefix span. Define \(c_{\ell,ab}=1-|\langle u_{\ell,a},u_{\ell,b}\rangle|^2\), and \(K_{ab}=\prod_\ell c_{\ell,ab}\). The conditional contribution to \(A_j-A_{j+1}\) equals the pair mutual information minus the conditional mean of \(\sum_\ell\alpha_\ell\log c_{\ell,ab}\). Relative entropy to the tilted product law gives the lower bound
\[
-\log\sum_{ab}q_aq_b\prod_\ell c_{\ell,ab}^{\alpha_\ell}.
\]
The tilted normalizer is positive since the sampled next pair is independent in every factor; all logarithms on its support are finite.

Write \(p_\ell=\sum_{a\in E_\ell\setminus T}q_a\) and \(R_\ell=\operatorname{rank}G_\ell[E_\ell]-|E_\ell\cap T|\). Because the selected part of \(E_\ell\) is independent in factor \(\ell\), the residual span of that part's remaining vectors in factor \(\ell\) has dimension at most \(R_\ell\). If \(R_\ell=0\) then \(p_\ell=0\), since a \(q\)-positive label must have nonzero residual in every factor. For \(p_\ell>0\), normalize \(q\) on that part and use the Hilbert–Schmidt trace inequality on its residual frame operator, of trace 1 and rank at most \(R_\ell\). Since \(K_{ab}\le c_{\ell,ab}\) within that part,
\[
\sum_{a,b\in E_\ell}q_aq_b K_{ab}\le p_\ell^2(1-1/R_\ell).
\]
Cross-part contributions are bounded by \(p_\ell p_{\ell'}\). Consequently Cauchy–Schwarz gives
\[
\sum_{ab}q_aq_b K_{ab}
\le 1-\sum_{\ell:R_\ell>0}p_\ell^2/R_\ell
\le 1-\frac1{\sum_\ell R_\ell}
=1-\frac1{H-j+1}.
\]
Also \(\prod_\ell c_{\ell,ab}^{\alpha_\ell}\le K_{ab}^\theta\mathbf1_{a\ne b}^{1-\theta}\), with the indicator factor omitted when \(\theta=1\). By Hölder and the cardinality bound \(\sum_a q_a^2\ge1/(m-j+1)\), the tilted normalizer is at most
\[
(1-1/(m-j+1))^{1-\theta}(1-1/(H-j+1))^\theta .
\]
This implies that
\[
B_j=A_j-(1-\theta)\log(m-j+1)-\theta\log(H-j+1)
\]
is nonincreasing along the positions. The chain rule above becomes \(\log(W_k/N_k)=\sum_{j\le k}B_j\), with the analogous lower bound for \(\log(W_{k-1}/N_{k-1})\). Comparison of consecutive arithmetic means proves the theorem. If a level is zero, all larger levels are zero by heredity; comparisons with a positive lower level and zero upper level are immediate.

The matroid min-max input is the standard Edmonds intersection theorem, e.g. Oxley, *Matroid Theory*, Corollary 11.3.16. The determinant support in each factor is precisely the independent sets of its representable matroid. There is no assumption of a common basis spanning both factors.

### Sharp interpolation exponent

For any fixed exponents the universal \(\theta\) is optimal, in the sense that increasing it while retaining the same binomial normalization fails. If \(\theta<1\), choose the factor attaining \(\alpha_\ell=\theta\) to be the \(m\)-vertex regular simplex of rank \(m-1\), and every other factor the orthonormal \(m\)-basis. All subsets through size \(m-1\) have positive determinant in the simplex and \(H_*=h=m-1\) (all other factors have full rank). Its equal principal minors satisfy
\[
d_j=\left(\frac m{m-1}\right)^j\frac{\binom{m-1}j}{\binom mj}.
\]
Then \(W_j/N_j=(m/(m-1))^{j\theta}\), giving equality. If the exponent is increased to \(\theta'>\theta\), the additional factor \((\binom mj/\binom{m-1}j)^{\theta'-\theta}\) has strictly increasing \(j\)th roots, because the factors \((m-i)/(m-1-i)\) strictly increase with \(i\). This contradicts Maclaurin already at \(k=2\), \(m\ge3\).

If \(\theta=1\), take one factor consisting of \(r<m\) orthogonal parallel classes, with equal summed \(\alpha_\ell\)-powered squared lengths per class, and all other factors identity. The mixed coefficients are \(W_j=\binom rj c^j\), \(H_*=h=r\), and the same binomial argument shows failure for every \(\theta'>1\). Thus the exponent cannot be increased in a theorem uniform over dimensions and rank configurations. The bound can of course be strengthened in special configurations, including the individual-rank exponents already proved by Agent10.

## 2. Equality for two factors with both determinant exponents strictly above one

Suppose \(s=2,\ \alpha_1,\alpha_2>1\), and \(2\le k\le h\). Delete labels that are loops in either factor (zero vectors), since they contribute zero to every nonempty level. Equality in the common-rank normalized positive root comparison at any one such \(k\) holds **if and only if** the remaining labels admit exactly \(h\) nonempty classes with the following properties:
1. every pair of labels from different classes has orthogonal vectors in both factors;
2. in each class, all vectors are parallel in at least one of the two factors (the factor may depend on the class);
3. the summed product singleton weights \(b_i=\prod_{\ell=1}^2\|v_{\ell,i}\|^{2\alpha_\ell}\) are the same in all classes.

In that case all common-rank root comparisons are equalities. This describes the joint equality family even when the two individual Gram ranks differ or exceed \(h\).

To prove necessity, first note that any common nonloop label belongs to some common independent set of size at least \(h-1\): start from a maximum common independent set \(B\), add the label, and in each factor if necessary remove one element of \(B\) to restore independence while retaining the added nonzero vector. Removing the union of the at most two elements leaves at least \(h-1\) labels. Thus if \(k\le h-1\) every common nonloop label has positive first-label marginal \(q\) under the \(k\)-Gibbs law. If \(k=h\) and such a label belongs to no common \(h\)-set, it nevertheless has positive marginal in the \((h-1)\)-Gibbs law. The shadow of the \(h\)-law omits it, contradicting equality in the entropy variational comparison. So all common nonloops have \(q_i>0\) under equality.

Choose a minimizing rank partition \(E_1,E_2\), for which \(H=h\). Equality of the consecutive means entails equality of all conditional deficits, in particular the empty-prefix angular estimate. Because \(\alpha_\ell>1\), equality in the within-part estimate \(\prod_t c_{t,ab}^{\alpha_t}\le c_{\ell,ab}^{\alpha_\ell}\le c_{\ell,ab}\) implies \(c_{\ell,ab}\in\{0,1\}\) for every \(q\)-positive pair within \(E_\ell\). If \(c_{\ell,ab}=1\), all the other factors also have \(c_{t,ab}=1\). Thus within that part the assigned factor's directions split into orthogonal parallel classes, and different classes have pairwise orthogonal directions in both factors. Equality of the cross-part bound forces all cross-part pairs orthogonal in both factors. Equality of the trace bound on each part and of the mass Cauchy–Schwarz bound forces the number of classes there to be \(R_\ell=\operatorname{rank}G_\ell[E_\ell]\), unless \(R_\ell=0\) in which case there are none. Indeed \(p_\ell=R_\ell/H\); a lower actual span dimension would give a strict trace bound for positive \(p_\ell\). The total number of classes is exactly \(h\).

For every tuple choosing at most one label per class, vectors are pairwise orthogonal in both factors, so the mixed powered determinant is exactly the product of singleton weights. Choosing two in a class gives a zero determinant in its assigned factor. Therefore \(W_j=e_j(C_1,\ldots,C_h)\), where \(C_a\) are the class sums of \(b_i\). Scalar Maclaurin equality forces all \(C_a\) equal. Conversely the three stated conditions give these same elementary symmetric sums with balanced weights, hence equality throughout. The strict exponent assumption is essential to this proof; at exponent 1 tight nonorthogonal frames can occur, so no such rigidity claim is made at the boundary.

## 3. Linear stability for single-factor rank-normalized Maclaurin at every rank

Let a single finite Gram family have actual rank \(r\ge2\); ignore zero vectors. Fix a finite upper bound \(A>1\) and any exponent \(1<\alpha\le A\). As in the preceding stability note, put
\[
w_i=\frac{\|v_i\|^{2\alpha}}{\sum_j\|v_j\|^{2\alpha}},\quad u_i=v_i/\|v_i\|,\quad
Z_j=\sum_{|S|=j}\left(\prod_{i\in S}w_i\right)\det(\langle u_i,u_{i'}\rangle)_{i,i'\in S}^{\alpha},
\quad L_j=\left(Z_j/\binom rj\right)^{1/j}.
\]
Thus \(Z_1=1\), \(L_1=1/r\); the root gap does not depend on this common normalization of powered lengths. For \(2\le k\le r\), set \(g=\log L_{k-1}-\log L_k\ge0\), \(\tau=\min(\alpha-1,1)\).

**Theorem.** There is an explicit \(C_{r,k,A}<\infty\), independent of the number of generators and of the individual positive weights, such that some orthonormal basis \(e_1,\ldots,e_r\) and nonempty class assignment \(a(i)\) satisfy
\[
\underbrace{\sum_i w_i(1-|\langle u_i,e_{a(i)}\rangle|^2)}_{E}
+\underbrace{\sum_{a=1}^r\left(\sum_{i:a(i)=a}w_i-1/r\right)^2}_{Q}
\le C_{r,k,A}\,g/\tau.
\]
This is a linear stability estimate to the exact equality family at **every consecutive rank-Maclaurin comparison**, including \(\alpha>2\), where interior Newton does not universally hold. It is not a claim that the isolated Newton quotient at an arbitrary interior rank alone controls this distance. The first-interior Newton stability is proved separately in the [preceding note](mixed-newton-threshold-and-stability-agent5.md).

### Step 1: the Gibbs marginal is nearly a balanced orthogonal class measure

Let \(q\) be the first-label marginal of the ordered \(k\)-Gibbs law. Use the same entropy/residual quantities \(B_j=A_j-\log(r-j+1)\) as in section 1 for the single factor. They are nonincreasing. The chain rule and variational shadow comparison show
\[
g\ge\frac{\sum_{j<k}(B_j-B_k)}{k(k-1)}
\ge\frac{B_1-B_2}{k(k-1)} .
\]
At the empty prefix, the tilted product estimate yields \(B_1-B_2\ge\log((1-1/r)/M_q)\), where
\(M_q=\sum_{ij}q_i q_j (1-|\langle u_i,u_j\rangle|^2)^\alpha\).
Therefore the first-rank angular deficit for \(q\) satisfies
\[
\varepsilon_q=(1-1/r)-M_q\le k(k-1)g.
\]
Indeed \(1-e^{-x}\le x\). From the exact trace identity in the preceding first-rank stability theorem,
\(\|\sum_i q_i u_i u_i^*-I/r\|_F^2\le\varepsilon_q\).
In particular if \(g\le[4r^2 k(k-1)]^{-1}\), this frame operator has least eigenvalue at least \(1/(2r)\). Applying that stability theorem with weights \(q\) gives a basis and classes of positive \(q\)-mass with angular loss \(E_q\le C_r k(k-1)g/\tau\). Every nonzero vector belongs to an independent \(k\)-set by linear basis extension, so \(q_i>0\) for every remaining label.

### Step 2: uniform transfer from \(q\)-weights to the original \(w\)-weights

This step prevents a nearly extremal Gibbs law from concealing a large amount of original weight on seldom-selected labels. For weights \(p_i\) summing to one and a unit direction \(u\), define
\[
I(p;u)=\sum_{|S|=k-1}\left(\prod_{i\in S}p_i\right)
\det\operatorname{Gram}(u,(u_i)_{i\in S})^\alpha.
\]
Equivalently this is the expected powered determinant on \(u\) and \(k-1\) iid \(p\)-directions divided by \((k-1)!\); repeated labels automatically have determinant zero. From the least-eigenvalue bound for the \(q\)-frame operator, its projection to \(u^\perp\) has all \(r-1\) eigenvalues at least \(1/(2r)\). The ordinary determinant expectation for \(k-1\) independent draws in this projection is \((k-1)!\) times the corresponding elementary symmetric function (Cauchy–Binet, or determinant expansion). Jensen for \(\alpha>1\) thus gives the uniform bound
\[
I(q;u)\ \ge\ c:=\frac{[(k-1)!\binom{r-1}{k-1}(2r)^{-(k-1)}]^A}{(k-1)!}>0
\]
for every unit \(u\) in the span. The base inside the brackets is at most 1, so the exponent \(A\) is a valid uniform lower bound for \(\alpha\le A\).

The exact marginal formula is \(q_i=w_i I(w;u_i)/(k Z_k)\). Since projection onto \(u_i^\perp\) cannot increase any wedge volume, \(I(w;u_i)\le Z_{k-1}\), giving
\(w_i\ge a q_i,\ a=k Z_k/Z_{k-1}\).
All summands in \(I\) are nonnegative and homogeneous of degree \(k-1\) in the weights, so \(I(w;u_i)\ge a^{k-1}I(q;u_i)\). Hence
\[
q_i\ge b w_i,\qquad b=c k^{k-2} Z_k^{k-2}/Z_{k-1}^{k-1}.
\]
Write \(n_j=\binom rj,\ L=L_k\). Using \(Z_k=n_k L^k,\ Z_{k-1}=n_{k-1}L^{k-1}e^{(k-1)g}\), the bound becomes
\[
b=b_0 L^{-1}e^{-(k-1)^2g},\qquad
b_0=c k^{k-2} n_k^{k-2}/n_{k-1}^{k-1}.
\]
Summing \(q_i\ge b w_i\) shows \(b\le1\), hence \(L\ge b_0 e^{-(k-1)^2g}\). Also \(L\le1/r\) by the rank-Maclaurin chain. Thus for \(g\le1\) we have
\[
L\ge L_*:=b_0e^{-(k-1)^2},\qquad
q_i\ge b_*w_i,\quad b_*=\min(1,rL_*)>0.
\]
Using the classes from step 1 now gives
\[
E\le E_q/b_*\le C_1\eta,\qquad
\eta=g/\tau,\quad C_1=C_r k(k-1)/b_*.
\]
Every class has positive \(w\)-mass since it has positive \(q\)-mass.

### Step 3: determinant replacement has error linear in the angular loss

Let \(p_a=\sum_{i:a(i)=a}w_i\), and replace each direction by its assigned axis, adjusting phases/signs to minimize its Euclidean distance. For a tuple of \(j\) unit directions, write \(\delta_i=1-|\langle u_i,e_{a(i)}\rangle|^2\). If two assigned axes coincide, the tuple Gram determinant is at most the two-vector Gram determinant for this pair (perform Gram–Schmidt on that pair first), hence at most \(2(\delta_i+\delta_{i'})\) by the triangle inequality for the projective metric. The ideal determinant is zero. If all assigned axes are distinct, the ideal determinant is 1, and each off-diagonal correlation satisfies
\[
|\langle u_i,u_{i'}\rangle|^2\le4(\delta_i+\delta_{i'})
\]
by subtracting their phase-aligned orthogonal axes and using the squared Euclidean distance bound \(2\delta_i\). In the permutation expansion of the determinant, every nonidentity term contains at least two off-diagonal factors. Bound the other factors by 1, the product of those two by the mean of their squared magnitudes, and use that any index occurs at most twice among their endpoints. The total difference from 1 is at most \(4(j!-1)\sum_i\delta_i\). Since for \(d\in[0,1]\), \(1-d^\alpha\le\alpha(1-d)\) and \(d^\alpha\le d\), the powered determinant difference in either case is bounded by \(4 A j!\sum_i\delta_i\). This estimate also applies to repeated sampled labels (where both the actual and ideal determinants vanish).

Averaging iid \(w\)-tuples and dividing by \(j!\) now yields
\[
|Z_j-e_j(p_1,\ldots,p_r)|\le4 A j E .
\]
The important point is linear, not square-root, error because distinct assigned axes eliminate all first-order off-diagonal determinant terms.

### Step 4: scalar root-Maclaurin stability, with a self-contained constant

For positive scalar weights \(p_1,\ldots,p_r\), summing to one, put
\(g'=\frac1{k-1}\log(e_{k-1}(p)/n_{k-1})-\frac1k\log(e_k(p)/n_k)\).
Let \(P\) be the product-weighted Gibbs \(k\)-subset law, \(P^-\) its deletion shadow, and \(P_{k-1}\) the product-weighted \((k-1)\)-law. Uniformly order \(P\) and use entropy deficits \(d_j=\log(r-j+1)-H(I_j\mid I_{<j})\), nondecreasing by the same mutual information argument as in the original proof. Exchangeability makes the expected log singleton weight the same at each position. The chain rule and exact variational identity therefore give
\[
g'=\frac{\sum_{j<k}(d_k-d_j)}{k(k-1)}
+\frac{D(P^-\|P_{k-1})}{k-1}.
\]
In particular \(d_k-d_1\le k(k-1)g'\). If \(q'\) denotes the first-label marginal, the off-diagonal mutual information lower bound gives
\[
d_2-d_1\ge\log\frac{1-1/r}{1-\sum_a(q'_a)^2},
\qquad \sum_a(q'_a-1/r)^2\le k(k-1)g'.
\]
Since \(D(q'\|U_1)\le r\sum_a(q'_a-1/r)^2\) by \(\log x\le x-1\), we have \(d_k\le(r+1)k(k-1)g'\) and \(D(P\|U_k)\le k^2(k-1)(r+1)g'\). Deletion contracts KL, so Pinsker and the triangle inequality imply
\[
\|P_{k-1}-U_{k-1}\|_1\le C'\sqrt{g'},\quad
C'=\sqrt{2(k-1)}+\sqrt{2k^2(k-1)(r+1)} .
\]
If \(C'\sqrt{g'}\le1/(2n_{k-1})\), every \((k-1)\)-subset has Gibbs probability at least \(1/(2n_{k-1})\). For any distinct \(a,b\), choose a \((k-2)\)-subset \(T\) avoiding both (possible for \(k\le r\)). The Gibbs probability ratio for \(T+a\) and \(T+b\) equals \(p_a/p_b\); since their probability difference is at most the displayed \(\ell_1\) error and \(p_b\le1\), this gives \(|p_a-p_b|\le2 n_{k-1} C'\sqrt{g'}\). Using \(Q=(2r)^{-1}\sum_{a,b}(p_a-p_b)^2\) gives \(Q\le2r n_{k-1}^2(C')^2g'\). For larger \(g'\) use \(Q\le1\). In all cases a scalar stability constant is
\[
Q\le C_{\mathrm{sc}}g',\qquad C_{\mathrm{sc}}=4r n_{k-1}^2(C')^2 .
\]
This handles \(k=r\) as well, even though its \(k\)-Gibbs law is deterministic.

### Step 5: combine the bounds

For \(\eta=g/\tau\) at most
\[
\eta_0=\min\left\{1,\ [4r^2 k(k-1)]^{-1},\
\min_{j=k-1,k}\frac{n_j L_*^j}{8A j C_1}\right\},
\]
all previous smallness conditions apply, and \(|Z_j-e_j(p)|\le Z_j/2\) for \(j=k-1,k\) because \(Z_j\ge n_j L_*^j\). Hence
\[
|g'-g|\le C_2 E,\quad
C_2=8 A\sum_{j=k-1,k}\frac1{n_j L_*^j}
\]
by \(|\log x-\log y|\le2|x-y|/x\) when \(|x-y|\le x/2\). Thus \(E+Q\le[C_1+C_{\mathrm{sc}}(1+C_2C_1)]\eta\). For \(\eta>\eta_0\), choose any basis and put distinct independent labels one per class, so \(E+Q\le2\). One explicit constant for the theorem is
\[
C_{r,k,A}=\max\{2/\eta_0,\ C_1+C_{\mathrm{sc}}(1+C_2 C_1)\}.
\]
The constants are large but finite and completely independent of generator count; no compactness or unspecified stability exponent is invoked. As in the first-rank note, rescaling weights within each class to sum to \(1/r\) and aligning phases gives a squared distance in the powered-length metric at most \(\max(4,2r)(E+Q)\).

## 4. A stable-polynomial endpoint for mixed Newton

For two factors at exactly \(\alpha_1=\alpha_2=1\), the binary generating polynomial normalized by the **actual common rank** \(h\) is real stable, not just Lorentzian. This follows directly by combining the stable polynomial
\[
P_G(x,z)=\det(x I_{r_G}+V\operatorname{diag}(z)V^*)
\]
with \(Q_K(y,w)=\det(\operatorname{diag}(w)+yK)\). Both are stable because the imaginary part of the corresponding matrix is positive definite when all variables have positive imaginary parts (and the coefficients are real). Their complementary directional contraction, then real specialization of the paired variables to zero, gives \(\sum_j W_j x^{r_G-j}y^j\). Divide out the factor \(x^{r_G-h}\), which preserves stability since \(x\) never vanishes in the upper half-plane. The resulting homogeneous degree-\(h\) polynomial is stable; its one-variable specialization has all real negative roots because its coefficients are nonnegative and constant coefficient positive. Therefore \(W_j/\binom hj\) is log-concave. This is an elementary mixed determinant endpoint; related mixed-determinant stability is prior, and no novelty is asserted for stability closure itself. It does not prove common-rank Newton for general fractional exponents.

## 5. Deterministic rank-normalized threshold witnesses

The earlier ordinary threshold proof needs a large random-basis construction to obtain arbitrarily bad **ordinary cardinality-normalized** quotients for every excluded exponent. For the stronger rank-normalized inequality alone there are substantially smaller deterministic examples.

### One Gram factor, every \(\alpha>2\)

Use the \(r\) orthonormal basis vectors of powered singleton weight 1 and one additional direction \(u=r^{-1/2}\sum_{i=1}^r e_i\) of powered singleton weight \(T>0\). For \(j\le r\) all terms containing the extra vector have squared angular volume \((r-j+1)/r\), so
\[
Z_j/\binom rj=1+T h_j,\qquad
h_j=\frac{j(r-j+1)^{\alpha-1}}{r^\alpha}.
\]
Take \(k=r-1\) and put \(a=\alpha-1>1\). The coefficient of \(T\) in the normalized Newton gap is
\[
2h_{r-1}-h_{r-2}-h_r
=r^{-\alpha}\big[r(2^{a+1}-3^a-1)+2(3^a-2^a)\big].
\]
Since \(3^a+1>2^{a+1}\) by strict convexity, this coefficient is negative whenever
\[
r>\frac{2(3^a-2^a)}{3^a+1-2^{a+1}}.
\]
Choose an integer \(r\ge3\) satisfying this explicit bound, then any sufficiently small positive \(T\) makes the full gap (a quadratic in \(T\)) negative. More explicitly if \(g_0<0\) is the linear coefficient and \(q_0=h_{r-1}^2-h_{r-2}h_r>0\) the quadratic coefficient, choose \(T=-g_0/(2q_0)\); if \(q_0\le0\) choose any \(T>0\). This is a direct deterministic rank-threshold witness of size \(r+1\), with \(r=O(1/(\alpha-2))\) as \(\alpha\downarrow2\).

### Two Gram factors, any \(\alpha>1\), any \(\beta>0\)

Again use \(r\) basis labels and one extra. In the first factor take the extra direction \(u=(r-1)^{-1/2}\sum_{i=2}^r e_i\) of powered singleton weight \(T\); in the second factor take it parallel and equal to \(e_1\). The second determinant excludes exactly sets containing both label 1 and the extra, independently of \(\beta\). The first determinant on any remaining \(j\)-set with the extra has squared angular volume \((r-j)/(r-1)\). Both ranks and the common rank are \(r\). Thus
\[
W_j/\binom rj=1+T h_j,\qquad
h_j=\frac jr\left(\frac{r-j}{r-1}\right)^\alpha .
\]
At \(k=r-1\), \(h_r=0\), and the coefficient of \(T\) in the Newton gap is
\[
\frac{2(r-1)-2^\alpha(r-2)}{r(r-1)^\alpha}<0
\]
when \(r>(2^{\alpha+1}-2)/(2^\alpha-2)\). Choose such an integer \(r\ge3\); any sufficiently small \(T>0\), e.g. minus the displayed linear coefficient divided by \(2h_{r-1}^2\), gives a strict violation. This supplies a deterministic rank-normalized witness for the whole excluded two-factor power range, even when the other exponent is arbitrarily close to zero. The ordinary-cardinality failure and infimum-zero result remain the stronger asymptotic masked-Haar theorem in the preceding note.

### All factors, first and last ordinary Newton comparisons always hold

For any number of Gram factors and positive exponents, write \(a(S)=\prod_\ell d_{G_\ell}(S)^{\alpha_\ell}\), so \(W_j=\sum_{|S|=j}a(S)\). Hadamard gives \(a(\{i,j\})\le a(\{i\})a(\{j\})\), hence \(W_1^2\ge 2m W_2/(m-1)\) by scalar Cauchy–Schwarz. This is ordinary normalized Newton at \(k=1\).

At \(k=m-1\), if \(a(E)=0\) the inequality is immediate. Otherwise all factors are PD; Jacobi and the two-by-two Hadamard bound on each inverse give
\[
a(E)\,a(E-\{i,j\})\le a(E-\{i\})a(E-\{j\}).
\]
Summing and applying scalar Cauchy–Schwarz to the \(m\) positive deletion weights gives \(W_{m-1}^2\ge [2m/(m-1)] W_{m-2} W_m\), exactly the last ordinary normalized Newton comparison. Consequently no ordinary violation is possible on fewer than four labels, regardless of powers or number of factors. The weighted four-label three-factor construction in the preceding note is size-minimal.

## 6. Related prior art and precise novelty

Adam Schweitzer, [*A note on the ultra log-concavity of matroid intersection*, arXiv:2608.23262](https://arxiv.org/abs/2608.23262), 24 August 2026, Corollary 1, proves ULC of unweighted common independent-set counts of two arbitrary matroids; Example 1 gives three partition matroids with common independent sets consisting of all subsets of three leaves and isolated singletons. This is the prior unweighted form of the three-factor obstruction. Its normalized Newton quotient tends to zero as the number of isolated labels grows. Realizing those partition matroids by unit parallel-class Gram vectors makes the counterexample valid for every positive determinant exponent; positive-definite perturbation preserves arbitrary strict violations. The four-label example in the preceding note is the weighted, minimum-ground-set compression of this known obstruction, not discovery of the underlying three-matroid phenomenon.

Schweitzer's more general theorem concerns sums of two \(M^\natural\)-concave functions. Log principal determinants are not generally \(M^\natural\)-concave: take three unit directions \(e_1,e_2,(e_1+e_2)/\sqrt2\); with \(S=\{1,2\},T=\{3\},i=1\), the original product of determinants is 1, while transfer and swap alternatives both give \(1/2\). Thus the mixed fractional determinant region and its masked-Haar necessity do not follow simply by citing that theorem. The common-rank root estimate above uses Edmonds's classical rank formula but adds a geometric entropy/rank-cover refinement. The all-rank quantitative stability, explicit rank witnesses, and precise mixed equality result require independent mathematical review and scoped external priority assessment. No new numbered original count is asserted.
