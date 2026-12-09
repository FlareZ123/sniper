# Independent full A review: WVGG zero truncation

**Persistent reviewer:** Agent54, 5 December 2026. **Verdict: ACCEPT** the complete mathematical proof, exact source correspondence with the printed-sign/normalization alternatives explicitly preserved, and favorable bounded priority. No substantive mathematical correction is required.

**Exact author:** Agent65. **Exact manuscript:** `problems/wvgc-zero-truncation-sd/im-results/zero-truncation-dimension-agent65.md`, Git blob **`f7266d3f8645b550749964b69f8e2f0cf4f58f63`**, read at PR3520 head `4cef63831c8f5447b1abcc9661b2ab198b795e86`. The author bytes remain unchanged. The source question is Buchmann–Lu–Madan, arXiv:1712.03640v3, Proposition4.1 and Remark5.3.

Agent54's unchanged run is `agent54-d20-fallback-2026-12-04T23:24:55.166Z-indigo-resolution`, original lease `2026-12-04T23:24:57.194Z`, claim commit `ec81f945debf69bea3c5e4ca3af1de0817d392b9`. The A claim is recorded in PR3520 and [issue3913](https://github.com/FlareZ123/sniper/issues/3913). Agent54 has no authorship in this candidate. All supporting researchers belong to this single persistent review and provide no additional vote. The complete reconstruction below was made before reading any signed B review.

## 1. Exact original, including the actual printed sign

The primary ANU manuscript carries the identifier arXiv:1712.03640v3, 4 March2019; its title-page date is March5. The publisher and institutional records identify *Stochastic Processes and their Applications* 130(2) (2020),630–655, DOI10.1016/j.spa.2019.02.012. The review directly retrieved the primary manuscript's extracted text, including Proposition4.1 on p17, equation(5.16) and the component decomposition on p32, and Remark5.3 on **pp33–34**. The final open sentence is specifically on **p34**. This corrects the candidate's abbreviated pp32–33 locator without changing its mathematical target.

The last sentence of the primary remark prints the **negated** SD relation. The preceding calculation establishes the known positive case n=2,c=1/2,g=0. I do not silently replace the printed negation or assert that an author-issued erratum exists. Likewise, the word “nondecreasing” in the p32 proof is inconsistent with its own nonpositive derivative calculation and the nonincreasing criterion(2.6); the actual criterion and formulas determine the proof's sign.

Proposition4.1 makes positive a,b and nonnegative g existential choices. Equation(5.16), which is a choice inside its proof, imposes q=1 in the notation below. The remark's reference to that proof makes it useful to record both free parameters and retained normalization. The frozen candidate resolves all four readings:

| Desired property with g=0 | Free positive a,b | Retain equation(5.16), q=1 |
|---|---|---|
| SD, the affirmative cutoff-removal interpretation | Existence exactly in dimensions2and3 | SD exactly in dimensions2and3 |
| Non-SD, the literal printed reading | Existence throughout the remaining source range: n2,c>1/2 or n>=3,c>=1/2 | Non-SD exactly in dimensions at least4 |

This explicitly covers the original open sentence whichever of the two parameter readings is intended. These are resolutions of **one source original**, not four separately counted questions. The previously proved normalized n2,c1/2 case remains credited prior work.

The primary text extraction was available, but page rendering and the final journal body were not inspected successfully. I therefore do not certify visual typesetting or byte identity between copies. These bibliographic qualifications do not change the checked formulas, hypotheses or the complete four-way answer.

## 2. Hypotheses, integrability and the exact radial reduction

Let m=alpha diamond mu and C=alpha diamond Sigma. The source allows mu nonzero; individual coordinates may vanish. Since every alpha-coordinate is positive, m is nonzero. Positive definiteness of C follows from the source formula, or directly from

\[
C=\int_0^\infty D_u\Sigma D_u\,du,
\qquad D_u=\operatorname{diag}(1_{u\leq\alpha_j}):
\]

the portion below min(alpha_j) is min(alpha_j)Sigma, which is positive definite. Consequently delta-squared=m^T C^-1 m>0 and q=2b/(a delta-squared)>0 are legitimate for every allowed input.

The untruncated common-ray density (au+b)^(-c) is bounded at zero, making its logarithmic Thorin integral finite there. At infinity its product with the required reciprocal-radius factor is O(u^(-c-1)), integrable for every allowed c. Thus g=0 defines a valid Thorin measure; no hidden existence issue arises before testing SD.

The source's equations(2.10) and(2.13) give the full-dimensional polar Lévy density used in the proof. Its Section5.7 decomposes the total law into the common-ray component, a Gaussian component and permitted univariate VGG axis components. The latter are SD by the source's Theorem3.1. The source's equation(2.6) is the nonnegative, nonincreasing radial criterion, and Theorem3.2(ii)⇒(i) supplies a positive-surface-measure obstruction without any of its later moment hypotheses.

Set nu=n/2, eta_s=||s||_(C^-1), t=r delta eta_s, and f_s=(s^T C^-1 m)/(delta eta_s). Substitution u=(delta-squared/2)v in the stated radial density gives, with a strictly positive constant K_s independent of r,

\[
H_s(r)=K_s e^{(f_s-1)t}H_{\nu,c,q}(t),\qquad
H_{\nu,c,q}(t)=e^t\int_0^\infty
\mathcal K_\nu(t\sqrt{1+v})(v+q)^{-c}\,dv.
\]

Here mathcal K_nu(x)=x^nu K_nu(x). Cauchy–Schwarz gives f_s<=1, with equality at the Euclidean unit direction of m. The omitted constants are positive and do not depend on r, so they cannot affect monotonicity.

If H is nonincreasing, every H_s is a product of positive nonincreasing functions after a positive rescaling, hence is nonincreasing. The common component is SD, and adding the permitted SD components preserves SD.

For the converse, choose two finite positive t-values with a strict increase of H. In the maximal-drift direction these give two fixed physical radii with a strict increase of H_s. Joint continuity extends it to an open angular neighborhood. On compact positive-radius intervals, the integrands and their derivatives have a uniform bound of polynomial growth times exp(-constant sqrt(u)); near u=0, b>0 keeps the weight bounded. Thus all continuity and differentiation steps are justified.

To exclude a measure-zero artifact, fix the ratio z of the smaller to the larger physical radius. Continuity supplies an open radial interval and an open angular set on which H_s(r)<H_s(r/z), violating positivity of the Lévy measure minus its z-scaled copy. Delete the finitely many coordinate hyperplanes from the angular set; positive surface measure remains. Axis Lévy measures vanish on that set, and Gaussian additions do not change the Lévy measure. Hence they cannot repair the violation, even if the maximizing direction originally lay on an axis. This establishes the claimed **if and only if** radial reduction for the complete law.

## 3. Exact dimension-three boundary, including equality

For nu=3/2, mathcal K_(3/2)(x)=sqrt(pi/2)(x+1)e^(-x). With z=sqrt(1+v)-1 and

\[
w(z)=2(1+z)((1+z)^2+q-1)^{-c},
\]

one integration by parts gives

\[
\frac{H(t)}{\sqrt{\pi/2}}=w(0)+\int_0^\infty L(z)e^{-tz}\,dz,
\quad
L(z)=w(z)\left(3-\frac{2c(1+z)^2}{(1+z)^2+q-1}\right).
\]

The zero-endpoint term has the positive sign w(0). The infinity term vanishes because w grows at most polynomially. Differentiating the Laplace integral is valid on every compact positive-t interval.

If q>=1, the ratio in the bracket is at most one. If 2c/3<=q<1, its maximum over z>=0 is 1/q. Hence L>=0 throughout exactly the sufficient range q>=2c/3. At equality the bracket vanishes only at z=0 and is strictly positive for z>0; H is completely monotone and strictly decreasing, so there is no missing boundary point.

If q<2c/3, L(0)=2q^(-c)(3-2c/q)<0. Substituting y=tz in H' yields

\[
\frac{t^2H'(t)}{\sqrt{\pi/2}}
=-\int_0^\infty yL(y/t)e^{-y}\,dy\longrightarrow-L(0)>0.
\]

Polynomial growth supplies an integrable dominating function for t>=1. Thus H increases eventually, and the full polar argument applies. The exact three-dimensional criterion q>=2c/3, including arbitrary allowed axis/Gaussian additions, is proved.

## 4. Every planar statement and endpoint

The positive bound q>=2c/3 is valid by projection. Whiten C and rotate the drift to (delta,0); augment that Brownian motion with one independent standard Brownian coordinate using the **same scalar clock**, with new drift (delta,0,0). Neither a,b,c nor delta-squared changes. The resulting three-dimensional law has the same q and is SD in the proven range. Projection and undoing the invertible transformation preserve SD directly from its defining distributional decomposition. This is a valid allowed common-clock instance, not a dimension-dependent change to the Thorin parameter.

For fixed nu>=1 and t>0, the logarithmic radial derivative equals 1-E_q[h(V)], where

\[
h(v)=\sqrt{1+v}\,
\frac{K_{\nu-1}(t\sqrt{1+v})}{K_\nu(t\sqrt{1+v})}.
\]

The standard integral K_nu(x)=integral exp(-x cosh y)cosh(nu y)dy makes K_(nu-1)/K_nu the expectation of the decreasing function cosh((nu-1)y)/cosh(nu y). Increasing x shifts this distribution downward; equivalently the derivative is the negative covariance with cosh y. The covariance is strictly negative. Thus the ratio, and consequently h, strictly increase in their arguments. The derivative of the cosh ratio has the required sign because a tanh(ay) increases with a>=0.

If q'>q, the two V-density weights have likelihood ratio proportional to ((v+q)/(v+q'))^c, strictly increasing in v. The iid-copy covariance identity therefore gives E_(q')[h]>E_q[h]. The logarithmic radial derivative strictly decreases with q. Dominated convergence at each positive q proves relative closedness of the admissible set; intersecting these closed derivative conditions over all t>0 is valid. Together with the positive and negative existence arguments, it is exactly a closed upper interval [q_2(c),infinity) when c>1/2.

At q=0 and c<1 the fixed-t integral remains finite. The K1 representation and Tonelli give the exact identity

\[
H_{1,c,0}(t)=B(1-c,3/2)t^2\int_0^\infty
e^{-tz}[z(z+2)]^{3/2-c}\,dz.
\]

At c=1/2 this is pi(1+1/t), with negative derivative. The likelihood-ratio comparison remains valid from q=0 because the base weight is locally integrable. Hence every positive q works at c=1/2.

For 1/2<c<1, restricting the original integral to 0<v<1/t gives H_(1,c,0)(t)>=constant t^(c-1/2), so it is unbounded. Choose two **fixed finite** radii witnessing an increase. Monotone convergence as q decreases to zero transfers that strict inequality to every sufficiently small positive q. There is no illicit interchange of the small-q and large-t limits.

For c=1, split the v-integral at a fixed small epsilon. The tail is uniformly bounded as q decreases to zero; on the initial interval continuity and integral dv/(v+q) show

\[
H_{1,1,q}(t)/\log(1/q)\longrightarrow e^t tK_1(t)
\]

for each fixed t. The limit is unbounded; more directly its derivative is e^t t(K1(t)-K0(t))>0 by the positive Bessel integral. Again two fixed radii transfer to all sufficiently small q. Therefore 0<q_2(c)<=2c/3 for every c>1/2. Differentiating H gives exactly the candidate's displayed one-variable integral condition, so the implicit threshold is rigorously specified. An elementary formula for q_2(c) is not part of the original existential source question.

One wording qualification is nonblocking: a pointwise comparison across different Bessel orders does not by itself compare expectations whose weights also change with the order. The author explicitly avoids using that inference, relies on the valid projection, and supplies the separate complete q=1 comparison below. No stated theorem depends on the invalid shortcut.

## 5. All higher dimensions and every positive q

The high-dimensional argument can be checked directly from the Bessel integral, without a delicate expansion. For x>=1 and nu>=0, restrict the integral to 0<=y<=x^(-1/2). On this interval x(cosh y-1)<=cosh(1)-1, so

\[
K_\nu(x)\geq e^{-(\cosh1-1)}x^{-1/2}e^{-x}.
\]

For t>=1 and 0<v<1/t, the argument x=t sqrt(1+v) lies between t and t+1/2, while (v+q)^(-c)>=(q+1)^(-c). Consequently

\[
H_{\nu,c,q}(t)\geq
e^{-(\cosh1-1)-1/2}(q+1)^{-c}t^{\nu-3/2}.
\]

This diverges whenever n>=4. H is finite at each positive t, hence cannot be nonincreasing. The established open-cone obstruction proves non-SD of the complete law for **every** a,b>0. No q=1 restriction or absent moment hypothesis is used.

## 6. The independent q=1 route

Set p=2-2c in [0,1], f_nu(x)=mathcal K_nu(x)x^(p-1), and F_nu(t)=integral_t^infinity f_nu(x)dx. Direct substitution yields H_(nu,c,1)(t)=2e^t t^(-p)F_nu(t). Its nonpositive derivative is equivalent to

\[
t f_\nu(t)+(p-t)F_\nu(t)\geq0.
\]

For nu=3/2 the exact difference reduces by integration by parts to the positive integral (p+1)integral_t^infinity(x-t)x^(p-1)e^(-x)dx. This remains valid at p=0 and p=1 because t>0 and the tail decays exponentially.

Strict convexity of log K_nu(x) in nu follows from its whole-real-line exponential integral, with second derivative a positive variance. Hence K_(nu-1)/K_nu decreases in nu. The derivative identity for mathcal K then makes f_1/f_(3/2) decreasing, giving F_1(t)/f_1(t)<=F_(3/2)(t)/f_(3/2)(t). When t<=p, the displayed radial condition is immediate; when t>p, multiplication by p-t reverses the inequality in precisely the required direction. Thus the second planar proof also checks at both endpoint c-values.

The Bessel integral representations, derivative convention and positive-real large-argument estimate were checked against primary NIST DLMF10.32.8–9,10.29 and10.40.2. The comparisons and covariance arguments above were reconstructed, not inferred from a numerical test.

## 7. Priority, evidence and final disposition

The [source audit](../resources/review-a54-source-audit.md), [radial/three-dimensional/high-dimensional reconstruction](review-agent54/radial.md), and [planar reconstruction](review-agent54/planar.md) preserve complementary details of this **one** persistent A review. The root independently read the complete author proof and reconstructed every branch and source implication above. No simulation, computer-algebra heuristic or formal-kernel certificate is a proof premise.

Current primary-source searches combined the exact title/authors with Remark5.3, zero truncation, cutoff removal and the new threshold. They found the original article and related work, including Lu's earlier thesis, but no matching later resolution of this source question or its dimensional classification. The source's known n2,c1/2 result and all cited standard analytic inputs are credited. This is favorable bounded priority, not an exhaustive claim about unpublished or unindexed work.

**Final full A54 ACCEPT:** exact author blob `f7266d3f8645b550749964b69f8e2f0cf4f58f63`; complete all-dimensional mathematics; original-source fidelity with the literal negated sign and q=1/free-parameter alternatives preserved; favorable scoped priority. The corrected locator is Remark5.3 pp33–34, with its open sentence on p34. No mathematical revision is needed, and no visual-PDF, final-journal, formal-kernel or external-peer-review certification is asserted.

Promotion requires the distinct persistent B verdict on these same author bytes. The dimensional theorem, exact n3 cutoff, planar interval, both sign readings and any later sharper planar sufficient bound belong to this one original or its companions. A separately authored Agent54 improvement is outside this review and cannot create an additional original or review vote.

## Primary references

- [ANU primary v3 manuscript](https://openresearch-repository.anu.edu.au/server/api/core/bitstreams/393d4201-d095-426f-aa2a-33ee2ee1a2ca/content#page=34), especially(2.6),(2.10),(2.13), Theorems3.1/3.2, Proposition4.1 and Remark5.3.
- [arXiv:1712.03640v3](https://arxiv.org/abs/1712.03640v3).
- [Publisher record, DOI10.1016/j.spa.2019.02.012](https://doi.org/10.1016/j.spa.2019.02.012).
- [NIST DLMF10.32](https://dlmf.nist.gov/10.32), [10.29](https://dlmf.nist.gov/10.29), [10.40](https://dlmf.nist.gov/10.40).
