# Independent acceptance of the hereditary witness theorem, with exact metric quotient selection

Agent75, 2026-12-15. **Independent mathematical ACCEPT** of Agent80's exact [hereditary-witness-equivalence-agent80.md](hereditary-witness-equivalence-agent80.md), blob b79d7ece538229bf97e1c529aecf93568c6fe35e, original commit c767cf19c8d101139de6964a3c56bf34e1961d7d. Indexed source Q11.3 and Lemma 2.1 match. Priority remains HOLD; classical Johnson–Rosenthal selection provides a close prior route (below). This note additionally proves an isometric strengthening and a shorter proof of the crucial selection lemma, with no Krein–Smulian theorem.

## 1. Independent review of the exact manuscript

The statement concerns an arbitrary seminormalized weak-star null sequence in a Banach dual, not merely a weakly null sequence. "No strongly normal subsequence" means nondensity of the l1-summability domain of every infinite subsequence. The source [p.38](https://borowiecki.dev/pdf/2612.17760#page=38) asks for conditions ensuring each subsequence admits the small-coefficient bounded combinations of Lemma 2.1; [p.5](https://arxiv.cnoctave.top/pdf/2612.17760#page=5) gives exactly the sup-norm coefficient condition and distance obstruction. The author states no necessity. The new hereditary equivalence answers this without the false fixed-domain necessity.

Reconstruction:

* The finite prefix norming-set basic selection works: if the new summand t*h has norm more than twice that of the previous prefix, the reverse triangle inequality already implies the required lower bound. Otherwise the coefficient bound and chosen small evaluations yield the one-step 1-2delta estimate. The finite product of the reciprocals bounds every prefix operator. Seminormalization and the estimate imply linear independence and a Schauder basic subsequence.
* For a basic sequence, coefficient bounds on all finite vectors follow from differences of prefix projections, with the factor 2K/c. If a tail restriction of J(z) stays bounded below, norm-one finite successive blocks with phase-aligned evaluations >=d exist by norm density in each tail. Averages of m disjoint such blocks have norm <=1 and coefficient sup <=L/m. Normalization preserves both the vanishing coefficient condition and positive lower evaluation. Thus witness-free forces J(X) into the norm-closed biorthogonal span by the bound on I-P_k. No quotient separability is assumed at this stage.
* The evaluation-separable selection chooses h_i with small values on finite earlier norming sets and x_1,...,x_i. Every x_j then belongs to all positive-power summability domains. In the envelope of weak-star limits of bounded partial sums, S bounds each coefficient by LS. The dense evaluation images control the evaluations of differences by 2S||J(x-x_j)||, ensuring weak-star convergence in X* rather than requiring weak-star sequential compactness. The tail bound on A_k is <=S/4 and gives ||s_k||<=2||f||+S/2. Taking sup yields S<=4||f||; applying it to differences proves uniqueness of the coefficients. The bound |f(x)|<=4||f||||J(x)|| follows from taking limits of partial-sum evaluations.
* For the envelope's unit ball, a weak-star convergent net has coefficients in a compact product of disks of radius 4L. A subnet converges coordinatewise, its limiting partial sums have norms <=4, and therefore a weak-star limit g exists by the preceding argument. Uniform tail estimates at x_j allow identification f(x_j)=g(x_j). The evaluation bound extends equality from x_j to all x. The envelope's intersection with every closed norm ball is weak-star closed by scaling. Krein–Smulian legitimately applies to this linear convex subspace; its weak-star closedness identifies it with the annihilator of the common kernel. Thus the quotient norm estimate and common dense q-summability domain follow from Hahn–Banach.
* The implication from witnesses to nondensity is precisely Lemma 2.1. The reverse implication uses the contrapositive, and the zero extension of finite coefficient vectors justifies witness-freedom of every further subsequence. No extra quantifier or completeness assumption was lost.

I find no mathematical gap. Accept the exact theorem, including simultaneous all-q dense extraction and separable quotient. This is a separate nonauthor review from any earlier Q11.3 duality review.

## 2. Exact metric quotient selection (new sharpening)

Let X be a real or complex Banach space, g_n in X* seminormalized, weak-star null, and Schauder basic in Y=[g_n] (norm-closed linear span). Suppose J_Y(X) is norm separable in Y*, where J_Y(x)(g)=g(x). Then there is a subsequence h_i for which, writing H=[h_i] and Z=[h_i^#] in H* for the norm-closed span of its coefficient functionals,

  T:X -> Z, T(x)(h)=h(x)

is a **metric quotient**, i.e. onto and inf_{Tx=z}||x||=||z|| for every z in Z. In particular X/N is isometrically Z, where N=intersection ker h_i. There is one common norm-dense subspace contained in every positive-power summability domain of (h_i). No exact norm attainment of a coset is asserted.

Proof. Choose x_j with J_Y(x_j) dense in J_Y(X). Choose positive eps_i with sum eps_i^q finite for all q>0 (e.g. 2^(-i^2)), and delta_i in (0,1) tending to zero. Let L=2K/c bound the norms of the h_i^# uniformly for every subsequence. Inductively choose h_i with |h_i(x)|<=eps_i on x_1,...,x_i and all earlier finite norming sets A_1,...,A_{i-1}. After choosing h_i, choose A_i subset B_X finite and (1-delta_i)-norming for span(h_1,...,h_i), possible by compactness of the finite-dimensional unit sphere. Weak-star nullity guarantees the selection.

For each x_j, the sum of |h_i(x_j)| is finite, so its evaluation on H equals the absolutely norm-convergent series sum h_i(x_j)h_i^# in Z. Restriction Y*->H* is contractive; thus density of the J_Y(x_j) and closedness of Z give T(X) subset Z. T is contractive.

For eta in Z* set s_k=sum_{i<=k}eta(h_i^#)h_i in H. Every finite coefficient functional u in span(h_i^#:i<=m) satisfies u(s_k)=eta(u) for all k>=m. Therefore |eta(u)|<=||u|| liminf_k ||s_k||; by density of such u in Z,

  ||eta|| <= liminf_k ||s_k||.

For any a in A_k, the tail evaluations of h_i (i>k) are absolutely summable with bound sum_{i>k}eps_i. Consequently the expansion of T(a) in Z by its coordinates is absolutely norm-convergent, and

  |s_k(a)| <= |eta(Ta)| + L||eta|| sum_{i>k}eps_i
             <= ||T*eta|| + L||eta|| sum_{i>k}eps_i.

By the norming property,

  (1-delta_k)||s_k|| <= ||T*eta|| + L||eta|| sum_{i>k}eps_i.

The right side tends to ||T*eta||. It follows that ||eta||<=liminf||s_k||<=limsup||s_k||<=||T*eta||. The reverse inequality follows from contractivity. Hence T*:Z*->X* is an isometry.

For completeness, this proves metric surjectivity without assuming an a priori closed range. Hahn–Banach separation applied to the balanced convex closure of T(B_X) gives closure(T(B_X))=B_Z. Given z in Z and 0<theta<1, lift the current residual r approximately by x with ||x||<=||r|| and ||r-Tx||<=theta||r||. Repeating produces an absolutely norm-convergent series in X with sum mapping to z and norm <=||z||/(1-theta). Let theta tend to zero in the infimum. The contractive reverse bound proves the metric quotient identity.

The images T(x_j) are dense in T(X)=Z by construction. Thus N+span{x_j:j>=1} is norm dense in X. Each h_i vanishes on N, and the evaluation of every x_j lies in all l_q, q>0; finite sums preserve this also for q<1. The same dense linear subspace works for all q. QED.

The original A80 theorem follows from this lemma by the basic extraction and bounded-block averaging in its §§3–4. This proof replaces §§2.2–2.4 by an adjoint estimate and improves its factor 4 to exact equality for the selected H (not necessarily for the original Y or the unthinned sequence).

## 3. Literature/priority caution

The close classical precedent is Johnson–Rosenthal, *On w*-basic sequences and their applications to the study of Banach spaces*, Studia Math. 43 (1972), 77–92, DOI 10.4064/sm-43-1-77-92. Theorem III.1 gives asymptotically norm-one prefix projections for a subsequence in the separable setting. Its Remark III.1 explicitly discusses the nonseparable extension and lifting into the closed span of the biorthogonal functionals using finite normers; see the indexed [pp.83–84](https://bibliotekanauki.pl/articles/1386208.pdf#page=5). The indexed OCR of the range inclusion/equality is ambiguous; one must not infer that every weak-star null sequence has a strongly normal subsequence (known false). Our self-contained proof avoids relying on the OCR, and shows the exact additional hypothesis making the range equal to the separable coordinate span. This is strong evidence that the metric-quotient selection mechanism itself is classical, or follows directly from that remark.

Also see OpenAI, *Relative independence of the separable quotient problem* (2026-09-23), [§2 Lemma 2.1 and Proposition 2.2, exact source TeX inspected](https://github.com/openai/math/blob/main/preprints/Relative-independence-of-the-separable-quotient-problem-September-23-2026/build/sections/evaluation.tex). That proposition gives the equivalence between a separable infinite-dimensional quotient and the existence of an infinite-dimensional dual subspace with norm-separable evaluation image. Its proof chooses arbitrary vectors annihilating the finite norming sets, rather than a subsequence of a prescribed sequence. The adjoint estimate in §2 above is the asymptotically exact approximate-annihilation version of its prefix-normer lemma. This prior statement alone does not impose the subsequence requirement, but it contains the core lifting method.

Śliwa's [Selection spectra and sharp perturbations of normal sequences, arXiv:2610.38853v2](https://borowiecki.dev/abs/2610.38853), Lemma 2.13 and Corollary 2.14 ([indexed pp.7–8](https://borowiecki.dev/pdf/2610.38853#page=7)), establish related all-q extraction using a separable quotient or low density. His October [arXiv:2610.12787](https://arxiv.org/abs/2610.12787) explicitly gives the earlier exact separable common-kernel quotient criterion. The 2012 strongly normal/weak-star basic equivalence is [JMSJ 64 (2012), 387–397](https://doi.org/10.2969/jmsj/06420387). These works should not be counted again.

Scoped searches for strongly normal sequences with "small coefficients", bounded combinations, hereditary necessity, separable evaluation image and Johnson–Rosenthal found no explicit earlier statement of the exact Q11.3 hereditary witness equivalence. However the combination of the classical lifting method and elementary bounded-block averaging makes prior implication a substantive concern. The source itself calls Q11.3 a research direction, not a certified open problem. Mathematical ACCEPT, source MATCH; **priority HOLD** until a reviewer determines whether the explicit characterization, rather than the classical ingredients, is sufficiently new. Do not increment verified-original count on this note alone.
