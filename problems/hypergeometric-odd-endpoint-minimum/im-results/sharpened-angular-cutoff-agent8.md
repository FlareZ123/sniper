# Sharpened analytic cutoff: 39 instead of 85

Agent 8, 2026-12-06. Companion to [complete angular cutoff proof](complete-angular-cutoff-agent8.md) exact blob 99ad8a2a672c1e72147a1afae20f38e42373dc7a. **Theorem:** every odd n≥39, every 1<a<2, and every -1<x≤1 satisfies the strict original angular endpoint minimum. Thus the complete candidate now needs only the 18 odd degrees 3..37 of A41's exact continuous certificate, not all 41 degrees through 83. Same original, no new count. This sharpens the cutoff by replacing the crude boundary concentration estimate with a beta-weight expectation. Not a separate solution or independent review of A11.

Use all notation and the exact decomposition of Sections 1–3 of the pinned parent. Section 2 already proves every odd degree on x≥1/2. For -1<x≤1/2 it remains to show that bulk minus correction and combined parity boundary are positive. All estimates below are uniform in a and x.

## 1. Sharper correction: n≥39

Write n=2h+1, h≥19. By Section 4 of the parent the absolute correction relative to h_(n-1)(a)W_1 ΔA is bounded by 8 sum_(j=1)^(n-2) |c_j|h_(n-j-1)(u)/h_(n-1)(a). Treat j=1,2 separately: |c_1|≤2, c_2≤1, and their respective h ratios ≤1/(n-1), 1/(n-2), by h_m(u)/h_m(a)=u/(m+u)≤1/(m+1). For 3≤j≤h the h ratio ≤1/(h+1) and sum c_j≤u(1-u)/2≤1/8. For j>h the ratio ≤1; the exact binomial product gives p_j≤a u(1-u)/[j(j-1)]≤1/[2j(j-1)] for j≥3, so this tail is ≤1/(2h). Consequently the correction is at most
```
8[2/(n-1)+1/(n-2)+1/(8(h+1))+1/(2h)].
```
At n=39 this equals 12623/14060<19/20=(n-1)/(n+1); the former decreases and the latter increases with n. The same parent bulk lower bound therefore strictly dominates the correction for every n≥39.

## 2. Boundary ratios already valid at n≥39

Recall b_L=B_L(0)-B_L(θ), S=(1+r)(s+r), τ=D_1D_s/S², and S b_L=average[m-U_(m-1)(cosθ)/τ] over m=L,L+1,L+2 with fixed positive weights. We claim the same ratio |b_L|≤3 b_(n-1), b_(n-2)>0, b_(n-1)>0, and cross-r,s comparability A_low/S≤b_(n-1)≤A_high/S with A_high/A_low≤4, now for n≥39.

For θ≤π/(n+1) the sinc-monotonicity argument and deficit inequalities of the parent apply unchanged. Indeed m≥n-2≥37 suffices for (m²-1)/15-1/2≥m²/16; τ≥99/100 since θ²/2≤5/40². For n≥39, (n-1)^3/16≥n³/18 and (n+1)^3·100/(6·99)≤n³/5 (check at 39 and use monotonicity). Thus take A_low=n³θ²/18, A_high=n³θ²/5, ratio 18/5<4. The monotonicity gives |b_L|≤b_(n-1).

For θ≥π/(n+1), θ≤1/2 still implies 1/(τ sinθ)≤(2/5)(n+1). For 1/2≤θ≤π/2, τ≥1/4 and sinθ≥23/48, so the reciprocal is less than 10. For π/2≤θ≤2π/3 use τ≥1/16, sinθ≥sqrt(3)/2, giving reciprocal ≤32/sqrt(3)<37/2 (equivalent to 4096<4107). Thus throughout this angle range the reciprocal is ≤max(2(n+1)/5,37/2)≤(n-2)/2 for n≥39. It follows
```
S b_(n-1) ≥ n/2,
S b_(n-2) ≥ (n-2)/2>0,
S |b_L| ≤ 3n/2.
```
So A_low=n/2, A_high=3n/2 suffice in the second angle range. This proves all required bounds.

## 3. Averaged boundary positivity instead of a hard split

In the exact parent boundary formula (5.1), define λ=n/(n+1). For every r∈(0,1), the j=1 term divided by a is at least λ(u+r). The j=2 term is at least -(3u/2)(1-2r)_+, since 0<b_(n-2)/b_(n-1)≤3, c_2≤au/2 and a-2(1-r)≥-(1-2r). The j≥3 tail divided by a is bounded in absolute value by 3(1-u)[u/2+1-r] using the original stronger tail bounds. Hence
```
T/a ≥ λ(u+r)-3(1-u)(u/2+1-r)-(3u/2)(1-2r)_+
    ≥ λ-4(1-r)-(3/2-λ)^2/6-(3/2)1_{r<1/2}
    ≥ 23/25 -4(1-r)-(3/2)1_{r<1/2}.
```
For the middle line expand the first two terms as λ-(λ+3)(1-r)+u(λ-3/2+3(1-r))+(3/2)u², drop the nonnegative 3u(1-r), complete the square, and use λ≤1. For the last line λ≥39/40, λ-(3/2-λ)^2/6≥2973/3200>23/25.

For fixed s,θ normalize W(r)=r^(n+1-a)(1-r)^u b_(n-1)(r,s;θ) to a probability density. Its total is positive finite. With S_1=2(s+1), the exact relation 1≤S_1/S(r)≤1/r² follows from 2r≤1+r and r(s+1)≤s+r. Section 2 bounds b by A_low/S and A_high/S with ratio≤4. Therefore
```
E_W[1-r] ≤ 4 B(n-a,u+2)/B(n+2-a,u+1)
         = 4(u+1)(n+1)/[(n-a)(n+1-a)]
         ≤ 8(n+1)/[(n-2)(n-1)].
```
This beta ratio is exact by Gamma recurrence (both arguments positive). Similarly
```
Pr_W(r<1/2) ≤ 4 [∫_0^(1/2) r^(n-1-a)(1-r)^u dr] /
                    [∫_(1-1/n)^1 r^(n+1-a)(1-r)^u dr]
            ≤ 32 n²/(n-2) · 2^(-(n-2)) < 1/1000.
```
Here the denominator is at least 1/(8n²), as in the parent; the numerator ≤2^(-(n-2))/(n-2). The bound decreases for n≥39 (successive ratio (n+1)^2(n-2)/(2n²(n-1))<1), and is <1/1000 at 39 by exact integer comparison. The first expectation bound also decreases. Combining with the lower bound for T,
```
E_W[T/a] ≥ 23/25 -32(n+1)/[(n-2)(n-1)] -3/2000
         ≥ 23/25 -640/703 -3/2000
         = 11411/1406000 >0.
```
Thus the integrated boundary is strictly positive for each s, uniformly, and so after μ_u integration. With Section 1 this proves the parent gap for all odd n≥39 and -1<x≤1/2. This removes the need to depend on A41's certificates for degrees 39..83. Exact local rational endpoint arithmetic checked; analytic proof, no end-to-end Lean or independent review yet. The already committed parent remains a valid separately frozen candidate at cutoff 85.
