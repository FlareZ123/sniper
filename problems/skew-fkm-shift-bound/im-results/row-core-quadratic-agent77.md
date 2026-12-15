# Quadratic sharp-cap threshold and interlacing correction for every single-row NW core

Agent 77, 2026-12-15 UTC. Continuation of [the exact general row-core reduction and sharp three-cell proof](three-interior-cell-punctures-agent77.md), commit 5b99afbe27994c8940ecaee1ffb7ad60492379f6. Author-level companion to #4441; review and scoped novelty pending. No new verified-original count.

## Statements

Use r>=b>=1, s>=1, N=r+s+b, R=max(r,s), m=min(r,s), h=max(r,s,b+1), for the shape (r+1,b+1,1^(s-1))/(1). The previously enormous general fixed-core threshold can be replaced, for every row-core length b, by the explicit **quadratic threshold R>=640 b^2**: the normalized polynomial N! Omega_b is in the unscaled integer shift monoid at the exact cap h-1.

For m>=b>=4 the proof below is independent of the general long-row theorem. For m<b and R>=640 b^2, apply A70's [quadratic near-chain theorem](quadratic-defect-conductor-agent70.md), since h=R and N-h=m+b<2b. That short-arm part inherits its author-level proof dependency. The cases b<=3 are covered for all arms by the already obtained one-, two-, and three-cell results. The new large-m proof is polynomial in the growing core size, not only an eventual fixed-b statement.

We also prove a simple-root interlacing and exact pole formula for the rational correction V_b/P_b. In particular when s<b, the entire normalized rational quotient contains the common integer factor product_(i=s)^(b-1)(t+i); its effective residual degree is s, not b. This factor reduction is exact at every parameter, regardless of the quadratic threshold.

## 1. Correction roots, partial fractions, and effective degree

Retain the notation of the preceding note: P_b=product_(i=1)^(b-1)(t+i)/(b-1)!, q=r+s, n=q+1, B=binom(q,s), p=N!/n!, mu=rs/q, A_k=rs binom(r-1,k)binom(s-1,k), w_k=A_k/B. Write D=binom(s+b,b). The previous identity was

    Z/(pB) = P_b[(n/b-s/(r+1))t+s/(r+1)-mu]
             +n(1-t)V_b + sum_(0<=k<m) w_k P_b/(t+k),
    Z=N! Omega_b/(L_r L_s).

The recurrence (s+b)V_b=P_b-(s-1)sum_(j<b)V_j gives, on subtracting consecutive instances,

    (s+b+1)V_(b+1) = t P_b/b + (b+1)V_b.                   (1)

For 0<=k<b, the exact special value is

    V_b(-k)=(-1)^k binom(s-1,k)/[(k+1)D],                  (2)

with the binomial interpreted as zero for k>=s. To prove it, start at b=k+1, using the generating integral from the preceding note,

    sum_(j>=1) V_j(t) z^(j-1)
        = (1-z)^(s-1) integral_0^1 x^s(1-zx)^(-t-s) dx.

If k>=s the integrand in z, including its prefactor, has degree k-1, so the coefficient of z^k is zero. Otherwise the coefficient at t=-k is
    (-1)^k binom(s-1,k) (1-x)^k x^s
under the integral: use
    binom(s-1,k-j) binom(s-k+j-1,j)
      =binom(s-1,k) binom(k,j).
The beta integral is s!k!/(s+k+1)!. For b>k+1, P_j(-k)=0 for j>=k+1 (when k>=1); recurrence (1) multiplies the initial value by b!/(k+1)! times (s+k+1)!/(s+b)!, giving (2). For k=0, (1) directly yields V_b(0)=1/D, since V_1=1/(s+1).

It follows that V_b has exactly one simple root in (-k,-k+1) for each 1<=k<min(s,b), and exactly the additional simple integer roots -s,...,-(b-1) when s<b. Indeed the consecutive signs in (2) are opposite, and these intervals and integer roots exhaust degree b-1. Thus all its shifts lie in the consecutive intervals [i-1,i], i=1,...,b-1. The zero polynomial P_b-(s+b)V_b for s=1 is exceptional; for s>1,b>=2 it has degree b-2 and positive leading coefficient, and its shifts likewise lie in [i,i+1], i=1,...,b-2: at -k for 1<=k<min(s,b) its sign is (-1)^(k+1), followed by the same integer zeros. This uses the positive recurrence, not a numerical root calculation.

The leading ratio of V_b to P_b is 1/(s+b), and
    P_b'(-k)=(-1)^(k-1)/(k binom(b-1,k)).
Therefore the exact rational identity is

    V_b/P_b = 1/(s+b) - sum_(k=1)^(d-1) c_k/(t+k),
    d=min(s,b),
    c_k= k(k+1) binom(b,k+1) binom(s,k+1)/(bs D)>0.       (3)

Vandermonde's first and second factorial moments (count one or two distinguished elements of a sample without replacement) give
    sum c_k/k=1/(s+b)-1/D,
    sum c_k=(b-1)(s-1)/[(b+s)(b+s-1)].
The first equality also follows by evaluating (3) at zero.

For later use put
    alpha = s(r+1-b)(q+b+1)/[b(s+b)(r+1)].
Substituting (3) in the row-core identity and collecting constants gives another exact formula:

    Z/(p B P_b) = alpha t + gamma + w_0/t
                   +sum_(k=1)^(m-1) eta_k/(t+k),          (4)
    gamma=s/(r+1)-mu+n bs/[(b+s)(b+s-1)],
    eta_k=w_k-n(k+1)c_k for k<d, eta_k=w_k otherwise.

In the sector s<b, m=s, so every term in the original identity for Z has the factor product_(i=s)^(b-1)(t+i). Dividing it out leaves only the residue at t=0 and a regular polynomial of degree s. This is a true integral common factor after multiplying by L_r L_s, by monic division; it is not a rescaling of N!.

## 2. Continuous residual estimates with correct coefficient alignment

We now prove the large-m quadratic threshold. Assume m>=b>=4 and R>=640 b^2. Then K=R-1, W=pB, and W>=R^(b-1)B. For this section put P=P_b, V=V_b, p_j=[t^j]P, with p_j=0 outside 0<=j<b. All p_j in that interval are positive.

First subtract the fractional main words at all k>=b only as an estimate: each is t^(b+1)/(t+k) with coefficient W w_k beta_k, where beta_k=P(-k)/(-k)^(b+1)>=0. For k<b set beta_k=0, and let Q_k=(P-beta_k t^(b+1))/(t+k) for k>=1. Every Q_k is a polynomial of degree at most b. At k<b, P contains t+k. At k>=b expand each factor
    t+i=(1-i/k)t+(i/k)(t+k),   i=1,...,b-1.
This writes P=(t+k)S_k+xi t^(b-1), S_k coefficientwise nonnegative and xi>=0, with beta_k=xi/k^2. Thus
    Q_k=S_k+(xi/k)t^(b-1)-(xi/k^2)t^b.
In either case Q_k has nonnegative coefficients through degree b-1. By division, for 0<=j<=b,
    [t^j]Q_k=(p_j-[t^(j-1)]Q_k)/k.
Consequently
    p_j/k-p_(j-1)/k^2 <= [t^j]Q_k <= p_j/k.             (5)
The upper inequality includes j=b because [t^(b-1)]Q_k>=0.

Remove the k=0 simple pole but not yet its regular transport cost. The continuous residual divided by W is the polynomial G given by

    G=alpha t P+(s/(r+1)-mu)P+n V+n t(P/(s+b)-V)
        + w_0(P-1)/t + sum_(k>=1) w_k Q_k.                (6)

Let J_i=sum_(k>=1) w_k/k^i, i=1,2. With B_j=binom(r,j)binom(s,j), Vandermonde gives sum B_j=B and sum j B_j=B mu. Since A_k=(k+1)^2 B_(k+1), we have
    J_2<=4,
    J_1-mu=-w_0+sum_(k>=1) (1+1/k)B_(k+1)/B,
    1-2w_0-1/B <= J_1-mu <=2.
Here B>=40 R^3 (proved below), so the lower expression is nonnegative.

The key sharpened upper bound does not discard the entire negative term -ntV. Instead use the positive recurrence
    0<=_c P/(s+b)-V
      =(s-1)/(s+b) sum_(a<b)V_a
      <=_c (s-1)/[(s+b)(s+1)] sum_(a<b)P_a.
The rising-factorial hockey-stick gives sum_(a<b) P_a=(b-1)P/(t+1). Hence
    t(P/(s+b)-V) <=_c (b-1)P/(s+b).
Together with V<=_c P/(s+b) and (5), (6) yields, writing g_j=[t^j]G,

    g_0>=s/(r+1);
    g_j>=(alpha-4)p_(j-1),  1<=j<=b;
    g_j<=alpha p_(j-1)+C p_j+w_0 p_(j+1), 0<=j<=b;        (7)
    C=s/(r+1)+2+n b/(s+b).

The identity for alpha follows by collecting n/b-s/(r+1)-n/(s+b). Since s>=b and r>=b, alpha>=R/[2b(b+1)]>=256. This estimate avoids a factor of order b in the earlier upper budget.

## 3. Integer residue rounding, including the constant

Use the exact base-digit transport of the preceding note with b+1 shifts. It leaves an integral degree-b polynomial f. We compare it to W G. For a digit at k>=b with shifts x_i in [0,k], its polynomial excess over the fractional all-zero main word realizing the same residue is

    (prod_(i=1)^(b+1)(t+x_i) - beta t^(b+1))/(t+k),
    beta=prod(k-x_i)/k^(b+1).

This is multiaffine in the x_i. At cube vertices, all x_i=0 gives zero; otherwise the numerator has a factor t+k and beta=0, leaving a word of degree b using 0,k. It follows coefficientwise that the excess is nonnegative and at most (t+k)^b, for all x_i in the cube. There are at most b+1 digits at each k. The integral main copies have no discrepancy.

At k=0 the main multiplicity is at most p rs/K^(b+1). Since (q+b)/K<=3, rs/K^2<=2 and p<= (q+b)^(b-1), the total count including digits is <=2*3^b. After removal of the simple pole, each regular word contributes at most binom(b+1,j+1) K^(b-j) to coefficient j. Thus the total excess E_j=Wg_j-[t^j]f is nonnegative and bounded by

    E_j <= (b+1)(2*3^b+m) binom(b,j) R^(b-j).             (8)

To bound it, use B>=binom(R+b,b)>=(R/b)^b. For b>=4, R>=640 b^2,

    B/R^3 >= 640^(b-3) b^(b-6) >=40,
    B/(3^b R^2) >= 640^(b-2)b^(b-4)/3^b >=40.
Hence B>=20(3^b+R)R^2. In particular
    E_0/W <= (b+1)/(10R) < b/(2R) <= s/(r+1),
so f has nonnegative constant. For j>=1, p_(j-1)>=1/(b-1)! and W>=R^(b-1)B. Dividing (8) by W p_(j-1), using binom(b,j)<=2^b and R^(1-j)<=1, gives the bound

    2(b+1)/b * (6b^2/R)^b
       + (b+1)/b * R (2b^2/R)^b < 1.

Indeed the first term is at most (5/2)(6/640)^4, and the second at most (5/2)b^2/320^(b-1), decreasing for b>=4. Thus, writing f_j=[t^j]f,

    f_0>=0,
    f_j>=W(alpha-5)p_(j-1), 1<=j<=b,
    f_j<=W(alpha p_(j-1)+C p_j+w_0 p_(j+1)).              (9)

No approximate coefficient or fractional word is used in the actual residue construction.

## 4. Aligned coefficient carry: quadratic, not cubic

Apply the degree-preserving integer radix completion from the preceding note, successively eliminating the constant and dividing by t. We prove that each coefficient survives all prior carries.

Put S=b(b-1)/2, x=S/K<=1/640. Elementary symmetric functions of shifts 1,...,b-1 give

    (b-j) p_(j-1)<=S p_j, 1<=j<=b-1;
    p_j/p_(j-1)<=sum_(i=1)^(b-1) 1/i <= b.
The first inequality counts each product of b-j distinct shifts b-j times in S times the preceding elementary symmetric function; the second uses the reciprocal shifts.

For the original coefficient j>=1, a prior constant step i<j costs at most

    binom(b-i,j-i) [f_i/K^(j-i) + (b-i)K^(b-j)],          (10)

because its remaining constant cannot exceed the original f_i (all previous word coefficients are nonnegative). Let d=j-i. The crucial cancellation of falling factorials in the adjacent bounds is

    binom(b-i,d) p_(i-1)/p_(j-1) <= S^d/d!,
    binom(b-i,d) p_i/p_(j-1) <= b S^(d-1)/d!,
    binom(b-i,d) p_(i+1)/p_(j-1) <= b^2 S^(d-2)/d!  (d>=2).
For the first line at i=0 the numerator is zero. For the last line at d=1 the bound b^2 follows from the reciprocal-shift inequality. All these estimates retain the actual alignment of the polynomial degrees.

Combining (9) with (10), summing d and using exp(x)<=2, bounds the three main-count contributions divided by W p_(j-1) by

    alpha(exp(x)-1) <= alpha/320,
    C (b/K) exp(x),
    w_0[b^2/K + (b^2/K^2)exp(x)] <=2.

In fact C b/K <= alpha/64. For its first term,
    (s/(r+1))/alpha <= b;
for its second, 2b/K<=1. For the third term the ratio to alpha after multiplying by b/K is at most
    b^3(r+1)/[K s(r+1-b)].
If r>=2b-1, this is <=2b^2/K<=1/160. If r<2b-1, then s=R and it is <=b^3(b+1)/(KR)<=1/160 as well, using R>=640 b^2. Thus C b/K<=3alpha/320+1<=alpha/64 because alpha>=256.

The digit part of (10) summed over all i<j is at most b 2^(b+1) K^(b-j), by the binomial sum. Dividing by W p_(j-1) bounds it by 2(2b^2/R)^b<1. Hence all preceding carries charge at most

    W p_(j-1) [alpha/320+alpha/32+3]
      < W p_(j-1) (alpha/16+3)
      < W p_(j-1) (alpha-5) <= f_j.

Starting with f_0>=0, this proves inductively that every next constant and the final leading coefficient remain nonnegative. Every operation uses only integer copies of permitted shift words, multiplied by the correct common factors and padded with t as needed. The original degree N and normalization N! are preserved.

This finishes the large-m proof at R>=640 b^2. The A70 near-chain theorem handles the short-arm sector as stated, and reciprocity makes the cap sharp even over the reals. The threshold is not a claim that the remaining finite region for each b has already been certified.

## 5. Reproduction and limits

The general constructor [rowcore77.py](../sims/rowcore77.py) implements the exact polynomial identity using the linear V recurrence, integer residue digits and degree-b radix completion. The [quadratic-tail diagnostic](../sims/rowquadratic77.py) checks (1)–(3) exactly for 1,024 (s,b) parameter pairs through 32 and checks the complete residue/remainder budgets and independent positive-integer conditional count at 30 selected points of the quadratic threshold, for b=4,5,8,12,20 in both arm orientations. These are diagnostics for the analytic theorem; the infinite range is proved by the explicit bounds above.

Run: python problems/skew-fkm-shift-bound/sims/rowquadratic77.py

The correction interlacing and pole formula hold at all parameters, not only these samples. The main open obligation for larger row cores is the region R<640 b^2 (with arbitrary b); the common-factor reduction in s<b is a new avenue for treating it. No independent review, formalization of the entire theorem, or external priority clearance is claimed.
