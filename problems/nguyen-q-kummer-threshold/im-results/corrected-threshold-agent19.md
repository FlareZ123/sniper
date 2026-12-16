# Corrected q-Kummer threshold, a 30-decimal rigorous bracket, and the complete first-pair transition

Agent 19, 2026-12-13. Author-level complete proof of the qualitative witness-monotonicity conjecture (Nguyen, arXiv:1912.10035v1 Conjecture 1.3) and disproof of the false decimal interval repeated in the later thesis Conjecture 2.12 and CIRM 2023 Conjecture 1. No count promotion until two independent nonauthor reviews and scoped priority clearance. A12's [initial candidate](threshold-proof-agent12.md), exact blob cd8654014c9161264c70983b86f77c55ba2c79bb, has a correct compact-interval derivative argument, but **cannot be accepted as stated** because its use of published Theorem 1.2(ii) is invalid. The proof below extends the derivative argument to the whole upper range and proves the real-zero criterion independently, without using either published Theorem 1.1 or 1.2. The large-circle count uses the same bilateral-theta technique as A12's concurrent general eventual-real-zeros candidate.

## 1. Literal statement and theorem

For a>1 let

$$
F_a(z)=\sum_{j=0}^\infty c_j z^j,\quad
c_j=\frac{1}{\prod_{i=1}^{j}(a^i+1)},\quad c_0=1.
$$

Put \(p_j=c_{j-1}/c_j=a^j+1\), \(q_j=p_j/p_{j-1}\), \(B=q_2=(a^2+1)/(a+1)\), and \(G(a,t)=F_a(-(a^2+1)t)\). The original sign witness is \(1/B<t<1,\ G(a,t)\le0\). The source is [arXiv:1912.10035v1](https://arxiv.org/pdf/1912.10035), p.4; the later [CIRM 2023 slides, pp.18–19](https://www.cirm-math.fr/RepOrga/2892/Slides/HishaNguyen_CIRM_2023.pdf#page=48) explicitly assert the ray threshold in the interval [3.90155,3.91719]. These are the literal coefficients, not a rescaled parameter convention.

**Theorem.** There is a unique \(a_0\) such that \(F_a\) belongs to the Laguerre–Pólya class iff \(a\ge a_0\), equivalently iff the sign witness exists, with strict rational bracket

$$
3.964228020707802795955864863312<a_0<
3.964228020707802795955864863313.
$$

In particular every existing witness persists strictly for larger a, proving the 2019 qualitative conjecture. The additional published interval is false, and so is Theorem 1.2(ii) of the 2019 preprint (the corresponding bound is also repeated in the 2022 thesis and published-paper review). For every \(a\) with \(B\ge3\), all but the first two zeros (counted with multiplicity) are simple and negative real; the first two lie strictly inside \(|z|<a^2+1\) and are a simple nonreal conjugate pair if \(a<a_0\), a double negative real zero if \(a=a_0\), and two simple negative real zeros if \(a>a_0\). In particular there are no other multiple zeros for \(a\ge a_0\). For all \(a\ge15/4\), \(G(a,\cdot)\) is strongly convex on [0,1] and has its unique minimum in (1/B,1).

## 2. A necessary LP condition and the first disk

The coefficients satisfy \(c_j\le a^{-j(j+1)/2}\), so the series is entire of order zero: complete the square in the exponent of \(r^j a^{-j(j+1)/2}\) and sum the resulting Gaussian to obtain \(\log M(r)=O_a((\log r)^2+1)\). For real entire functions of order zero, having only real zeros is equivalent to LP by Hadamard genus-zero factorization and its finite partial products; positive coefficients exclude nonnegative zeros.

If \(F_a\) is LP, rescale its argument to make the coefficient of z equal to 1 and write its negative-zero reciprocal magnitudes as positive \(x_i\). The product expansion gives elementary symmetric sums \(e_1=1,e_2=1/B,e_3=1/(B^2 q_3)\). The power sums are \(s_1=1,s_2=1-2/B,s_3=1-3/B+3/(B^2q_3)\). Cauchy–Schwarz \(s_2^2\le s_1s_3\) yields \(q_3(4-B)\le3\). But \(q_j=a-(a-1)/(a^{j-1}+1)\) strictly increases to a; \(B>1\), and \(1<B<3\) gives \(B(4-B)>3\). Thus LP requires \(B\ge3\). This is also the elementary necessary condition in Nguyen's earlier paper. Since B increases in a and \(B(7/2)=53/18<3\), this requires \(a>7/2\).

Let \(A_j=c_j(a^2+1)^j\), \(C=A_3=(a^2+1)^2/((a+1)(a^3+1))\), \(R_j=(a^2+1)/(a^j+1)\). Then \(A_1=A_2=B,\ A_3=C,\ A_j/A_{j-1}=R_j\). If \(B\ge3\), compare \(F_a((a^2+1)w)\) on \(|w|=1\) with \(Q(w)=1+Bw+Bw^2\). For \(x=\Re w\),

$$
|Q(w)|^2-1=2B(x+1)(2x+B-1)\ge0.
$$

Both roots of Q are inside the unit disk: if \(B<4\), their common modulus is \(1/\sqrt B\); if \(B\ge4\), they are \((-1\pm\sqrt{1-4/B})/2\). The absolute tail starting at index 3 is at most \(C/(1-R_4)<1\). Indeed, after clearing positive denominators the latter strict inequality is equivalent to

$$
(a+1)(a^3+1)(a^4-a^2)-(a^2+1)^2(a^4+1)
=a^7-3a^6-a^4-a^3-3a^2-1>0.
$$

For \(a\ge7/2\), the first two terms are at least \(a^6/2\), while the absolute sum of the remaining terms is at most \(4a^4\), and \(a^2/2>4\). Rouché therefore gives precisely two zeros inside \(|z|<a^2+1\) and none on its boundary.

## 3. Every exterior zero is negative and simple when B>=3

Put \(\rho_k=\sqrt{p_k p_{k+1}}\). For \(k\ge2\), we have the strict sign \((-1)^k F_a(-\rho_k)>0\). To see this, divide by the positive central magnitude \(c_k\rho_k^k\). The two adjacent terms have magnitude \(q_{k+1}^{-1/2}\). The two positive second neighbors have magnitudes \(1/(q_kq_{k+1})\) and \(1/(q_{k+1}q_{k+2})\), each at least \(1/a^2\). The two negative third neighbors (omit the left one if k=2) are at most \(1/(27q_{k+1}^{3/2})\), since every q>=3. Each subsequent tail is nonnegative by grouping positive even-distance and negative odd-distance terms: both magnitudes decrease strictly outwards, since p increases and \(p_k<\rho_k<p_{k+1}\). Thus the normalized sign is at least

$$
1-\frac{2}{\sqrt{q_{k+1}}}+\frac2{a^2}
-\frac2{27q_{k+1}^{3/2}}.
$$

For \(7/2<a\le15/4\), use \(q_{k+1}\ge q_3\ge a-1/4>13/4\) (because \(a^2+1\ge4(a-1)\)) and \(2/\sqrt{13/4}<10/9\); the bound is greater than \(1-10/9+32/225-1/75=4/225\). For \(15/4\le a\le14/3\), \(q_{k+1}\ge7/2\), \(2/\sqrt{7/2}<15/14\); the bound is greater than \(1-15/14+9/98-1/80=31/3920\). The third-neighbor bounds use \(\sqrt{13/4}>9/5\). For \(a\ge14/3\), \(B\ge B(14/3)=205/51>4\), so keeping only the central and adjacent terms and grouping each remaining alternating tail proves strict positivity directly.

We also need the exact zero count inside \(\rho_k\) for large k, not merely sign alternation. Here is an independent proof for this family. Normalize for \(w\ne0\):

$$
H_k(w)=\frac{F_a(p_k w)}{c_k(p_k w)^k}=
\sum_{j=-k}^\infty b_{k,j}w^j.
$$

Multiplying consecutive coefficient ratios gives \(b_{k,j}=\prod_{s=1}^j q_{k+s}^{-(j-s+1)}\) if \(j\ge0\), and \(b_{k,-l}=\prod_{s=0}^{l-2}q_{k-s}^{-(l-1-s)}\) for \(1\le l\le k\); other coefficients zero. With \(q_i\ge3\), the common bound \(b_{k,j}\le3^{-j(j+1)/2}\) supplies summable domination on every compact annulus. Since \(q_i\to a\),

$$
H_k(w)\longrightarrow T_a(w)=\sum_{j\in\mathbb Z}a^{-j(j+1)/2}w^j
$$

locally uniformly in \(\mathbb C^*\). The Jacobi triple product, with \(r=1/a\), reads

$$
T_a(w)=\prod_{m\ge1}(1-r^m)(1+w r^m)(1+w^{-1}r^{m-1}).
$$

On \(|w|=\sqrt a\), all nonconstant factors are \(1+u\) with \(|u|<1\), their deviations are summable, and the constant product is positive. Consequently T is nonvanishing with winding zero, by finite products and uniform convergence. The moving circle \(|w|=\rho_k/p_k=\sqrt{q_{k+1}}\) tends to this circle. Uniform convergence implies the normalized function has winding zero there for all sufficiently large k; undoing the monomial normalization gives exactly k zeros of F inside \(\rho_k\), by the argument principle.

Since \(\rho_2>a^2+1\) and the radii increase, the strict real signs yield a root in each interval \((-\rho_j,-\rho_{j-1})\) for \(j=3,\dots,k\). Together with the two roots in the first disk these exhaust the exact count k, for arbitrarily large k. Therefore each indicated exterior root is simple, and no other zero exists outside the first disk. This count works without assuming either of Nguyen's quoted theorems.

## 4. Excluding all small parameters

For all a>1, \(0<C<1\), since \((a+1)(a^3+1)-(a^2+1)^2=a(a-1)^2>0\). Alternating terms of index >=3 decrease in magnitude on \(0<t\le1\); hence

$$
G(a,t)\ge1-Bt(1-t)-Ct^3.
$$

If \(B\le3\) this is strictly positive for \(0<t<1\), since \(1-3t(1-t)-t^3=(1-t)^3\). LP was already excluded for B<3. For \(B\ge3,\ a\le15/4\), we have \(a>7/2\), \(B\le241/76\), and \(C\le9/10\). The latter follows from
\(C'=(a-1)(a^2+1)(a^2-4a+1)/[(a+1)^3(a^2-a+1)^2]\): its only critical point on [7/2,4] is a minimum, and both endpoint values \(2809/3159,\ 289/325\) are less than 9/10. Thus G is bounded below by \(P(t)=1-(241/76)t(1-t)-(9/10)t^3\). Here \(P''(t)\ge179/190>1/2\) on [0,1], \(P(2/3)=49/1710,\ P'(2/3)=-163/1140\). The quadratic lower tangent gives \(P(t)\ge P(2/3)-P'(2/3)^2=3557/433200>0\). So the first disk contains no negative real zero, and F is not LP by section 2. This removes any reliance on the false published upper bound or even the published lower bound.

## 5. Strong convexity and global strict scaled monotonicity

For \(a\ge15/4,\ 0\le t\le1\), write

$$
G=1-Bt(1-t)-Ct^3(1-R_4t)+\sum_{j\ge5}(-1)^j A_j t^j.
$$

We have \(R_4\le (241/225)a^{-2}<1/12\), \(R_5\le(241/225)a^{-3}<1/40\), and \(R_j\le R_5\) for \(j\ge5\); therefore \(A_j\le(1/480)(1/40)^{j-5}\) there. Since \(j(j-1)\le20\,2^{j-5}\) and \(j\le5\,2^{j-5}\) by induction, the absolute second- and first-t-derivative tail sums on [0,1] are at most 5/114 and 5/456, respectively. All t derivatives and the parameter derivative below are justified by uniform summable domination on compact parameter intervals.

In particular \(G_{tt}\ge2B-6C-5/114\ge17/57>1/4\). At \(t=1/B\), \(G_t\le2-B+5/456<0\), since the combined cubic/quartic derivative is nonpositive there. At \(t=1\), \(G_t\ge B-3C-5/456>0\). Thus G has a unique minimum in (1/B,1). Its endpoint values are positive: for \(0\le t\le1/B\), group \(1-Bt\), \(Bt^2-Ct^3\), and the rest in alternating pairs; at t=1 the grouped lower bound is \(1-C>0\).

Now \(B'=(a^2+2a-1)/(a+1)^2>0,\ C'>0\) on \(a\ge15/4\), because \(a^2-4a+1\ge1/16\). Furthermore \(-R_4'=2a(a^4+2a^2-1)/(a^4+1)^2\ge81/(50a^3)\) by \(a^4+1\le(10/9)a^4\). Logarithmic differentiation gives

$$
\frac{A_j'}{A_j}=\frac{2ja}{a^2+1}-\sum_{i=1}^j\frac{i a^{i-1}}{a^i+1},\qquad
|A_j'|\le A_j j(j+1)/(2a)\quad(j\ge5).
$$

The latter follows by bounding the absolute difference of two nonnegative terms by the maximum of their bounds \(2j/a\) and \(j(j+1)/(2a)\). Rather than bound a above by 4, retain the decaying ratios. Using \(j(j+1)\le30\,2^{j-5}\) gives

$$
\left|\sum_{j\ge5}(-1)^jA_j't^j\right|
\le \frac{15 C R_4R_5}{a(1-2R_5)}t^5
\le C\,K\,a^{-6}t^5,\quad
K=(241/225)^2(300/19).
$$

Since \(K(4/15)^3=14868736/43284375<31/50\), the two other differentiated low-degree terms are nonpositive and

$$
G_a\le -\frac{81C}{50a^3}t^4+C K a^{-6}t^5
<-\frac{C}{a^3}t^4
$$

for \(0<t\le1\). This is global for \(a\ge15/4\), a strengthened form of A12's compact-interval derivative lemma.

## 6. The unique threshold and its zero transition

The minimum \(m(a)=\min_{0\le t\le1}G(a,t)\) is continuous and strictly decreasing on \(a\ge15/4\). Continuity follows from uniform continuity on compact rectangles, and strict decrease follows by evaluating at the previous minimizer, which is positive. Section 4 gives \(m(15/4)>0\), whereas at \(a=4,t=2/3\) the even quartic truncation is an upper bound and equals \(-50149/6765525<0\). Hence exactly one \(a_0\in(15/4,4)\) has \(m(a_0)=0\). Positivity at endpoints, strict convexity, and the first disk count give the stated pair classification. In the zero-minimum case the second derivative is strictly positive, proving exact multiplicity 2. If the minimum is strictly negative, each crossing is simple; if positive, no real zero occurs in the disk and the two zeros are distinct nonreal conjugates. Sections 2–3 then prove the full LP criterion and the corrected upper ray, without any reliance on the published numerical bounds. The witness lower endpoint 1/B decreases with a, so evaluating at the same witness and using the strict derivative proves the original sign persistence. For parameters outside the upper range the earlier exclusion establishes that no antecedent witness exists.

The first-pair transition is also locally an ordinary analytic square-root splitting: at the unique zero \((a_0,t_0)\), \(G_a<0,\ G_t=0,\ G_{tt}>0\). The analytic implicit function theorem solves the zero equation locally as \(a=\phi(t)\) with \(\phi'(t_0)=0,\ \phi''(t_0)=-G_{tt}/G_a>0\), and \(\phi(t)-a_0=(t-t_0)^2 U(t)\) with analytic \(U(t_0)>0\). Taking the local analytic square root of U gives the two branches. No numerical assumption enters this assertion.

## 7. Exact rational disproof and 30-decimal bracket

Let \(S_N(a,t)=\sum_{j=0}^{N}(-1)^j A_jt^j\) and \(D_N=\partial_t S_N\). For \(a\ge15/4\) and \(0<t\le1\), both value and derivative tails alternate with decreasing magnitudes beyond index 4: the derivative ratio is \((j+1)R_{j+1}t/j\le(5/4)/40<1\) for \(j\ge4\). Thus \(S_{15}\le G\le S_{16}\) and \(D_{15}\le G_t\le D_{16}\). By \(G_{tt}>1/4\), every t in [0,1] satisfies the quadratic tangent inequality from any fixed \(t_c\):

$$
G(a,t)\ge G(a,t_c)+G_t(a,t_c)(t-t_c)+(t-t_c)^2/8
\ge S_{15}(a,t_c)-2\max(D_{15}^2,D_{16}^2).
$$

The strict rational inequalities below were checked by exact Python Fraction arithmetic and Lean kernel reduction of the literal series recurrence:

* \(a=391719/100000,\ t_c=2/3:\quad S_{15}>2D_{15}^2,\ S_{15}>2D_{16}^2\). Thus the minimum is strictly positive; the displayed decimal approximation to this rigorous lower bound is 0.0098573958979245, not a sampled minimum.
* \(a_L=3964228020707802795955864863312/10^{30},\ t_c=664701939006832196531427218343808/10^{33}\): the same two strict inequalities hold (lower bound approximately \(1.14444\cdot10^{-31}\)).
* \(a_U=a_L+10^{-30}\), same \(t_c\): \(S_{16}<0\) (approximately \(-9.69764\cdot10^{-32}\)).

These signs prove the claimed exact bracket and disprove the later conjecture's interval, including the published sufficiency at a=3.91719.

## 8. Source error, formal evidence, and scope

The original p.17 Lemma 3.2 at [arXiv:1912.10035](https://arxiv.org/pdf/1912.10035#page=17) substitutes \(t=2/3\) in S6. Clearing denominators by \(729(a+1)(a^3+1)(a^4+1)(a^5+1)(a^6+1)\) gives the correct numerator

$$
729(a+1)\prod_{i=3}^{6}(a^i+1)
-162(a^2+1)\prod_{i=3}^{6}(a^i+1)
-216(a^2+1)^2\prod_{i=4}^{6}(a^i+1)
+144(a^2+1)^3\prod_{i=5}^{6}(a^i+1)
-96(a^2+1)^4(a^6+1)+64(a^2+1)^5.
$$

The preprint's factored expression instead uses \(a^5+1\) in the penultimate term, and its displayed expanded polynomial also has a discrepant \(a^{17}\) coefficient. The thesis [Lemma 2.19, p.47](https://ul.qucosa.de/api/qucosa%3A82258/attachment/ATT-0/#page=59) even has a sign discrepancy in the fourth term. Regardless of these transcription/expansion problems, section 7 is an independent proof that the claimed sufficiency is false: the exact literal S6 at a=3.91719,t=2/3 is positive, as is the entire minimum. Source text and later statements were independently read; rendering the PDF pages via the web screenshot endpoint failed. Scoped searches for the exact paper, DOI, endpoints, corrected value and errata on 2026-12-13 located the original and the repeated interval claim, no correction or matching complete proof in returned hits. External priority is not yet independently cleared.

[Lean certificate](../formal/Kummer19.lean) is checked with Lean 4.36.0-rc2, `lean --error=hasSorry -DwarningAsError=true Kummer19.lean`. Nine named reports (published_bound_false_certificate, lower_30_decimal_certificate, upper_30_decimal_certificate, upper_four, scalar_bounds, convexLowerPositive, clearedRoucheIdentity, numeratorB, published_sixth_section_positive) use only propext, Classical.choice, Quot.sound. It evaluates exact rational terms from the literal recurrence, not manually entered signs, and checks the lower-tangent algebra and cleared first-disk inequality. [Python exact replay](../sims/kummer19.py) independently evaluates the same rational certificates. The analytic tail estimates, Rouché, theta product, and real-variable convexity arguments remain prose.

**Disposition of A12 exact initial candidate:** HOLD/REJECT AS STATED, not because its derivative proof is wrong but because Theorem 1.2(ii) is false. This replacement supplies the correct qualitative conclusion, proves the later strengthened numerical assertion false, and substantially sharpens the entire zero classification. Treat as one underlying research target, not two count increments. Independent nonauthor review of this replacement is required.
