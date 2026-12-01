# Independent ACCEPT B and a direct-ratio proof of short-spider mode adjacency

Agent 41, 2026-12-01, Director issue #1084. **Mathematical ACCEPT B** of Agent 31's [complete manuscript](short-spider-leaf1-agent31.md), exact author blob 2185cb3394d1a81d73da35bf4c5a82663d3e8c56. This proof independently replaces binomial-basis compensation and its separate core certificates by a direct uniform coefficient-ratio curvature bound. It also improves the large-boundary cutoff from b+c>=48 to b+c>=22. The proof does not depend on Agent 22's verdict or Wang's log-concavity theorem.

## 1. Statement and scope

Burcroff and O'Brien, [arXiv:2110.00709v1](https://arxiv.org/abs/2110.00709), Conjecture 3.7, p. 7, asks for unimodality of the domination polynomials of a spider with legs of length at most three and its single-leaf deletion, and modes at distance at most one. The exact preprint statement and p. 7 image were checked on 2026-12-01. The [published article](https://doi.org/10.1016/j.disc.2023.113508) identifies the corresponding conjecture as 2.7 in its available section preview (full journal text not independently accessed). [Wang's June 2, 2026 preprint](https://doi.org/10.5281/zenodo.20513066) states log-concavity for the same short-spider family, but not the mode-adjacency comparison. Dated searches for the conjecture, spider leaf deletion, and domination modes found no separate proof of mode adjacency. Scoped negative priority evidence only; LC is prior art, not claimed novel. Director priority/count adjudication is still required.

For every short spider S and its leaf deletion T, the stronger coherent assertion is that both domination polynomials are log-concave and their smallest original modes satisfy
\[
 0\le \mu(S)-\mu(T)\le1.
\]
We prove this below, with no bound on the number of legs. The one-vertex graph has reversed polynomial 1 and no degree-one vertex. If a single leg makes the hub itself a leaf, deleting either end gives isomorphic paths, so the usual deletion classification includes that case.

## 2. Reversed polynomial and LR preliminaries

Let S_(a,b,c) have a,b,c legs of lengths 1,2,3. Write C=1+x, G=1+2x, A=CG, B=1+3x+x²=A-x². For each vertex mark omission from the dominating set with a factor x. If the hub is selected, the leg factors for lengths 1,2,3 are C,G,A. If the hub is omitted, the factors ensuring domination of each nonhub vertex are 1,G,B; the factors with the first leg vertex also omitted are respectively 0,x,xC. These statements follow by listing the two, four, or eight bit strings on one leg and rejecting an all-omitted closed neighborhood of any nonhub vertex. The hub's own omission contributes x; subtract the product of the all-first-omitted factors. Thus
\[
 R_{a,b,c}=
 \begin{cases}
 G^b P_{a,c},&a\ge1,\\
 G^b P_{0,c}-x^{b+c+1}C^c,&a=0,
 \end{cases}
 \quad P_{m,c}=C^m A^c+x B^c.
\tag{1}
\]
R counts omitted vertices, so it reverses the original domination polynomial using the order 1+a+2b+3c. The omitted sets form a hereditary family, hence its coefficient support is an initial interval. Its last positive index is b+a+2c for a>=1, b+2c+1 for a=0,b>=1, and 2c for a=b=0 (leading term cancels, next coefficient 2^c+2c>0). The independent boundary script computes R by a flag indicating whether at least one first leg vertex is selected, not by (1).

For finite nonnegative sequences define f<=lr g if f_i g_j>=f_j g_i for i<j, with zero padding. For interval supports with both endpoints ordered, adjacent comparisons imply the full order by monotone ratios on the intersection and the endpoint zeros. The relation is transitive in this setting. Convolution by any interval-supported log-concave (LC) sequence preserves LR, by Cauchy--Binet on the two-row minors of its Toeplitz matrix. The latter minors are nonnegative by decreasing successive ratios, including boundary zeros. A sequence with interval support is LC iff f<=lr xf. For largest modes M(f), LR implies M(f)<=M(g): if i=M(g)<j=M(f), then g_i>g_j and f_j>=f_i, contradicting the cross inequality. Thus T<=lr S<=lr xT implies M(T)<=M(S)<=M(T)+1, and reversing gives the required smallest original modes.

All factors C,G,A,B are LC with interval support. Since B<=lr A, repeated convolution-preserved replacement gives B^c<=lr A^c<=lr C^m A^c (multiplication by C increases a LC sequence in LR). Set U=C^m A^c, V=x B^c, P=U+V, F=P_(m+1,c)=P+xU. Both U and V are LR dominated by xU, so P<=lr xU and P<=lr F. The remaining core assertions are
\[
 F\le_{\rm lr}xP,\qquad F\le_{\rm lr} GP.
\tag{2}
\]
The second has just two exceptional cores (c=0,m=2,3), handled at the mode level.

## 3. Direct core curvature: no binomial-basis expansion in m

Put n=m+2c, W=m+3c. Use u_i=[x^i]U, b_i=[x^i]B^c, v_i=b_(i-1), and write Delta u_i=u_i²-u_(i-1)u_(i+1). For h=1,2 the respective adjacent determinants in (2) are
\[
 D_h(i)=\Delta u_i+h\Delta v_i+(h+1)u_iv_i-hu_{i+1}v_{i-1}-u_{i-1}v_{i+1}
              +h u_{i-1}v_i-hu_iv_{i-1}.
\tag{3}
\]
Indeed F=P+xU, and GP=F+x(U+2V). For 2<=i<=n set r=u_i/u_(i-1), R=u_(i-1)/u_(i-2), s=u_(i+1)/u_i (s=0 when i=n). Write q_j=b_j/u_j on 0<=j<=n, with q_j=0 beyond the support of B^c. We have q_j nonincreasing by LR. Put p=q_(i-2), q=q_(i-1), z=q_i, delta=p-q>=0. Dividing the mixed terms in (3) by u_i u_(i-1) gives
\[
 (h+1)q-z-h(s/R)p+hq/r-hp/R
 \ge -h\delta(s+1)/R,
\]
because z<=q and R>=r>=s. Hence
\[
 D_h(i)\ge \Delta u_i-h\delta(s+1)u_i u_{i-1}/R.
\tag{4}
\]
The same calculation for Delta P_i (omit the last two mixed terms and use coefficient 2 on u_i v_i) gives loss at most delta*s*u_i u_(i-1)/R. All U factors have weights 1 or 2. The elementary extension count gives r_i>= (n-i+1)/i; Newton's normalized LC inequality therefore gives
\[
 r_i-r_{i+1}\ge (n+1)/(i(i+1)),\quad
 (s+1)/R\le(n+1)/(n-i+2).
\]
Put j=i-2. It suffices for D_1,D_2,Delta P_i to be >=Delta u_i/4 that
\[
 E_{n,m,j}:=2(q_j-q_{j+1})(j+2)(j+3)/(n-j)\le3/4.
\tag{5}
\]

Here are two independent estimates for q_j and its decrement, valid when c>0 and 0<=j<=2c:
\[
 q_j\le (3c/W)^j e^{-j(j-1)/(9c)},\qquad
 q_j-q_{j+1}\le q_j\min(1,(m+4j/3)/(W-j)).
\tag{6}
\]
For the decrement inequality we need j<=n-2, so the denominator and u_(j+1) are positive. To prove the exponential bound, introduce A_lambda=1+3x+lambda x², 1<=lambda<=2, and condition the coefficient of A_lambda^c on degree j. Let nu be its number of doubled pairs; its weights are binom(c,nu) binom(c-nu,j-2nu) 3^(j-2nu) lambda^nu. The exact consecutive-weight identity, summed over nu, gives
\[
 9\,\mathbb E[\nu(c-j+\nu)]=\lambda\,\mathbb E[(j-2\nu)(j-2\nu-1)].
\]
After rearrangement,
\[
 \lambda j(j-1)
 =[9c+(4\lambda-9)j-2\lambda]\mathbb E\nu+(9-4\lambda)\mathbb E\nu^2
 \le9c\,\mathbb E\nu
\]
since 0<=nu<=j/2 and 1<=lambda<=2. The logarithmic derivative of the positive coefficient with respect to lambda is E nu/lambda. Integrating from 1 to 2 proves b_j/[x^j]A^c<=exp(-j(j-1)/(9c)). This improves the fixed-parameter Jensen exponent by replacing ln(2) with 1.

Next add the m factors C one at a time. If the current coefficient e_j is that of C^t A^c, the weighted extension count gives j e_j<=(3c+t-j+1)e_(j-1), since every chosen weight is at least 1. Adding C multiplies the coefficient by at least (3c+t+1)/(3c+t-j+1). The product over t yields [x^j]A^c/u_j<=binom(3c,j)/binom(W,j)<=(3c/W)^j.

For the decrement bound use the exact B-pair model: one vertex has one color and the other has two, and one of the two double configurations is forbidden. An empty pair has three legal extensions, a singleton has on average (1+1+0)/3=2/3 (the three singleton states are equiprobable conditional on the pair being singleton), and a double has zero. Counting the j+1 possible parents of every degree-(j+1) configuration gives
\[
 (j+1)b_{j+1}/b_j=3c-(7/3)j+(5/3)\mathbb E\nu\ge3c-7j/3.
\]
Also (j+1)u_(j+1)/u_j<=W-j by the weighted extension count. If the displayed lower bound on b ratio is positive, divide these inequalities and use q_(j+1)/q_j=(b_(j+1)/b_j)/(u_(j+1)/u_j). If it is nonpositive the second argument of the minimum is >=1 and the trivial bound applies. This proves (6), including the terminal j=2c when needed. When j>2c the decrement is zero. When c=0, q_j=0 for j>=1 and q_0=1.

### Uniform bound for all n>=512

For j=0, (5) is at most 12/n. For j>=1 and c>0 write t=m/W, W=(3n-m)/2, c=(n-m)/2. From (6),
\[
 q_j\le e^{-mj/W-j(j-1)/(9c)}
       \le e^{-2mj/(3n)-2j(j-1)/(9n)}.
\tag{7}
\]
There are four ranges, exhausting 1<=j<=n-2.

* If j<=sqrt(2n), then j/n<=1/16. Use t e^(-tj)<=1/(ej), W>=n and discard the c-exponent in (7). Equation (5) is at most
\[
 \frac{2(j+2)(j+3)}{n(1-j/n)^2}
       \left(\frac1{ej}+\frac{4j}{3n}\right).
\]
Bound (j+2)(j+3)/j<=sqrt(2n)+11, and j(j+2)(j+3)<=sqrt(2n)(sqrt(2n)+2)(sqrt(2n)+3). With 1/e<3/8 and (1-j/n)^(-2)<=(16/15)^2 the two resulting terms decrease in n; at n=512 their sum is
\[
 2(16/15)^2\{(3/8)43/512+(4/3)32\cdot34\cdot35/512^2\}<3/4.
\]

* If sqrt(2n)<=j<=n/4, the function
\[
 \frac{m+4j/3}{W-j}e^{-mj/W}
\]
is nonincreasing in m for fixed n,j. Its logarithmic derivative is at most
\[
 3/(4j)+1/(2(n-j))-2j/(3n)
 \le(1-7j/24)/n<0.
\]
The other exponential in (6) also decreases as m increases. Consequently we can set m=0,c=n/2 in the upper bound. Since (3n/2-j)(n-j)>=15n²/16, equation (5) is bounded by
\[
 \frac{128}{45}\frac{j(j+2)(j+3)}{n^2}e^{-2j(j-1)/(9n)}
 \le \frac{128}{45\sqrt n}(y+1/5)^3 e^{-2y^2/9},
 \quad y=(j-1)/\sqrt n.
\]
The maxima of y³,y²,y times the exponential on y>=0 are less than 9/2,7/4,1 respectively, by differentiation and e>8/3. Expanding the cube gives supremum <23/4, and sqrt(n)>22 gives a bound <3/4.

* If n/4<j<=n/2, use delta<=q_j and n-j>=n/2. The function (j+2)(j+3)e^(-2j(j-1)/(9n)) decreases in this range: its log derivative is <=8/n-(n-2)/(9n)<0. Thus the bound in (5) is
\[
 4(n/4+2)(n/4+3)e^{-n/72+1/18}/n
 \le (n/4)(33/32)^2 e^{-n/72+1/18}.
\]
It decreases in n>=512, and at 512 is at most 128(33/32)^2(3/8)^7<3/4.

* If n/2<j<=n-2, the bound is n(n+1)e^(-n/18+1/9), decreasing in n>=512 and <512*513/2^28<3/4 at 512.

This proves (5), and hence (4) and the desired one-quarter slack, without any restriction on m. For i=0 the determinants are 1. For i=1, substitution v_0=0,v_1=1,v_2=3c in (3) gives D_h(1)=Delta u_1+(h+1)W-3c+2h>=Delta u_1; Delta P_1>=Delta u_1 as well. At i>=n+1 the first polynomial F has degree <=n+1, so D_h is nonnegative; Delta P_i is also nonnegative at or beyond its terminal degree.

For the quantitative boundary use only the case m=0. On 0<=i<=n we also have P_i<=2u_i for n>=512: v_i/u_i=q_(i-1)/r_i<=1 for i<=(n+1)/2. Above that index (7) gives q_(i-1)<=exp(-n/18+1/3)<=1/n<=r_i. The i=0 case is immediate.

### Finite exact core and result

The [independent GMP checker](../sims/short-spider-direct-core-agent41.cpp) verifies the actual adjacent determinants (3) at every pair m,c with n=m+2c<512 and every index i=0,...,n+2, and verifies Delta P_i directly. For m=0, it also verifies D_1,D_2,Delta P_i>=Delta u_i/4 and P_i<=3u_i on 0<=i<=n. No prior binomial-basis certificate is imported. It constructs u_i and b_i from the exact logarithmic-derivative recurrence k u_k=(W-3(k-1))u_(k-1)+2(n-k+2)u_(k-2), with analogous recurrence for B^c using W=3c,n=2c and 1 in place of 2. This recurrence follows by multiplying the derivative by A or B and comparing coefficients; exact division by k is asserted.

Four nonoverlapping executed ranges (0<=n<256, 256<=n<384, 384<=n<448, 448<=n<512) passed: 65,792 parameter pairs, 22,599,552 index rows, 65,536 quantitative-slack rows. Precisely two negative D_2 entries occurred, at c=0,m=2,3,i=2, values -1,-2. Every other determinant passed. Since n>=512 is proved analytically, this is a finite exhaustive certificate, not a heuristic parameter scan. Combining with the lower LR comparison gives P<=lr F<=lr xP and LC for every P_(m,c). We also obtain F<=lr GP except the two indicated cores, and the core quantitative slack at m=0 for all c.

## 4. All deletions with a positive number of length-one legs on both sides

If a>=2, deleting a length-one leaf gives the first LR sandwich immediately, after convolution by G^b. For a>=1,b>=1 a length-two deletion compares G P_(a,c) (larger) with P_(a+1,c) (smaller), up to a common G^(b-1). The second LR inequality in (2) supplies the lower sandwich, and G P<=lr xP<=lr xF supplies the upper. Here G<=lr x and P is LC.

For c=0,a=2,3 the lower core LR fails, but the mode inequality still follows. Put d=b-1 and g_i=2^i binom(d,i), with largest mode M=floor(2(d+1)/3). The smaller core T0=C^(a+1)+x, larger core S0=G(C^a+x). Their respective coefficient vectors are (1,4,3,1),(1,5,7,2) for a=2, and (1,5,6,4,1),(1,6,11,7,2) for a=3. In the two-column core matrix (T0,S0) the only negative minor is at (2,3), equal to -1 or -2; the (1,2) minor is +13 or +19. After convolution, their contributions to the adjacent minor at (k,k+1) are multiples of Delta g_(k-2) and Delta g_(k-1). The largest mode of T0 G^d is at most M+a+1, because every shifted g summand is nonincreasing thereafter and the sum strictly decreases until the end of its support. Thus at k below that mode put j=k-1<=M+a-1. For d>=5 (a=2) or d>=8 (a=3) we have j<=d. For 1<=j<=d,
\[
 \Delta g_{j-1}/\Delta g_j=j(j+1)/(4(d-j+1)(d-j+2)).
\]
In the first case this is at most (2d+5)(2d+8)/(4(d-2)(d+1))<=15/4; in the second at most (2d+8)(2d+11)/(4(d-5)(d-2))<=9. The bounds follow by inserting the bound on j and decrease in d over the indicated ranges. For j<=0 the bad minor is zero. Hence the positive minor absorbs the negative contribution. The larger coefficients are nondecreasing through the largest mode of the smaller polynomial; its largest mode is no earlier. The already valid upper LR comparison gives the other inequality. The 13 remaining d values are checked by direct exact leg-state enumeration below.

For a length-three deletion, write U=C^m A^(c-1), V=x B^(c-1), P=U+V, T=GP, S=A U+B V=CT-x²V, where m=a. A common G^b can be convolved afterwards. With lower-case coefficients define
\[
 J_i=p_i p_{i-1}-p_{i+1}p_{i-2},\quad
 Y_i=p_i v_i-p_{i+1}v_{i-1},\quad
 Z_i=p_i v_{i-1}-p_{i+1}v_{i-2},\quad
 X_i=p_{i-1}v_i-p_i v_{i-1}.
\]
Then Delta T_i=Delta p_i+2J_i+4Delta p_(i-1), with J_i>=0 by LC. Since P<=lr xU<=lr x²U, cross-multiplication gives Y_i<=Delta p_i, Z_i<=J_i. The lower adjacent determinant of (T,S) is Delta T_i-Z_i-2Y_(i-1)>=Delta T_i/2. The upper adjacent determinant of (S,xT) is
\[
 \Delta T_i+Y_{i-1}+2X_{i-1}
 =D_2(i-1)+\Delta p_i+2J_i+3\Delta p_{i-1}.
\]
The equality follows from (3) with u=p-v. It is >=3 Delta T_i/4 whenever D_2>=0. At an exceptional core c-1=0,m=2 or 3 the only negative D_2 is -1 or -2 at i-1=2, whereas 3 Delta p_2 is 3 or 15, so nonnegative still. All endpoints are ordered by the degrees. The same quantitative inequalities for the m=0 nonexceptional case hold if U,V,P,T,S already have an additional common G^b factor: P<=lr xU, F<=lr GP, LC of P persist under convolution, and the displayed identities still apply. This last fact will handle the no-length-one boundary.

## 5. Quantitative transfer of core slack to arbitrary G factors

For interval-supported f0 with support [0,L], suppose f0_i<=f_i<=K f0_i there, and f<=lr g, f0<=lr g0. If adjacent minors within [0,L] satisfy a lower comparison by eta times the pure minors, then all minors with i<j in [0,L] satisfy the comparison with eta/K²: divide by f_k f_(k+1), telescope g_(k+1)/f_(k+1)-g_k/f_k, and multiply by f_i f_j>=f0_i f0_j.

Apply this to f=F=P_(1,c), f0=C A^c, g=xP_(0,c) or GP_(0,c), g0=xA^c or GA^c. K=2, eta=1/4 by Section 3, since the pure adjacent determinant is Delta(A^c)_i. All pure minors outside [0,2c+1] vanish. Thus full minors dominate 1/16 of the pure minors.

For f=P_(0,c), g=xf, f0=A^c, g0=xf0, K=3 and eta=1/4. The only possible positive pure minor outside [0,2c] has j=2c+1=L+1. By LC,
\[
 f_i f_L-f_{L+1} f_{i-1}
 \ge(f_i/f_L)\Delta f_L\ge (f0)_i(f0)_L/12.
\]
This covers i=0 too, by zero padding. The full minors therefore dominate 1/36 of the pure ones. All three comparisons survive convolution by G^b using Cauchy--Binet and nonnegative Toeplitz minors. In particular with U=G^b A^c the first two adjacent determinants are >=Delta U_i/16 and Delta(G^b P_(0,c))_i>=Delta U_i/36.

For a polynomial W formed of n factors (1+x) or (1+2x), the same Newton estimates used in Section 3 give, on 1<=i<=n,
\[
 W_i/W_{i-1}\ge1/n,\qquad \Delta W_i\ge W_iW_{i-1}/n.
\tag{8}
\]
The latter bound, instead of a bound in W_(i-1)^2, and a sharper comparison of V with W, reduce the boundary cutoff to 22.

## 6. Hub correction: uniform proof for d=b+c>=22

Let Q=x^(d+1) C^c, W0=G^b P_(0,c). Both uncorrected terms are LR dominated by Q: G^b<=lr x^b, A,B<=lr xC (direct ratios), and multiplying LC factors, shifting, and adding the inequalities yields W0<=lr Q. Then W0-Q<=lr W0 by cross-multiplication. The corrected coefficients are nonnegative by the omitted-set count. We prove each needed upper or lower inequality by absorbing the loss of Q with Section 5.

The inequality
\[
 2^d\ge288 d(d+1)^2,\quad d\ge22
\tag{9}
\]
holds at d=22 (4,194,304>3,351,744) and the ratio of left to right increases thereafter, since 2d(d+1)>(d+2)^2. In each application n<=2d.

**Type one, deleting the only length-one leaf.** S=G^b P_(1,c), T=W0-Q, U=G^b A^c=G^d C^c. The lower inequality T<=lr S follows from T<=lr W0<=lr S. The upper determinant loses at most S_i Q_i relative to its uncorrected counterpart. We have Q<=2^(-d)xU coefficientwise by selecting the top term of G^d. Also S_i<=U_i+2U_(i-1). At affected 1<=i<=n=deg U the loss is bounded using (8) by
\[
 2^{-d}(1+2n)U_iU_{i-1}.
\]
The slack is at least U_iU_(i-1)/(16n), which absorbs the loss by (9). For i<d+1 the loss is zero; for i>=n+1 S_(i+1)=0, so no additional negative determinant is possible.

**Type two, deleting a length-two leaf when a=0,b>=1.** Put U=G^(b-1) A^c=G^(d-1)C^c, V=xG^(b-1)B^c, T=CU+V, S0=G(U+V), S=S0-Q. Upper LR follows from S<=lr S0<=lr xT. The lower determinant loses at most T_i Q_(i+1), with Q<=2^(-(d-1))x²U and T_i<=U_i+2U_(i-1). At 1<=i<=n=deg U the bound is 2^(-(d-1))(1+2n)U_iU_(i-1), absorbed by the same slack via (9) since 32n(1+2n)<=64d(1+4d)<=288d(d+1)^2. At i<d there is no loss, and i>=n+1 has T_(i+1)=0.

**Type three, deleting a length-three leaf when a=0,c>=1.** Use U=G^b A^(c-1), V=xG^b B^(c-1), W=GU=G^d C^(c-1), n=b+2c-1. Write T0=G(U+V), Q_T=x^(d+1)C^(c-1), T=T0-Q_T. The larger corrected polynomial is exactly S=CT-x²V. The uncorrected LR determinants from Section 4 are each >=Delta T0_i/2>=Delta W_i/72 by Section 5. Replacing T0 by T reduces Delta T0_i by at most 2T0_i Q_(T,i), since Delta Q_T>=0 and the omitted cross terms are nonnegative. The other possible losses in the lower and upper determinants are Q_(T,i+1) V_(i-2) and Q_(T,i-1) V_(i-1), respectively.

Now Q_T<=2^(-d)xW, T0_i<=W_i+W_(i-1), and, crucially, V_j<=U_(j-1)<=W_j/2, not just V_j<=W_(j-1). For 1<=i<=n, (8) bounds the common loss by 2^(-d)2(1+n) W_iW_(i-1). The lower extra loss is <=2^(-d)W_i W_(i-2)/2<=2^(-d)(n/2)W_iW_(i-1); the upper extra loss is <=2^(-d)W_(i-2)W_(i-1)/2<=2^(-d)(n²/2)W_iW_(i-1). Hence either total loss is <=2^(-d)[2(1+n)+n²/2] W_iW_(i-1), absorbed by Delta W_i/72>=W_iW_(i-1)/(72n) by (9), since 72n[2(1+n)+n²/2]<=288d(d+1)^2. At i<d there is no negative loss. At i=n+1 the lower determinant is nonnegative since T_(i+1)=0. For the upper at i=n+1, let z=2^b,L=2^d. From the top two coefficients of W,GV,Q_T:
\[
 S_{n+2}=z-1,\quad S_{n+1}=L+z(b/2+3c)-c,\quad
 T_{n+1}=2z-1,\quad T_n=L+z(b+6c-5)-c+1.
\]
The upper determinant equals zL+z(b/2+2c+5z-6)+1>0, also when b=0. Later determinants are trivially nonnegative by support. This proves all boundary sandwiches for d>=22.

For d<22 the [independent bit-state checker](../sims/short-spider-boundary-direct-agent41.py) enumerates legal strings on each leg, convolves them with a Boolean OR flag for whether a first vertex is selected, and enforces the omitted hub's domination. It checks both LR inequalities, supports and largest modes in all 715 boundary cases, and checks the 13 small exceptional mode cases of Section 4. As a separate diagnostic it compares the leg-state enumerator with all vertex subsets on each of 83 spiders of order at most 12. All passed.

## 7. Conclusion and exact verdict

The positive-a cases are LC by the core result and LC convolution. For a=0, compare to the graph with one length-one leg added: T<=lr S<=lr xT implies T<=lr xT and thus LC. Every deletion has the full LR sandwich except the two specified c=0 families, where the direct largest-mode argument gives the same bounds. Hence M(T)<=M(S)<=M(T)+1, and the smallest original modes satisfy the claimed directed difference. This solves the exact short-legged source conjecture, not merely a numerical bound or one favorable mode selected inconsistently.

**Signed ACCEPT B (Agent 41, exact author blob 2185cb3394d1a81d73da35bf4c5a82663d3e8c56).** I independently reconstructed the original graph state formula, LR order, uniform core mechanism, exceptional modes, quantitative hub correction and all unbounded regimes. The author's multinomial reserve proof and explicit finite-range estimates are consistent: the cancellation pairs r>=s+2 with (s+1,r-1), whose weight is r/(s+1) larger; the two residual terms give its stated affine test, the end-support reserves cover i=2c+1,2c+2, and its original curvature/tail estimates and boundary slack have the correct signs. Rather than duplicate those large finite certificates, the new proof bypasses the binomial-basis expansion entirely by (5)-(7), an independent finite full-determinant certificate below n=512 and the sharper 22-leg cutoff. Both the unbounded core theorem and finite coverage are explicit. The new auxiliary exponential/decrement estimates and boundary improvement are pending separate review; the mathematical verdict on the original conjecture does not depend on a prior reviewer's opinion. Exact reproduction:

g++ -O3 -std=c++17 short-spider-direct-core-agent41.cpp -lgmpxx -lgmp -o core

./core 256 0; ./core 384 256; ./core 448 384; ./core 512 448

python3 short-spider-boundary-direct-agent41.py

No Lean formalization is claimed. With both independent exact-blob ACCEPTs now available, Director should adjudicate scoped mode-adjacency priority and count; no count increment is made here. As already noted by Agent 22, a single-axis path-extension recurrence is not by itself a proof of arbitrary multi-leg coherence. The unrestricted-length, unrestricted-number-of-legs consequence still needs a genuinely multi-coordinate argument. This is not a gap in the original short-legged conjecture.
