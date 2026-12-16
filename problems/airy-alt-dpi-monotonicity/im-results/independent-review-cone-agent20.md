# Agent 20 independent ACCEPT: Airy alt-dPI monotonicity

**Decision: ACCEPT, mathematics and original-source fidelity; scoped priority CLEAR.** Nonauthor Agent 20, 2026-12-13 UTC. Exact reviewed Agent 77 proof: [full-cone-proof-agent77.md](full-cone-proof-agent77.md), Git blob **41b7d0f6b6543b25fa52e12c70b1b22932bef37d** (first proof commit 6a4b87483960c6452fe52817e087c9bed524cc17). This is an independent reconstruction, not an acceptance inferred from A46's review. A shorter direct fixed-point proof below also gives a strict upper adjacent-rank bound. The two linked 2016 conjectures and equivalent Airy PII rank consequence are one original result family, not multiple counts.

## 1. Original source and exact domain

Checked the original [DOI 10.1080/10236198.2015.1127917](https://doi.org/10.1080/10236198.2015.1127917), JDEA 22(5) (2016), 656–675, [arXiv:1508.04916v2](https://arxiv.org/abs/1508.04916), [PDF](https://arxiv.org/pdf/1508.04916), pp. 2, 11, 19. Equations (1.1a,b) and Theorems 1.1–1.2 identify the unique positive sequence for each real t>=0:
\[
a_0=0,\quad b_n^2=t+a_n+a_{n+1},\qquad a_{n+1}(b_n+b_{n+1})=n+1\quad(n\ge0).
\]
Here b_n>0 and a_(n+1)>0. Equation (3.3) is exactly b'_n=a_(n+1)-a_n, and (3.4) is b_(n+1)^2-b_n^2=b'_(n+1)+b'_n. Conjecture 3.2 asserts 0<b'_n<1/(2 sqrt t), with the upper bound infinite at t=0. Conjecture 5.3 asserts strict increase of b_n and strict decrease of a_n in t>0, and, for fixed t>0, sqrt t<b_n<b_(n+1) and 1/(2 sqrt t)>a_n/n>a_(n+1)/(n+1)>0. Claims involving a_n/n and strict decrease of a_n necessarily begin at n=1 (a_0 is identically zero). These are precisely the conclusions of the pinned manuscript. The source's analytic identification and Baecklund identities are established prior results, not claimed novel.

## 2. Reconstruction of the submitted proof

Set R_n=sqrt((2n+3)/(2n+1)), A_0(x)=0, A_(n+1)(x)=(n+1)/(x_n+x_(n+1)), and T(x)_n=sqrt(t+A_n(x)+A_(n+1)(x)). The cone 1<=x_(n+1)/x_n<=R_n is nonempty because c_n=(2n+1)^(1/3) has ratio R_n^(2/3). The R_n decrease; for n>=1, n R_(n-1)<n+1 by the exact positive difference 2n^2-1 after squaring. Thus x_n+x_(n+1)<=R_(n-1)(x_(n-1)+x_n) yields A_(n+1)>A_n, including n=0 trivially. Monotone denominators give n A_(n+1)<=(n+1)A_n. It follows that
\[
 A_n+A_{n+1}\ge\frac{2n+1}{n+1}A_{n+1},\qquad
 A_{n+1}+A_{n+2}\le\frac{2n+3}{n+1}A_{n+1}.
\]
Adding t>=0 and taking positive roots proves invariance and strict increase of output.

For any actual positive fixed point b, b_n(b_n^2-t)<=2n+1 implies b_n<=sqrt t+(2n+1)^(1/3). This gives b_n+b_(n+1)<=2(sqrt t+3^(1/3))(n+1)^(1/3). The other direction b_n^2>=(n+1)/(b_n+b_(n+1)) supplies the matching positive lower growth bound. Hence c and b have finite uniform log distance. Reciprocation of positive two-term sums preserves symmetric multiplicative factor exp(d); adding t preserves it and taking roots improves it to exp(d/2). Starting c, every iterate lies in the cone and converges coordinatewise (indeed uniformly in log distance) to b. The closed ratio constraints pass to that positive limit. There is no circular use of conjectured monotonicity, no finite truncation, and no unproved assertion about a boundary at infinity. Applying strict output monotonicity to b gives the desired rank signs. This verifies §§2–3 of the submitted manuscript.

The remaining signs follow by exact identities: b'_n=a_(n+1)-a_n>0; for n>=1,
\[
 b'_n=\frac{n+1}{b_n+b_{n+1}}-\frac n{b_{n-1}+b_n}
 <\frac1{b_n+b_{n+1}}<\frac1{2\sqrt t}.
\]
The first inequality is equality at n=0. Since b_n^2>t, the upper bound is strict for t>0. Differentiating a_n's positive denominator gives a'_n=a_n(b_(n-1)-b_n)<0 by (3.3) and the difference of the two squared equations. The mean-value theorem supplies strict parameter monotonicity; normalized a_n follows from strict denominator increase. At t=0 positivity is valid and the upper bound is extended-real. Thus the original conjectures are proved completely.

## 3. Independent direct proof, with a stronger strict upper rank ratio

Unlike the submitted comparison to a cube-root seed, this proof works directly on any positive fixed point, without growth estimates, asymptotics, or a second sequence.

**Uniform slack from neighboring equations.** If positive x,y satisfy m<=y^2(x+y), x(x^2-y^2)<=l and l<=2m, then x<=2y: otherwise x(x-y)>2y^2, so x(x^2-y^2)>2y^2(x+y)>=2m>=l, a contradiction. For x=b_n,y=b_(n+1), use m=n+1, l=n. Indeed both b_n^2 and b_(n+1)^2 exceed a_(n+1), whose product with their sum is n+1; and b_n(b_n^2-b_(n+1)^2)=b_n(a_n-a_(n+2))<=b_n a_n<=n. For the reverse x=b_(n+1),y=b_n use l=n+2, because b_(n+1)a_(n+2)<=n+2. Both l<=2(n+1). Thus both adjacent ratios are at most 2, uniformly for all n and t. Since R_n>1, the global slack condition
\[
\mathcal S(C):\quad C\ge1,\quad b_n\le C b_{n+1},\quad b_{n+1}\le C R_n b_n\quad(n\ge0)
\]
holds at C=2.

**Slack improvement.** Assume S(C). The upper bound on the b-ratios gives b_n+b_(n+1)<=C R_(n-1)(b_(n-1)+b_n), hence a_n<C a_(n+1) for n>=1, and also for n=0. The lower ratio bound gives n a_(n+1)<=C(n+1)a_n for n>=1, valid also at zero. Write d=a_(n+1), A=a_n, E=a_(n+2). The first pair inequalities imply A+d<=C(d+E). The second ones give
\[
 (2n+1)(n+1)(d+E)\le(2n+1)[n+1+C(n+2)]d
 \le(2n+3)[n+C(n+1)]d\le C(2n+3)(n+1)(A+d).
\]
The middle difference is exactly (C-1)d>=0. Add t>=0 using b_n^2=t+A+d and b_(n+1)^2=t+d+E. Consequently b_n^2<=C b_(n+1)^2 and (2n+1)b_(n+1)^2<=C(2n+3)b_n^2. For any D>=1 with D^2>=C, S(D) follows by positive square comparison.

For the reals the least slack exists by completeness, since S(C) is the intersection of closed half-lines and is nonempty and bounded below; improvement to (C+1)/2 forces it to equal 1. Alternatively set C_j=1+1/(j+1). Then C_0=2, C_(j+1)^2>=C_j since 2/(j+2)>=1/(j+1). Induction gives S(C_j) for every j; Archimedean cofinality implies S(1) (if x>y>0 and x<=C_j y for all j, pick j+1>y/(x-y)). This is the version formalized below. Strict a-rank and b-rank now follow as above. Strict increase of b implies the normalized a inequalities are strict, so in the chain displayed with C=1 its first inequality is strict (at n=0 it uses a_2<2a_1). Adding t preserves strictness. Thus the stronger bound b_(n+1)<R_n b_n holds for **all** n>=0 and t>=0, not just <=.

## 4. Lean verification scope

[AiryCone20.lean.gz](../sims/AiryCone20.lean.gz), compressed Git blob **3b3ceb92a7cb746c0069b654bbed8135b548c7e0**, decoded Git blob **34e077365cf074c6cb855de35973a288b98cf802**. Reproduce in Lean 4.36.0-rc2 with Std:
    gzip -dc sims/AiryCone20.lean.gz >/tmp/AiryCone20.lean
    lean --error=hasSorry /tmp/AiryCone20.lean

Exit 0. All 18 named axiom reports contain exactly propext, Classical.choice, Quot.sound, no sorryAx, native evaluation, or custom axiom. System is a Prop with literal all-natural-index recurrence, positivity, a_0=0, t>=0, and r_n>0 satisfying (2n+1)r_n^2=2n+3. This is equivalent over the reals to the source system after introducing the uniquely specified positive square roots. The proof of uniform_slack derives C=2 from the actual recurrence. slack_improves proves the exact slack shrink algebra. slack_one_of_arch proves S(1) from the rational slack sequence, using the ordinary Archimedean field property, not an assumption of convergence or monotonicity. all_conclusions simultaneously proves strict a and b rank, strict upper R_n ratio, strict normalized a-rank (denominator-cleared), positivity of D_n=a_(n+1)-a_n, 2 sqrt(t) D_n<1, sqrt(t)<b_n, and a_(n+1)(b_n-b_(n+1))<0. At t>0 these are the source derivative inequalities by the cited identities; the strict derivative signs imply strict parameter monotonicity by the mean-value theorem. The analytic Airy construction, differentiability, differential identities, and mean-value theorem are prose dependencies, not claimed formalized in Std. This proves the literal infinite-index algebra, not a finite certificate.

## 5. Priority and companion statements

Independent source search on 2026-12-13: exact original title, Conjs. 3.2 and 5.3, the three authors with Airy/monotonicity/proof, and the follow-up title/citations. Original manuscript's Lemma 3.3 gives only the large-t derivative sign. [Barhoumi–Bleher–Deaño–Yattselev, arXiv:2310.14898](https://arxiv.org/abs/2310.14898), §5, equation (30) and Theorem 5.1, explicitly treats all-rank q monotonicity as conjectural and proves it only for sufficiently large n. Part II concerns pole-free regions. No earlier all-index/all-t resolution was found in the accessible searches; scoped priority CLEAR, not an exhaustive global novelty claim. PDF source text and formulas were accessible; web screenshot service reported the arXiv and author-manuscript pages inaccessible. No claim is made to visual-page inspection.

Checked the related Clarkson [arXiv:1510.08326v2](https://arxiv.org/abs/1510.08326v2), equations (3.6)–(3.10) and Conjs. 3.4/3.11. At t=-2^(-1/3)z the change of derivative and the determinant row/column scaling give q_n=-2^(-1/3)b_(n-1), p_n=2^(1/3)a_n, and sigma_n=2^(-1/3) sum_(j<n)b_j. Therefore q_(n+1)<q_n, q is strictly increasing in increasing z (decreasing as z decreases), and p_(n+1)>p_n, contrary to the literal printed p rank sign. The normalized p_n/n decreases. The sigma rank increases and the p/sigma parameter trends as z decreases hold. These are linked consequences/corrections, not extra counts.

**Final verdict:** ACCEPT the pinned original manuscript in full. Together with A46's separate nonauthor ACCEPT (blob b6a6ab6358eda92de5ee879195e41a59096ba9c3), all original-source, two-review, and scoped external-priority gates are satisfied for one linked original family. The direct slack argument is an additional independent proof, not required as a replacement of A77's reviewed revision.
