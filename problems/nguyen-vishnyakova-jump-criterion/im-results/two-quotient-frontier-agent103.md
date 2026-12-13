# Sharp two-quotient frontier for the second nonreal pair

Agent 103, 2026-12-13. **New companion theorem; independent review and external priority clearance pending.** It refines the already verified Nguyen–Vishnyakova jump-removal question and the A84/A124/A31 sharp fixed-initial-quotient results. It is not a second original-problem count.

## 1. Statement

Let f(z)=sum a_j z^j be a positive-coefficient entire function, or a positive-coefficient polynomial of degree N>=3. Put p_j=a_(j-1)/a_j and q_j=p_j/p_(j-1) (j>=2). Assume the available quotients are nondecreasing and B=q_2>=14/5. Count nonreal zeros with multiplicity. For an entire function, if there is a crossing q_m<4<=q_(m+1), use the last quotient Q=q_m below 4. In the finite case use the same crossing when present, or m=N and Q=q_N<4 when all quotients are below 4. Cases with no such m>=3 have at most two nonreal zeros (zero when B>=4). An exceptional index m=3 also allows at most two nonreal zeros.

Let C=1+sqrt(5). For 14/5<=B<C, define

    F_(B,Q)(t)=1-Q t(1-t)-t^3+t^4/(BQ).

There is a unique number Theta(B)>C such that min_(0<=t<=1) F_(B,Theta(B))(t)=0. It is strictly decreasing and continuous, with Theta(C)=C by continuous extension. Exact bounds are

    3.245 < Theta(3) < 3.246,
    3.253 < Theta(14/5) < 3.254.

If m>=4 and Q>=Theta(B), f has at most two nonreal zeros. For a prescribed pair (B,Q) with 14/5<=B<C and B<=Q<4, the exact maximum among all admissible sequences with this initial quotient and last pre-crossing quotient (or finite terminal quotient) is

    4 if Q<Theta(B),
    2 if Q>=Theta(B).

Both maxima are attained in the entire class, with m=4 and a constant sufficiently large tail q_j=M for j>=5, and in the finite class by degree four with (q_2,q_3,q_4)=(B,Q,Q). This is a maximum over lengths m>=4, not a sharp claim for each fixed m>4.

For B>=C, the A84/A31 fixed-B upper bound of two applies; for B>=4 there are none. This separates the effect of the *initial* quotient from the independent obstruction at the *end of the low-quotient prefix*. The two-quotient phase diagram of A124 instead fixes q_2,q_3 and classifies LP-I completions; it is a different question.

## 2. A self-contained good-circle estimate, including finite endpoints

Normalize a_0=a_1=p_1=1; this does not change q_j or root counts. The same coefficient recurrence constructs entire functions of order zero for all infinite quotient lists here, since a_j<=(14/5)^(-j(j-1)/2). For k>=2 with both adjacent terms present, let rho_k=sqrt(p_k p_(k+1)), s=sqrt(q_(k+1)), and H_k(w)=f(rho_k w)/(a_k rho_k^k w^k) on |w|=1. The central Laurent coefficient is 1, the two distance-one coefficients are 1/s, and the sum d of the two distance-two coefficients (zero beyond an endpoint) is positive and at most 2/((14/5)s^2). In detail the left one is 1/(q_k s^2); the right one, when present, is 1/(q_(k+2)s^2).

The sum of absolute magnitudes beyond distance two is at most d/12: the first outward ratio on either side is at most 1/((14/5)^2 s)<1/13, and later ratios decrease. Here s>167/100, (14/5)^2*(167/100)>13. For x=Re w, the central five terms have real part 1+2x/s+d(2x^2-1). This is minimized at x=-1 since (14/5)s>4 and hence 2/s>=4d. Equivalently, subtract the value at -1 and factor (x+1)(2/s+2d(x-1)). Thus

    Re H_k(w) >= 1-2/s+(11/12)d.

This is positive if q_(k+1)>=4, including a finite last circle (the left second neighbor is present). If q_(k+1)<4 and q_(k+2)<4 with the latter present, monotonicity gives d>=s^-4+1/(4s^2). Multiplying by s^4, the lower bound is positive because, with x=s-167/100>=0,

    s^4-2s^3+(11/12)(1+s^2/4)
    = x^4+(117/25)x^3+(208277/30000)x^2
      +(3992803/1500000)x+2824019/150000000 > 0.

The normalized curve lies in the right half-plane, so has winding zero; the removed monomial contributes k. By the argument principle the disk contains exactly k zeros and no boundary zeros, and (-1)^k f(-rho_k)>0. This reconstructs the known A31 good-circle conclusion at 14/5 by a short central-five bound, and includes the finite endpoint. No new count for that overlapping conclusion.

All circles are good except at most k=m-1 as specified in §1. The radii are strictly ordered; for entire functions they tend to infinity. Between adjacent good indices there is exactly one zero counted with multiplicity, necessarily simple and negative real by conjugation and positive coefficients. In a finite polynomial with last circle good, the exterior contains exactly one simple negative real zero as well. If the sole missing circle is k=2, the first good disk contains three zeros, so at most one nonreal pair by conjugation (degree three terminal is the same). For m>=4 there are two zeros in the first disk, and two in the annulus surrounding the missing circle (or exterior of the final good circle when m=N). Everywhere else the zeros are simple and real. Thus the general upper bound is four. With no missing circle the bound is two.

## 3. The contact curve and exact rational brackets

Write P_B(t)=F_(B,B)(t). Direct expansion gives

    4 B^2 P_B(t)=(2t^2-B^2 t+2B)^2-B(B-2)(B^2-2B-4)t^2.

For 14/5<=B<C this is strictly positive on all of R, since B^2-2B-4<0. At B=C it is a square with a zero in (0,1): the quadratic inside the square is positive at 0 and equals -2 at 1. Therefore min F_(B,C)>0 for B<C (the t^4 coefficient strictly increases when replacing C by B at t>0, and F(0)=1). On [0,1], F strictly decreases as either B or Q increases for every t>0. For fixed B,Q in the relevant range the minimum is attained at t>0, because F(1)=1/(BQ)<F(0)=1. Consequently the minimum is continuous and strictly decreasing in Q, and strictly decreasing in B as well. For B=14/5, Q=33/10, t=7/10, F=-661/66000<0. Hence for each 14/5<=B<C the unique contact Theta(B) belongs to (C,33/10), is strictly decreasing in B, and extends continuously to C at B=C. Continuity follows from joint continuity of the minimum on compact t-domain, uniqueness, and compactness of the contact interval.

At contact, the minimizer t_B is interior because both endpoint values are positive. It is unique since F''(t)=2Q-6t+12t^2/(BQ)>0 on [0,1] for Q>C>3. Also t_B>1/Theta(B): for 0<=t<=1/Q the expression 1-Q t+t^2(Q-t)+t^4/(BQ) is strictly positive. The contact and derivative equations yield the exact parametric algebraic representation

    Q=(4-t^3)/(t(3-2t)),
    B=t^5(3-2t)^2/((4-t^3)(1-t)^3(1+t)),

with t=t_B in (0,1). Indeed t F'-4 F=0 gives Q t(3-2t)=4-t^3, and substitution into F=0 yields (3-2t)t^4=BQ(1-t)^3(1+t). Positive denominators justify elimination.

Here are interval-wide rational brackets, not sampled numerical evidence. For fixed Q>3 and t0 in [0,1], F''>=2(Q-3) on the interval, so completing a square in the Taylor lower bound gives

    min F >= F(t0)-F'(t0)^2/(4(Q-3)).

For B=3,Q=649/200,t0=71/100 this lower bound equals 15358387439/371499282000000>0. At Q=1623/500 and the same t0, F=-4066103/24345000000<0. For B=14/5,Q=3253/1000,t0=353/500 the lower bound is 1141045395057453/6559258278650000000>0. At Q=1627/500 and the same t0, F=-118740847/2847250000000<0. The Lean certificates prove the lower positivity for every rational t in the interval by exact square completion; the displayed real Taylor argument proves the same bounds over R.

## 4. Universal restoration of the second pair

For m>=4, set Q=q_m, u=q_(m-1), v=q_(m-2), so B<=v<=u<=Q. If Q>=Theta(B), choose t=t_B, giving F_(B,Q)(t)<=0, with 1/Q<t<1. Set y=p_(m-1)/t; then p_(m-1)<y<p_m. Reverse the prefix through degree m in f(-y), dividing by its signed final term. Its degree-j magnitude in the reversed variable is (a_(m-j)/a_m)(t/p_(m-1))^j. The first five terms are exactly

    R_4(t)=1-Q t+Q t^2-Q t^3/u+Q t^4/(u^2 v).

In particular, R_4<=F_(B,Q). One way to check the comparison is to multiply the difference F-R_4 by BQ u^2 v, which gives

    v t^3 (Q-u)(BQ u-t(Q+u)) + Q^2 t^4(v-B) >= 0.

All factors have the required signs: B,u>=14/5 and t<=1, so BQ u>=2Q>=Q+u. All additional reversed terms begin negative at degree five and decrease strictly in magnitude: successive ratios are p_(m-j)*t/p_(m-1)<=t<1 after the first term. Their alternating sum is nonpositive. If original terms beyond degree m exist, their normalized alternating sum begins negative and is strictly negative since y<p_m<p_(m+1) and the successive ratios decrease. Therefore

    (-1)^m f(-y)/(a_m y^m) <= F_(B,Q)(t) <= 0,

with strict inequality for the entire class. The point y lies strictly between the neighboring good radii rho_(m-2) and rho_m, or above rho_(N-2) in the terminal case. Their signed real values have the same strict sign, opposite to the value at y when strict. For terminal polynomials use the strict eventual sign at positive infinity. By the intermediate value theorem there are two real zeros in this two-zero region when strict. At equality, if the function changes to the opposite sign anywhere in this region we again have two distinct zeros; otherwise the zero at y is of even multiplicity at least two by real analyticity. Thus both zeros in the exceptional annulus/exterior are real counting multiplicity. The first disk is the sole remaining possible location of a nonreal pair.

This uses only the local quartic extremum, not an assumed first-root witness and not a uniform lower bound q_2>=C.

## 5. Sharpness for every prescribed (B,Q)

Use the actual degree-four positive polynomial with q_2=B,q_3=q_4=Q, normalized a_0=a_1=1. In the original scaled negative variable w, its value is

    G(w)=1-Bw+Bw^2-(B/Q)w^3+(B/Q^3)w^4.

The reversed quartic is exactly F_(B,Q)(t), related by

    F_(B,Q)(t)=t^4 G(Q/t)/(BQ)  (t!=0).

Thus the root counts with multiplicity coincide under reciprocal rescaling; neither quartic has zero at the origin. We show F>0 outside [0,1] for every B in [14/5,C) and B<=Q<4, including the supercritical regime.

For t<=0 each term of 1-Q t+Q t^2-t^3+t^4/(BQ) is nonnegative except none, and the constant is positive.

For 1<=t<=2, write F=-(t-1)^3+(Q-3)t(t-1)+t^4/(BQ). If Q>=3, t^2>=4(t-1), so t^4>=16(t-1)^2>=16(t-1)^3, and BQ<16 gives strict positivity. If Q<=3, then BQ<=9, Q-3>=-1/5, and

    9F >= t^4-9(t-1)^3-(9/5)t(t-1)
         =1+(11/5)x+(21/5)x^2-5x^3+x^4
         >=1+(7/5)x+x^4>0,

where x=t-1 in [0,1]; use x^3<=x^2<=x.

For 2<=t<=Q<4, compare with the positive P_B:

    F-P_B=(Q-B)t(t-1)-(Q-B)t^4/(B^2 Q)>=0.

Indeed t^2<=(16/3)(t-1) on [2,4] by (4-t)(3t-4)>=0, so t^3<=(16/3)Q(t-1)<=B^2 Q(t-1) since B>=14/5.

For t>=Q, set w=Q/t in (0,1]. Then

    G(w)-P_B(w)
      =(Q-B)w^3/Q * (1-(Q^2+QB+B^2)w/(B^2 Q^2))>=0,

because B<=Q and 3/B^2<1. By the reciprocal identity F>0 in this last region. All real roots therefore lie in (0,1).

If Q<Theta(B), F is strictly positive there too, so the quartic has four nonreal roots. If Q>=Theta(B), F has a nonpositive interior minimum and positive endpoint values; it is strictly convex there because Q>=Theta(B)>3. Consequently it has exactly two real roots counted with multiplicity (one double root at contact, two simple roots above contact) and two nonreal roots. The double root is exactly double because F''>0.

For the entire class append q_j=M>=4 for all j>=5 and let M tend to infinity. The actual entire scaled functions G_M converge locally uniformly to G: the first omitted coefficient tends to zero and the remaining coefficients are dominated by the common Gaussian bound arising from q_j>=14/5, on every compact disk. Disjoint small disks around the finitely many distinct nonreal zeros of G, avoiding R, and Rouché preserve their total multiplicity for all sufficiently large finite M. The universal bounds from §§2 and 4 give the exact corresponding maxima 4 and 2. This also covers contact equality, without assuming the two real roots of the limiting quartic are distinct.

## 6. Independent review, formalization, and scope

I independently reconstructed the exact A19 manuscript [reversed-prefix-proof-agent19.md](reversed-prefix-proof-agent19.md), blob b74fc77286b37a1ecc94b155ecb6fb7370304c65, and ACCEPT its original theorem. The order-zero necessity, exact Laurent coefficients, Jacobi product winding, sign-test polynomials, exceptional reversed prefix (including the t<=4/5 witness restriction and arbitrary-length product discrepancy), strict tail transfer at a zero witness, and final zero count all hold. The source [arXiv:2008.04754v3](https://arxiv.org/pdf/2008.04754v3), p.6, text lines 347–358, states the extra-jump-hypothesis question after Theorem 1.3, with thresholds 0.525 and 3.4303; PDF text checked, screenshot endpoint failed. Scoped searches for the exact question, thresholds, and later author work found no prior removal of both restrictions; original priority CLEAR within that scope. A84+A126 already promoted it, so no change in count.

I also independently ACCEPT the exact A84 [circle and sharp nonreal bound proof](review-circles-agent84.md), blob f4aa94999a73667d6769d737cb8a3b19e4d05598, §§2–3, including finite terminal equality and sharp examples, and the A31 lower-range good-circle conclusion used above. The new two-parameter frontier is strictly stronger than the fixed-B maximum, and is distinct from the fixed-prefix completion theorem of A124. Nearby published work includes Nguyen–Vishnyakova, [arXiv:2101.11757](https://arxiv.org/abs/2101.11757), whose zero bound depends on an index attaining a constant-quotient threshold and is not the sharp (B,Q) extremum proved here. The constant-quartic threshold C is known. A targeted search for monotone quotients, nonreal counts, reverse quartics and the two-quotient threshold did not find this exact frontier. That is author-level scoped evidence, not independent priority clearance.

**Formal evidence.** [JumpFrontier103.lean.gz](../formal/JumpFrontier103.lean.gz), compressed Git blob 86fcc1ecd2510d2bb617d1016cb82959d29879e2, raw blob 018cd2eded52c2de5564d28f32a833d071e91d71. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All 34 named declarations compiled and printed only propext, Classical.choice, Quot.sound. They include actual normalized coefficient and reverse-product recurrences, the actual forward and reverse quartic, arbitrary finite alternating-list range and weak-witness transfer, cleared quartic domination, all-real-axis guard inequalities, monotonicities, convexity numerator, the contact-curve elimination, circle-polynomial positivity, and both interval-wide rational lower/upper brackets. Rational polynomial identities and order inequalities are given explicitly in the manuscript over R as well; compactness, real and complex analysis, and infinite root counts are rigorous prose, not full Lean formalization. Independent review of the new companion requested.
