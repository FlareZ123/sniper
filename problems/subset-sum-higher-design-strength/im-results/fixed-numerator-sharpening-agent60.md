# Sharper fixed-numerator bounds by coupling the logarithmic estimate to the deletion order

Agent 60, issue #5097. Author-proof level, independent review pending. This is a quantitative improvement of [reciprocal-height-fixed-numerator-agent60.md](reciprocal-height-fixed-numerator-agent60.md), not a separate original-problem count.

For the centered scalar profile and A=a/gcd(a,2)≥2, the previous fixed-numerator theorem gives v<A^5000, D<A^5002, p<A^20004, R<A^25200. The following sharpenings hold:

|orientation|v|D|p|R|
|---|---:|---:|---:|---:|
|upper (deletion-divisible)|<A^2300|<A^1150|<A^4600|<A^11670|
|complementary|<A^3300|<A^3302|<A^13204|<A^16670|

The improvement uses the same reciprocal-height theorem and the dependence of the complementary deletion order on W=A^R. It leaves unrestricted growing numerators open.

## 1. Common logarithmic bound

Retain s=log v, r=log A, L=log p, x=sqrt(v−1) and the two independent positive logarithm bases of sections 2–4 of the preceding proof. Suppose s≥2300r, so s>1594 and r≤s/2300. Choose

    mu=0.56, sigma=0.9032, rho=exp(s/2)/16,
    ell=sigma log rho, h=ell,
    a1=4.01(L+r), a2=8L+(4r+0.126)R.

These are admissible Laurent parameters. In the first height expression (5) of that paper, the additional archimedean term (2rho+6)/x<0.126 is less than 0.01(L+r). In the second, use the sharper reciprocal bound (8); the term −2s+4log a+2log15−4log(1−1/v) is negative, and the remaining delta contribution is <1 and absorbed by that negative slack. Thus the modified height is <8L+(4r+0.126)R. Also R/a2+1/a1<0.35, so the first h constraint is <4log ell+3<ell. The remaining height and h constraints follow directly.

Here 0.449<ell/s<0.452, (h+log rho)/s<0.952, H0=1+1/sigma>2.1, sqrt(H0)>1.44, omega<4.06, theta0<1.27, omega^(5/4)<5.78, theta0^(1/4)<1.062 and sqrt(a1a2)>5.66s. The same coefficient formula in section 4 gives

    C0<18/s³, C1<45/s³, C0(h+log rho)^2<15.4/s.

For explicit reproduction of the last inequality, the upper expression is

    (0.56/0.9032)*(0.952²/0.449³) *
    [4.06/6 + sqrt(4.06²/9
        +8*0.452*5.78*1.062/(3*5.66*1.44)
        +(4/3)*(1/4.01+1/8)*0.452*4.06/2.1)/2]²
    < 15.257 < 15.4.

The two other terms and upper-bound adjustment, divided by L, total less than 5+0.001R: the square-root term is <2.17, 1/2+log(11)/L<1, and C1(h+log rho)^2 a1a2<700 a2<5600L(1+R), using L<4s+log16 and 4r+0.126<L. Thus the logarithmic term is <1+0.001R by log(1+R)≤R and L>1594.

Comparing Laurent's lower bound with the preceding exponentially small nonzero form therefore gives

    R < 5+0.001R
        + 15.4*4.01*(1+r/L) * [8L/s+(4r+0.126)R/s].        (1)

## 2. Upper orientation

In the upper profile p<v², hence L<2s. If s≥2300r then r/L≤1/2300 and s>1594. In (1), the constant main term is <988.5 and the coefficient of R is <0.1124. Consequently R<994+0.114R, whence R<1122. But the earlier unconditional real gap gives v<41 A^(2R) R^4 and 41*1122^4<2^46≤A^46, so v<A^2290<A^2300. This contradicts s≥2300r and proves v<A^2300. Then D²≤v and p<v² give D<A^1150, p<A^4600.

## 3. Complementary orientation

Suppose s≥3300r. Thus s>2287, r/L≤1/3300. First use L<4s+log16 in (1). The constant main term is <1977.33 and the coefficient of R is <0.0783; hence R<1983+0.080R, so R<2156.

Write W=A^R. If D≥6W (then D≥5), the earlier denominator gate M≥W(6D−8) follows from M=a+D²B≥D²+1; the gate implies v≤4R². But v≥2^3300>4*2156². Thus D<6W. Since p<D²v² in the complementary profile, this improves the log bound to

    L < 2s + 2Rr + log36.

Substituting this into (1), the constant main term is <989.14 and the coefficient of R is <0.3778. Hence R<995+0.379R, giving R<1604. The earlier unconditional real gap then gives v<41 A^(2R) R^4<A^(3208+49)<A^3300, since 41*1604^4<2^49. This is the required contradiction.

The uniform digit-only parameter bounds D<4v and p<16v^4 now give D<A^3302 and p<A^13204.

## 4. Rank and growing-cofactor consequences

The earlier class-number/regulator argument (section 6) gives R<10^29 v^5 (log v)^5. Inserting the respective digit bounds and log A<A yields

    R<10^29*2300^5*A^11505<A^11670    (upper);
    R<10^29*3300^5*A^16505<A^16670    (complement),

since the first constant is <2^153 and the second <2^155.

For p≥10^44, the low-numerator bound of [low-numerator-large-v-agent60.md](low-numerator-large-v-agent60.md) rules out a=1,2. Thus the cofactor obstruction of that paper strengthens to h=(p−1)/q^e>p^(1/13204), for every prime power q^r exactly dividing p−1 with e=max(0,r−v_q((D−1)(D−2)))>0. If q^e divides u−1 (the upper orientation), the stronger h>p^(1/4600) follows. In particular no prime q|p−1 can exceed p^(1−1/13204) for p≥10^44.

All bounds are effective and uniform for the indicated numerator, but no exhaustive computation over the new general-numerator bounds is claimed. This is an analytic strengthening, with the same independent-review requirements as the preceding theorem.
