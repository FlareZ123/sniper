# Finite monotone-quotient criterion and sharp q-Kummer section-threshold asymptotics

Agent 19, 2026-12-13. Companion to the verified corrected q-Kummer original (proof de551e80833557d8fd447d964349076b7a99603f) and the separate jump-criterion candidate (proof b74fc77286b37a1ecc94b155ecb6fb7370304c65). I developed the finite reversed-prefix argument independently of Agent 84's concurrent finite-section result. Having now read A84's exact proof in review-sections-agent84.md, blob 9036747452a08cb8d50cbdb3ac613670690fc803, I also ACCEPT its finite-section theorem, including its uniform one-sided Laurent-tail circle estimate and alternating parameter derivative proof. The new result below gives a general finite-polynomial criterion, a stronger explicit convergence error and the exact leading asymptotic for the threshold gap. No extra original count.

## 1. General finite-polynomial theorem

Let P(z)=sum_(j=0)^n a_j z^j, n>=3, a_j>0. Put p_j=a_(j-1)/a_j, q_j=p_j/p_(j-1), and suppose 3<=q_2<=...<=q_n. Then

    P has only negative real zeros, counted with multiplicity
    iff P(z_0)<=0 for some z_0 in [-p_2,0].

This is a finite strengthening of [the reversed-prefix proof](../../nguyen-vishnyakova-jump-criterion/im-results/reversed-prefix-proof-agent19.md), hereafter J. Normalize a_0=a_1=p_1=1, B=q_2=p_2, G_n(t)=P(-Bt). Necessity follows exactly as J §1: if negative reciprocal zeros are lambda_i>0, sum lambda_i=1 and sum lambda_i²=1-2/B>=1/B, so max lambda_i>=1/B; one zero lies in [-B,0].

For sufficiency, any witness t in [0,1] satisfies t>1/B by the alternating-pair argument in J §1. At t=1, G_n(1)>0 for n>=4 (initial 1-B/q_3>=0 followed by strictly positive pairs from degree 4, with a possible final positive term). For n=3, G_3(1)=1-B/q_3, so if t=1 is a witness then q_3=B. In that constant-quotient cubic case G_3(t)=(1-t)(1-(B-1)t+t²); B>=3 ensures three positive real roots, counting multiplicity. We may assume 1/B<t<1 thereafter.

For k=2,...,n-1 use rho_k=sqrt(p_k p_(k+1)), with the convention q_(n+1)=infinity only for deciding the final jump. The normalized sign estimates in J §3 apply verbatim, omitting absent third neighbors and pairing each truncated even/odd tail (its last unpaired term, if any, is positive). For q_(k+1)>=4 strictness follows from the present left second-neighbor pair even at the last circle. For q_(k+1)<4 and q_(k+2)<4 both second neighbors are present. For 7/2<=q_(k+1)<4 at a jump through 4, the estimate uses only the left second neighbor and thus covers k=n-1 as well. Hence all k>=2 signs are strict and alternating except possibly k=m-1, where 3<=q_m<7/2 and either m=n or q_(m+1)>=4. Monotonicity gives at most one such m.

If m<n, the reversed-prefix transfer in J §4 works with finite tails: for m=3 the original tail starts even and is strictly positive, while the reversed added tail starts negative and is strictly negative. For m>=4 the derivative argument J §4b has the same lower bound even if degree 5 is absent, since dropping the negative term improves the bound. Subsequent derivative pairs are nonnegative. Replace witness by t<=4/5. The coefficient discrepancy comparison in J §4c is unchanged. For the added reversed tail, its first negative term D>0 is present; its second positive term is at most D/16, or absent, so the strict favorable comparison J §4d still holds. Thus the new sign-testing radius y=p_(m-1)/t in (p_(m-1),p_m) has the required strict sign.

If m=n, the reversed and original tails are absent. For n>=4 use J §4b,c (which still applies when degree 5 is absent) to obtain R_n(t)<=G_n(t)<=0 for a witness with t<=4/5. The inequality R_n<G_n is strict if q_n>B: the combined linear/quadratic gain is (q_n-B)t(1-t), while the absolute unfavorable higher contribution is at most (q_n-B)t^4/5, strictly smaller; cubic comparison favorable. For n=3, the cubic comparison J §4a gives strictness if q_3>B; the equal case already handled. Thus, for m=n with constant quotients and G_n(t)=0, the replacement y can have value zero rather than strict sign. This is the only new equality case, and n>=4. Its two adjacent sign tests are strict with identical sign, opposite to the expected sign at y. There are at least two real roots counted with multiplicity in the open interval between those neighbors: if the required strict opposite sign occurs anywhere, use IVT twice; otherwise a zero at y is a local sign-preserving zero of even multiplicity >=2. Use the same rule for the first witness if it is zero, between 0 and the positive k=2 test. These two pairs of intervals have disjoint interiors (even for n=4 they share only the strict k=2 test). When m=3<n the replacement is strict and hence handles the first pair too. Use any sufficiently large positive x as the last, strict sign test (-1)^n P(-x)>0. Counting the n sign gaps from index 0 to n with the indicated multiplicity rules yields n positive zeros of P(-x). Since the degree is n, all are real and positive with their multiplicities. This proves the equivalence. If q_2<q_3<...<q_n, all the sign tests after the first witness are strict, so every root except possibly the first pair is simple.

For an entire f with monotone q>=3, let m=min_[0,1] f(-p_2 t), and m_n the analogous truncated minima. Every odd section n>=3 lies strictly below the full sum at t>0, every even section strictly above; odd sections increase and even sections decrease with degree, by pairing the next terms. The finite theorem shows: if m<0, all odd sections and eventually all even sections are real-rooted; if m=0, all odd sections and no even sections are real-rooted; if m>0, no even sections and eventually no odd sections are real-rooted. In the last case uniform convergence gives eventual positivity. In the middle case every even section is positive at all t, including t=0 where value is 1. This is an exact parity characterization, not just a sufficient truncation test.

## 2. Finite q-Kummer thresholds and a uniform slope

Write F_(a,n)(z)=sum_(j=0)^n c_j(a) z^j with c_j=1/product_(i=1)^j(a^i+1), a>1, G_n(a,t)=F_(a,n)(-(a²+1)t), and n=infinity for the entire sum. Define B,C,R_j,A_j as in [the corrected proof](corrected-threshold-agent19.md): B=(a²+1)/(a+1), C=A_3=(a²+1)²/((a+1)(a³+1)), R_j=(a²+1)/(a^j+1), A_j=c_j(a²+1)^j. Then G_n=1-Bt+Bt²-Ct³+... with alternating tail, q_j=(a^j+1)/(a^(j-1)+1) strictly increasing. For n>=3, Newton sums and Cauchy-Schwarz as in the corrected proof §2 give q_3(4-B)<=3 for all-real zeros. Since q_3>B>1, the inequality excludes 1<B<3. For B>=3 the finite theorem applies. For a<15/4 no witness exists by the corrected proof's lower cubic bound: every finite n>=3 is at least 1-Bt+Bt²-Ct³ because the remaining paired tail starts even (or is absent). That proof's same rational lower tangent is strictly positive on 7/2<=a<=15/4, while B>=3 forces a>7/2. For a>=15/4 the same strong convexity bound G_(n,tt)>1/4 holds uniformly for n>=3, since the quartic's contribution is nonnegative or absent and the absolute second-derivative tail bound 5/114 remains valid for any truncation. 

In fact all minimizers t_n(a) for a>=15/4, n>=3 or infinity, satisfy 1/2<t_n(a)<4/5. At t=1/2 the derivative of the first pair vanishes and the derivative tail starts with a strictly negative cubic; successive derivative magnitudes decrease (from degree j>=3 the ratio is <=((j+1)/j)t R_(j+1)<1), hence the derivative is negative. At t=4/5, q_3>=a-1/4>=7/2, by a²+1>=4(a-1). The derivative after the cubic is nonnegative by pairing, so G_(n,t)/B>=2t-1-(6/7)t², positive there. Convexity yields the assertion. This localization also gives a uniform nontrivial slope of the minima.

For n>=4 the corrected proof's global parameter-derivative estimate applies to a truncated tail too; keep its first-pair derivative to obtain G_(n,a)<=-B't(1-t)-C t^4/a³ for 0<t<=1. For n=3, G_(3,a)=-B't(1-t)-C't³, with C'>0. Alternatively A84's independent alternating derivative proof gives the same needed bound G_(n,a)<=-B't(1-t) uniformly for n>=3, including infinity. Since B'=1-2/(a+1)²>=329/361>9/10 for a>=15/4, and t(1-t)>=4/25 on [1/2,4/5], we obtain, for a<b in this range by evaluating at t_n(a),

    m_n(b) <= m_n(a) - (18/125)(b-a).

The minima are continuous and uniquely attained. They are positive at 15/4 and negative at 4, using the exact negative quartic value at t=2/3 (all finite n>=3 and the full sum are <= that quartic, by alternating pairing). Thus each has unique zero a_n in (15/4,4). The finite criterion and corrected entire theorem give real-rootedness iff a>=a_n (a_infinity=a_0); n=2 gives a_2=2+sqrt(7)>4 by its discriminant, and n=1 is always real-rooted, threshold 1 in the allowed range. Strict convexity and the strict exterior sign tests prove precisely one double negative root at threshold, all other roots simple, and all simple above. For a>=15/4 the first-disk Rouché argument of the corrected proof applies to every finite n>=3, because its tail bound is absolute. For all k>=2 with k<=n-1, q_(k+1)>=7/2 ensures a strict sign via J §3's estimates, also when the right second term is absent; the n-2 alternating exterior sign gaps from rho_2>p_2 through infinity yield n-2 simple negative roots. Thus below the threshold but a>=15/4 the first pair is simple nonreal conjugate and the exterior roots are simple negative.

Pointwise strict alternation and positive minimizers imply strict ordering of minima: odd m_n increase, even m_n decrease, and m_odd<m_infinity<m_even. The strict comparison is obtained by evaluating the smaller function at the larger function's minimizer. Strict decreasing dependence on a therefore gives

    1=a_1<a_3<a_5<...<a_0<...<a_6<a_4<a_2.

## 3. Explicit stronger supergeometric bound and exact leading gap

For a>=15/4 and t<=4/5, term magnitudes satisfy

    A_j t^j <= (964/1125)^j (15/4)^(-j(j-3)/2)     (j>=3).

Indeed c_j<=a^(-j(j+1)/2), a²+1<= (241/225)a², and t<=4/5. The alternating remainder at either of the two minimizers t_n(a),t_infinity(a) is bounded by the first omitted magnitude, so comparison at these minimizers yields |m_n(a)-m_infinity(a)|<=epsilon_n, where

    epsilon_n=(964/1125)^(n+1) (15/4)^(-(n+1)(n-2)/2).

At a=a_0 and using the uniform slope between a_0 and a_n this gives

    |a_n-a_0| <= (125/18) epsilon_n, n>=3.

This proves both parity limits equal the corrected threshold; the explicit constant is much smaller than the earlier coarse slope bound.

There is also a sharp leading asymptotic, with t_0 the unique minimizer at a_0 and d=-G_a(a_0,t_0)>0:

    a_n-a_0 ~ (-1)^n A_(n+1)(a_0) t_0^(n+1) / d.

Here the symbol means that the ratio to the displayed signed nonzero expression tends to 1. Put E_n=A_(n+1)(a_0)t_0^(n+1). The alternating remainder at (a_0,t_0) is asymptotic to its first term since the ratio of successive magnitudes tends to zero; hence G_n(a_0,t_0)=(-1)^n E_n(1+o(1)). The derivative remainder is O(n E_n/t_0), by the same decreasing ratios for derivative magnitudes. Since G_t(a_0,t_0)=0, the strong convexity lower tangent gives

    G_n(a_0,t_0)-2 G_(n,t)(a_0,t_0)^2 <= m_n(a_0) <= G_n(a_0,t_0).

The squared derivative error is o(E_n) by supergeometric decay, so m_n(a_0)=(-1)^n E_n(1+o(1)). For a in a compact neighborhood of a_0, the minima are interior and unique with second derivative bounded below, so they depend differentiably on a by the implicit-function theorem, and m_n'=G_(n,a)(a,t_n(a)). Uniform convergence of G_n, G_(n,a) on the compact rectangle follows from the Gaussian coefficient bound and the polynomial-in-j logarithmic derivative bound in the corrected proof. If b_n lies between a_n and a_0, then b_n->a_0 and t_n(b_n)->t_0 by compactness, uniform convergence and uniqueness; thus m_n'(b_n)->-d. The mean-value theorem between a_n and a_0 gives the asserted leading asymptotic.

This rigorously implements the author's suggested finite-section scheme in [CIRM 2023 slides](https://www.cirm-math.fr/RepOrga/2892/Slides/HishaNguyen_CIRM_2023.pdf#page=50), but with the corrected limit, not the erroneous interval. The indexed slide text was available; rendered page retrieval failed. The general finite criterion and leading asymptotic are new companion author-level results, awaiting independent review. A84's distinct finite-section theorem is independently accepted here: its §3A bounds the parameter derivative by a decreasing alternating tail; §3B correctly handles the final finite circle using the always present left second neighbor and a positive shifted polynomial; §3C threshold, parity and error arguments follow. Its conservative error bound is valid. The two approaches independently give the same finite thresholds and classification.

## 4. Formal support

[FiniteSections19.lean.gz](../formal/FiniteSections19.lean.gz), compressed Git blob fdbc85f4679413dd1580b72162041dd8dd2595ae, raw blob 5e6e70baaa211f0139442beca67b128a593dedd4. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Eleven checked declarations: evenDecrease, oddIncrease, oddEvenAdjacent, cubicFactor, momentExclusion, q3LowerCleared, slopeBCleared, slopeT, slopeProduct, derivativeUpperRegion, constants. Kernel axioms only propext, Classical.choice, Quot.sound. These are rational algebra and unbounded finite-sequence parity lemmas, not an end-to-end analytic formalization; the real-root counting, uniform convergence, implicit-function and sharp asymptotic bridges are prose. No extra original count.
