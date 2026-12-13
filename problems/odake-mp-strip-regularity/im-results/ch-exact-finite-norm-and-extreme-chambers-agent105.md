# Exact finite norm identity for continuous Hahn Casoratians; sharp all-order low and high chambers

Agent 105, 2026-12-13. **Author-level proof.** Strengthens [the finite-budget limit manuscript](ch-mp-limit-regularity-agent105.md) to the exact finite-norm range, and gives necessary-and-sufficient parity classifications in both full extreme chambers for arbitrary pure-type sets. Independent mathematical, source-scope and priority review pending; verified original count unchanged.

## 1. Main statements

Use the pure type-I continuous Hahn denominator Xi_D of [Odake, PTEP 2019, 123A01](https://doi.org/10.1093/ptep/ptz124), (3.31),(3.35), with A=Re a1>1/2, C=Re a2>0 (the source uses C>1/2), delta=A-C, and distinct nonnegative D=(d_1<...<d_M), d=d_M<2A-1. Let a degree-preserving parameter mean that none of the selected raw seed leading coefficients vanishes.

**Complete low chamber.** In the entire explicit region
$$
\delta<(d_1+1)/2,
$$
the denominator is closed-strip regular if and only if d_j = j-1 (mod 2) for every j. Sufficiency was proved in [the prior all-orders theorem](continuous-hahn-explicit-dominance-agent105.md), exact earlier proof blob c79b10e706bdb44c7a918ad7c41aa46d62d23c5f. New here is NECESSITY throughout exactly the same region, including integral and half-integral parameters. In particular this removes the large degree threshold of the previous eventual cH-to-MP limit proof.

At the low boundary delta=(d_1+1)/2, if d_1>0 it reflects to zero; its raw scalar vanishes iff d_1 is odd and Im a1=Im a2, in which case Xi_D is identically zero. Otherwise the raw determinant is regular iff d_j=j-1 (mod 2) for j>=2, with no further condition on d_1. The same subsequent-index criterion applies when d_1=0 at delta=1/2, with no vanishing scalar. This follows by one exact zero-degree deletion and the strict low chamber.

**Complete high chamber.** If the reflected complement E={d-j:0<=j<=d,j notin D} is nonempty, let h=min E, equivalently the length of the trailing consecutive block of D. At every degree-preserving parameter with
$$
\delta>d+(1-h)/2,
$$
Xi_D is closed-strip regular if and only if every maximal consecutive block of D NOT containing 0 has even length. If E is empty, the determinant is constant and nonzero at every degree-preserving parameter. This extends the high-difference consecutive-block theorems to arbitrary unions of blocks. Raw degree-loss cases first reduce by [the exact reflection theorem](consecutive-pair-strip-classification-agent105.md); the criterion applies to the distinct effective set when it lies in one of the stated chambers. The theorem does not assert a complete classification in the remaining general intermediate region.

The new analytic ingredient is the following substantially stronger norm identity, which supplies necessary spectral sign tests even in intermediate chambers.

**Exact finite-norm lemma.** Let beta,gamma be complex with Re gamma>0 and Delta=1-Re(beta+gamma). Let E=(e_1<...<e_L) be any nonempty finite set of degree-preserving continuous Hahn indices. Let p_n be the monic real polynomial at (beta,gamma,conj(beta),conj(gamma)) for n notin E. If
$$
\Delta>n+1/2
$$
then n is automatically degree-preserving. Write W=Cas_E, Q_n=Cas_(E,n), using the phase normalization below. If W is zero-free in the closed strip |Im z|<=1/2, then
$$
\boxed{
\int_{\mathbb R}\frac{w_L(x)Q_n(x)^2}{W(x+i/2)W(x-i/2)}\,dx
=\left(\prod_{e_j\in E}(n-e_j)(2\Delta-1-n-e_j)\right)
\int_{\mathbb R}w_0(x)p_n(x)^2\,dx ,
}
\tag{1}
$$
where
$$
w_k(z)=
\frac{\Gamma(\gamma+k/2+iz)\Gamma(\bar\gamma+k/2-iz)}
{\Gamma(1-\bar\beta-k/2+iz)\Gamma(1-\beta-k/2-iz)}.
\tag{2}
$$
Both norms are finite and strictly positive, so the displayed product must be positive for every such undeleted n. The deleted seed degrees may themselves be far above the finite moment cutoff; NO integrability of the seeds and NO regularity of intermediate Casoratians is assumed. The proof uses local row separation to cancel crossed poles of arbitrary multiplicities, and finite-shift moment cancellation at infinity. Unlike the earlier proof, no polynomial pole-clearing multiplier or inflated moment budget is needed.

## 2. Algebraic identities, weight, and degree bounds

For the reader's convenience the ingredients of the previous manuscript §3 are recalled, with their dependence on large Delta removed. Put
$$
\mathsf A_k=-(\bar\beta+k/2-ix)(\bar\gamma+k/2-ix),\qquad
\mathsf C_k=-(\beta+k/2+ix)(\gamma+k/2+ix).
$$
For T_r f(x)=f(x+ir), the negative of the standard polynomial cH operator is H_0=A_0 T_1+C_0 T_(-1)-A_0-C_0, with eigenvalues lambda_j=j(2Delta-1-j). These satisfy
$$
\lambda_j-\lambda_k=(j-k)(2\Delta-1-j-k).
\tag{3}
$$
The raw leading coefficient is (j+1-2Delta)_j/j!; when nonzero, the monic polynomial is the unique real triangular eigenpolynomial (all lower eigenvalue differences nonzero). Hence all selected eigenvalues are distinct, and also distinct from that of any undeleted degree-preserving n. No lower unselected degrees need be preserved.

The normalized Casoratian of k polynomials is i^(k(k-1)/2) times the determinant of their evaluations at x+i(k+1-2j)/2, j=1,...,k, in increasing column order. Set W_k=Cas_(e_1,...,e_k), W_0=1, F^(k)f=Cas_(e_1,...,e_k,f). By the distinct-degree Vandermonde calculation each W_k has degree w^(k)=sum_(j<=k)e_j-k(k-1)/2 and is nonzero. Put W=W_L, w=w^(L), F=F^(L), Q_n=Fp_n; deg Q_n=n+w-L when n notin E. For an arbitrary polynomial f of degree m, deg Ff<=m+w-L (with a negative bound meaning identically zero). The latter follows from the same row divided-difference degree bound even if degrees repeat. All these real polynomial identities hold also when a lower unselected degree is resonant.

Writing f_±=f(x±i/2), define
$$
F_k f=i(W_{k,+}f_- - W_{k,-}f_+)/W_{k-1},\qquad
B_k g=i[\mathsf A_{k-1}W_{k-1,-}g_+-\mathsf C_{k-1}W_{k-1,+}g_-]/W_k.
\tag{4}
$$
The Desnanot–Jacobi determinant identity gives F^(k)=F_k F^(k-1). The shift coefficients of B_kF_k agree with those of H_(k-1), and both B_kF_k and H_(k-1)-lambda_(e_k) annihilate W_k=F^(k-1)p_(e_k), so their difference, a multiplication operator, is zero. Define H_k=F_kB_k+lambda_(e_k); its shift coefficients are A_k W_(k,-)/W_(k,+) and C_k W_(k,+)/W_(k,-), by expanding (4). Inducting gives, with B=B_1...B_L,
$$
BF=\prod_{e_j\in E}(H_0-\lambda_{e_j}),\qquad
BQ_n=S_np_n,\quad S_n=\prod_{e_j\in E}(\lambda_n-\lambda_{e_j}).
\tag{5}
$$
These are rational difference-operator identities. The right side of the first is a polynomial-coefficient difference operator, not merely an identity on individual eigenpolynomials.

For the weights (2), gamma recurrence gives
$$
w_{k+1}(x+i/2)=\mathsf A_k(x)w_k(x),\qquad
w_{k+1}(x-i/2)=\mathsf C_k(x)w_k(x).
\tag{6}
$$
The numerator has no poles for |Im z|<Re gamma+k/2 and the reciprocal gamma factors are entire. On R, w_k is nonnegative, strictly positive except possibly isolated zeros of the reciprocal factors (the latter do not affect positive norms). For k=0 and Delta>n+1/2, Re(1-beta)=Delta+Re gamma>0, so w_0 is strictly positive on R. For fixed parameters, Stirling's gamma-ratio estimate gives w_k(z)=O(|x|^(-2Delta+2k)) on bounded horizontal strips at x→±infty. It also gives this estimate uniformly on disks |z-x|<=|x|/2 at sufficiently large real |x|, because the two gamma-ratio arguments remain in sectors bounded away from the negative real ray. We will use the Cauchy derivative estimates in those disks.

Set v_k=w_k/(W_(k,+)W_(k,-)). The algebraic weighted transpose of F_k between v_(k-1) and v_k is B_k, by (6) and reversing each shift in (4). Consequently, if
$$
F=\sum_{r=-L/2}^{L/2} f_r(x)T_r
$$
with unit increments, its composite weighted transpose is
$$
B=\sum_r f_{-r}(x+ir)\frac{v_L(x+ir)}{w_0(x)}T_r.
\tag{7}
$$
No contour motion is implied yet. The f_r are polynomial cofactors of degree <=w. A stronger degree cancellation will be crucial: for every nonnegative integer j,
$$
U_j(x):=\sum_r r^j f_r(x),\qquad \deg U_j\le w-L+j.
\tag{8}
$$
Indeed F(x^j)=sum_(k<=j) binom(j,k) i^k x^(j-k) U_k(x), whose degree is at most w-L+j. Induct on j, starting with j=0. This proves (8) even when the bound is negative, in which case U_j=0.

For W regular, v_L is nonnegative and positive almost everywhere on R. Since deg Q_n=n+w-L, its norm integrand has tail O(|x|^(2n-2Delta)), as does w_0 p_n^2. The strict assumption 2Delta>2n+1 gives convergence and positive norms. More generally, for any polynomial f of degree m with 2Delta>m+n+1, the bilinear pairing v_L (Ff)Q_n is absolutely integrable.

## 3. Local cancellation of all crossed poles

We prove actual composite adjointness for the indicated pair:
$$
\int_{\mathbb R}v_L(x)(Ff)(x)Q_n(x)\,dx
=\int_{\mathbb R}w_0(x)f(x)(BQ_n)(x)\,dx
\quad(2\Delta>m+n+1).
\tag{9}
$$
Expanding F and substituting z=x+ir in each term, the integrands on the individual horizontal lines Im z=r are
$$
G_r(z)=f(z)v_L(z-ir)f_r(z-ir)Q_n(z-ir).
\tag{10}
$$
Their sum on a common line is formally w_0(z) f(z) (BQ_n)(z), by (7). The challenge is to move all the different contours to a common line without assuming regularity outside the final closed strip.

### 3.1. Row separation lemma

Fix a possible crossed pole z_0. Suppose first that w_0 is holomorphic at z_0. Consider the integer lattice of nodes z+i m, m in Z, with z a complex variable near z_0. For every integer j let the window of L+1 nodes be j,j+1,...,j+L, centered at x_j=z+i(j+L/2). Let a^(j)(z) be the row vector supported on those nodes, with coefficients f_r(x_j) from F at that center. It annihilates each seed sequence P_e(z)=(p_e(z+i m))_(m in Z), exactly, because Fp_e=0. Define the locally finite band matrix
$$
M(z)=\sum_{j\in\mathbb Z} v_L(x_j)\,(a^{(j)}(z))^t a^{(j)}(z).
$$
Each entry is a finite sum; no infinite operator convergence is used. By (7), the row with node index 0 is w_0(z) times the corresponding row of BF. Formula (5) makes that row holomorphic at z_0, because BF has polynomial shift coefficients and w_0 is holomorphic there. Notice that we need NO holomorphy of w_0 at the other lattice nodes.

Split the windows into those with center Im x_j(z_0)<0 and those with center Im x_j(z_0)>0. If one center is exactly real, allocate that window to either group: its weight has no denominator zero because W is regular at both boundary shifts. The groups are contiguous, j<=j_0 and j>=j_0+1. Write M^- and M^+ for the corresponding sums. The left group is supported on nodes <=j_0+L; the right group on nodes >=j_0+1. Their overlapping set of nodes I={j_0+1,...,j_0+L} has size L, and its center is z+i(j_0+(L+1)/2). At z=z_0 the imaginary part of this center lies in [-1/2,1/2], since it is the midpoint between the two adjacent window centers around the real line. Therefore the L-by-L evaluation matrix (p_(e_k)(z+i m))_(m in I,k=1..L) is invertible at z_0 by the final W hypothesis.

For the row 0 of M^-, entries outside I are holomorphic at z_0: below I the other group is identically zero, so they equal the holomorphic total row; above I the left group itself is zero. Moreover the row annihilates every seed P_e, since every summand does. These L equations express the entries on I as a holomorphic right side multiplied by the inverse of the invertible evaluation matrix, so they are holomorphic too. Thus the entire row 0 of M^- is holomorphic at z_0. So is that of M^+=M-M^-. This argument treats arbitrary orders of poles, common shifted roots, and rank deficiencies elsewhere; it does not rely on simple roots or generic spacing of roots of W.

### 3.2. Applying row separation to contour residues

Choose a real epsilon of sufficiently small magnitude, |epsilon|<min(Re gamma,1/4), so that the horizontal line Im z=epsilon contains no pole of any (10); there are only finitely many candidate W poles in this bounded band. Between the original line Im z=r and this common line, the weight w_L(z-ir) has no numerator pole since |Im(z-ir)|<=L/2+|epsilon|<L/2+Re gamma. The only possible crossed poles are shifted zeros of W.

At such a pole z_0 with t=Im z_0>epsilon, the crossed terms are exactly those with r>t that are singular there. The corresponding centers x=z_0-ir lie below the real axis. The sum over all r>t of (10) is f(z) times the row-0 action of M^- on the lattice vector of p_n, because Q_n=Fp_n and each F evaluation is its window row. If r=t occurs, that term has no pole by final boundary regularity and can be ignored. By §3.1 the crossed sum is holomorphic at z_0, hence its total residue is zero. All these contours have the same orientation of crossing at that pole. For t<epsilon the crossed terms have r<t, corresponding to M^+, and cancel identically in the same way. Thus every crossed-pole residue cancels, including higher-order poles, PROVIDED w_0 is holomorphic at the pole. We remove that last proviso by a density argument next.

### 3.3. Generic avoidance of gamma poles, then continuity

For the contour proof it suffices to assume that W does not vanish at any of the finite set of points
$$
i\gamma+i\tau,\quad -i\bar\gamma+i\tau,
\qquad \tau\in\tfrac12\mathbb Z,\quad |\tau|\le2L+2.
\tag{11}
$$
Indeed a numerator gamma pole of w_0 at z_0 in the crossed band has z_0=i(gamma+m) or -i(conj(gamma)+m), m>=0 integer, with m<=L+1. If also a shifted W denominator in (10) vanishes there, its point is one of (11). The inverse gamma factors never add poles. Thus (11) suffices for the use of §3.1 at every crossed pole.

This additional assumption is dense in the parameter domain. First choose Delta noninteger (an arbitrarily small perturbation preserves degree preservation, final strip regularity and the strict moment inequality). At fixed such Delta, the slice Re gamma>0 is connected, with beta's real part determined by Delta and the two imaginary parts arbitrary. The monic coefficients are real analytic there by downward triangular substitution; if also imposing the original source degree bound, it only adds a lower bound on Re gamma and the slice is still connected. To show that the evaluation of W at each point (11) is not identically zero, take gamma=t, beta=1-Delta-t real, t→+infty. In x=t y the polynomial operator divided by no additional energy scale converges to the Romanovski operator
$$
\mathcal L=(1+y^2)\partial_y^2+2(1-\Delta)y\partial_y
$$
(up to the common overall sign depending on the convention for H_0). The scaled monic p_e(t y)/t^e converge coefficientwise to its unique monic eigenpolynomials R_e with eigenvalues E_e=e(e+1-2Delta), as in the singleton proof. The scaled Casoratian t^(-w) W(t y) converges to a fixed nonzero constant times the Wronskian of the R_e, by Taylor expansion of its fixed imaginary shifts.

That Wronskian is NONZERO at y=i and y=-i. Differentiating the eigen-equation k times and evaluating at y=i gives
$$
2i(k+1-\Delta) R_e^{(k+1)}(i)=(E_e-E_k)R_e^{(k)}(i).
$$
Because Delta is noninteger, R_e(i) cannot vanish (otherwise every derivative vanishes). The kth derivative divided by R_e(i) is a polynomial of degree k in E_e with fixed nonzero leading coefficient. The Wronskian determinant at i is therefore a nonzero Vandermonde in the distinct selected energies times the product of those nonzero values. The proof at -i is identical. The scaled points (11) tend to ±i as t→infty, so their W evaluations are nonzero for large t. Each finite real-analytic zero set thus has empty interior on the fixed-Delta slice. Their union has empty interior. This proves the claimed density; no assertion of generic simplicity of Casoratian roots is needed.

We prove the contour identity under (11) and then extend to every allowed parameter by continuity. In a sufficiently small compact parameter neighborhood preserving final regularity, the fixed-degree leading coefficients remain nonzero, W_+W_- stays bounded below on the real axis on compact intervals and has a uniform leading-power bound at infinity. The gamma-ratio Stirling bounds are uniform there, and 2Delta>m+n+1 is strict. Both sides of (9) have integrable uniform tail bounds. Hence dominated convergence applies to the dense subset. This handles possible simultaneous gamma poles or exact integral Delta in the original problem without ever moving contours across such poles.

## 4. Cancellation at infinity at the exact moment threshold

Even when every finite residue cancels, the individual terms (10) can have nonintegrable tails. We therefore use finite rectangles and move all contours together; no individual improper integral of (10) is assumed convergent. For R→+infty or R→-infty, the sum of vertical segments on that side is (up to an overall sign)
$$
i\sum_r\int_\epsilon^r
f(R+is) V(R+i(s-r)) f_r(R+i(s-r))\,ds,\qquad V=v_L Q_n.
\tag{12}
$$
The bounded-horizontal-shift asymptotic and Cauchy derivative estimates from §2 give
$$
V^{(b)}(R)=O(|R|^{\alpha-b}),\quad
\alpha=n-w+L-2\Delta.
$$
The same elementary polynomial estimates hold for f of degree m and f_r of degree <=w. Expand the three factors at R in Taylor series to total order L-1 in the bounded shifts, leaving uniform remainder O(|R|^(m+alpha+w-L))=O(|R|^(m+n-2Delta)); for L=1 this means keep only the constant terms. For each retained triple of derivative orders a,b,c with a+b+c<=L-1, the contribution is a constant times
$$
f^{(a)}(R)V^{(b)}(R)
\sum_r f_r^{(c)}(R) P_{a,b+c}(r),\qquad
P_{a,b+c}(r)=\int_\epsilon^r s^a(s-r)^{b+c}\,ds .
$$
The last expression is a polynomial in r of degree at most a+b+c+1 (epsilon fixed). By (8) its weighted coefficient sum is a linear combination of derivatives U_j^(c)(R), j<=a+b+c+1, with degree at most w-L+j-c. Hence the total contribution is
$$
O(|R|^{m-a+\alpha-b+w-L+a+b+1})
=O(|R|^{m+n+1-2\Delta}).
$$
This tends to zero precisely under the strict finite moment condition 2Delta>m+n+1. The Taylor remainder tends to zero as well. This proves the required cancellation of the vertical segments at both infinities. In particular we did NOT require the stronger estimate 2Delta>m+n+L for separate terms.

Apply Cauchy's theorem to the finite rectangles from the lines Im z=r to Im z=epsilon; choose |R| beyond the real coordinates of the finitely many W poles. By §3 all finite residues cancel in the summed difference. By (12) the two summed vertical ends tend to zero. The sum on the original lines equals the truncated integral of v_L(Ff)Q_n, which is absolutely integrable. The sum on the common line equals w_0 f BQ_n by (7), with BQ_n=S_np_n by (5); it is absolutely integrable by the same moment inequality. Moving this last holomorphic integrand back to R is valid since |epsilon|<Re gamma and the tail decays. This proves (9). The continuity step of §3.3 extends it to all parameters. Set f=p_n to obtain (1) with both norms positive. QED.

## 5. All-order low chamber: exact necessity

Recall the source zero-index equivalences (A.3)–(A.5). In the raw denominator normalization, deleting I0, lowering other I degrees by one, raising II degrees by one, and shifting parameters (a1-1/2,a2+1/2) multiplies the new denominator by the scalar, up to ordering sign,
$$
\prod_{d_j^I\ne0}(d_j^I+1-2\delta)\prod_{d_j^{II}}(d_j^{II}+1).
\tag{13}
$$
This follows by applying (A.4) to the physical n=0 polynomial at (a1-1/2,a2-1/2) and canceling its (A.3) factors; the sole extra factor 2-2A cancels 2A-2. The resulting polynomial identity remains valid at the canceled locus. Exchange types for II0. As in the previous manuscript §2, N=d+1 shifts give the complementary pure-II set E={d-j:0<=j<=d,j notin D} at (a1-N/2,a2+N/2). At step k, either delete I0 if k in D, or take the inverse of deleting II0 from the next index set if k notin D. The first step's nontrivial factors are d_j+k+1-2delta for pairs k<d_j both in D. The inverse step's nontrivial factors are 2delta-k-j-1 for pairs j<k both holes in D. All other factors are positive integers. Thus all factors are nonzero when 2delta is noninteger. At special parameters we will use continuity or check the factors directly.

For the strict low chamber delta<(d_1+1)/2, all original seeds preserve degree and Xi_D has fixed nonzero degree and continuous coefficients. If it is regular at any parameter, perturb slightly within this open region and the source degree bounds so that 2delta is noninteger, while retaining regularity. At the perturbed parameters the dual pure-II denominator is proportional to the original by (13). Its cH twist, with the negative-real-part parameter first, is beta=1-conj(a2+N/2), gamma=a1-N/2, and Delta=N-delta. Here Re gamma>0 by d<2A-1. If E is empty D is the full initial block and already alternating. Otherwise for EVERY occupied original d_j let n=d-d_j, an undeleted dual index. We have
$$
n\le d-d_1,\qquad
2\Delta-2n-1\ge 1+2d_1-2\delta>0.
$$
The exact norm lemma therefore applies to this n. For every e in E, e<=d, and
$$
2\Delta-1-n-e\ge d_1+1-2\delta>0 .
$$
Consequently its positive sign product in (1) reduces to product_(e in E)(n-e)>0. The number of e>n is exactly the number of holes before d_j, namely d_j-(j-1). Positivity is precisely d_j=j-1 mod 2. These parity conditions are independent of the perturbation, so also necessary at the initial parameter. This proves necessity throughout the entire strict low region, including the possible exceptional scalar loci; the earlier all-orders theorem proves sufficiency. It also proves the full source §4.4 eventual equivalence, now with the sharp stated low threshold instead of the earlier large bound.

At delta=(d_1+1)/2 and d_1>0, T=2delta-1=d_1, so only d_1 loses degree, reflecting to zero. The [raw reflection formula](single-seed-strip-classification-agent105.md) gives scalar zero exactly when d_1 is odd and Im a1=Im a2; otherwise replace that index by zero. A pure-I zero deletion lowers the others to d_j-1 and changes delta to delta-1=(d_1-1)/2, strictly less than d_2/2 if M>=2; all its factors in (13) are d_j-d_1>0. The strict low theorem applies to this shortened set and yields the boundary statement of §1. If M=1 the shortened denominator is 1. When d_1=0 the same deletion applies directly at delta=1/2 with no scalar zero. The shifted degree bounds and positive companion parameter hold by the original inequalities.

## 6. All-order high chamber and additional necessary tests

For nonempty E, h=min E is the length of the trailing block of D. If delta>d+(1-h)/2 then the dual difference Delta=N-delta<(h+1)/2, so the dual set lies in the complete low chamber. Assume all original D seeds preserve degree. The complement transformation is nonzero even at possible exceptional half-integers in this region: a forward factor d_j+k+1-2delta=0 would make d_j lose degree to k, contrary to the hypothesis. An inverse factor 2delta-k-j-1=0 for two holes would give (d-j)+(d-k)=2Delta-1, so the larger corresponding dual degree would lose degree to the smaller. But all dual E degrees preserve degree in its strict low chamber, impossible. Thus every scalar in (13) and its inverse is nonzero. The shifted source bounds also hold: the active type-II real part C+N/2 exceeds (max E+1)/2 since max E<=d and C>0, and the companion A-N/2 is positive. The low theorem for E gives regularity iff E alternates starting even. Its initial and inter-index gaps are exactly the maximal blocks of D not containing 0, after reflection. All such blocks must be even. This proves the complete high chamber.

Independently of either extreme, (1) applied directly to the type-I twist yields the necessary condition
$$
\prod_{d_j\in D}(n-d_j)(2\delta-1-n-d_j)>0
\quad\text{for every }0\le n<\delta-1/2,\ n\notin D.
\tag{14}
$$
When the complement transformation is nonzero, the analogous dual tests with E and Delta=N-delta give additional necessary conditions. These apply even when some deleted degrees are above the finite norm range. Whether their combination is sufficient in every remaining intermediate chamber is not established here. They are exact finite algebraic obstructions, and provide a new route for that classification.

## 7. Evidence and review

The prior all-order low sufficiency, exact raw resonance reflection, and complementary index-set equivalence are credited dependencies. The new norm identity is not a routine application of ordinary infinite Krein–Adler orthogonality: the seeds may have no finite norm and individual shifted integrals can diverge. The local row-separation argument cancels arbitrary W poles crossed by the composite transpose, and (8) cancels the vertical tails at the exact finite moment threshold. These remove the two genuine restrictions in the earlier finite-budget argument. It also avoids assuming generic simplicity/no adjacent roots of the denominator; the only auxiliary generic condition (11) is proved dense and removed.

[ExactNorm105.lean](../sims/ExactNorm105.lean) checks eight auxiliary rational identities/inequalities under Lean 4.36.0-rc2, -DwarningAsError=true, with only standard axioms (eigenvalue factors, vertical degree budget, complement norm range and gap signs, exceptional scalar reflection and thresholds). Analytic gamma estimates, finite lattice rank separation, contour shifts and determinant identities are proved in prose, not kernel-certified.

Source (2.16)–(2.24), (3.31),(3.35), (4.22),(4.25), §4.4 sentence after (4.26), (A.3)–(A.5), §5 checked against publisher 2026-12-13. Scoped searches for the source limit conjecture and cH finite norm/Adler conditions found the cited original and related recurrence/interlacing work, not the present theorem. Comprehensive novelty clearance and two independent mathematical reviews remain pending. The separate §4.4 eventual interpretation and all-order §3.2 companion scope are for independent review; this manuscript does not alter the verified distinct-original count.
