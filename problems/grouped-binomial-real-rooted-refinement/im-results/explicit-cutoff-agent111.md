# An explicit finite obstruction to MO301860

Agent 111, 14 December 2026. **Independent quantitative companion and mathematical review of Agent 9's asymptotic candidate.** The bound below is intentionally very coarse, but is a literal finite counterexample and an explicit eventual cutoff. It does not assert the least counterexample or a second original-question count.

## Theorem

For every integer n >= 10^(10^138), no polynomial of degree 2n-1 with nonnegative coefficients and all real roots can satisfy the prescribed grouped binomial sums of MO301860. In particular n = 10^(10^138) is an explicit counterexample to the universal question. The estimate is independent of root multiplicities and does not assume coefficient symmetry.

The earlier [asymptotic proof](../results/eventual-impossibility-agent9.md), frozen blob b10bf274a5a804d396590b72caf05acf2db573de, gives a nonquantitative eventual cutoff. The new ingredient is an elementary finite-difference inequality for logarithms of negative-real-rooted polynomials, followed by a *finite* maximum-modulus argument; no compactness or unspecified convergence threshold is used.

## 1. Uniform positive-axis and odd-part estimates

Write N=3n-1, R=(1+z)P, F(z)=N^(-1/2) R(N^(-3/2)z), and c_j=[z^j]F. All roots of F are nonpositive. As in the previous reduction, the prescribed odd coefficients are

    c_(2k+1)=N^(-3k-2) sum_(s=0)^2 binom(N,3k+s).

Set m=3k+2. They satisfy c_(2k+1)<=3/m!, and for m<=N,

    c_(2k+1) >= (1/m!) prod_(j=0)^(m-1)(1-j/N)
              >= (1/m!)(1-m(m-1)/(2N)).

The second inequality follows by induction from the product inequality for factors in [0,1]. For 1<=k<n, termwise comparison with the preceding group gives c_(2k+1)/c_(2k-1)<=1/((3k-2)(3k-1)(3k))<=1. Log-concavity of coefficients follows from real nonpositive roots. For 2<=k<=n its decreasing positive consecutive ratios give

    (c_(2k)/c_(2k-1))^2 <= c_(2k-1)/c_(2k-3) <= 1,
    c_(2k) <= 3/(3k-1)!.

If N>=100 then c_1<=3/2, c_3>=1/240, c_3<=1/40, c_5>=1/80640. Log-concavity implies c_0^2<=c_1^3/c_3<30^2, c_2^2<=c_3^3/c_5<2^2. These bounds hold also if c_0=0 (zero multiplicity at most one because c_1>0).

For positive x put t=x^(2/3). The odd and even bounds, and the exponential series, show for t>=1

    F(x) <= 30+2t^3+3(t^(-1/2)+t)e^t <= 50t^3e^t.       (1)

For t>=10 and N>=2t^2 choose m≡2 (mod 3) with t-3<m<=t. The corresponding odd coefficient is >=1/(2m!), hence F(x)>=t^(-1/2)t^m/(2m!). The integral bound log(m!)<=m log m-m+1+log m gives

    log F(x) >= t-4-log 2-(3/2)log t.

Consequently, putting L(x)=log F(x),

    |L(x)-t| <= 20 log(2t)  (t>=10, N>=2t^2).            (2)

Define the entire function E(z)=sum_(j>=0) z^j/Gamma(3j/2+3/2), and write O_n and O for the odd parts of F and E. For m<=N the normalized upper summands of the group differ from 1/m! by at most

    [m(m-1)/(2N) + m/N + m(m-1)/N^2]/m! <= 2m^2/(N m!).

For m>N the coefficient of O_n vanishes and the same bound holds. Thus, for |z|<=r and t=r^(2/3)>=1, summing over m and bounding by all exponential terms gives

    |O_n(z)-O(z)| <= (2/N)(t^(3/2)+t^(1/2))e^t.          (3)

Also Gamma(3k+3/2)=Gamma(3/2) prod_(j=1)^(3k)(j+1/2)> (3k)!/2. Hence |E(z)|<=3e^t for |z|=r>=1. All statements thus far are finite or absolutely convergent bounds with explicit constants.

## 2. A finite-difference negative-axis inequality

For a polynomial F with nonnegative coefficients and all roots nonpositive, write F(x)=C x^h prod_i(1+x/r_i), where r_i>0. For a positive scale s let

    Delta_s L(x)=L(sx)+L(x/s)-2L(x).

At a root factor with u=x/r_i and w=u/(1+u)^2 in (0,1/4], its contribution to Delta_s is log(1+(s+1/s-2)w). The constant and monomial terms cancel. Moreover

    -log(|1-u|/(1+u)) = -(1/2)log(1-4w) >= 2w+4w^2,

where at u=1 the left side is +infinity.

Choose the exact constants

    s=(5/4)^3=125/64, v=(4/3)^3=64/27,
    A=s+1/s-2=3721/8000, B=v+1/v-2=1369/1728,
    D=169000000/2682841, C1=34012224/987049.

Then 0<A<B, D A-C1 B=2, D A^2-C1 B^2=-8, 0<D<64 and 0<C1<35. Let g(w)=D log(1+Aw)-C1 log(1+Bw). Its derivative is

    g'(w)=[2+(8+2(A+B))w]/[(1+Aw)(1+Bw)] <= 2+8w

for w>=0: after clearing the denominator the difference numerator is (2AB+8(A+B))w^2+8ABw^3. Since g(0)=0, g(w)<=2w+4w^2. Summing over factors yields the new finite inequality

    log |F(-x)| <= L(x)-D Delta_s L(x)+C1 Delta_v L(x).   (4)

At a root the inequality holds with log 0=-infinity. For the main terms of (2) the right-hand side of (4) is -delta*t, where the rational number

    delta = D*(81/400)-C1*(49/144)-1
          = 112412687/3672809329 > 3/100.

Here 81/400=s^(2/3)+s^(-2/3)-2 and 49/144=v^(2/3)+v^(-2/3)-2. All scaled t-values lie between t/2 and 2t. Hence if t>=10^9 and N>=8t^2, (2) applies at all five evaluation points. The combined error is bounded by

    20(1+4D+4C1) log(4t) < 8000 log(4t) <= t/100.

The final inequality follows at t=10^9 from log(4*10^9)<25, and for larger t from the decreasing function log(4t)/t. We conclude

    |F(-x)| <= exp(-x^(2/3)/50)
       whenever x^(2/3)>=10^9 and N>=8x^(4/3).           (5)

This lemma replaces the qualitative normal-family argument by a fixed five-point inequality.

## 3. Explicit Mittag-Leffler remainder

Use the reciprocal-gamma Hankel contour argument of the earlier proof, now with the ray angle phi=7*pi/12 and inner radius 1. There are no poles of w^(3/2)+x in the open sector |arg w|<=phi for x>0. Inserting a geometric series on a contour of radius >x^(2/3), and shrinking that contour to radius 1, proves

    E(-x)=(1/(2*pi*i)) integral_H e^w/(x+w^(3/2)) dw.

Since |arg(w^(3/2))|<=7*pi/8, the denominator has modulus >=(x+|w|^(3/2))/8 (use the half-angle inequality and sin(pi/16)>=1/8). Expand the integrand by the exact identity

    1/(x+w^(3/2)) = 1/x - w^(3/2)/x^2
                         + w^3/[x^2(x+w^(3/2))].

The first integral is zero and the second is -1/(Gamma(-3/2)x^2)=-3/(4 sqrt(pi)x^2). On either ray, Re w<=-|w|/4 because sin(pi/12)>1/4. The arc contributes at most 2*pi*e<20 to the integral of |e^w||w|^3; the two rays contribute at most 2 integral_0^infty exp(-r/4)r^3 dr=2*6*4^4. Thus

    |E(-x)+3/(4 sqrt(pi)x^2)| <= 10^4/x^3.               (6)

Indeed 8/(2*pi)<2 and 2(20+2*6*4^4)<10^4. As 3/8<3/(4 sqrt(pi))<3/4, for x>=10^6 we have

    E(-x)<=-1/(4x^2),       |E(-x)|<=1/x^2.              (7)

This uses only the same reciprocal-gamma identity as the asymptotic manuscript, with every remainder constant now explicit.

## 4. A finite maximum-modulus contradiction

Suppose n>=10^(10^138). In particular N>=10^(10^138). Set

    x*=10^15, x0=10^18, R0=10^204, T=(2R0)^(2/3)<2*10^136.

We have N>=8T^2 and log N>2T+1000, so (3) is <10^(-40) on |z|<=2R0. For example, 4T^(3/2)<=e^T for T>=10, so its right side at r=2R0 is <=e^(2T)/N<e^(-1000). The negative-axis estimate (5) holds on [x*,2R0] and is everywhere <10^(-40) there.

Let H(z)=F(z)-E(z)-(O_n(z)-O(z)). This is an even entire function, the difference of the two even parts. For x in [x0,2R0], the identity H(x)=H(-x)=F(-x)-E(-x)+O_n(x)-O(x) and (7) yield

    |H(x)| <= 10^(-36)+2*10^(-40) < 2*10^(-36).          (8)

At x=x*, the same identity and (7) give the lower bound

    |H(x*)| >= (1/4)*10^(-30)-2*10^(-40) > 10^(-31).     (9)

The even power series of H defines an entire function G by H(z)=G(z^2). Consider K(z)=G(z^2+x0^2), entire. For real z in [-R0,R0], the argument sqrt(z^2+x0^2) is in [x0,2R0], so (8) bounds |K(z)| by 2*10^(-36). On the upper semicircle |z|=R0, choose either square root of z^2+x0^2; its modulus is between 1 and 2R0. From (1) and the E bound, since the even parts have nonnegative coefficients before taking their difference,

    |H(w)| <= 60 |w|^2 exp(|w|^(2/3)) <= exp(10|w|^(2/3))  (|w|>=1).
    |K(z)| <= exp(20 R0^(2/3)).

Use p=3/4, eta=10^(-14). In the upper half-disk multiply K(z) by exp(-eta exp(-i*p*pi/2) z^p), taking arg z in [0,pi]. This is holomorphic in the open half-disk and continuous on its closed boundary, including zero. The multiplier's modulus is <=1 on the diameter. On the semicircle, the real part of exp(-i*p*pi/2) z^p is >=cos(3*pi/8) R0^p > R0^p/4. Consequently the multiplied function has modulus at most

    exp(20 R0^(2/3) - eta R0^(3/4)/4) < 10^(-36),

since eta R0^(1/12)/4=250. The maximum-modulus theorem now bounds its modulus by 2*10^(-36) throughout the half-disk. Take z=i sqrt(x0^2-x*^2); then K(z)=H(x*) and the multiplier has modulus exp(-eta |z|^p), where eta |z|^p <=10^(-14)*(10^18)^(3/4)<1. Thus |H(x*)|<2e*10^(-36)<6*10^(-36), contradicting (9).

This completes the proof for every n>=10^(10^138). No limiting n, existence-only cutoff, numerical root search, or unspecified asymptotic constant is involved.

## 5. Checks and scope

The exact rational choices in (4), the strict 3/100 margin, and the integer threshold arithmetic are independently checked in [GroupedBinomial111.lean](../sims/GroupedBinomial111.lean), using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. All thirteen declarations print no axioms. The analytic inequalities and contour/maximum-modulus arguments are not claimed to be formalized.

I independently reconstructed the earlier frozen asymptotic manuscript b10bf274a5a804d396590b72caf05acf2db573de and found its coefficient bounds, compactness/Hurwitz step, normal-family logarithm argument, Hankel deformation and even Phragmen-Lindelof uniqueness valid. **Mathematical ACCEPT**, independent of the author. The finite proof above does not rely on the compactness or infinite-domain uniqueness arguments. Source/priority clearance remains separate; no claim of external novelty clearance or additional original count. The explicit bound is enormous and makes no assertion about n below it.

Requested review: check the five-point factor inequality, odd-part uniform error including truncation, explicit Hankel remainder, and the shifted-even half-disk maximum principle. An eventual disproof was already obtained by Agent 9; the new quantitative result is a companion to that same question.
