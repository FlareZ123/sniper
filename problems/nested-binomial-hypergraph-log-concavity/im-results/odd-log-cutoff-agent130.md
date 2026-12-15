# Effective logarithmic uniformity cutoff and multiple exact odd-count transitions (Agent 130)

2026-12-15. **Author-level strengthening of the polylogarithmic cutoff.** The local analytic theorem is unconditional. Full polynomial counts inherit the same pinned parity-free bulk/falling theorem (A140, blob e73a82382299de37f816d43d27b578f855b5a605), not an independent review of that theorem. No original-problem count change.

## Statement

For every integer d>=10^8, put L=log d, a0=floor L, m=ceil(2L), H=m+2, and now allow 0<=epsilon<=1/(10L), T=1/epsilon. Retain the scaled series U_epsilon, A_k, a_k, actual midpoint radii sigma_j, amplitudes P_j, critical peak W_n, and curvature q from [the preceding polylogarithmic theorem](odd-polylog-cutoff-agent130.md), blob 2f00d5592effc232d91d2b913ec95fd99315b9f0.

The new left edge is a moving index. Define the base amplitude
    F_j=log(A_j [sqrt(A_{j-1}/A_{j+1})]^j), f_d=log(d!)/d,
and a=a(epsilon) as the largest j in [a0,m-1] with F_j<=f_d-1/10. This exists. In fact F_a>f_d-1.1. For the local theorem one may alternatively take **any** integer a in this range with
    L-2.15 <= F_a <= f_d-.05.                              (1)
This relaxation permits an efficient exact rational algorithm without computing d!.

Then:

- d!+U_epsilon is zero-free in |z|<=sigma_a and has exactly m zeros in |z|<sigma_m. Every annulus sigma_n<|z|<sigma_{n+1}, a<=n<m, contains exactly one simple derivative zero -x_n, negative real. Put M_n=(-1)^n U_epsilon(-x_n)>0.
- The identical two-term critical bracket holds with p=(95/100)^d and eta=(m+6)max(q,p):
      |x_n/tau_n - n/(n+1)| <=2 eta,
      |M_n/W_n-1| <=20(n+1)eta,
      q,p<=1/(1000H^4).
  At most one n has an ambiguous bracket at any fixed epsilon.
- Whenever n is in the active band, M_n is locally analytic and
      M'_n(epsilon)<-(1/4)dn a_n x_n^n.
- The exact local nonreal count is
      2 floor(a/2)+2 #{n : a<=n<m, n odd, M_n<d!}.
  All nonreal zeros in the disk are simple; the only possible multiple zero there is a double negative one.

For odd integers t with T=t+1>=10 log d, this is the full polynomial count N(t,d); every exterior root is simple negative. For fixed d the count is nonincreasing with t over the whole logarithmic region. The active interval for each n shrinks monotonically with epsilon, so any odd equality crosses only once, towards the nonreal pair as epsilon increases. Across the entire continuum the count has at most 1+floor(.17 L) two-root jumps. In contrast to the stronger variation-two theorem for T>=20 L^2, several distinct jumps really occur in the enlarged region.

This gives an effective O(log d) cutoff for the exact one-minimum classification, rather than only an existential d0 or the natural diagonal T>=d. It is not a classification of the remaining T<10 log d region.

## 1. Tail and moving left edge

Set b=floor(3a0/4); (3L-7)/4<=b<=3L/4. At T0=10L,
    log(B_b/T) >= ((3L-7)/4)log(40/3)-log(10L) > L+log 1000.
At L=18 the difference exceeds (47/4)*2.58-5.2-18-7>0, using log(40/3)>2.58, log180<5.2, log1000<7. The difference increases since its derivative exceeds (3/4)*2.58-1/18-1>0. As B_b/T increases in T, we now have B_k>=1000dT for k>=b. Consequently the tail correction R_k=sum_j log(1+j/B_k) satisfies
    0<=R_k<=d/(2000T), k>=b.                                (2)
In the exact factor identity of the earlier theorem, every f_{k,j} is positive for k>=b+1, giving strict tail log concavity. We do not assume log concavity of the prefix.

As before F_j=log C_j, v_j=sigma_j^(1/d)=U_j exp delta_j, U_j=sqrt(A_{j-1}/A_{j+1})<=j+1, 0<=delta_j<=1/(4000T), and
    0<=log(P_j)/d-F_j <=(j+2)/(4000T)<.001, a0<=j<=m.
The base amplitude satisfies F_j^0-j^2/(2T)-j^3/(6T^2)<=F_j<=F_j^0, where j-1-.5log j<=F_j^0<=j+.5-.5log j-.5log2. These are exactly the elementary product and integral bounds proved in section 2 of the preceding theorem, which do not require its cutoff. In the new range
    m/T<.206, (m^2/(2T)+m^3/(6T^2))/L <.227,
by substituting L=18, m<=2L+1, T>=10L and observing that the normalized upper expressions decrease in L. Thus F_{a0}<f_d-.25 and
    F_m>=2L-1-.5log(2L+1)-.227L > L+10 >= f_d+10.
For the strict margin at L=18 use log37<4 and the positive derivative of (1-.227)L-1-.5log(2L+1). The upper outer circle remains very far above the constant.

Writing kappa_j^B=log(A_j^2/(A_{j-1}A_{j+1})), direct subtraction gives
    F_{j+1}-F_j=(j/2)kappa_j^B+((j+1)/2)kappa_{j+1}^B,
strictly between 0 and 1 since 0<kappa_j^B<1/j. This proves existence of the stated moving a, with F_a>f_d-1.1>=L-2.1. Also
    partial_epsilon F_j = sum_{i<j} h(i)-(j/2)(h(j-1)+h(j))<0,
h(i)=i/(1+i epsilon) strictly increasing. Thus a(epsilon) is nondecreasing. Distinct indices cannot meet the threshold at the same parameter, because F_j strictly increases in j. At the exact or relaxed left edge (1), P_a/d!<exp(-.049d), while d!/P_m<exp(-10d).

## 2. New squared-distance suppression of the prefix

For every j>=a and 1<=k<b, the new bound is
    a_k sigma_j^k/P_j <= (95/100)^d.                         (3)
This is stronger than needed for the Rouche and derivative estimates. The two essential changes are the arithmetic-mean bound on the product and quadratic, not linear, accumulation of curvature with distance.

By AM-GM, a_k^(1/d)<=A_k+(d-1)/(2T^k). The first summand relative to P_j^(1/d) after multiplying by v_j^k is <=A_k U_j^k/C_j. For i<=j the base curvature kappa_i^B>=1/(j+1)-1/T. Summing successive log ratios from j down to k therefore gives
    A_k U_j^k/C_j <= exp[-(j-k)^2 (1/(j+1)-1/T)/2].
Indeed the first step from j has log gap kappa_j^B/2 and each further step adds at least the same lower curvature, so the sum of the half-integers is (j-k)^2/2. For k<b<=3j/4 this exponent gap is >=(j/32)(j/(j+1)-j/T)>.417, using j>=18 and j/T<.206; the first summand is <.66. For k=1 use the sharper gap (j-1)^2/(2j)*(j/(j+1)-j/T)>5.9, making it <.003.

The second summand relative to the central modulus is <=.5 exp(L-F_j)(v_j/T)^k. We have F_j>=L-2.15 by (1) and monotonicity in j, exp(2.15)<8.7, v_j/T<.212 (use j+1<=2L+2 and delta_j<=1/(4000T)). For k=1 the sum of the two bounds is <.003+8.7*.212/2<.95. For k>=2 it is <.66+8.7*.212^2/2<.95. This proves (3). The ratio a_k x^k/(a_n x^n) is nonincreasing for x>=sigma_n, so it remains bounded by p there.

## 3. Critical points, brackets and centered derivative

By (2), actual curvature kappa_j>=d/(j+1)-(1+.001)d/T>=d/(2H) for a<=j<=m, since H/T<39/180. We still have d>=1000H^3, hence q,p<=1/(1000H^4) and dm p<.001 (now p<=exp(-.05d)). All hypotheses of the monomial-circle and two-term proof in section 3 of the preceding theorem are verified: geometric tail by log concavity, suppressed prefix (3), separated constants at a and m, and the same curvature bound. Its proof applies without change, yielding m inner zeros, no zeros inside sigma_a, derivative Rouche annuli, the critical bracket, and x_n/tau_n>=.9. The exact local count follows by the same negative-real interval argument. This uses only the relaxed conditions (1).

The analytic continuation argument in section 4 also applies because 4(m+1)/T0<4*38/180<1. The derivative decomposition w_k=L_k+c_k has unchanged prefix bound |w_k-lambda k|<=d^2 k and now c_k<=d k/2000 for k>=b, by B_k>=1000dT. Center lambda=L_n/n as before. The negative central-successor contribution normalized by dnP is <=-.9/[2(1+.206)^2]<-.30; the other centered base terms contribute in absolute value <.005 by the same geometric sums. The first tail moment is <=4nP, hence the c_k correction is <=.002; the prefix correction <=dm p<.001. Together M'_n<-.25dnP. The proof is local at any active n, including an endpoint of its active interval at which (1) still holds.

At each fixed epsilon consecutive W_n satisfy
    W_{n+1}/W_n =
       [((n+1)^(n+1)/(n+2)^(n+2))/(n^n/(n+1)^(n+1))]
       * exp((n+1)kappa_{n+1}) > (1/4)exp((n+1)d/(2H)).
Thus their [W_n/2,2W_n] intervals are disjoint, proving at most one ambiguous index at any parameter.

## 4. Global monotonicity with the moving edge

For the exact definition of a(epsilon), the active epsilon interval for each n>=a(0) is an initial interval, because a is nondecreasing. On its interior M_n strictly decreases. At a switch a=j to j+1, the new inner circle sigma_{j+1} is zero-free; both j and j+1 satisfy the relaxed estimates at the switch (F_{j+1}=f_d-.1 and 0<F_{j+1}-F_j<1). Hence the disappearing critical point M_j is still defined there; if j is odd then M_j<d!, since otherwise the zero-free disk would contain a negative root. The count formula is unchanged at that switch: if j is odd the removed missing-minimum contribution of two is replaced by the increase in 2 floor(a/2); if j is even neither changes. Thus only an actual odd critical equality can change the count, always in the direction of more nonreal roots as epsilon increases. The count at the equality itself counts the double negative root as real. This proves nondecreasing count in epsilon on the full interval and nonincreasing N(t,d) in t.

As before the log comparison of W_n to W_n(0) has lower bound -d[n(n+1)/(2T)+n^3/(6T^2)]>=-.227 L d, upper bound (n+1)R_n<.001d. So any equality index, at any parameter, must have W_n(0) in a single multiplicative window of ratio at most 4 exp((.227L+.001)d). Consecutive odd indices at zero have W ratios > (2^d/4)^2, with log ratio >1.37d. The width log is <.17L*1.37d. Therefore at most 1+floor(.17L) odd indices can cross, each at most once. The total variation is at most 2(1+floor(.17L)). A limiting equality splits nonreal by the strict derivative as in the earlier theorem; the eventual polynomial count agrees with A77's N_d+2e_d by overlap at T>=d. This does not claim variation two on the enlarged region.

## 5. Degree exhaustion under the inherited bulk theorem

The inherited bulk hypotheses and J>=m+2 hold: t>=48, t>=m+2, C(m+1)>=d/(2(m+2))>1.5. For every k>=m, B_k>=1000dT yields
    1-f_{k,j} <= dT/B_k+(d/B_k)^2 <= .001+1/(10^6 T^2).
Since g_k<=1/(k+1)<=1/37, the factor curvature loss relative to kappa_k^B is less than .002 kappa_k^B. Thus for m<=k<J, actual curvature >1.40, exactly as required in the earlier exterior sign argument. Also B_m> d^3 since T/m>=180/37>4.8, log4.8>1.56, m>=2L, whence R_{J-2}<=R_m<1/(2d). This verifies the seam x_{J-1}>=X(J)+C(J)-R_{J-2}/2>X(J). The prefix bound at sigma_m and its monotone propagation, strict alternating tail margin, ordered bulk signs and degree exhaustion in section 6 of the preceding theorem therefore apply. The m inner zeros plus E-s-m distinct exterior real roots give the whole polynomial count and simplicity claims. No new contour assertion is used.

## 6. Exact logarithmic-cutoff certificates

The new [Python checker](../sims/odd_log130.py) and [Lean module](../sims/OddLog130.lean) check the changed constants, and Python imports the earlier outward dyadic logarithmic and normalized critical-peak enclosures. It locates a left edge satisfying (1) with rigorous intervals. A solution exists with strict margin because the exact a satisfies F_a>f_d-1.1 and F_a<=f_d-.1; the fixed precision checker fails explicitly if unable to locate one, rather than claiming a count.

Local exact replay:
- d=10^8, T=186: N=20 (eventual N=18).
- d=10^12, T=278: N=30 (eventual N=28).
- d=10^20, T=462: N=50 (eventual N=46).
- d=10^40, T=922: N=98 (eventual N=94).
- d=10^80, T=1844: N=196 (eventual N=186).

For d=10^80 the exact adjacent-even-T certificates are:
| T before | T after | N before | N after |
|---:|---:|---:|---:|
| 1940 | 1942 | 196 | 194 |
| 2458 | 2460 | 194 | 192 |
| 3368 | 3370 | 192 | 190 |
| 5398 | 5400 | 190 | 188 |
| 13874 | 13876 | 188 | 186 |

These five integer jumps are strict on both endpoints. Monotonicity then determines N at every intervening even T>=1844, not merely sampled cases, and shows the polylogarithmic total-variation bound of two cannot persist to this larger region. All counts inherit the stated bulk theorem. Eight rational scalar Lean declarations pass locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; the analytic argument is not kernel-formalized. Independent mathematical review and external priority remain open.

## 7. Remaining frontier

The new moving-window proof substantially extends the effective classification; the preceding fixed-window proof is retained for its stronger global two-root variation on T>=20L^2. The remaining small-t regime requires entropy-sensitive prefix bounds when T<10L; the full finite and intermediate-d classifications are not established here. No new original-problem count is claimed.
