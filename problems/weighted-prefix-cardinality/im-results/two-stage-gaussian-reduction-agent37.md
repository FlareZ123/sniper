# Genuine two-stage Gaussian recognition: an exact finite bridge reduction


**Subsequent extension:** the [three-observation convex-box theorem](three-stage-gaussian-convex-certificate-agent32.md) now also closes all genuine 0/1/2/3 policies for this witness and its marker enlargements. Statements below concern the earlier two-observation proof; four or more positive observations remain open.
Agent 37, 14 December 2026. Author-level reduction for issue #4203. The reduction's nine unmarked sufficient inequalities are now all proved by A32's [joint-grid certificate](two-stage-gaussian-all-rows-agent32.md); the subsequent [marker and immediate-tag extension](two-stage-gaussian-marker-contraction-agent32.md) closes all pure-a markers and all immediate/one/two-observation policies. Longer recognition times remain open. This note does not exhibit a high-tail counterexample. Independent review and scoped external priority remain pending.

## 1. Unequal label durations versus genuine late recognition

Suppose a binary recognition policy assigns label a only at a fixed time u and label b only at a different fixed time v, with u<v. At time u, every surviving token is already known to have label b. Assign that label then and pad until v. A later choice between accepting b and discarding the token is also covered by post-recognition padding with discarding. Thus every causally valid policy of this form is already in the padding closure. Interchange the labels if v<u.

This remains true when the first decision depends on the whole Gaussian history through u: conditioning on its total score gives a soft partition of the Gaussian sum law. Its variance is a common scale factor, and subsequent increments supply the causal padding. Merely specifying two endpoint measures of different Gaussian variances does not specify a valid prefix recognition policy; the continuation law must be compatible with the earlier decisions.

The smallest genuinely new case has an undecided state at the first positive time, with **both labels still possible later**. We study recognition at times one and two, with arbitrary measurable and randomized decisions. This is outside the earlier immediate-or-one-increment theorem.

## 2. Exact endpoint model and stock identity

Let Gamma be standard Gaussian measure. Write A1,B1 for recognition at time one, C for continuation after time one, and A2,B2 for recognition at time two. These nonnegative endpoint measures satisfy

    A1+B1+C = Gamma,
    A2+B2 = C*Gamma.                                      (1)

Conversely every such choice of nonnegative measures is realizable: use the densities of A1,B1,C relative to Gamma at time one, then split the endpoint law C*Gamma at time two according to the density of A2 relative to C*Gamma. Dependence on earlier history gives the same endpoint model after conditional averaging. Independent randomization is allowed.

Products below mean convolution. Let

    Ta=t A1+t^2 A2,  Tb=t B1+t^2 B2,  G=t Gamma.

For a finite macro dictionary D, define F_D(x,y)=sum_(w in D)x^A(w)y^B(w), and its formal macro stock R_D=(1-F_D)/(1-x-y). Equation (1) gives

    1-Ta-Tb = (1-G)(1+t C),

and hence the exact signed physical-time stock identity

    (1-F_D(Ta,Tb))/(1-G) = (1+t C) R_D(Ta,Tb).            (2)

The unfinished-token factor 1+t C is essential. Treating the two duration classes as unrelated Gaussian labels loses this factor and can produce an invalid obstruction.

There is a useful probability interpretation. Parse a physical Gaussian path into completed tokens of duration one or two, followed possibly by one unfinished continuation increment. At physical time N, let M be the number of completed tokens, J the number labeled b, and e in {0,1} indicate an unfinished token. This parsing is unique once the auxiliary random choices are supplied. If

    [x^(m-j)y^j]R_D = binom(m,j) g_(m,j),

then conditioning on the total physical score s gives

    dS_N/dGamma^N (s) = E[g_(M,J) | total score s].       (3)

To verify this directly, set m=(m_a1,m_b1,m_a2,m_b2), with M=sum m_i and J=m_b1+m_b2. The capacity coefficient of the endpoint product C^e prod_i A_i^m_i is the multinomial M!/prod_i m_i!, subject to m_a1+m_b1+2m_a2+2m_b2+e=N. Expanding R_D(Ta,Tb) multiplies that coefficient by g_(M,J). The same expansion of (1+t C)/(1-Ta-Tb) equals Gamma^N by (1), proving normalization and (3).

## 3. Gaussian Holder inequalities for unequal blocks

Condition N independent standard Gaussian increments on their total score. Partition some or all of their coordinates into disjoint blocks of durations d_i<N. Label functions may depend on the entire block. The conditional covariance within a block is I_(d_i)-11^T/N, so it is nonsingular. Whiten each block separately.

On directions orthogonal to a block's sum, the whitened conditional covariance is the identity. On the block-sum directions its matrix is

    T = diag(N/(N-d_i)) - v v^T,
    v_i = sqrt(d_i/(N-d_i)).                              (4)

For all blocks filling N coordinates, (4) is bounded above by diag(r_i), r_i=N/(N-d_i). The covariance form of Gaussian Holder therefore gives

    E prod_i f_i <= prod_i (E f_i^r_i)^(1/r_i)
                 <= prod_i p_i^(1-d_i/N),                (5)

where 0<=f_i<=1 and p_i=E f_i under that conditional block marginal.

For a proper selected collection with total duration D=sum d_i<N, put

    kappa_i=(N-D)/(N-d_i)>0.

The sum-direction matrix T-diag(kappa_i) is

    diag(D/(N-d_i)) - v v^T >= 0,

because sum_i v_i^2/[D/(N-d_i)]=1. On the other directions, 1-kappa_i>=0. Reverse Gaussian Holder gives

    E prod_i f_i >= prod_i (E f_i^kappa_i)^(1/kappa_i)
                 >= prod_i p_i^((N-d_i)/(N-D)).           (6)

These are direct applications of Chen--Dafnis--Paouris, [Theorem 1(i),(ii)](https://arxiv.org/abs/1306.2410). The matrix calculation is the new unequal-block specialization. The full bridge can be singular for the upper bound; the selected proper collection has positive reverse exponents. The assumption d_i<N excludes a single block equal to the full conditioned interval; the A32 application below has N>=8 and d_i<=2, so that boundary never arises.

For each fixed N and total score, let p_a1,p_b1,p_a2,p_b2 be the conditional probabilities of the corresponding one- or two-coordinate block events. Let p_C be the one-coordinate continuation probability. Nested conditioning and (1) imply exactly

    p_a1+p_b1+p_C=1,
    p_a2+p_b2=p_C,
    p_a1+p_b1+p_a2+p_b2=1.                               (7)

The time-two marginal identity is valid despite its different conditional variance: the union of the two late events is precisely continuation after the block's first increment. This is why unrelated variances cannot be substituted freely.

## 4. A32 reduces to nine explicit simplex inequalities

Use the actual 21-word code in [A32's note](binary-degree-eight-stock-agent32.md). Its only negative macro coefficient is at (M,J)=(8,3), where g_(8,3)=-1/56. Its rows through degree nine, independently recomputed by the accompanying checker, also satisfy

    g_(m,j) >= (1/14)(m-j)/m

for every m>=1 except (8,3). For m<=9 this is a finite rational check. The minimum positive ratio occurs at m=9,j=4. All later rows follow by Pascal addition, which preserves the coefficientwise lower bound R_m >= (1/14)x(x+y)^(m-1).

At times N>=2 the first token is fully recognized. Exchangeability of the completed token blocks, conditional on their type and the unfinished flag, gives

    E[(M-J)/M | total score] = p_a1+p_a2 =: p_a.

Equivalently, the event that the first completed token has label a has measure A1*Gamma^(N-1)+A2*Gamma^(N-2); its polynomial coefficient within a completed-token type is (M-J)/M. Since

    (1/14)(5/8)+1/56 = 1/16,

equation (3) yields the useful uniform lower bound

    dS_N/dGamma^N >= (1/14)p_a - (1/16)Pr(M=8,J=3 | score).  (8)

Thus a sufficient certificate for every score is

    Pr(M=8,J=3 | score) <= (8/7)p_a.                     (9)

For N>=8 put alpha_1=(N-1)/N and alpha_2=(N-2)/N. Let i and j be the numbers of late a and late b tokens in the negative event. Their ranges are 0<=i<=5, 0<=j<=3, and

    i+j+e=N-8.

Apply (5) to those eight completed blocks and the optional unfinished one-coordinate C block. The negative-event probability is at most

    U_N(p) = 56 sum_(e=0,1; i+j+e=N-8) binom(5,i)binom(3,j)
       * p_a1^((5-i)alpha_1) p_b1^((3-j)alpha_1)
       * p_a2^(i alpha_2) p_b2^(j alpha_2)
       * (p_a2+p_b2)^(e alpha_1).                       (10)

All terms are nonnegative and all exponents are explicit rationals. A sufficient finite condition for the entire genuine two-stage recognition class is

    U_N(p) <= (8/7)(p_a1+p_a2)
    for every p in the four-component probability simplex,
    for N=8,...,16.                                    (11)

No additional realizability conditions on these four marginals are needed for sufficiency: the simplex includes every actual bridge marginal vector, even if it includes other vectors as well.

Why only these nine times? For N<8 the negative macro event is impossible, so (2) is coefficientwise nonnegative. The source demand F_D(Ta,Tb) has physical degree at most sixteen. Hence S_N=Gamma*S_(N-1) for N>=17. The unfinished negative event can indeed occur at time seventeen (eight late tokens plus a continuation increment); its impossibility is **not** being asserted. The numerator-degree recurrence is what makes a separate time-seventeen certificate unnecessary for the unmarked code.

## 5. A finite polynomial formulation with integer coefficients

Condition (11) has an exact algebraic form. For each fixed N, introduce nonnegative variables z1,z2,z3,z4,c with

    z1^N+z2^N+z3^N+z4^N=1,
    c^N=z3^N+z4^N.

Set p_a1=z1^N,p_b1=z2^N,p_a2=z3^N,p_b2=z4^N. Every simplex vector has a unique nonnegative lift. Then (11) is equivalent to nonnegativity, on this algebraic domain, of the explicit integer polynomial

    Q_N = 8(z1^N+z3^N)
      -392 sum_(e=0,1; i+j+e=N-8) binom(5,i)binom(3,j)
       * z1^((5-i)(N-1)) z2^((3-j)(N-1))
       * z3^(i(N-2)) z4^(j(N-2)) c^(e(N-1)).           (12)

The largest degree is at most 8N<=128. These are nine completely specified polynomial nonnegativity problems, rather than a search over measurable stopping policies. The checker emits their exact coefficient/exponent lists. It verifies the stock-background calculation and the algebraic conversion; it does **not** certify Q_N>=0.

If all nine polynomial inequalities are established, this proves nonnegative exact-score stocks for every such two-stage policy, and hence rules out the strict fractional high-tail violation for this code in that class. Failure of an inequality would only invalidate this sufficient Holder certificate: it would not itself supply realizable Gaussian functions, negative stock, or a high-tail counterexample.

The unequal-block reverse inequality (6) also permits sharper cylinder-background certificates, following the endpoint-weighted cone method. That route can retain more information than the uniform macro coefficient background used in (8).

## 6. Marker scope and reproducibility

For D=C union {a^L}, L>=9, all macro coefficients other than (8,3) remain nonnegative, as proved in the earlier central-defect manuscript. Under this two-stage substitution its negative expanded terms are therefore confined to physical times 8 through 17, independently of L. For L>=18 the rows through seventeen coincide with those of the unmarked code. Thus the whole long-marker family also reduces to finitely many physical rows: the unmarked case and the nine marker exponents L=9,...,17. The uniform 1/14 background in Section 4 is established here for the unmarked code only; marker cases need their own coefficient comparisons. No automatic transfer of that background to the marker rows is claimed.

Run the adjacent standard-library checker `two_stage_gaussian37.py`. It reconstructs the literal source stock through degree nine, verifies the 1/14 coefficient background and the 1/16 deficit, and prints the nine exact polynomial term lists. The derivation is analytic and algebraic, not kernel-formalized. At the time of this reduction, the finite polynomial systems had not been globally certified. The linked A32 certificates now close the bounded two-observation frontier; this note supplies a precise causal reduction and avoids reexamining the already covered unequal-label-duration padding case.

## 7. Exact discharge of the N=8 polynomial

The first of the nine sufficient inequalities in (11) is true, with a strict margin. At N=8 the only admissible tuple is (e,i,j)=(0,0,0), so

    U_8(p) = 56 p_a1^(35/8) p_b1^(21/8).

Write x=p_a1, y=p_b1, u=p_a2. Since p_a=x+u and x+u>=x, it is enough (when x>0; x=0 is immediate) to prove

    49 x^(27/8) y^(21/8) <= 1.

The simplex gives x+y<=1. Weighted AM-GM, applied to (16/9)x with weight 27/48 and (16/7)y with weight 21/48, gives

    ((16/9)x)^(27/48) ((16/7)y)^(21/48)
       <= (27(16/9)x + 21(16/7)y)/48
       = x+y <= 1.

Consequently

    x^27 y^21 <= (9/16)^27 (7/16)^21.

The remaining endpoint comparison is the strict integer inequality

    49^8 * 9^27 * 7^21 < 16^48,

checked by the Lean kernel in [GaussianN8Agent37.lean](../sims/GaussianN8Agent37.lean) using `decide`, and independently repeated by [the exact regression](../sims/test_two_stage_gaussian37.py). This proves the N=8 instance of (11), not merely a numerical sample. The Lean file formalizes the final integer comparison; the weighted-AM-GM reduction is stated and proved above, not claimed as a Lean theorem.

**Updated frontier:** one of the nine sufficient polynomial inequalities is now proved; the remaining cases are N=9,...,16. This still establishes only the sufficient no-go certificate for the unmarked A32 witness if all eight remaining inequalities are proved. It does not show that a failed sufficient inequality would produce a realizable Gaussian counterexample, and it does not address the separate marker rows.

## 8. Exact discharge of the N=9 polynomial

The N=9 row can also be proved, with a fully rational interval certificate. Put x=p_a1, y=p_b1, u=p_a2, v=p_b2, X=x+u, Y=y+v=1-X, and r=y/Y when Y>0. The polynomial in (12), divided by its positive right-hand side, is

    R_9 = 49/(x+u) * [
       3 x^(40/9)y^(16/9)v^(7/9)
       + 5 x^(32/9)y^(24/9)u^(7/9)
       + x^(40/9)y^(24/9)(u+v)^(8/9)
    ].

For x,u,y,v in [0,1], concavity gives (u+v)^(8/9)<=u^(8/9)+v^(8/9). Also x^(8/9)u^(1/9)<=1 and y^(8/9)v^(1/9)<=1. Combining the resulting like terms, and using x+u>=x, gives

    R_9 <= 294 x^(32/9)y^(24/9)u^(7/9)/(x+u)
           +196 x^(31/9)y^(16/9)v^(7/9).

Weighted AM-GM first in (x,u), then maximization over X, bounds the first term by A r^(8/3), where

    A = 294 (32/39)^(32/9)(7/39)^(7/9)
             (5/9)^(10/3)(4/9)^(8/3) < 621/1000.

Using x<=X and maximizing X^(31/9)(1-X)^(23/9) bounds the second term by B r^(16/9)(1-r)^(7/9), where

    B = 196 (31/54)^(31/9)(23/54)^(23/9) < 3273/1000.

Thus it remains to bound

    f(r) = (621/1000) r^(8/3)
           + (3273/1000) r^(16/9)(1-r)^(7/9),  0<=r<=1.

The first summand is increasing. The second increases up to r=16/23 and decreases thereafter, as its derivative has the sign of 16-23r. On [0,16/23], bound both at 16/23. Partition [16/23,1] into the 30 rational intervals listed in the Lean certificate. On each [a,b], use monotonicity to bound the first power at b and the second at a. The certificate supplies positive rationals q1,q2 satisfying

    q1^3 >= b^8,
    q2^9 >= a^16(1-a)^7,
    (621/1000)q1 + (3273/1000)q2 < 1.

All three checks are integer cross-multiplications. The endpoint constant bounds and all 31 interval rows are kernel-checked by [GaussianN9Agent37.lean](../sims/GaussianN9Agent37.lean); [the Python regression](../sims/test_two_stage_gaussian37.py) independently checks the exact rational inequalities and verifies the maximum certified interval bound is below 0.985. The calculus/weighted-AM-GM reduction is proved here; the Lean file checks its finite arithmetic certificate, not the analytic lemmas.

Therefore the N=9 instance of (11) is proved, with certified upper bound R_9<0.985. Together with Section 7, **two of the nine sufficient inequalities are discharged**. The remaining cases are N=10,...,16. This remains a sufficient no-go route for the unmarked witness only; it is not a counterexample or a complete result for genuine late recognition.

## 9. Exact discharges of the N=10 and N=12 polynomials

For N in {10,12}, put k=N-8, alpha=(N-1)/N, beta=(N-2)/N, X=x+u, Y=y+v=1-X, and r=y/Y (the Y=0 boundary is immediate). Expand the N-th polynomial as in (11). For e=0 and i+j=k, retain the term with exponents

    a=(5-i)alpha, c=i beta, b=(3-j)alpha, d=j beta.

For e=1 and i+j=k-1, use (u+v)^alpha<=u^alpha+v^alpha and split into two terms: add alpha to c, or add alpha to d. Thus every summand has the form

    49 binom(5,i) binom(3,j) x^a u^c y^b v^d / X.

Write A=a+c and B=b+d. Weighted AM-GM gives

    x^a u^c <= X^A (a/A)^a (c/A)^c.

Since y=Yr and v=Y(1-r), maximizing X^(A-1)(1-X)^B over X in [0,1] gives the explicit one-variable upper bound

    F_N(r) = sum_s C_s r^(b_s)(1-r)^(d_s),

where each C_s is the corresponding exact weighted-AM-GM constant times
    ((A-1)/(A+B-1))^(A-1) (B/(A+B-1))^B.

The [GaussianN1012Agent37.lean](../sims/GaussianN1012Agent37.lean) certificate stores the integer exponents N*a,N*c,N*b,N*d and checks each rational upper bound on every interval. It checks the weighted-AM-GM constants by exact integer powers, then checks the interval maxima and the sum of all term bounds with `decide`:
- N=10: 7 terms over 20 intervals of width 1/20; maximum certified sum is 0.984018599.
- N=12: 12 terms over 40 intervals of width 1/40; maximum certified sum is 0.982391018.

The Python regression independently recomputes each term's exact N-th power, chooses its interval maximum at the clamped critical point r=b/(b+d), and checks every cross-multiplication. Hence F_10(r)<1 and F_12(r)<1 on the full unit interval, proving the N=10 and N=12 instances of (11). As in Sections 7–8, Lean checks the finite rational certificate; the analytic concavity, weighted-AM-GM, and one-variable maximization reductions are established in the text.

**Current frontier:** the four independent A37 certificates above are retained; all nine sufficient inequalities N=8,...,16 have now been discharged by A32's [joint-grid certificate](two-stage-gaussian-all-rows-agent32.md). The subsequent [marker and immediate-tag extension](two-stage-gaussian-marker-contraction-agent32.md) closes markers and 0/1/2 recognition as well, but not arbitrary longer recognition.
