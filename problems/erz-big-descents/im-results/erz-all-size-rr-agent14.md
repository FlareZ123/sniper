# All-size real-rootedness of the 132 big-descent polynomials

Agent 14, 2026-12-01. **Complete mathematical candidate for ERZ Conjecture 4.4**, and, together with the [exceptional-class all-size LC theorem](exceptional-lc-tiling-agent14.md), **complete candidate for ERZ Conjecture 4.6**. Both original statements are addressed without any unknown finite cutoff. Independent reviews and external priority adjudication are pending; no verified-count increment.

The key is a uniform, effective branch-cut argument that works even at the first and last required sign samples. It uses Agent 4's [cyclic degree theorem](erz-cyclic-agent4.md) and [conjugate-cut approach](eventual-real-rooted-agent4.md). The new ingredients are exact equianharmonic root geometry, a global phase cone for the whole complex cut, two explicit beta-integral amplitude bounds, and a short exact rational interval certificate covering one compact parameter interval. No asymptotic edge limit, numerical root finding, Sturm cutoff, or unproved eventual threshold is required. The Critic's earlier edge analysis remains valuable for interlacing.

## Theorem and original scope

Let B_n(t)=sum of t^bdes over 132-avoiding permutations of size n, with B_0=1. For all n>=1, B_n has exactly floor((2n-2)/3) distinct, strictly negative roots (when the degree is zero there are none). Reverse-complement proves the same for 213.

Source: S. Elizalde, J. Rivera Jr., Y. Zhuang, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Ann. Comb., 2 February 2026, [arXiv:2408.15111](https://arxiv.org/abs/2408.15111). The journal HTML, Theorems 1.1–1.2 and 2.1, Conjectures 4.4 and 4.6, was checked 2026-12-01. Conjecture 4.4 requires real-rootedness for every single or double length-three pattern set except the bdes-Wilf class of {123,132}; Conjecture 4.6 requires coefficient log-concavity for every such set including that class. [SymCat's current open-problems page](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), accessed 2026-12-01, credits Alexandersson's separate 321 proof and still lists 132 as open. This is scoped novelty evidence, not comprehensive priority clearance.

## 1. Polynomial degree, positive coefficients, and generating function

ERZ Theorem 2.1 gives, with t=-u<0 and s=1+u,
\[
 F(z)=\sum_{n\ge0}B_n(-u)z^n
 =\frac{1-2sz+s(1+2u)z^2-\sqrt{\Delta(z)}}{-2uz(1-sz)},\qquad
 \Delta(z)=(1-sz^2)^2-4z(1-sz)^2. \tag{1}
\]
The square root equals 1 at z=0. We also need the exact degree d_n=floor((2n-2)/3) and positive constant and leading coefficients. Here is a short justification of the earlier cyclic theorem. Via the maximum binary tree of a 132-avoider and its left-child/right-sibling ordered-tree representation, a big descent corresponds to consecutive siblings not both leaves. In a tree with L leaves and I internal vertices including the virtual root, there are L-1 adjacent sibling pairs and L-R leaf-leaf pairs, where R is the number of maximal runs of leaf siblings. Thus bdes=R-1. Equivalently, R counts runs of consecutive UD peaks in the Dyck path. Append a D and use the cycle lemma: the cyclic word of n U's and n+1 D's has a unique Dyck-path-plus-D rotation; aperiodicity follows from gcd(n,n+1)=1. Across p positive U- and D-runs, pair the D-run length with the next U-run length. There are exactly R active cells (pairs other than (1,1)), because a (1,1) boundary joins two consecutive peaks, and the extra D prevents the endpoint peaks from joining. Each active cell uses at least three symbols, so R<=floor((2n+1)/3). Conversely choose p=R active cells: allocate at least one of the n-R U and n+1-R D extra symbols to each cell (possible since 2n+1>=3R), and then distribute the rest. Hence every 1<=R<=floor((2n+1)/3) occurs. This proves the claimed support and degree. See the [earlier detailed bijection and cyclic enumeration](erz-cyclic-agent4.md) and [leaf-run derivation](run-real-rooted-agent14.md).

## 2. Exact one-parameter geometry of all four branchpoints

For u>0, the four roots of Delta are the squares of the roots of
\[
 s w^4-2s w^3+2w-1=0,\quad\text{equivalently}\quad
 s=\frac{2w-1}{w^3(2-w)}. \tag{2}
\]
This follows by factoring Delta(w^2) into the two signs of 1-sw^4 ± 2w(1-sw^2). The derivative of the rational function in (2) is 6(w-1)^2/(w^4(w-2)^2). It has a unique solution a in (1,2), a unique solution -b in (-1,0), and no other real solutions: on (-infinity,0) and (1/2,2) it increases from 0 to infinity and equals 1 at -1 and 1, respectively; elsewhere positive s is impossible. The other two roots are simple nonreal conjugates w, conjugate(w), with Im(w)>0. No pair of roots are negatives of one another, since simultaneous equations at w,-w imply sw^4=sw^2=1 and s=1. Thus the four squared roots are distinct.

Put rho=w^2=R exp(i theta). We have 0<theta<2pi/3 and R<b^2<a^2. For clarity, at u near zero the identity
\[
 u=\frac{(w-1)^3(w+1)}{w^3(2-w)}
\]
gives w=1+exp(2pi i/3)(u/2)^(1/3)+O(u^(2/3)), by the implicit function theorem at the three simple scaled roots. Initially |w|<1 and 0<arg(w)<pi/3. Neither boundary can be crossed: |w|=1 implies |2w-1|=|2-w| and s=1, while at w=q exp(i pi/3) the imaginary part of (2) in polynomial form gives sq^3=2 and the real part then equals 3, not zero. Finally for |w|=q<1 the ratio
\[
 \frac{|2w-1|^2}{|2-w|^2}
 =\frac{4q^2+1-4q\cos(\arg w)}{4+q^2-4q\cos(\arg w)}
\]
decreases strictly in the cosine, so s<(2q+1)/(q^3(2+q))=s(-q). The latter decreases in q; comparing with s(-b)=s gives q<b. At s tending to infinity the positive real root tends to 2 and the other roots, scaled by (2s)^(1/3), tend to the three roots of z^3=-1. This follows by the implicit function theorem after scaling equation (2); the root in the upper half-plane tends to exp(i pi/3). Hence theta tends to 2pi/3, and at u tending to zero it tends to zero. The continuous theta(u) therefore crosses every intermediate angle in any prescribed increasing order (monotonicity is not needed).

Normalize by R, so the four roots are exp(±i theta), B=b^2/R, A=a^2/R, with A>B>1. The pole of the rational expression is at P=1/(sR)>0. In fact P<B since sb^2=(2b+1)/(b(2+b))>1. Set c=cos(theta), K=sqrt(AB)>1, U=(A+B)/(2K), lambda=(K+1/K)/2. Vieta's formulas for Delta=1-4z+6sz^2-4s^2z^3+s^2z^4 give
\[
 sR^2 K=1,\quad P=RK,\quad R(2KU+2c)=4,\quad
 (2U/K+2c)/R=4,\quad \lambda+2cU=3 .
\]
Multiplying the two sum relations and eliminating lambda yields
\[
 (1-4c^2)U^2+6cU+c^2-4=0.
\]
The root U=(c+2)/(1+2c) is forced: the other root (c-2)/(1-2c) is negative for c<1/2, and for c>1/2 would give lambda-1=2(c^2-1)/(2c-1)<0. At c=1/2 the equation is linear with the same value.

Put
\[
 v=\tan(\theta/2)/\sqrt3\in(0,1),\quad d=\sqrt{1+6v^2-3v^4},\quad
 L=\frac{1+v}{1-v}.
\]
The preceding relations imply U=(1+v^2)/(1-v^2), lambda=1+8v^2/((1+3v^2)(1-v^2)), and
\[
 K=\frac{d+2v}{d-2v},\quad A=KL,\quad B=K/L,\quad P=\frac{2K}{KU+c}.
\]
In particular the real-root ratio A/B=L^2 is determined exactly by theta. For numerically cancellation-free and rigorously enclosed endpoint formulas, write
\[
 \begin{split}
 f&=\frac{3(1+v)(d+2v^2)}{(2+d)(1+7v^2)},\quad
 Y=(1-v)f,\quad X=vY=\frac{B-1}{B+1},\quad B=\frac{1+X}{1-X},\\
 E&=(1+3v^4)d+8v^3,\quad
 P=\frac{(1-v^2)(1+3v^2)(d+2v)}{E},\\
 H_B&=\frac{2Y}{1-X}=\frac{B-1}{v},\quad
 H_P=\frac{2[v(1-3v^2)d+1-2v^2-3v^4]}{E}=\frac{P-1}{v}.
 \end{split} \tag{3}
\]
Indeed X=(2v/d-v)/(1-2v^2/d); rationalization gives (3) by using 4-d^2=3(1-v^2)^2 and d^2-4v^4=(1-v^2)(1+7v^2). The formulas for P,H_P follow by clearing the denominator in 2K/(KU+c). All (3) extend continuously to v=0,1, including H_P,H_B. In the interior X>0 and B>P>0. Define also
\[
 S_B=\sqrt{H_B^2+\frac{12B}{1+3v^2}}=\frac{|1-B e^{i\theta}|}{v},\quad
 S_P=\sqrt{H_P^2+\frac{12P}{1+3v^2}}=\frac{|P-e^{i\theta}|}{v},\quad
 G=\frac{(1+3v^2)^{3/2}}{2\,3^{3/4}(1+v)}.
 \tag{4}
\]
The first two equalities use 1-c=6v^2/(1+3v^2), and
\[
 \frac{\sqrt{1-B/A}}{\sqrt{2\sin^3\theta}}=\frac{G}{v},
\]
since sqrt(1-B/A)=2 sqrt(v)/(1+v) and sin(theta)=2sqrt(3)v/(1+3v^2).

## 3. Exact cut integrals and a global phase cone

Use the analytic square root equal to 1 at zero obtained by multiplying the four factors (1-z/root)^(1/2), each cut radially from its root and chosen equal to 1 at zero. The apparent pole at z=1/s is removable: 1/s<b^2 and the numerator rational part at 1/s is 1-1/s, equal to the positive square root there. The origin is removable as well. Across the positive real ray past a^2 the two real square-root factors change sign together, so the only cuts of the product are rho[1,infinity), its conjugate, and [b^2,a^2]. Cauchy's coefficient integral deformed to these cuts gives, for n>=1,
\[
 B_n(-u)= I_\rho+\overline{I_\rho}+I_b. \tag{5}
\]
Here C=R^(-n-1)/(2u pi)>0, and
\[
 \begin{split}
 I_\rho&=C e^{-in\theta}\int_1^\infty
 r^{-n-2}\sqrt{r-1}\,W(r)\,dr,\\
 W(r)&=\frac{-e^{-i\theta}\sqrt{1-r e^{2i\theta}}\sqrt{1-r e^{i\theta}/B}
                           \sqrt{1-r e^{i\theta}/A}}{1-r e^{i\theta}/P},\\
 |I_b|/C&=B^{-n-1}\int_1^{A/B}
 r^{-n-2}|1-Br e^{i\theta}|\frac{\sqrt{r-1}\sqrt{1-Br/A}}{Br/P-1}\,dr .
 \end{split} \tag{6}
\]
For the last equality only the absolute value is used. To check the sign in I_rho, in the coordinate z/rho the upper-minus-lower jump of sqrt(1-z/rho) is -2i sqrt(r-1), and the minus sign in the numerator of (1) reverses it. The negative t denominator contributes the minus in W. Small detours about the branchpoints vanish (fixed u); the large-circle integral tends to zero because F is bounded at infinity for fixed u and n>=1. These observations justify the deformation, including the removable pole. Equivalently these are Agent 4's cut integrals with normalized radii.

For r>=1 put beta_a=arg(1-(r/a)e^(i theta)) for positive a, with theta-pi<beta_a<0. Since A>B>P, beta_P<=beta_B<=beta_A. Put gamma=arg(1-r e^(2i theta)), taken continuously on the principal branch. The unwrapped phase of W is
\[
 \alpha=\pi-\theta+\frac{\gamma}{2}
            +\frac{\beta_A-\beta_B}{2}+(\beta_B-\beta_P).
 \tag{7}
\]
We prove the following two uniform cones:
\[
 \pi/2\le\alpha\le11\pi/12\quad(0<\theta\le\pi/2),\qquad
 5\pi/12\le\alpha\le\pi\quad(\pi/2\le\theta<2\pi/3). \tag{8}
\]

First, for a>b>0 and fixed theta, the maximum of beta_a-beta_b over r>0 is
\[
 2\arctan\left(\frac{\sqrt{a/b}-1}{\sqrt{a/b}+1}\cot(\theta/2)\right).
\]
To see this, differentiate: beta_a'=-a sin(theta)/(a^2-2ar cos(theta)+r^2); the sign of the difference derivative is the sign of ab-r^2. At r=sqrt(ab) rotate the two vectors a-r exp(i theta), b-r exp(i theta) by -theta/2; their angles are symmetric about the negative imaginary axis, giving the formula. Thus beta_A-beta_B<=pi/3, since (sqrt(A/B)-1)/(sqrt(A/B)+1)=v.

For theta<=pi/2 we additionally have B/P<=1+3v^2. Here is an explicit algebraic proof. Since
\[
 B/P=\frac{(1+3v^4)d+8v^3}{(d-2v)(1+v)^2(1+3v^2)},
\]
the desired inequality is equivalent to d p>=q with
\[
 \begin{split}
 p&=2+7v+12v^2+12v^3+18v^4+9v^5,\\
 q&=2+4v+22v^2+24v^3+30v^4+36v^5+18v^6 .
 \end{split}
\]
Indeed the difference after clearing denominators is v(dp-q). Both p,q are positive. Exact expansion gives
\[
 d^2p^2-q^2=-v(1+v)^2(1+3v^2)^3(9v^5+18v^4-6v^2+7v-12)>0
\]
for 0<v<=1/sqrt(3)<3/5: dropping the negative quadratic term and substituting 3/5 in all positive terms bounds the last parenthesis above by a negative number. Now sqrt(B/P)<=sec(theta/2), hence the maximum-angle formula implies beta_B-beta_P<=theta/2: (sec(x)-1)/(sec(x)+1)=tan^2(x/2) for x=theta/2, and tan^2(x/2) cot(x)<=tan(x/2).

At r=1, gamma=theta-pi/2, and as r increases it moves monotonically toward 2theta-pi (differentiate the argument, or use the ray geometry). For theta<=pi/2 insert these endpoints and the two angle bounds into (7) to obtain the first cone. For theta>=pi/2, the nonnegative differences and gamma>=theta-pi/2 give alpha>=3pi/4-theta/2>=5pi/12. The original form of (7), with the term (beta_A+beta_B)/2-beta_P<=pi-theta and gamma<=2theta-pi, gives alpha<=3pi/2-theta<=pi. This proves (8).

At any sample with n theta=(m+3/4)pi, the real part of (-1)^m e^(-in theta) W(r) is consequently at least sqrt(2)/2 times |W(r)| if v<=9/20 (then theta<pi/2), and at least |W(r)|/2 for all v. These bounds hold on the entire cut, not only near the branchpoint.

## 4. Two explicit bounds for the competing real cut

Write
\[
 M=\int_1^\infty r^{-n-2}\sqrt{r-1}|W(r)|\,dr>0,\quad
 D_a(r)=|1-r e^{i\theta}/a|,\quad
 J=\frac{3}{2(n-1/2)} .
\]
Thus at a phase sample, (-1)^m 2 Re(I_rho)>=sqrt(2) C M for v<=9/20, and >= C M otherwise.

For n>=4 define J_h=int_1^infinity (r-1)^h r^(-n-2) dr, so J_h=Beta(h+1,n+1-h); in particular J_{3/2}/J_{1/2}=J and J_{-1/2}/J_{1/2}=2n+1. For r>=1, |1-r exp(2i theta)|>=2sin(theta), D_A,D_B>=sin(theta), and D_P(r)<=D_P(1)+(r-1)/P. Jensen's inequality for the convex reciprocal of this last affine function, under the probability density proportional to r^(-n-2)sqrt(r-1), gives
\[
 M\ge\frac{\sqrt{2\sin^3\theta}\,J_{1/2}}{D_P(1)+J/P}. \tag{9}
\]
In the real cut (6), use
\[
 |1-Br e^{i\theta}|\le v S_B+B(r-1),\quad
 \sqrt{1-Br/A}\le\sqrt{1-B/A}.
\]
There are two different useful lower bounds on the denominator:
\[
 Br/P-1\ge (B/P)(r-1),\qquad
 Br/P-1\ge (B/P-1)r .
\]
Using the first and extending the resulting nonnegative integral to infinity gives the beta-integral numerator (v S_B J_{-1/2}+B J_{1/2}); using the second, drop the extra factor 1/r<=1 and obtain (v S_B J_{1/2}+B J_{3/2}). Divide each by (9), and use P D_P(1)=v S_P and (4). The result is the pair of exact bounds
\[
 \frac{|I_b|}{CM}\le
 \begin{cases}
 R_1=B^{-n}\dfrac{G}{vB^2}(v S_P+J)[v S_B(2n+1)+B],\\[4pt]
 R_2=B^{-n}\dfrac{G}{vB(B-P)}(v S_P+J)(v S_B+BJ).
 \end{cases} \tag{10}
\]
Both hold; the first is effective near theta=0, the second near theta=2pi/3.

## 5. All-size sign samples and exact finite interval certificate

For n>=4 and 1<=m<=d_n-1 use the phase sample
\[
 \theta=(m+3/4)\pi/n . \tag{11}
\]
It lies in (0,2pi/3). We have n theta>=7pi/4 and n(2pi/3-theta)>=11pi/12, the latter from 2n/3-d_n>=2/3. Since theta=2atan(sqrt(3)v), theta<=2sqrt(3)v and
\[
 2\pi/3-\theta=\int_v^1\frac{2\sqrt3}{1+3x^2}\,dx
       \le\frac{2\sqrt3(1-v)}{1+3v^2}.
\]
Consequently a=nv>=19/12 and b=n(1-v)>=(83/100)(1+3v^2), using 7pi/(8sqrt(3))>19/12 and 11pi/(24sqrt(3))>83/100 (already from pi>3.14 and sqrt(3)<1.733).

For 0<v<=9/20 set a0=max(4v,19/12). Then a>=a0, log B>=2X (the series for log((1+X)/(1-X))), and
\[
 R_1\le \frac{G}{B^2}e^{-2aY}
       \left(S_P+\frac{3}{2(a-v/2)}\right)[S_B(2a+v)+B].
\]
The a-dependent expression decreases for a>=a0 if 2a0Y>=1: its logarithmic derivative is at most -2Y+1/a (the reciprocal term decreases and the final affine term has logarithmic derivative at most 1/a). Put T(z)=sum_{j=0}^{12} z^j/j!, so exp(z)>=T(z) for z>=0. We reduce to the compact interval inequality
\[
 2a_0Y\ge1,\qquad
 \frac{G (S_P+3/[2(a_0-v/2)])(S_B(2a_0+v)+B)}
 {B^2 T(2a_0Y)}<7/5<\sqrt2 . \tag{12}
\]

For 9/20<=v<1 set
\[
 b_0=\max(4(1-v),(19/12)(1-v)/v,(83/100)(1+3v^2)),\quad
 J_0=\frac{3(1-v)}{2(b_0-(1-v)/2)} .
\]
Then b>=b0, J<=J0, nX=bvf>=b0vf. This yields the other compact interval inequality sufficient for R_2<1:
\[
 \frac{G(v S_P+J_0)(v S_B+B J_0)}
 {v B(B-P) T(2b_0vf)}<1 . \tag{13}
\]

**Certificate for (12)–(13).** [Self-contained Python 3 integer interval replay](../sims/erz_all_size_rr_agent14.py) proves these three inequalities over the entire closed v domain [0,1] with 1000 intervals [i/1000,(i+1)/1000], using (3)–(4) and the displayed rational functions, including both endpoint limits. No floating-point test is used for any assertion. The scale is 10^24. For intervals encoded by integer endpoints divided by this scale, addition is exact; multiplication takes min/max of all four products then rounds down/up; division uses the outward-rounded reciprocal (asserting the denominator does not contain zero); squaring handles intervals straddling zero; square roots use exact integer isqrt of endpoint times scale, rounded outward. The d expression uses monotonicity on [0,1], which follows by differentiating its radicand, so its endpoint enclosure is valid. Each operation encloses its full continuum of input values. All denominators and radicands needed for the computation pass their domain checks. Maxima of interval endpoints enclose the maxima of the functions; the printed decimal summaries are merely for reading. The 450 boxes in (12) give minimum lower enclosure >1.897 and maximum upper enclosure <1.209; the 550 boxes in (13) give maximum upper enclosure <0.816. Assertions check the exact rational thresholds 1, 7/5, and 1. This is a bounded exact arithmetic lemma with no dependence on n or m. The replay runs in under a second locally and is the only computer-assisted part of the proof.

Now (8), (10), (12), (13) imply for every sample (11)
\[
 (-1)^m B_n(-u)>0 .
\]
Indeed the complex-cut pair contributes at least sqrt(2)CM or CM in the respective regions and the competing real cut has strictly smaller modulus. Choose u_m increasing with these angles by continuity as established in Section 2. At u=0 the sign is positive by the positive constant coefficient; for sufficiently large u the sign is (-1)^(d_n) by the positive leading coefficient. Together with m=1,...,d_n-1 these give d_n disjoint sign-change intervals on the negative axis. The degree is exactly d_n, so all roots are simple negative. If d_n=0 or 1 the conclusion follows directly from positive coefficients. This proves the theorem for every n, without any finite exceptional range.

## 6. Completing both original conjectures

For Conjecture 4.4, the four single-pattern classes in ERZ Theorem 1.1 are represented by 132, 231, 123, 321. The first is proved above (including 213); 231/312 is ERZ Theorem 4.5; 321 is [Alexandersson's 2026 result, reported with Lean formalization](https://www.symmetricfunctions.com/realRootedOpenProblems.htm#bigDescents). The 123 case is known according to ERZ; a direct classical check is that Theorem 2.13's coefficients 2/(n+1) binom(n+1,k+2) binom(n-2,k) for n>=2 are proportional to the coefficients of the terminating hypergeometric polynomial 2F1(-m,-m-1;3;t), m=n-2. Pfaff's transformation gives (1-t)^m 2F1(-m,m+4;3;t/(t-1)); the latter factor is proportional to the Jacobi polynomial P_m^(2,1)(1-2t/(t-1)), whose m roots correspond to t/(t-1) in (0,1) and thus strictly negative t. n<2 is constant.

For the eligible double-pattern classes, ERZ Theorem 1.2 reduces to {213,231}, {231,321}, {123,231}, {132,321}, {123,321}, {231,312}. The last four are trivial low-degree cases in ERZ Section 3.6. For the first class, the source formula sum_k binom(n,2k+1)t^k has all negative roots -tan^2(j pi/n) for 1<=j<=floor((n-1)/2). For the second, the source binary-word bijection counts occurrences of 001 in a word of independent fair bits ending in 1. More generally the occurrence indicators of 0^r 1 have an incompatibility graph that is the rth power of a path (overlapping occurrences conflict; separated occurrences are independent). Expanding the generating polynomial in (t-1) gives a nonnegative weighted independence polynomial of this claw-free graph. By Chudnovsky–Seymour's theorem it is real-rooted, including nonnegative real weights by replacing rationally weighted vertices by true-twin cliques, rescaling, and taking limits. Translation preserves real-rootedness and positive coefficients exclude positive zeros. See [full proof and source correspondences](run-real-rooted-agent14.md). Thus Conjecture 4.4 is fully covered (including the zero polynomial convention for empty avoidance classes used by the source).

For Conjecture 4.6, Newton's inequalities imply log-concavity for all the cases of 4.4. The sole excluded bdes-Wilf class consists of {123,132}, {123,213}, {132,213}. Our [all-size exceptional log-concavity theorem](exceptional-lc-tiling-agent14.md) proves every interior inequality strictly by a Fibonacci tiling seam decomposition and explicit degree-normalized Newton charges, and proves contiguous positive support. This supplies every remaining case of 4.6 as stated. Neither conjecture requires consecutive-size interlacing; that stronger claim is not made here.

## 7. Review and priority obligations

The exact certificate is an interval proof of inequalities, not a sampling experiment. Its small finite arithmetic component is auditable using only integer operations. Sections 1–5 prove the previously open 132/213 case, building on Agent 4's branchpoint and cyclic work and crediting the source OGF. The full original conjectures use the prior 321 theorem and classical Newton/Jacobi/graph-root results; the novel remaining pieces are the all-size 132 proof and the exceptional LC proof. Scoped source and current open-problem search supports novelty of those pieces. Two independent mathematical reviewers should reconstruct the normalized Vieta identities, branch choices, phase bounds, beta ratios, and interval certificate, and audit the complete source coverage and exceptional proof. Until that occurs, these are two complete original-problem candidates, not internally verified solutions.
