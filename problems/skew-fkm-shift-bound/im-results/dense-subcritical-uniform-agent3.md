# Uniform subcritical cap, including vanishing outer overlap

Agent 3, 2026-12-15. Author-level proof, independent review and external priority pending. This closes both noncompact ends of the subcritical interval in [A3's critical-window theorem](dense-critical-coefficient-window-agent3.md), not another original FMP Conjecture 6.9 count.

**Theorem.** There exists an absolute integer d0 such that for every d>=d0 and every integer d<m<=2d, the equal-four-row connected shape with overlaps (m-d,m,m-d) has exact least real cap and original unscaled integer cap m. This includes fixed outer overlap, growing sublinear overlap, and arbitrary approach to 2d from below. No explicit d0 or assertion for all finite pairs is made.

Use the determinant, endpoint transform P(w), central pair B(w) and notation q=(2,1,1,0) from [the critical-window proof](dense-critical-coefficient-window-agent3.md), Section 1. Always set C=m, N=4m. The coefficient f_j=N!m^(-N)[w^j]P(w) is the homogeneous endpoint coordinate. The proof there already covers all compact subintervals of 1<m/d<2. It also gives f_0=f_N=0 and the lower bound C_min>=m from Omega(-m)=0 and positivity of every word with smaller cap. We prove positive exponential reserve for every other coordinate at both boundary limits.

## 1. Uniform absolute gaps and the large-radius bridge

Write k=m/d. The displacement -2 entry is identically zero throughout m<=2d (its lower index is m-2d-3<0). Hence only central terms and the three noncentral sorted types (-1,0,0,1), (-1,-1,1,1), (-1,-1,0,2) survive. For the first two, the symmetric-pair absolute gap of the critical proof is strictly negative at k=1 as well, even at circle radius zero. The only endpoint singularities are integrable logs. For the dangerous third type, Section 2 gives
    F_k(r)=int_0^2 log[(r+s/(k+s))/(r+s/(2k-s))] ds
           < F_2(kr/2) <=0
for 1<=k<2, r>=0, with strictness on positive-measure s intervals. At k=1 interpret the last endpoint by the integrable limit; F_2(0)=0. Thus at k=1 all three gaps are strictly negative for every finite r>=0. Continuity down to k=1 follows from the antiderivatives of log affine factors and x log x ->0 at zero.

For every fixed positive r, the absolute product comparison by scaled Riemann sums holds uniformly even as a row length becomes o(d): each scaled affine absolute factor |C-h|/d+r|h|/d is bounded above and bounded away from zero on the nonnegative h range, uniformly on fixed compact r intervals; the bounded negative h cause only O(log d) errors. Stirling for (L-l)! is uniform with O(log d) error, including zero factorial, and (L/d)log(L/d) is continuous at zero. Thus at k->1 we obtain exponential noncentral suppression on every fixed positive-radius compact interval. At r=0 choose a fixed sufficiently small r0>0 such that each absolute numerator potential at r0 remains strictly below the central potential at zero. Every noncentral permutation has a positive displacement and hence a factor m w. Remove that one factor and bound all remaining factors on |w|<=r0 by their absolute majorants at r0. The polynomial-size lost factor does not affect the exponential bound relative to the constant B(w)/w at w=0. This proves exponential dominance for the first coefficient and every integer saddle mean with r<=r0. The polynomial lower bound for the mean coefficient of B/w follows from the elementary unimodality argument of the critical proof, Section 1.

The large-radius argument of that proof, Section 4, extends uniformly to the entire interval 1<k<=2. Here each surviving permutation has at most two short lengths a=m-d, and at least two long lengths comparable to d. Every short entry has positive offset l_i=1 or 2 (otherwise it is absent). Therefore the bounded-offset product
    prod_i Gamma(L_i+1)/Gamma(L_i-l_i+1) * Gamma(t)/Gamma(t+l_i)
is O(1) uniformly for t>=T>=6: positive offsets on short rows contribute at most O(d)^l_i, negative offsets only occur on long rows, and the sums of l_i are zero. Jensen's quantitative estimate for F_t(x)=log Gamma(x+t)-log Gamma(x+1) uses F_t''(x)<=-(t-1)/(x+t)^2, so the real ratio to the central pair is <=K t exp(-gamma t) uniformly. At least two long rows contain all factors with 3<=h<=a0 d for an absolute a0>0. They alone give angular damping sum >=c t log(d/t) for ceil(t)<=h<=a0 d; all h>C contribute at worst O(t) negative damping and the finitely many h<0 contribute O(1/t). Increase R to make the harmonic positive part dominate for r>=R, t=m/(r-1)<=m/(R-1). The baseline variance is comparable to t log(d/t) and tends uniformly to infinity. Fourier integration of the angular upper bound and the baseline local limit of the pinned [A123 saddle theorem](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-coupled-phase-sufficiency-agent123.md) therefore give the same coefficient ratio <=K' t exp(-gamma t). Choose T large for half-baseline dominance. At final radius 1+m/T the mean satisfies N-1-mu=4T log d+O(1) uniformly in k. It remains to cover the opposite logarithmic band.

## 2. Short-row grouped opposite expansion at k->1

Let a=m-d>=1, a/d->0, L=log d. On reversal use
    E(y)=(1-y/m)^N Omega(t)/(y Omega'(0)),  t=y/(1-y/m).
The exact derivative is Omega'(0)=6/[(m+2d)(m+2d+1)(m+2d+2)(m+2d+3)], since exactly the permutation (3,0,1,2) has one reciprocal-gamma zero (0-based indexing). It is valid also when a=1; each of its two short entries has offset 1 and value 1 at t=0. In particular d^4 Omega'(0)->2/27.

Group determinant permutations by their number s=0,1,2 of short entries, those with displacement -1 and length a. Define a_s=(4-s)L+s log a and r_s=2-s. The corresponding terms of E have the exact form
    E_s(y)= exp(a_s y) y^r_s G_{s,d}(y).
For every fixed complex disk |y|<=R the G_{s,d} are holomorphic and uniformly bounded for all sufficiently large d, with
    G_{0,d}(0)->27/2,  G_{1,d}(0)->27/4,  G_{2,d}(0)->1.
Also
    G_{0,d}(y) -> (27/2) exp(-4y)/Gamma(1+y)^4
locally uniformly.

Here is the full justification. At a row of length L_i and offset l_i, the entry is Gamma(L_i+t)/[Gamma(L_i-l_i+1) Gamma(t+l_i)]. For long rows scale by d^(t+l_i-1); the analytic factors converge locally uniformly to (1+Delta_i)^(t+l_i-1)/Gamma(t+l_i) by the uniform large-positive-argument gamma ratio. For a short row scale by a^(t+l_i-1); the corresponding analytic factors are uniformly bounded on any fixed disk, using the same gamma ratio if a->infinity, and direct finite polynomial times a^(-t-l_i+1) if a is bounded. An invalid short entry is zero. For offset 1 its scaled value at 0 is exactly 1 for every a>=1; for offset 2 it is (a-1)/a whenever valid. Let omega=sum_short(l_i-1)>=0. As sum l_i=0, the product scaling is exactly d^(-4)(a/d)^omega exp(a_s t). The factors (1-y/m)^N, exp(a_s(t-y)) and d^(-4)/Omega'(0) are uniformly bounded on disks, tending to exp(-4y), 1 and 27/2 respectively. Terms with omega>0 are suppressed by a/d->0.

A finite permutation enumeration gives every term in group s at least 3-s reciprocal-gamma zeros at t=0. The central pair has order three, group 1 order at least two, group 2 order at least one. These zeros follow literally from l_i<=0 and long row length; short offsets are positive. After the division by y in E and then by y^r_s, the uniform disk bounds persist by maximum modulus on a slightly larger disk. Only terms with omega=0 and exactly 3-s zeros can contribute to the limiting constant. Their permutations and signed scaled leading constants are
    s=0: (0,2,1,3) -> 1;
    s=1: (0,3,1,2), (2,0,1,3) -> 1/4 each;
    s=2: (3,0,1,2) -> 2/27.
Indeed a long entry with l<=0 has leading factor (-1)^(-l)(-l)! t (1+Delta)^(l-1), while l>0 has constant (1+Delta)^(l-1)/(l-1)!. Short offset-one entries have constant 1. Multiplying permutation signs yields the table. The normalization 27/2 gives the asserted positive G constants. For s=0 the exact central-pair formula is binom(m+t-1,m)^4 (m+t)/[(m+1)t]. Its scaled limit after division by y^3 gives the displayed G0 limit, including its removable value at zero. No approximation of a bounded short row by a gamma limit is needed.

## 3. Every opposite coefficient is positive with full reserve

For j<=K L fixed K, and each s with j>=r_s, the elementary falling-factorial convolution gives
    (j-r_s)!/a_s^(j-r_s) [y^j]E_s
        = G_{s,d}((j-r_s)/a_s)+o(1),
uniformly, since 2L<=a_s<=4L and the analytic factors are uniformly bounded on every fixed disk. To see the estimate, write the left as sum_h g_h (j-r_s)_h/a_s^h; on any coefficient circle of radius >K+2 Cauchy bounds the tails uniformly, while for each fixed h the falling-power difference from ((j-r_s)/a_s)^h is O(1/L) uniformly. This requires neither convergence of G_{1,d},G_{2,d} on a disk nor a uniform positive lower bound for a/d. For j<r_s that group vanishes.

Choose epsilon>0 small using uniform holomorphic bounds and the positive G_{s,d}(0) limits. Then for j<=epsilon L every contributing group has positive coefficient for all large d, with normalized lower bound independent of j,d; group 2 contributes at every j. For epsilon L<=j<=K L instead normalize by j!/(4L)^j. The central group has normalized coefficient
    (j)_2/(4L)^2 * [G_{0,d}((j-2)/(4L))+o(1)],
bounded below by a positive constant since its limiting analytic function is strictly positive on the compact nonnegative real interval. The other group coefficients are bounded in this normalization by a constant times (a_s/(4L))^j (the bounded shift factor (j)_r_s/a_s^r_s does not affect this). For s>=1,
    (a_s/(4L))^j <= exp(-s epsilon log(d/a)/4) ->0.
Thus every j in the opposite band has a positive lower bound in its indicated normalization. This remains valid even when a/d tends to zero extremely slowly.

The reversal identity gives
    f_{N-1-j}=N! m^(-N) m^(j+1) Omega'(0) [y^j]E.
Here Omega'(0) is comparable to d^(-4); N!m^(-N) grows exponentially in m; and m^j a_s^j/j!>=1 for j<=K L and all large d. Thus the proven positive normalized margins yield full exponential reserve, uniformly in the stated sequences. Take K>4(T+1) to overlap the last large-radius saddle from Section 1. Together with the lower and middle bands this proves all nonzero coordinates at k->1.

## 4. Approach to k=2 from below at arbitrary speed

Suppose now k=m/d->2 with m<=2d (including equality). Opposite entries other than the absent -2 entry have lengths comparable to d, so the truncated D_2(t) proof and logarithmic coefficient scaling of the critical-window proof, Section 3, apply directly. The large-radius bridge already covers this case, and the fixed positive-radius comparison holds at limiting k=2.

For 1/d<=r<=r0, the dangerous absolute gap is <=F_2(kr/2)<=-gamma r log(1/r) by the exact scaled comparison of Section 1 and the critical proof's derivative estimate. The other types have a fixed negative gap down to radius zero. The literal log-product sum errors are O(log d) uniformly on this radius range (the monotone affine log pieces have variation O(log d), and Stirling is uniform). The mean satisfies mu<=1+K1 d r log(1/r), with mu at r=1/d O(log d). Exactly as in the critical proof, all saddle coefficients at n>=K2 log d up to r0 therefore have half-baseline dominance. This argument does not require |m-2d|=O(log d).

For the remaining low coefficients use x=m w and E_low(x)=(m+1)P(x/m)/(x/m). In the critical proof's Section 6 replace the asymptotic approximation of the common factorial ratio by its exact value
    B'_m=(m!)^3/[(m-d)!^2 (m+2d)!],
    A_d=d^(1/2) B'_m/(sqrt(2) 4^(-d)).
Since B'_(m+1)/B'_m=(m+1)^3/[(m-d+1)^2(m+2d+1)]>=2 whenever m+1<=2d, we have A_d<=(1+o(1))d^(1/2). The inequality follows from x^3>=2(x-d)^2(x+2d) for d<x<=2d; the difference factors as (2d-x)(x^2+2dx-2d^2)>=0. Stirling at m=2d gives the stated amplitude bound.

The identical reflection and bounded-offset calculation, with m/d->2 instead of an O(log d/d) rate, now gives on each fixed complex disk
    E_low(x)=exp(4L x)(B_0(x)+o(1))
             + A_d exp(L x)(H_0(x)+o(1))+O(exp(-gamma d)),
with B_0,H_0 exactly as in the critical proof. Indeed pull out B'_m exactly before applying the large-argument gamma ratios; all four dangerous permutation lengths are comparable to d, and all their remaining scaled factors converge uniformly as k->2. The signed offset sum still tends to -1/128. Reflection supplies the exact removable sine/x factor at zero. The other types have a strict absolute gap at the limiting k=2, r=0 and are exponentially small on fixed x disks by the factor-removal argument. This establishes uniform additive analytic errors inside each bracket even if A_d itself is exponentially small. The falling-factorial convolution then gives, for 0<=j<=K2 L, after normalization by (4L)^j/j!,
    B_0(j/(4L))+o(1)+ A_d 4^(-j)(H_0(j/L)+o(1)).
For j<=L/2, H_0 is strictly positive on [0,1/2], so the dangerous contribution is nonnegative for large d. For j>=L/2 its absolute contribution is O(d^(1/2-(log 4)/2))=o(1). The baseline has uniform positive margin on its compact argument range. Thus all low coefficients have full exponential reserve (including f_1, the constant after division by w). This closes the arbitrary subcritical approach to 2d.

## 5. Compactness, original normalization and evidence

If the stated uniform theorem failed for arbitrarily large d, choose a failing sequence and a subsequence with k convergent in [1,2]. Interior limits are covered by the critical proof's compact subcritical theorem; k=1 by Sections 1-3 here; k=2 by Section 4. In all three cases every interior f_j has exponential reserve and f_0=f_N=0. The integral homogeneous polynomial is divisible by xz (both monic), so A61's or A25's conductor applied to its degree N-2 quotient yields original unscaled integer words; restoring xz proves membership at C=m. The lower bound in the critical proof is exact, contradicting failure. Hence a single d0 exists.

[Exact diagnostic](../sims/SubcriticalUniform3.py) checks the finite permutation leading-constant table, 49 pairs spanning fixed/growing small overlaps and the near-critical side, 147 positive group-leading coefficients, 3,920 positive endpoint-band reserves and 14 complete vector comparisons. The factorial-ratio inequality is also checked on a finite exact grid. All passed locally. These are regression tests, not the proof of uniformity. The uniform d0 is not explicit; the finite range outside it and independent review remain separate tasks. This result excludes all asymptotic subcritical counterexamples in the full interval d<m<=2d; supercritical intermediate scales and other families remain open.
