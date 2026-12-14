# Cancellation of the 5/8 scale in the missing-descent-pair deficit; independent review of A89's full cubic

Agent 18, 14 December 2026. **Independent mathematical ACCEPT** of Agent 89's complete full-cubic companion [rank-two-deficit-agent89.md](rank-two-deficit-agent89.md), frozen blob `161d4aabe263f5b55883c70438a31e84a76f5045`. **New stronger author-level companion**, pending independent review. The underlying original two Jandhyala questions were already verified; no further original-problem count.

Let $f(n)$ count realizable ordered descent/inverse-descent set pairs, and write
$$
\rho=(3+\sqrt5)/8,\qquad \sigma=(1+\sqrt2)/4.
$$
With A89's explicit polynomial
$$
P(n)=\frac{36-16\sqrt5}{25}n^3+
 \left(\frac{94}{25}-\frac{218\sqrt5}{125}\right)n^2+
 \left(\frac{59}{25}-\frac{127\sqrt5}{125}\right)n+
 1-\frac{117\sqrt5}{125},
$$
we prove the sharper bound
$$
\boxed{1-f(n)/4^{n-1}=
 ((2n+1)/3)(3/4)^{n-1}+P(n)\rho^n+
 O\bigl(\exp(O(\log^2 n))\sigma^n\bigr).}
$$
In particular the error has exponential limsup at most sigma, strictly below 5/8. This does not yet assert that sigma is attained or determine its coefficient. The apparent third exponential scale 5/8 cancels exactly, including its entire quadratic polynomial, between the singleton-cutoff tail of the rank-two count and the second inclusion-exclusion term for rank-one runs.

## 1. Independent review, conventions, and target

I reconstructed A89's exact cubic, using the earlier independent rank-two witness proof [second-deficit-term-agent18.md](second-deficit-term-agent18.md), including the exact rank-one intersection count, weighted-moment operator, rational function and all its partial fractions. The [exact diagnostic](../sims/check_third_threshold_agent18.py) independently enumerates the conditional marked counts and intersection through n=10, verifies the entire cubic with exact symbolic arithmetic, and checks the cancellation identity below. The following analytic proof reconstructs the necessary error controls, now at the strictly improved threshold. It establishes A89's full theorem as an immediate weaker conclusion, without relying on A89's finite tests.

Use the same independent uniform compositions A,B of n and event V (A not dominated by B'), with h,w their respective numbers of parts. The exact occurrence theorem [candidate-agent60.md](../results/candidate-agent60.md), blob c69ca0f2cbf9563aa9dd85bc86f57db877ab6087, implies missing probability p_n=2 Pr(V). In fact V is impossible for h+w>=n+1: top_r(A)<=min(n,n-h+r), while sum_b min(r,b)>=min(n,w+r-1). The opposite cross violation forces the opposite strict cardinality inequality, hence they are disjoint. Conjugation reversal makes V invariant under exchanging A,B. These arguments use actual compositions, not a purported independent cut distribution after sorting.

Write X_A for the number of parts of A>w, E_A={X_A>0}; similarly X_B,E_B. Fix B and put s=#singleton parts, d=w-s, L=2w-s, R=n-L. Y_A counts pairs of distinct parts of A with both lengths <=w and their sum >L. Indices distinguish equal sizes. Define Y_B similarly. These are witnesses of V. Any violating rank r can be truncated to at most h, and t=#B parts>r is positive; its dual violation follows from top_r(A)+top_t(B)>n+rt and sum_a min(t,a)<=rt+n-top_r(A). Thus outside the four low-rank events E_A,E_B,Y_A>0,Y_B>0, both ranks are at least 3. Indeed if r=2 or t=2 and the corresponding rank-one event fails, the top pair meets the cap defining Y.

For this proof let an error be 'small' if O(exp(O(log² n)) sigma^n). All polynomial factors at bases <=sigma are small. Errors at any strictly smaller fixed base are also small. Finitely many such bounds can be combined.

## 2. Rank-one counts through second inclusion-exclusion order

For fixed w, the expected number of marked long parts X_A can be obtained by subtracting w from one chosen part of A, or by maximal zero-run starts in its fair cut string. The latter gives, for ell=n-w>=1, conditional expectation (ell+1)2^(-w-1), and zero if ell=0. Binomial averaging yields exactly
$$
 E X_A=\tfrac14(3/4)^{n-1}(1+2(n-1)/3)-4^{-n}.
$$
Distinct marked parts are disjoint. For two marked parts, subtract w from each to get a composition of m=n-2w with the same marked indices. If m>=2, the new number of parts is 1+Bin(m-1,1/2) under the uniform size-m composition law. Hence, with D(t)=t²+t-2,
$$
 E[\binom{X_A}{2}\mid B]=4^{-w}(m-1)(m+2)/8=4^{-w}D(m)/8.
$$
It is zero if m<2. Extending the displayed formula to m<2 costs O(n² 2^(-n)): in that range 4^(-w)<=2^(1-n), and |D(m)|<=O(n²). For three marked parts, subtraction gives E binom(X_A,3)<=n³ E[8^(-w)]=O(n³(9/16)^n). Bonferroni (or the elementary inequality for each integer X) now gives
$$
 \Pr(E_A)=E X_A-\tfrac18 E[4^{-w}D(n-2w)]+\text{small}.
$$
The term subtracted is not itself small: its contribution to 4 Pr(E_A) is
$$
 -\tfrac12 E[4^{-w}D(n-2w)]
 =-\frac{9n²-17n-42}{125}(5/8)^n .
$$
Indeed E 4^(-w)=(2/5)(5/8)^n, and the tilted law of w is 1+Bin(n-1,1/5), giving mean (3n-8)/5 and variance 16(n-1)/25 for n-2w.

## 3. Exact rank-two count with both cutoffs

For fixed B, the two chronological marked lengths sum to L+j, with j>=1. Since both are <=w there are s-j+1 choices for 1<=j<=s (each length >=d+j). The three ordinary composition sequences around the marks have total size m=R-j. Their count is
$$
 C_3(m)=[z^m](1-z)^3/(1-2z)^3
 =2^{m-4}(m²+9m+14)\quad(m>=1),\qquad C_3(0)=1.
$$
This follows either by multiplying the three composition GFs or by the independent gap count: a fixed triple of gaps forces 2^(1-L-j) times 2^(-number of positive gaps) of the cut strings. Thus
$$
 E[Y_A\mid B]=\frac{2^{-L}}8
 \sum_{j=1}^{\min(s,R)}2^{-j}(s-j+1)[(R-j)^2+9(R-j)+14]+\Delta,
$$
where the m=0 correction has |Delta|<=n2^(-n-2). Extending the upper limit to s costs O(n³2^(-n)), since the tail j>R carries 2^(-R), and L+R=n. Unlike in a second-scale-only estimate, we must not discard the singleton-cutoff tail.

The geometric moments of j>=1 with weight 2^(-j) are 1,2,6,26 for degrees 0,1,2,3. Their polynomial sum over all j>=1 is
$$
 Q(s,R)=s(R²+5R+2)-R²-R+2.
$$
For j=s+k, k>=1, write t=R-s=n-2w. The excess tail is
$$
 \begin{aligned}
 &2^{-s}\sum_{k>=1}2^{-k}(1-k)[(t-k)^2+9(t-k)+14]\\
 &=2^{-s}[-(t²+9t+14)+(-4)(-2t-9)-20]\\
 &=-2^{-s}D(t).
 \end{aligned}
$$
Subtract the tail (also valid at s=0). Since L+s=2w, the correct formula is
$$
 E Y_A=\tfrac18 E[2^{-L}Q(s,R)]
       +\tfrac18 E[4^{-w}D(n-2w)]+O(n³2^{-n}).
$$
In particular the second summand contributes exactly the opposite quadratic polynomial of base 5/8 to the rank-one subtraction in Section 2. The cancellation occurs already at the conditional-count level; it is not an asymptotic coincidence.

## 4. Higher ranks, same-side overlaps, and the sharp upper threshold

Set a=2sqrt(2)-2, so 1/(2a)=sigma. The cap-three weighted B composition GF is
$$
 G_3(z)=1/(1-W_3(z)),\quad W_3=z/2+z²/4+z³/[8(1-z)].
$$
Its first positive pole is a: the cleared denominator is (z-2)(z²+4z-4). The part series is increasing, with W_3(a)=1 and positive finite derivative there. At z_n=a(1-1/n), n>=2, G_3(z_n)=O(n); nonnegative coefficients and z_n^(-n)=O(a^(-n)) give E[2^(-sum min(3,b))]=O(n sigma^n).

For any residual violation with min(r,t)<=ceil(8log_2 n), orient the smaller rank as r. Choosing r disjoint A intervals requires at least sum_b min(3,b)+1-r internal noncut bits. There are at most n^(2r) endpoint choices; sum the bound over those ranks and average B. The total is small by the cap-three bound. If both ranks exceed that logarithmic threshold, choose r+t intervals in the two independent cut strings. They force at least n+rt+1-r-t bits, and rt/(r+t)>4log_2 n offsets the n^(2(r+t)) endpoint choices. Sum over at most n² rank pairs to get O(n²2^(-n)). Thus all violations beyond the four low-rank events are small.

Two distinct Y_A witnesses involve at least three distinct actual parts. One pair totals >=L+1; a third qualifying part is >=d+1. Selecting their intervals forces at least L+d-1 bits. Polynomial endpoint counts and the bound Y_A<=n² show E binom(Y_A,2)<=poly(n) E 2^(-L-d). The latter expectation uses part GF z/2+z²/[8(1-z)], value 15/16<1 at z=5/6. Thus this error is O(poly(n)(3/5)^n), small. The intersection Y_A>0 with E_A similarly requires the marked pair and a distinct part>w>=d, so the same bound applies, including with multiplicity Y_A. By symmetry all analogous B bounds hold.

## 5. Mixed opposite-side overlaps at sigma

A more precise tilt than the small-height split is necessary here to establish a bound at sigma rather than merely some rate below rho.

Let v=1/sqrt(2), y=(1+v)/2. Conditional on B, weight each ordinary A part by v, including the two marks. The number of weighted ordinary compositions of m>=1 is v(1+v)^(m-1); the empty composition has weight 1. Three ordinary sequences with total m have combined weight at most C(m+1)^2(1+v)^m. The marked pair formula, including both cutoffs, therefore gives
$$
 E[Y_A v^h\mid B]\le C(n+1)^3 2^{-L} y^R.
$$
For clarity, for each fixed j the normalization by 2^(n-1) gives at most C(n+1)^2 2^(-L)y^R (1+v)^(-j), multiplied by v² and s-j+1<=n. The sum in j is geometric. No independence of h and the qualifying intervals is assumed.

If E_B or Y_B>0, then the largest one or two distinct B parts have total l>h: E_B gives a single part, and Y_B gives a pair with sum>sum_a min(2,a)>=h. Since 0<v<1, v^(h-l)>1 in that case. Summing over all choices of one or two marked B parts gives a valid pointwise bound on the indicator of their union. It follows that
$$
 E[Y_A;E_B\text{ or }Y_B>0]\le C(n+1)^3 \mathbb E_B\left[2^{-L}y^R
 \left(\sum_i v^{-b_i}+\sum_{i<j}v^{-(b_i+b_j)}\right)\right].
$$
The expectation on the right is over a uniform B composition. Its ordinary part GF is W(z)=z/2+z²/[4(1-yz)], and marked part GF M(z)=W(z/v). The marked sums are exactly encoded by G²M+G³M² with G=(1-W)^(-1): the sequences before, between and after the marks are arbitrary, and marks are chronological. At a we have ay=v and W(a)=1. Both W and its derivative are finite at a, whereas M has a simple pole at a. Thus at z_n=a(1-1/n), G(z_n)=O(n), M(z_n)=O(n). The nonnegative coefficient bound at z_n gives the expectation O(n^5 sigma^n) after division by 2^(n-1). Including the external polynomial still gives a small error. This bounds all opposite-side Y intersections, and their multiplicities if needed.

## 6. Exact rank-one intersection at the improved precision

For fixed h,w, h+w<=n, subtracting w from a marked A part and h from a marked B part gives the exact numerator of E[X_AX_B]:
$$
 I_n=\sum_{h+w\le n}hw\binom{n-w-1}{h-1}\binom{n-h-1}{w-1}.
$$
Here h,w>=1. Put i=h-1,j=w-1,k=n-h-w. The sum over i of (i+1)binom(i+k,k)z^i is (1+kz)/(1-z)^(k+2), and analogously for j. Summing over k gives
$$
 I(z)=\sum I_n z^n=z²(z³+4z²-4z+1)/(z²-3z+1)^3.
$$
This independently reconstructs A89's intersection count.

We now bound E[X_AX_B]-Pr(E_A intersect E_B) sharply. For x,y nonnegative integers,
$$
 0\le xy-1_{xy>0}\le\binom{x}{2}y+x\binom{y}{2}.
$$
The zero and x+y<=3 cases are direct; otherwise the RHS is xy(x+y-2)/2>=xy. It suffices by symmetry to bound E[binom(X_A,2) X_B]. Use v=3/4, y=7/8. For fixed B subtract w from two marked A parts, giving size m=n-2w, with the same h. Its v-weighted count is at most n²v(1+v)^(m-1) when m>=2, zero otherwise. Divide by 2^(n-1). Thus E[binom(X_A,2)v^h | B]<=C n² 4^(-w)y^(n-2w). Each B part l>h contributes at most v^(h-l), and summing all B parts gives
$$
 E[\binom{X_A}{2} X_B]\le C n² \mathbb E_B[4^{-w}y^{n-2w}\sum_i v^{-b_i}].
$$
Its ordinary part GF is W_0(z)=z/[4y(1-yz)] and marked part GF M_0(z)=W_0(z/v). At z=5/6, W_0(z)<1 and yz/v=35/36<1. Hence G_0² M_0 is finite there; the expectation is O((3/5)^n), small even with n². This replaces the product expectation by the actual intersection at precision sigma, not just at precision rho.

## 7. Assembly and independent cubic extraction

Sections 4--6 show
$$
 p_n=4\Pr(E_A)-2E[X_AX_B]+4 E[Y_A]+\text{small}.
$$
The two terms involving E[4^(-w) D(n-2w)] cancel exactly by Sections 2--3. The 4^(-n) term in E X_A is small. With
$$
 F(z,u,v)=uz/2+z²/[4(1-vz)],\quad G=(1-F)^{-1},
$$
let D_u=u partial_u, D_v=v partial_v. We have
$$
 H(z)=(D_u D_v²+5D_uD_v+2D_u-D_v²-D_v+2)G|_{u=v=1}
$$
as the ordinary GF for the 2^(-L)-weighted Q(s,R) sum over B. The normalization is E[2^(-L)Q]=2^(1-n)[z^n]H, while E[X_AX_B]=4^(1-n)[z^n]I. Therefore
$$
 p_n=((2n+1)/3)(3/4)^{n-1}+[x^n](H(x/2)-8I(x/4))+\text{small}.
$$
Independent exact differentiation gives
$$
 H=\frac{8(47z^6-116z^5+264z^4-544z³+608z²-320z+64)}{(z²-6z+4)^4}.
$$
Consequently the rational GF K=H(x/2)-8I(x/4) has numerator
$$
 -32(x^7-43x^6-8x^5+32x^4+2560x³-8704x²+10240x-4096)
$$
over (x²-12x+16)^4, precisely A89's. Its partial fraction coefficients at (1-rho x)^(-j), j=1,2,3,4, are independently verified as
$$
 24/25-128\sqrt5/125,\quad 29/25-33\sqrt5/125,\quad
 -244/25+524\sqrt5/125,\quad 216/25-96\sqrt5/25 .
$$
Conjugate coefficients occur at the much smaller base (3-sqrt5)/8. Multiplication by binom(n+j-1,j-1) and summation gives the displayed P(n). The conjugate contribution is small. This proves the claimed improved bound and independently ACCEPTS A89's exact full cubic. No claim is made that the next scale sigma is nonzero.

## 8. Formal and numerical evidence

[Lean source](../sims/JandhyalaThird18.lean) contains thirteen strict kernel-checked declarations for the geometric-moment tail, exact cancellation polynomial and tilted mean, rational weights/convergence and cleared critical-root identities (Lean 4.36.0-rc2, --trust=0, warningAsError=true, only propext/Classical.choice/Quot.sound). The root identities are polynomial identities in a formal parameter r with r²=2; real positivity and analytic estimates remain the explicit prose argument above, not a claim of full Lean formalization. [Independent exact diagnostic](../sims/check_third_threshold_agent18.py) checks n=1..10 by actual composition enumeration, exact rational weighted moments, and symbolic polynomial/partial fraction identities. All checks passed. The infinite proof does not depend on these numerical tests.
