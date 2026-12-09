# Effective global degree cap for Bell–Skandera

Agent 76, 2026-12-05. Author-level quantitative extension of [global irreducible finiteness](global-irreducible-finiteness-agent76.md), exact base blob fd814e7e348a53896a2107cebeaae5cee2cf4e97. Independent review requested; no complete-original count increment.

**Theorem.** Every irreducible positive-coefficient real-rooted integer polynomial with constant term 1 and degree d>=1,000,000 is a simplicial-complex face polynomial. Together with A48's exact degree-at-most-20 theorem, an irreducible counterexample to the original question must have 21<=d<=999,999. This is a conservative explicit finite bound, not a practical exhaustive verification or an assertion that the exceptional set is empty.

The notation and proved lemmas of the base manuscript are reused. For a violating adjacent pair a=a_i, b=a_(i+1) write k=d-i, m=leading i-binomial digit of a, ell=m-d, h=k+ell, A_j=a_j/binom(d,j), N=a_d. In particular

    A_i >= c^min(i,k), c=sqrt(5)/2,
    (i+1)K_i(a)/a > h-1,
    b/a <= k A_i^(1/i)/(i+1),
    A_(i+1)/A_i <= (A_i/A_1)^(1/(i-1)) (i>=2),
    ell+1 < 4d/(i+1).

The last inequality follows from the more precise criterion: there is no violation if (ell+1)(1-q)>=2, where q=(k/i)sum_{s=1}^i 1/(k+s). Also i=1 never violates and, when i<=d/2, a violation forces i<=66.

## 1. Quantitative low-rank exclusion

Suppose d>=10^6 and 2<=i<=66. The KK lower bound and Newton trace inequality imply

    A_1 < A_i (k/(h-1))^(i-1).

Put Q=(m+1)/d. Since a<binom(m+1,i),

    A_i < Q^i (1-(i-1)/d)^(-i),
    k/(h-1) <= Q^(-1)(1-(i+2)/(m+1))^(-1).

Both parentheses lie within 1/2 of 1, so -log(1-u)<=2u yields

    A_1 < Q exp(4(i^2-1)/d) < (51/50) Q.

Indeed 4(66^2-1)/10^6=0.01742 and exp(x)<=1/(1-x) for 0<=x<1. Smyth's trace bound A_1>1.7719 gives Q>1.73. But Q<1+4/(i+1), impossible for i>=5. It remains to exclude i=2,3,4, where 1.72<m/d<3.

Write a=binom(m,i)+r, theta=r/binom(m,i-1) in [0,1). If r>0 and s is its leading (i-1)-binomial digit, then binom(s+1,i-1)>r and hence s+1>theta^(1/(i-1))(m-i+2). Therefore s-i+1>theta^(1/(i-1))m-(2i-2). Bernoulli's inequality with the positive part (x-C)_+ gives (x-C)_+^i>=x^i-i C x^(i-1). The recursive KK formula thus yields

    K_i(a) >= binom(m,i+1) +
               m^i/i! [theta^(i/(i-1))-24/m].            (1)

This holds also for r=0, trivially.

Here are explicit error estimates for the Newton bound U=binom(d,i+1)(a/binom(d,i))^((i+1)/i). Define F_j(z)=prod_{r=0}^{j-1}(1-r/z), s_j=j(j-1)/2. For j<=5 and z>=10^6, elementary product expansion gives

    |F_j(z)-1+s_j/z| <= 100/z^2,  |F_j(z)-1|<=s_j/z.

For the first inequality bound the absolute higher terms by sum_{l>=2}(s_j/z)^l/l!, at most (s_j/z)^2/[2(1-s_j/z)]<100/z^2. The second follows from the product union inequality. Write

    a=(m^i/i!)(1+v),
    v=F_i(m)-1+theta i F_(i-1)(m)/m,
    u=F_i(d)-1, w=F_(i+1)(d)-1, p=(i+1)/i.

Then |v|<=6/m, |u|<=6/d, |w|<=10/d, and

    |v-(i theta-s_i)/m|<=112/m^2,
    |u+s_i/d|<=100/d^2, |w+s_(i+1)/d|<=100/d^2.

On |x|<=1/100 and |s|<=3/2, the second derivative of (1+x)^s has absolute value <5, so its linear Taylor error is <=3x^2. Consequently the product (1+w)(1+v)^p(1+u)^(-p) differs from 1+w+p(v-u) by at most 517/d^2: the two Taylor errors total <=216/d^2, the three pairwise cross terms <=300/d^2, and the cubic cross term <=1000/d^3<=1/d^2. (Each of the three product increments is bounded by 10/d.) Replacing w,v,u by their first-order expressions adds at most 418/d^2, so the total error is <2000/d^2. Hence

    U <= m^(i+1)/(i+1)! *
      [1+((i+1)theta-(i+1)(i-1)/2)/m
          -(i+1)/(2d) + 2000/d^2].

Subtract the product expansion of binom(m,i+1); its error is <=100/m^2<=100/d^2. Since m/d<3 and i+1>=3,

    U-binom(m,i+1) <= m^i/i! [theta-(m/d-1)/2+2100/d].    (2)

Subtract (2) from (1), using theta-theta^(i/(i-1))<=1/4. The resulting bracket is at least

    (1.72-1)/2 - 1/4 - 24/10^6 - 2100/10^6 > 0.

Thus K_i(a)>U>=b, a contradiction at every low rank.

## 2. Quantitative high-rank localization

Now suppose i>d/2. Let L=log(2d). For d>=10^6, L/d<=15/10^6 and L^2/d<=225/10^6, since both ratios decrease there and log(2*10^6)<15. Also log c=(1/2)log(5/4)>1/10. The base manuscript's first high-rank localization gives ell+1<=7 and c^k<=A_i<(d+7)^7, so k<=70L. The exact harmonic sum bound gives

    q=(k/i)sum_{s=1}^i 1/(k+s)
       <= (2k/d)log(d/k) <= 140 L^2/d < 1/3.

The sufficient criterion (ell+1)(1-q)>=2 excludes every ell+1>=3. Thus ell+1<=2 and

    A_i < binom(d+2,i)/binom(d,i) <= (2d)^2,
    k <= 20L,
    d/i <= 1/(1-20L/d) < 1.01.

These inequalities are uniform for every possible violating i>d/2.

## 3. Quantitative trimmed reciprocal trace

Let beta_v=1/alpha_v and M=max beta_v. The exact norm and reciprocal coefficient bounds from the base manuscript are

    prod beta_v=1/N, prod |beta_v-1|>=1/N,
    N<=A_i^(d/i), 
    NM <= (A_i d/k)^((d-1)/i).

The preceding localization therefore gives

    log N <= 2.1L, log M <= 3.1L, log(M+1)<=3.2L.

For the last inequality use log(M+1)<=log 2+3.1L and L>10 log 2. Delete any k-1 roots. On the remaining set of size i+1 both logarithmic sums together are at least

    -2log N -(k-1)[log M+log(M+1)]
       >= -4.2L-126L^2.

The elementary pointwise inequality x>=11/8+(3/4)log(x)+(3/4)log|x-1| was proved in the base manuscript. Hence every such complementary root set has mean at least

    mu >= 11/8 - (3/4)(4.2L+126L^2)/(d-20L)
        > 27/20.

Indeed d-20L>=0.999d, and the loss is at most (3/4)(4.2*15+126*225)/999000<1/40=11/8-27/20. The elementary symmetric extension identity gives b/a<=k/[(i+1)mu].

For k>=4 this is strictly less than (k-1)/(i+1), excluded by the KK gap. For any ell>=1, h-1>=k so the same gap suffices even for k=1,2,3. We are left with ell=0 and k=h in {1,2,3}.

For k=h=2, set I=i+1. In the gap calculation Delta=h a-(i+1)K_i(a), a lower digit j has gap g=0 or 1 or 2. Gap 2 contributes nonpositively; gap 0 at most 2 per j; gap 1 contributes (2(j+1)-I)_+. Summing over j<i and using the upper integral of this increasing nonnegative function gives

    Delta <= 2i + I^2/4,
    Delta/a <= 1/2+4/i

because a>=binom(i+2,2)>=I^2/2. Here i>500000, so h-Delta/a>1.499, while k/mu<40/27<1.482. This excludes the violation.

For k=h=3, gaps 0 and 1 together contribute at most 3I^2; gap 3 contributes nonpositively. Gap 2's positive part is (j+2)/2 times (3(j+1)-2I)_+, at most I/2 times that positive part. Its sum is at most I/2 times the integral from 0 to I of (3x-2I)_+, namely I^3/12. Thus Delta/a<=1/2+18/I since a>=binom(i+3,3)>=I^3/6. Again h-Delta/a>2.499 while k/mu<20/9<2.223. Contradiction.

For k=h=1, a=N sum beta_v>Nd and a<binom(d+1,d-1)=d(d+1)/2, giving integer N<=d. The (d-1)-shadow of any N distinct d-subsets of a (d+1)-set has size at most Nd<=a. Kruskal–Katona gives K_(d-1)(a)>=N=b. This is the final case.

## 4. Explicit finite decision domain

Both rank regions are excluded whenever d>=10^6. For 2<=d<10^6 any violating rank i>=2 satisfies m+1<d+4d/(i+1)<3d, and a_i<binom(3d,i). Thus A_i<(3d)^i. Newton concavity with A_d>=1 gives A_i>=A_1^((d-i)/(d-1)), so A_1<(3d)^((d-1)^2) and all a_j<=2^d(3d)^(d(d-1)^2). This explicit coefficient cap is intentionally coarse. Degree 1 is trivial; A48 has excluded all degrees through 20 by an exact checker at author level. An exhaustive bounded integer search is now specified without an unknown analytic constant, but it is far too large to execute naively. This is still a partial result. Further progress should target stronger uniform coefficient inequalities or materially sharper degree bounds, not brute-force the displayed cap.
