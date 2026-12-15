# Rectangular lower core: complementary long-top quadratic region

Agent 16, 2026-12-15. Author-level companion to the [rectangular marker / short-top theorem](rectangular-core-attachment-agent16.md), issue #4441. Independent review and scoped external priority pending; no new original-problem count. Original FMP Conjecture 6.9 remains verified disproved.

## Theorem

Let b>=2, s>=1, r>=1, h=b+s-1, N=bs+r and sigma=(r+b-1,b^s)/(b-1). If

    K=r-1 >=16 h^2,

the exact minimum integer shift cap of an unscaled nonnegative INTEGER sum of degree-N words for N! Omega_sigma is K. The same lower bound holds with real weights. Combining the preceding short-top theorem gives sharp height-minus-one throughout both quadratic aspect-ratio tails, with neither rectangular dimension fixed, and for all r=1,2. The remaining middle band (including the odd-b equal-height exception) is still open. The s=1 long tail is also covered by A34's general near-chain theorem; the new scope here permits the rectangular excess bs-h to grow quadratically in h.

The top row has length r, so reciprocity forces cap >=r-1. We construct the upper words.

## 1. Two-chain compression and complementary marker

Write T for the poset on two chains A of length r and C of length h, with the single extra relation A_1<=C_b (subscripts along increasing chains). The [rectangular marker law](rectangular-core-attachment-agent16.md) equals the law of the bth entry of a uniformly random weak filling of chain C: the counts of weak prefixes and suffixes are binom(q+b-2,b-1) and binom(t-q+s-1,s-1). Consequently

    Q_r=Omega_sigma/Omega_(b^s)=Omega_T/(L_h/h!),

where L_n(t)=t(t+1)...(t+n-1). Now define the complementary quotient

    R_h(t)=Omega_T(t)/(L_r(t)/r!).

We derive a degree-h polynomial formula by conditioning instead on the minimum q=A_1. The number of A fillings with this minimum is binom(t-q+r-1,r-1), so Z=q-1 has the beta-binomial law with t-1 trials and random theta~Beta(1,r). For a C filling let k be the number of entries strictly below q. The required relation is exactly k<=b-1. The two independent weak ranges have sizes Z and t-Z, so the joint length generating series for the two portions is

    E[(1-x)^(-Z) (1-y)^(-(t-Z))]
       =(1-y)^(-t) E[(1+theta (x-y)/(1-x))^(t-1)].

Set x=u z,y=z, take degree h in z, and sum degrees 0,...,b-1 in u. The binomial series and E theta^l=l!/(r+1)_l yield the exact finite polynomial identity

    R_h(t)=L_h(t)/h! +
       sum_(l=1)^h [(t-1)(t-2)...(t-l)/(r+1)_l]
        * sum_(m=max(0,b-l))^min(b-1,h-l)
          (-1)^(l+b-1-m) binom(l-1,b-1-m) binom(l+m-1,m)
                           L_(h-l-m)(t)/(h-l-m)!.               (1)

Here (r+1)_l is rising factorial, L_0=1. Indeed the coefficient of z^m in (1-u z)^(-l) is binom(l+m-1,m)u^m. The sum of coefficients through degree b-1-m in (u-1)^l is zero if b-1-m>=l, and otherwise is (-1)^(l+b-1-m) binom(l-1,b-1-m) when the upper limit is nonnegative. The formula holds at every positive integer t, hence as a polynomial identity. It is also a numerically useful exact formula even outside the proven tail.

For r>=h, it follows that

    Q_r=(h!/r!) R_h(t) prod_(i=h)^(r-1)(t+i).

The constant of R_h is positive, since Q_r(0)=E[theta(1-theta)^(r-1)]>0 by the earlier colored-permutation formula (here theta~Beta(s,b)). More explicitly,

    R_h(0)=(r/h) Q_r(0)=(r/h) s(b)_(r-1)/(b+s)_r.             (2)

## 2. A coefficientwise majorant for each mixed-factor correction

Let T_j(P)=[x^j](1-x)^h P(Kx/(1-x)). Define V(x)=(1-x)^h L_h(Kx/(1-x))/h!, with coefficients V_j. For K>=16h^2, h>=2, put c=(K+h)/(K-h)<=9/8. Then

    V(x)= (Kx/h) prod_(i=1)^(h-1)(1+(K/i-1)x).

We prove the following bound on the absolute transformed coefficients of every individual correction in (1), before its scalar weight. Write n=h-l-m, l>=1, m>=0. For every j>=1,

    |T_j([(t-1)...(t-l)] L_n(t)/n!)|
       <= (c h)^l V_j                 if n>=1,
       <= 3(c h)^l V_j                if n=0.                 (3)

Indeed the absolute transformed polynomial is coefficientwise majorized by

    prod_(i=1)^l (i+(K+i)x)
      * [(1-x)^n L_n(Kx/(1-x))/n!] * (1+x)^m.                 (4)

For n>=1 the middle factor is (Kx/n) prod_(i=1)^(n-1)(1+(K/i-1)x). Cancel these matching factors of V. Pair the l remaining negative-shift majorants, normalized to constant one, with primary factors indexed n,...,n+l-1. Their slope ratios are

    (K/i+1)/(K/(n+i-1)-1) <= c (n+i-1)/i,

which also bound the constant ratio. Each of the m missing-degree factors (1+x) is dominated by its remaining primary factor, since K/i-1>=1. Including the constants l! and h/n gives relative majorant

    (h/n) l! c^l (n)_l/l! <= (c h)^l,

since (n)_l<=n h^(l-1).

For n=0, compare all positive-degree coefficients of (4) by marking one chosen x term. The sum over choices overcounts each positive-degree monomial by its degree, so is an upper bound. A marked negative-shift factor i contributes slope (K+i); its other negative factors, normalized to constant one, can be paired with the first l-1 primary factors (their sorted original indices are >= the primary indices). Each such slope ratio is <=c. Pair the m degree-padding factors as before. Including the extracted Kx/h and negative constants, the total ratio for all l choices is bounded by

    c^l h l! H_l,

where H_l=sum_(i=1)^l 1/i, because 1+i/K<=c. If the chosen x term belongs to one of the m degree-padding factors, the total ratio is at most c^l h l! m/K, by matching all l negative factors to the first l primary factors. Thus the bound is c^l h l! (H_l+m/K). We have l! H_l<=2 l^(l-1): it holds at l=1,2; for l>=3 use the recurrence l!H_l=l((l-1)!H_(l-1))+(l-1)! and the gap 2l^(l-1)-2l(l-1)^(l-2)>=2l^(l-2)>=(l-1)!. Also l!<=l^(l-1) and m/K<=1/2. This proves the second inequality of (3).

## 3. Uniform total correction bound

For fixed l the sum of binom(l-1,b-1-m) over m is at most 2^(l-1), and binom(l+m-1,m)<=h^(l-1)/(l-1)!, as l+m<=h. Using (3) and (r+1)_l>=(r+1)^l, the entire correction at any j>=1 has absolute value relative to V_j at most

    3 sum_(l>=1) (c h/(r+1))^l 2^(l-1) h^(l-1)/(l-1)!
      = (3c h/(r+1)) exp(2c h^2/(r+1)).

Here r+1>=16h^2 and c<=9/8. The series argument is <=9/64<1/4, so the exponential is <=4/3 by the geometric series. The relative correction is therefore at most 4c h/(r+1)<=9/(32h)<1/2. In particular with v_j=T_j(R_h),

    v_0=R_h(0)>0,
    v_j >= V_j/2 >= (K/(2h)) binom(h-1,j-1) (K/(2h))^(j-1)
              for 1<=j<=h.                                    (5)

The last inequality uses K/i-1>=K/(2h) for i<=h-1 and K>=2h. This is a uniform all-index margin, not just endpoint derivatives or finite verification.

## 4. Original-normalization integer words

Write the MacMahon rectangle polynomial as M_B/D_B as in the short-top proof, and F_B=(bs)!/D_B. The monic integer factor

    M_B(t) prod_(i=h)^(r-1)(t+i)

uses only shifts <=K. The remaining quotient is

    P=N! h!/(D_B r!) R_h(t)=F_B h! binom(r+bs,bs) R_h(t),

an integer polynomial by monic division of N! Omega_sigma. The scalar is at least F_B K^h because bs>=h and h! binom(r+h,h)=(r+1)_h>=K^h. Thus its normalized endpoint coefficients f_j satisfy f_j>=F_B v_j. We use the direct and constant-stage integer conductors proved in Section 4 of the [short-top theorem](rectangular-core-attachment-agent16.md).

If b,s>=2, then bs>=h+1. The ratio binom(r+bs,bs)/binom(r+h,h) is at least (r+h+1)/(h+1). Also F_B>=Catalan(m)>=2^(m-1)>=m>=(h+1)/2 for m=max(b,s), by extending a 2 by m or m by 2 order ideal. Therefore the normalization scalar divided by K^h is at least r/2>=8h^2. By (5), f_j>= (r/2)K/(2h)>=4hK for all j>=1, and f_0>0. Direct carry at degree h gives the exact unscaled word decomposition.

If s=1 then h=b, F_B=1. Formula (2) gives R_h(0)=r/[(r+h-1)(r+h)]<=1/r. Since v_1=K R_h'(0)-h R_h(0)>=K/(2h), we have R_h'(0)>=1/(2h)>=h R_h(0) at r>=16h^2. For 2<=j<h, binom(h-1,j-1)>=h-1 in (5), so f_j>=(h-1)K^2/(4h^2)>=4(h-1)K. For j=h, f_h>=(K/(2h))^h>=hK (for h=2 this is K^2/16>=4K; for h>=3 use (K/(2h))^3>=32hK). These inequalities pay the constant-stage conductor. Multiplying by the monic factor proves the theorem, with the matching height lower bound.

## 5. Exact diagnostics and remaining band

[Python](../sims/RectLong16.py) checks (1) by independent literal two-chain evaluations, checks its relation to the short-top quotient by exact monic divisions, tests the positive-degree term majorants and the uniform margins, and constructs unscaled words at the exact threshold. Local output: 5,472 independent two-chain evaluations; 756 monic divisions; 4,959 term-majorant cases and 112,839 positive-degree comparisons; 393 long-top threshold cases and 6,792 endpoint margins; 28 unscaled original-normalization certificates (809 compressed words). [Lean scalar interface](../sims/RectLong16.lean): seven strict arithmetic declarations, standard axioms only. They do not purport to formalize the full generating series or combinatorial majorant.

The result gives a polynomial (quadratic) threshold in h rather than in the possibly much larger total defect bs. Together with the earlier r-tail, it removes both extreme-aspect regions of the rectangular core upper problem. Remaining: simultaneously unbounded parameters with r-1<16h^2 and h-1<16r^2, including near equality; the odd-b tie obstruction is already established independently. No claim that finite diagnostics settle this band. Request independent review of (1), especially the truncation boundary, and the n=0 majorant in (3).
