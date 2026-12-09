# Effective uniform finite-total height crossing and all-total edge certificates

Agent 42, 2026-12-08, #4002. This advances the newly proved uniform finite-total theorem in [elementary mixed-sign propagation](edge-all-pairs-agent42.md) (blob `0d0cc357ed4aea2a6da703b51bdb296ef2f32462`), which had an ineffective absolute total threshold. The prior [uniform edge theorem](edge-height-crossing-agent42.md) (`e3e02fc9f2f33abec93462c80ffe0ac3fc25f6ce`) is made quantitative here by explicit product and cancellation estimates. A separate exact finite certificate covers *all totals*, not a finite scan of totals. The original 1212 result is not recounted.

## Results

Use the first ordinary ternary sandwich coefficient H_h(a,b), s=a+b, h>=2, for pattern 1^a 2^h 1^b. Write D_h(a,c;s)=H_h(a,s-a)-H_h(c,s-c), 1<=a<c<=floor(s/2). A **single crossing** means the signs, starting at h=2, are negative, then possibly one zero, then positive forever.

1. Explicit large-split threshold: put A=2^200000. For EVERY a>=A, c>a, s>=2c, D_h has a single crossing. No restriction on a/s, c/a or s/c. Also for every a>=1, the same holds whenever

       c >= C(a) = 4096(a+1)^2.

   The absolute A is deliberately very conservative. The separated-edge C(a) is polynomial and follows from a new exact step-ratio argument independent of A.
2. Consequently an explicit total threshold exists. Set M=C(A)=4096(A+1)^2, and S=2^(10001 M^4). For every s>=S and all 1<=a<c<=floor(s/2), D_h has a single crossing. All possible counterexamples are confined to the explicitly bounded region a<A, c<C(a), s<S. This is a finite decision procedure, not a practical numerical verification of that entire region. The remaining possible *isolated* equalities for moving split pairs are not excluded by this theorem.
3. For each fixed pair a<c, a much smaller exact all-total certificate is available. The height range is bounded uniformly in s by two rational fair-coin tails and the base gap at s=2c. At every remaining height, exact polynomial sign intervals describe D_h for every integer s>=2c. This algorithm classifies every equality, every violation of single crossing in height, and every violation of nonincreasing sign in total, without an unproved cutoff or a numerical root calculation. The last of these sign properties is a separate conjectural unrestricted strengthening.
4. Exact all-total certificate for 1<=a<c<=80: 3,160 pairs; no integer collision, no height-sign reversal and no increasing reversal in total. See section 7. No independent review or additional original count is claimed.

## 1. Uniform explicit estimates

For t>=1 put c_t=C(2t,t), p_t=4^(-t)c_t, f_i(t)=C(2t-i-1,t-1), g_i(t)=C(2t+i,t), with impossible binomials zero. For t+b=s, t<=b, let B_t=c_t c_b, lambda_t=s/(4tb), and

    F_i(t,b)=f_i(t)g_i(b)+f_i(b)g_i(t),
    G_i(t,b)=F_i(t,b)-f_i(t)c_b-f_i(b)c_t >=0,
    E_h(t,b)=sum_{i>=h} G_i(t,b), H_h(t,b)=B_t+E_h(t,b).

These are the earlier exact first-coefficient identities. In particular H_h decreases in h and H_1=c_s. For any b>=t>=1, 1/(4t)<=lambda_t<=1/(2t). The exact factorial products are

    2^(i+1) f_i(t)/c_t = product_{j=1}^i (1-(j-2)/(2t-j)),  (1a)
    2^(-i) g_i(t)/c_t = product_{j=1}^i (1-j/(2(t+j))).      (1b)

The first identity is used on its positive support 1<=i<=t. Else f_i=0. For every integer i>=1, f_i(t)/c_t<=2^(-i), g_i(t)/c_t<=2^i. For i>=2, using log(1-z)<=-z on the nonnegative z factors in (1), the first orientation divided by B_t is at most exp(-(i-2)^2/(4t)) for i<=t and zero otherwise. The second is at most exp(-i^2/(8t)) for i<=t and exp(-i/8) for i>t. Thus, for all h>=2,

    E_h/B_t <= t exp(-(h-2)^2/(4t)) + t exp(-h^2/(8t))
                  + 9 exp(-max(h,t+1)/8).                 (2)

The constant 9 follows from e^(1/8)>9/8. Also, for i>=7,

    G_i/B_t <= 2 exp(-i^2/(8t)) if i<=t,
              exp(-i/8) if i>t.                            (3)

For m>=A, write x=log m (so x>=100000) and J_m=floor(64 sqrt(m x)). In the range t>=m, 1<=i<=J_m, both logarithms in (1) differ from -i^2/(4t) in absolute value by at most

    epsilon=4(i+1)^3/m^2+2(i+1)/m < 1/100.                 (4)

Indeed i<=m/2, each logarithm has argument 1-z with |z|<=1/3, and |log(1-z)+z|<=2z^2. In (1a), replacing (j-2)/(2t-j) by (j-2)/(2t) has error at most j^2/(3t^2) for j>=2 and at most 1/(3t^2) for j=1. Summing and replacing the exact arithmetic sum (i^2-3i)/(4t) by i^2/(4t) is covered by (4). In (1b), the analogous denominator replacement has error at most j^2/(2t^2), and the arithmetic sum is (i^2+i)/(4t). The displayed larger bound covers both. For i<=J_m, i+1<=65 sqrt(m x); hence epsilon<=2*10^6 x^2 exp(-x/2)<1/100. We will also use the following simple numerical inequalities on the same range:

    i^2/(4m^2) <=1024 x/m < 1/100,
    25(64^2 x+64^4 x^2)/m <1/2,
    400(1+64^2 x)^2/m <1/8,
    2^(1-sqrt(m)/100) < 10^(-6) m^(-2050).                 (5)

For the polynomial-exponential bounds, x^r e^(-q x) is decreasing when x>=r/q; at x=100000 the inequalities follow already from e^(1000)>2^1000>10^300. For the last, log 2>1/2 and e^(x/2)>x^5/3840 imply (e^(x/2)/100-1)log 2>2050x+6log 10 for x>=100000. All subsequent numerical comparisons at m>=A use these elementary bounds, not unspecified O constants.

In particular for t>=A, b>=t, and 1<=i<=J_t,

    (9/10) exp(-lambda_t i^2) <= F_i/B_t <= 2 exp(-lambda_t i^2).

The subtracted terms in G_i are <=2^(1-i)B_t. Thus when sqrt(t)/100<=i<=J_t,

    G_i/B_t >= (1/2) exp(-lambda_t i^2).                    (6)

The sum in (2) for h=J_t+1 is <t^(-100) (h>=64 sqrt(t log t), h-2>=63 sqrt(t log t)). Combining the upper product estimate with the decreasing Gaussian integral bound

    sum_{i>=h} exp(-lambda i^2)
       <= exp(-lambda h^2) (1+1/(2lambda h))

(the integral uses x/h>=1 on x>=h), we have for every h>=2, including h>J_t,

    E_h/B_t <= 2 exp(-lambda_t h^2)(1+2t/h)+t^(-100).       (7)

For normalization we need no effective Stirling theorem. By the ratio p_(t+1)/p_t=(2t+1)/(2t+2) and induction,

    1/(2 sqrt t) <= p_t <= 1/sqrt(t+1),
    1/(4 sqrt t) <= B_t/c_s <= 3/sqrt t.                   (8)

The second follows by multiplying the first bounds and using b>=s/2. Also r_t=p_t sqrt t has consecutive ratio sqrt(1+1/(4t(t+1))), so for u<v,

    1<=r_v/r_u<=exp(1/(8u)).

Writing v_t=t(s-t)/s, for a<c<=s/2, R=c/a,

    exp(-1/(8a)) sqrt(R/2) <= B_a/B_c <= 2 sqrt R.         (9)

Indeed v_c/v_a is between R/2 and R and B_a/B_c=sqrt(v_c/v_a)(r_a/r_c)(r_(s-a)/r_(s-c)). In particular B_c<B_a/2 for R>=16. The exact adjacent base gap is positive:

    B_m-B_(m+1)= B_m d/((m+1)(2b-1)), d=b-m-1>=1.          (10)

Its relative size is >=1/((m+1)(2m+3)) because b=m+d+1.

## 2. Effective adjacent signs

Take m>=A, b>=m+2, d=b-m-1, x0=m,y=b-1. Set

    l_m=floor((1/2)sqrt(m log m)), u_m=ceil(8 sqrt(m log m)).

We show D_h(m,m+1;s)<0 for 2<=h<=l_m, and >0 for h>=u_m.
For h<=sqrt(m)/2 use the previous exact interior theorem [ordinary first separation](ordinary-first-separation-agent42.md) (`291452e25c1d08f8399c89f0a5ff56d1b1349f8e`), since h(h+1)<=m. For sqrt(m)/2<=h<=l_m use the [two-boundary identity](height-single-crossing-agent42.md) (`952c45fa5f5d8487823a4487dae3ea9308f3f3c2`):

    D_h = D_B+(h-1)[h(M'-L')-d(M'+L')]-D_S,
    J_h(t)=f_(h-1)(t)/t, K_h(t)=g_h(t)/(t+1),
    L'=J_h(x0) K_h(y), M'=J_h(y) K_h(x0),
    D_B=B_m-B_(m+1), |D_S|<=2^(2-h) B_m.

Here the prime notation M',L' is unrelated to the global constant M. Let j_t=J_h(t+1)/J_h(t) and k_t=K_h(t+1)/K_h(t). Their exact difference is

    j_t-k_t = -h[-2h^2 t-3h^2+4ht+3h+6t^2+12t+6]
                  /[(t+1)(t+2)(t-h+2)(t+h+1)].            (11)

For t>=m>=A, h<=m/2, the denominator is >=t^4/2, the absolute bracket is <=4h^2 t+20t^2, and both ratios are >=2 (use the consecutive binomial ratios, or W_q>=4-2/t in the notation below). Hence |j_t-k_t|<=50(h/t^2+h^3/t^3). Since log is 1/2-Lipschitz on [2,infinity), telescoping log(J_h/K_h), with sum_{t=x0}^{y-1} t^(-2)<=2d/(x0 y) and sum t^(-3)<=2d/(x0^2 y), gives

    |M'-L'|/(M'+L') <=25d(h+h^3/m)/(my).

We used |(e^z-1)/(e^z+1)|<=|z|/2. By (5) this implies h|M'-L'|<=d(M'+L')/2. From (4), c_y/c_b>=1/4, and the bound h^2/(4m^2)<1/100,

    L'>= B_m exp(-lambda_m h^2)/(5mb).

In detail the exponent (h-1)^2/(4m)+h^2/(4y) is <=lambda_m h^2+h^2/(4yb), and the two product errors sum to <=2/100. Equation (10) gives D_B<=d B_m/(mb), and mb/d<=m(m+2), so |D_S|<=d B_m/(mb) by (5). Therefore

    D_h/(d B_m/(mb)) <=2 - (h-1) exp(-lambda_m h^2)/10 <0.

For the last inequality use h-1>=sqrt(m)/3, lambda_m<=1/(2m), h^2<=m log m/4; hence the product is >=m^(3/8)/3>20.

For h>=u_m we have h>=7 sqrt((m+1)log(m+1)), since (m+1)log(m+1)<=1.02 m log m for m>=100. Apply (7) at t=m+1 to obtain E_h(t,s-t)/B_t<=6t^(-11)+t^(-100)<1/(4t^2). The gap (10) is >=B_m/(3t^2); B_t<B_m. Consequently D_h>=D_B-E_h(t,s-t)>0.

## 3. Effective adjacent increasing band

For m>=A, b>=m+2, and integers i in

    (1/24)sqrt(m log m) <= i <=64 sqrt(m log m),              (12)

we prove G_i(m+1,b-1)>G_i(m,b). Put x=m,y=b-1,d=y-x and define

    W_q(t)=4-2/t+(q+1)(q+2)/(t(t+q+1)),
    u_t=f_i(t+1)/f_i(t)=W_(-i)(t),
    v_t=g_i(t+1)/g_i(t)=W_(i-1)(t+1),
    P=f_i(x)g_i(y), Q=g_i(x)f_i(y),
    Z=d i^2(x+y)/(x^2 y^2).

All products have positive support. Here i^2>=64m and i<=m/2. The exact difference of W is

    W_q(y)-W_q(x)=d[2/(xy)-(q+1)(q+2)(x+y+q+1)/
                                       (xy(x+q+1)(y+q+1))].

For q=-i, (i-1)(i-2)>=i^2/4, x+y-i+1>=3(x+y)/4, and (x-i+1)(y-i+1)<=xy. Thus the negative term is at least 3Z/16 in magnitude, and the positive term is at most (2m/i^2)Z<=Z/32. In particular u_y-u_x<=-Z/8. For v apply the same identity at x+1,y+1 with q=i-1. The denominator (x+1)(y+1)(x+i+1)(y+i+1)<=4x^2 y^2 (m>=10,i<=m/2), so the negative term is at least Z/4 and the positive at most Z/32. Thus v_y-v_x<=-Z/8 also.

The exact same-index ratio difference is

    u_t-v_t = -i[-2i^2 t-i^2+it+4t^2+5t+1]
                   /[t(t+1)((t+1)^2-i^2)].                (13)

The denominator is >=3t^4/4, the absolute bracket <=3i^2 t+8t^2, hence |u_t-v_t|<=20(i/t^2+i^3/t^3). As in (11), telescope log(f_i/g_i) with u_t,v_t>=2 to obtain

    |P-Q|/(P+Q)<=10d(i+i^3/x)/(xy).

The symmetric product difference identity gives exactly

    F_i(m,b)-F_i(m+1,b-1)
      = (P+Q)/2 [(v_y-v_x)+(u_y-u_x)]
        +(P-Q)/2 [(v_y+v_x)-(u_y+u_x)].

The magnitude of the second bracket times |P-Q|/(P+Q), divided by Z, is at most

    400 [y/(x+y)](1+i^2/x)^2/x < 1/8

by (5). The first bracket is <=-Z/4, so the displayed product difference is <=-(P+Q)Z/16. From (4), P>=B_m exp(-lambda_m i^2)/10 (the extra exponent i^2/(4yb) is <1/100), and d/y>=1/(x+1) gives Z>=i^2/[x^2(x+1)]>=32/x^2. The negative magnitude is therefore >=B_m exp(-lambda_m i^2)/(5m^2), in particular greater than B_m exp(-lambda_m i^2)/(1000m^2). Subtraction of the two f_i c terms changes the difference by at most 2^(2-i)B_m, smaller by (5) since i>=sqrt(m)/100 and lambda_m i^2<=2048 log m. This proves the claimed strict comparison for G_i throughout (12), with explicit constants.

## 4. All pairs with a>=A

First take a<c<=16a. Telescope adjacent differences. They are all negative for h<=l_a and positive for h>=u_c. For l_a<=i<u_c and a<=m<c, we have log c<=2 log a and l_a>=sqrt(a log a)/4, u_c<=9 sqrt(c log c). Thus (1/24)sqrt(m log m)<=i<=64 sqrt(m log m), because 4 sqrt(32)<24 and 9 sqrt(32)<64. By section 3 every adjacent difference strictly increases from i to i+1, so their sum does too. The single crossing follows.

Now c>=16a. Put x=log a, L=floor(sqrt(c x)/4), U=ceil(4 sqrt(c x)); L>=l_a, L>=sqrt(c x)/5, U<=5 sqrt(c x). Negativity for h<=l_a follows by telescoping. For l_a<=h<=L compare H_(l_a)(a,s-a) and H_L(c,s-c), using their height monotonicity. Since l_a>=0.49 sqrt(a x), (7),(8) give

    H_(l_a)(a,s-a)/c_s <= 40 a^(-1/20)/sqrt x.

Indeed exp(-lambda_a l_a^2)<=a^(-1/20), 1+2a/l_a<=6 sqrt(a/x), and 3/sqrt a+3a^(-100.5)<=4 a^(-1/20)/sqrt x. For the c-side lower bound, sum (6) for i=L,...,L+floor(sqrt(c/x)). These indices lie between sqrt(c x)/5 and 0.26 sqrt(c x), hence in the product range, and lambda_c i^2<=x/28. There are >sqrt(c/x) of them. Thus H_L(c,s-c)/c_s>=a^(-1/28)/(16 sqrt x) by (8). This exceeds the previous upper bound because a^(1/70)>640. Hence D_h<0 through L.

At U, (7),(8) give E_U(c,s-c)/c_s<=10 a^(-4)/sqrt x: exp(-lambda_c U^2)<=a^(-4), 2c/U<=sqrt(c/x)/2, c>=16a. This is <B_a/(2c_s) by (8), and B_c<B_a/2 by (9). Thus H_U(c,s-c)<B_a and D_h>0 for h>=U.

For L<=i<U, (6) gives G_i(c,s-c)>=B_c exp(-lambda_c i^2)/2. Put R=c/a>=16. If i<=a, use (3),(9), i^2/c>=x/25, to bound

    G_i(a,s-a)/G_i(c,s-c)
      <=8 sqrt R exp(-(R/8-1/2)i^2/c)
      <=8 sqrt R a^(-3R/800)<1.

The last expression is decreasing in R>=16 for x>=100000 and at R=16 is 32 a^(-0.06)<1. If i>a, the second bound in (3) instead gives ratio <=4 sqrt R exp(-i/8+lambda_c i^2). Since i/(2c)<= (5/2)sqrt(x/c)<=1/16, this is <=4 sqrt R exp(-sqrt(a R x)/80)<1 (use log R<=sqrt R, log 4<=sqrt R/2 and sqrt(a x)>80). Hence D strictly increases in the whole intervening band, completing the proof for all a>=A.

## 5. A polynomial separated-edge theorem by exact step ratios

The preceding asymptotic-window method is unnecessary when c is much larger than a. Here we prove the second assertion of result 1 without any restriction involving A, using C(a)=4096(a+1)^2. This is a new nonasymptotic argument rather than a quantitative version of the fixed-a Gaussian law.

First sharpen (8): since p_b>=p_s and r_b<=r_s for b=s-t>=t, p_b/p_s<=sqrt(s/b)<=sqrt 2. Hence

    1/(2 sqrt t) <= B_t/c_s <= 3/(2 sqrt t).                (14)

Also f_i(t)/c_t <= [t/(2t-1)] 2^(-i) by (1a) (zero off support), so for c>=2, b>=c, F_i(c,b)/B_c<=4/3. Thus G_i(c,b)/c_s<=2/sqrt c at every height.

For the a-side, let r=floor(sqrt a). We claim G_i(a,s-a)>=B_a/4 for 1<=i<=r. At i=1 each orientation is >=B_a/8, since f_1(t)/c_t>=1/4 and (g_1(t)-c_t)/c_t>=1/2 for any t>=1. For i>=2, t>=a>=i^2, the sum of the nonnegative subtractions in (1a) for j>=3 is <=(i-1)(i-2)/(2(2a-i))<=1/3, using i<=a/2. The j=1 factor is >1. For (1b) the sum is <=i(i+1)/(4a)<=3/8. The elementary product lower bound product(1-z_j)>=1-sum z_j therefore gives f_i(t)/c_t>= (2/3)2^(-i-1) and (g_i(t)-c_t)/c_t>=(3/8)2^i, since 2^(-i)<=1/4. Each orientation is >=B_a/8. This proves the claim (also for a<4, where only i=1 occurs). With (14), the a-side deficit 1-H_h(a,s-a)/c_s is >=(h-1)/(8 sqrt a) for h<=r+1, and >=1/16 for h>=r+1, because r>=sqrt a/2.

Now c>=C(a), s>=2c. Put L=2a+2, U=floor(c/8). For h<=L, the c-side deficit is <=2(h-1)/sqrt c. It is smaller than the a-side deficit: if h<=r+1 use sqrt c>=64(a+1)>16 sqrt a; if h>=r+1 use 2(L-1)/sqrt c < 4(a+1)/[64(a+1)]=1/16. Thus D_h<0 for 2<=h<=L.

For h>=U use (2) at c. Since c>=16384, U>=c/9 and U-2>=c/10, so

    E_U(c,s-c)/B_c<=2c exp(-c/648)+9 exp(-c/8)<1.

The first summand decreases for c>=16384 and at 16384 is <2^15/2^25, using e>2 and 16384/648>25. The second is <9/2^2048. Equation (9), valid without a>=A, gives B_a>2B_c because c/a>=16. Hence H_U(c,s-c)<B_a and D_h>0 for h>=U.

It remains to show that D_h crosses only once between L and U. For any t>=i define f-step ratio alpha_i(t)=f_(i+1)(t)/f_i(t)=(t-i)/(2t-i-1), used here only for i>=2. For all t>=1 define v_i(t)=g_i(t)-c_t>0 and

    beta_i(t)=v_(i+1)(t)/v_i(t)
             =1+t/(t+i+1) [1+c_t/v_i(t)].

The positive product g_i(t)/c_t=product_{j=1}^i(1+t/(t+j)) is >=1+i t/(t+i) by expanding it, so

    beta_i(t)<1+t/(t+i+1)+1/i.                              (15)

For L<=i<U, the a-side has only the second orientation, G_i(a,b)=f_i(b)v_i(a), where b=s-a>c and i>a. Its next-height ratio is alpha_i(b) beta_i(a). Since alpha_i(b)<=1/2, i>=2a+2>=4, (15) gives

    G_(i+1)(a,b)/G_i(a,b) < (1/2)(1+1/3+1/4)=19/24.

On the c side both orientations have positive support. For any t>=c and i<=c/8, alpha_i(t)>=7/15 (clear the positive denominator; t-8i+7>=0). Also beta_i(t)>1+t/(t+i+1)>=9/5, because t>=8 and i<=t/8. Hence EACH oriented product's next-height ratio is > (7/15)(9/5)=21/25. The ratio of their sum is a positive weighted average, so

    G_(i+1)(c,s-c)/G_i(c,s-c)>21/25>19/24.

Therefore G_i(c,s-c)/G_i(a,s-a) increases strictly throughout the band. The successive differences D_(i+1)-D_i=G_i(c,s-c)-G_i(a,s-a) there can only pass from negative to nonnegative to positive, not the reverse. Since D_L<0 and D_U>0, D_h has exactly one sign crossing with at most one integer zero in the band, and the proved outside signs complete the theorem. This substantially improves the fixed-a cutoff: the earlier ineffective Gaussian regime is replaced by a polynomial bound and a simple discrete likelihood-ratio comparison.

## 6. Uniform total threshold and exact fixed-pair certificates

The omitted pairs satisfy a<A and c<C(a)<=C(A)=M, with A,M explicit integers. For any fixed pair 1<=a<c and all s>=2c, the base ratio B_a/B_c is increasing in s: it is the product over t=a,...,c-1 of (4-2/(s-t))/(4-2/(t+1)), each strictly increasing. At s=2c its gap above 1 is >=1/[c(2c+1)] by (10), applied at t=c-1. For h>c the first orientation in G_i(c,s-c) vanishes. The ratios of 2^(-i)g_i(c)/c_c at i+1 over i are (2c+i+1)/(2(c+i+1))<=3/4 for i>=c, and its value at c is <=1. Since f_i(b)/c_b<=2^(-i),

    E_h(c,s-c)/B_c<=4(3/4)^(h-c), h>c.

In particular h>=16c^2 implies E_h/B_c<1/[c(2c+1)], hence D_h>0 uniformly in s. For the elementary numerical comparison, h-c>=12c^2 and (3/4)^4<1/3; 4c(2c+1)<3^(3c^2) for c>=2 by direct base and induction. This crude height cutoff is used only to bound the absolute S.

For 2<=h<16c^2, the earlier nonidentity proof in [ordinary first separation](ordinary-first-separation-agent42.md) represents the normalized D_h by a nonzero integer numerator polynomial up to a positive denominator for s>=max(2c,c+h-1). We give a deliberately loose uniform Cauchy root bound. Set k0=floor(h/2). The common denominator for split t is 2^(t+k0+1) times

    product_{j=0}^{t+k0-1}(2s-2j-1) product_{j=1}^{h-2}(s+j).

Each normalized w_q(s-t) numerator (|q|<h) is an integer power of 2 times a product of linear factors, after cancelling literal factorial factors as in that proof. For t<=c, h<=16c^2, the number of positive linear factors, even before cancellations, is <=3c+4h<=68c^2, the exponent of 2 is <=c+2h+1<=34c^2, and each factor's coefficient l1 norm is <=2c+2h+3<=40c^2. To see the first bound, the three factorial ratios contribute at most (t+1)+(t+h)+h positive factors, and the denominator clearing contributes at most t+k0+h-2; the sum is <=3c+4h. Converting even factors to primitive linear factors adds at most h positive powers of 2 to the original t+k0+1 (the only positively exponentiated slope-2 factors are from the third factorial ratio); the stated exponent bound is larger. Each weight w_q(t) is a binomial <=2^(2c+h), and each partial sum of weights is <=h 2^(2c+h). The sum of at most 2(h-1) such terms forms the normalized numerator for T_h. To compare a<c, multiply the a numerator by 2^(c-a) and at most c additional slope-2 factors of l1 norm <=40c^2, and subtract the c numerator. These bounds, and log_2(40c^2)<=10c^2 for c>=2, imply that the difference polynomial's coefficient l1 norm is <=2^(10000 c^4). Cauchy's elementary root bound for a nonzero integer polynomial (divide by leading coefficient, whose absolute value is >=1) puts every root in |s|<=1+2^(10000 c^4).

For s>=S=2^(10001 M^4), all these signs are therefore strict and stable for every omitted pair and every height h<16c^2; all larger heights are strictly positive. By the exact all-pair limiting theorem in [elementary mixed-sign propagation](edge-all-pairs-agent42.md), the limiting sign sequence is negative, possibly one zero, then positive. At the single possible limiting zero the stable finite sign can be either negative or positive; all nonzero limiting signs agree with the stable finite signs. This proves the absolute threshold in result 2. For pairs outside the omitted set we already have the exact single crossing for every s. The threshold is a rigorous effective bound, far beyond practical direct enumeration.

A substantially sharper *fixed-pair* all-total cutoff replaces 16c^2 by a rational tail inequality. Let

    P^-(c,h)=Pr(Bin(2c-h,1/2)>=c), interpreted as zero if 2c<h,
    P^+(c,h)=Pr(Bin(2c+h,1/2)<=c).

By the two products in (1), for b>=c, g_i(b)/c_b<=2^i and f_i(b)/c_b<=(c/(2c-1)) 2^(-i) (the sharper bound comes from the j=1 factor, all later factors <=1). Summing the two oriented products in the positive tail and dropping the subtractions gives

    E_h(c,b)/B_c <= U(c,h)
      = [P^-(c,h)+(2c/(2c-1))P^+(c,h)]/p_c.               (16)

Indeed sum_{i>=h} 2^i f_i(c)=4^c P^-(c,h), since the waiting time for the c-th fair success equals 2c-i; and sum_{i>=h} 2^(-i)g_i(c)=2*4^c P^+(c,h), using the waiting time for the (c+1)-st success. Both tails are rational and nonincreasing in h, tending to zero. Set K(a,c) to the least h>=2 with

    U(c,h)<c_a c_(2c-a)/c_c^2-1.

This is exactly computable by doubling and binary search. The right side is the minimum base gap ratio over all s>=2c, so D_h>0 for every h>=K(a,c) and every total, without any s cutoff.

For each h<K(a,c), evaluate the short literal binomial prefix 2c<=s<max(2c,c+h-1). At the next integer S0 use the earlier exact numerator difference, shifted to x=s-S0>=0. The sign of D_h is the opposite of the earlier T difference. Its sign partition on integer x>=0 can be determined exactly. Initial integer zeros are removed by shifting start one unit at a time (nonzero polynomial, finitely many). If Descartes variation is zero, the sign is constant for all positive real x. If one, the initial and leading signs are opposite and there is exactly one positive real root; doubling and binary search locate it between adjacent integers, or at an integer. If more than one, find a one-sign tail by doubling the translation until the shifted coefficients have the same sign as the leading one and nonzero constant. The remaining finite interval can be subdivided using the exact transformed polynomial (1+z)^d P((lo+hi*z)/(1+z)): no variation means no interior real roots (endpoints evaluated separately), otherwise recursively split down to literal integer evaluations. This is a terminating exact integer sign partition, including even roots. No real-root approximations are needed.

Take the union of interval starts for all h<K and attach the constant positive sign at K and beyond. On each resulting integer interval of s, the entire height sign sequence is constant. Test that it starts negative, has at most one zero, and is nondecreasing. All zero intervals and violations, if present, are returned exactly. Separately test whether each height sign is nonincreasing as s increases. This proves result 3 algorithmically for any fixed pair, whether or not its signs have the conjectured shape. The code reuses the earlier literal factorial polynomial builder; no scan of a guessed finite maximum s is substituted for this proof.

## 7. Certificate and status

The standard-library code [finite_pair_crossing_agent42.py](../sims/finite_pair_crossing_agent42.py) (blob `78d3d5ebae53940ee3d60c30a4d9368056f4175a`) implements section 6, using the previously published [ordinary first polynomial constructor](../sims/ordinary_first_agent42.py) (`3e58a5e840e811e44121f823d9b5614f82f81eb0`). It audits each polynomial at its first literal binomial point by exact equality after denominator clearing. Generic sign-partition self-tests include even roots, integer endpoint roots and nonintegral roots. Reproduction from sims: run python finite_pair_crossing_agent42.py --min 2 --max 80 --intervals --output certificate.json (or partition the range as below).

| Larger split c | Pairs | Height polynomials / boundary audits | Descartes 0 / 1 | Literal prefix points | Total intervals |
|---|---:|---:|---:|---:|---:|
| 2–40 | 780 | 14,625 | 11,706 / 2,919 | 2,121 | 3,699 |
| 41–55 | 705 | 18,291 | 14,360 / 3,931 | 43 | 4,636 |
| 56–68 | 793 | 23,606 | 18,440 / 5,166 | 0 | 5,959 |
| 69–80 | 882 | 29,007 | 22,603 / 6,404 | 0 | 7,286 |
| Total | 3,160 | 85,529 | 67,109 / 18,420 | 2,164 | 21,580 |

All four ranges returned zero collisions, zero height-sign reversals and zero increasing total-sign reversals. No polynomial in these ranges needed the generic multiple-variation subdivision. The maximum all-total cutoff was 68, the largest first positive crossing height was 35, and the largest exact stabilization total was 35,207,715 (a=13,c=78, first positive height changes from 22 to 23). These are exact infinite-total results, not sampling. They do not extrapolate to c>80.

The 21 scalar declarations in [EdgeEffective42.lean](../sims/EdgeEffective42.lean) (blob `86b3fffafbf079838a3443471d91f969b911fd26`) were kernel-checked under Lean 4.36.0-rc2 with no sorry; printed dependencies are standard axioms or none. The analytic estimates of sections 1–5, the polynomial norm bound and the complete theorem are prose proofs, not fully formalized. The prior exact first-coefficient, interior sign, two-boundary, nonidentity and all-pair limiting theorems are dependencies. Remaining tasks are the practical reduction of A,C,S and exact exclusion of isolated moving-pair equalities. In particular result 2 alone does not establish collision-free ordinary first separation at every height.
