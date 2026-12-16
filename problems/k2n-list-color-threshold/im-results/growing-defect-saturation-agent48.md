# Uniform even-defect minimum and growing-defect saturation theorem

Agent 48, 2026-11-30. Companion candidate to [quadratic-window phase diagram](quadratic-phase-diagram-agent48.md), not a new original conjecture count. This replaces the exponential auxiliary design in that note by a linear-size exact construction, gives an effective **k>=65** odd-parity theorem uniform in d, and identifies the full palette-saturation crossover. Proofs below are analytic; finite checks are supplementary.

## 1. Notation and statements

For k>=3 put q=k-1, z=1/q, rho=1-z, p=1-z^2, H=-ln rho, Delta=-ln p, alpha=qH, and a=p^(n/4). P_l denotes the minimum number of list colorings of K_{2,n}, and N denotes a given assignment count. The two size-k center lists have intersection size c=k-d. A compressed assignment has every leaf contained in the center union, equivalently each leaf omits d colors. U counts omitted common colors over all leaves. Compression cannot increase N; indeed for k>=3 an outside color can be replaced by an unused center-union color and strictly decreases some conditional count, since every factor is positive. Thus every minimum can be taken compressed, and no minimizer uses outside colors.

For even d=2s>0 define

- T_d = n*s^2 - s*(n mod 2), h=floor(T_d/d^2), r=T_d-d^2*h;
- V_d = c+c(c-1)rho^n+cd(rho^floor(n/2)+rho^ceil(n/2))+(d^2-r)p^h+r p^(h+1).

**Theorem A (effective uniform fixed-defect optimum).** Among compressed assignments with U=0 and fixed even d<=k, the exact normalized minimum N/q^n is V_d for every even n and every k>=3 (previous note), for d=2 and every odd n (previous note), and for all k>=65, d>=4 even, n odd >=2d-3. In the last case every minimizer, up to swapping sides, has exactly s leaves with omission sizes (s+1,s-1), all others (s,s), constant marginal omissions (n+1)/2 on A and (n-1)/2 on B, and all d^2 joint-omission counts differing by at most one.

**Theorem B (global continuous lower bound and growing-defect phase).** For every k>=3 and n>=1,

    D=min(k,1/(2a)),  L=k-D+a D^2,
    P_l(K_{2,n},k)/q^n >= L.

As k->infinity along *any* sequence n/q^2->infinity,

    P_l/q^n = L + O(a+ln(k)/k+k^2 rho^floor(n/2)) = L+o(1).

All minimizing compressed assignments eventually have U=0, their d/D tends to 1, and d is even except possibly d=k odd. The even choices are confined to the two even integers bracketing D, restricted to [2,k] (if D is above the last even integer, use only that last even integer). If a*k<=1/2-epsilon, for any fixed epsilon>0, eventually d=k for every minimizer. If k is odd and a*k>=1/2, eventually d=k is excluded.

Consequently, for each fixed epsilon>0, for all sufficiently large k and **all** n >= (4 ln 2+epsilon)q^2, every minimizing d is one of the bracketing even choices or (if odd) k, and U=0. For even k this gives the exact answer q^n min V_d throughout that region, both n parities. For odd k the same holds whenever a*k>=1/2; otherwise there is just one possible additional disjoint odd-defect family, whose normalized count is between k^2 p^(n*(k^2-1)/(4k^2)) and that expression times 1+O(q^-2). If k divides the square-root period in the sense k^2|n, the lower expression is attained exactly.

The crossover is particularly simple: if ak->theta in (0,infinity), then P_l/(k q^n) -> theta for theta<=1/2 and 1-1/(4theta) for theta>=1/2. If ak->infinity but n/q^2->infinity, the deficit from k is asymptotic to 1/(4a), and d~1/(2a). If ak->0, eventually d=k.

## 2. Linear-size exact construction for odd n, even d

Write d=2s and split each exclusive side into two s-sets A0,A1 and B0,B1. For n=4j+1, take j copies of each of the four ordinary types (A_u,B_v), u,v in {0,1}; these 4j rows have every individual omission count 2j and every joint count j. Add one all-A row, then replace it together with s-1 copies of (A0,B0) by the s exceptional rows

    (A0 union {a_i}, B0 minus {b_i}), i=1,...,s,

where a_i enumerate A1 and b_i enumerate B0. This needs only j>=s-1, i.e. n>=2d-3. The A0 marginal is unchanged from the group it replaces, each A1 color occurs once in the group as before, and each B0 color occurs s-1 times as before. Thus all A marginals are 2j+1 and all B marginals 2j. Every A0 x B0 joint count is unchanged; precisely s(s-1) entries in A1 x B0 increase by one. All other joints unchanged. Hence all joints j or j+1 and sum n*s^2-s. For n=4j+3 append the two ordinary complementary rows (A0,B0),(A1,B1) to the construction for 4j+1. They increase only joints that were j, never the exceptional quadrant. The side margins both increase by one. This proves exact attainability for every odd n>=2d-3.

The ordinary mixed-center terms are simultaneously minimized: if m_v is an exclusive color's omission count, their normalized sum is c*sum_v rho^(n-m_v). Because sum_v m_v=nd, discrete convexity gives cd(rho^floor(n/2)+rho^ceil(n/2)); our margins attain it. The exclusive pair contribution is

    S=sum_ab rho^(n-m_a-m_b) p^T_ab,

where T_ab is the joint omission count. In the construction all m_a+m_b=n and joints are as equal as possible, giving V_d. The common diagonal and distinct common-pair counts are c and c(c-1)rho^n.

## 3. Uniform optimality proof (odd n, q>=64, d>=4 even)

For a competing U=0 assignment let eps_i=number of A omissions in leaf i minus s, B=sum eps_i, C=sum eps_i^2. The total joint count is n*s^2-C. The geometric mean of the d^2 exclusive terms is g=a exp(Delta*C/d^2), since sum of marginal log terms vanishes. The constructed witness has geometric mean g_w=a exp(Delta*s/d^2), and S_w/(d^2*g_w)<=exp(Delta^2/8). For the latter, its centered logarithms have mean zero and range length at most Delta: for any finite mean-zero random variable of range length Delta, the second derivative of ln E exp(tX) is the tilted variance <=Delta^2/4, so integrate from t=0 to 1. The variance bound follows from (X-min)(max-X)>=0.

An assignment no worse than the witness satisfies S<=S_w, because its mixed contribution is at least the witness's mixed contribution. Thus C<=s: if C>=s+1 its geometric mean alone exceeds the witness by exp(Delta/d^2)>exp(Delta^2/8), since Delta*d^2<=(q+1)/(q-1)<=3.

Let u_a=m_a-n/2 and v_b=m_b-n/2, half-integers of sums B and -B. Define the centered logs

    X_ab=H(u_a+v_b)-Delta(T_ab-n/4)-Delta*C/d^2.

Their grand mean is zero, and

    R=(1/d^2)sum exp(X_ab) <= exp(b),
    b=Delta(s-C)/d^2+Delta^2/8.

Each exp(X)-1-X is nonnegative, and their sum <=d^2(exp(b)-1). For q>=64, b<0.001 and

    d^2(exp(b)-1) <= 2 d^2 b
        <= 1/(q-1)+1/[4(q-1)^2] < 0.016.

For |X|>=1/5 the single term is >0.016 (Taylor integral, e^(-1/5)>4/5, and monotonicity on either side of zero). Hence every |X|<1/5, and

    R-1 >= (e^(-1/5)/2) * mean_ab X_ab^2,
    R-1 <= 1.01 b.

Let e_a=sum_{i:a omitted} eps_i and f_b=sum_{i:b omitted} eps_i. Row and column centered means R_a and C_b have pairwise differences

    R_a-R_a' = (H-Delta/2)(m_a-m_a')+(Delta/d)(e_a-e_a'),
    C_b-C_b' = (H-Delta/2)(m_b-m_b')-(Delta/d)(f_b-f_b').

This follows from row joint sum s*m_a-e_a and column joint sum s*m_b+f_b. Because |e_a-e_a'|,|f_b-f_b'| <=sum |eps_i|<=C<=s=d/2, any nonzero integer marginal difference has corresponding log-mean difference of magnitude at least ell times that difference, where ell=H-Delta=ln(1+z). The inequality also holds for zero difference. The pairwise formula for variance yields

    mean R_a^2 >= ell^2 * (mean u_a^2-(B/d)^2),
    mean C_b^2 >= ell^2 * (mean v_b^2-(B/d)^2).

The sum of these means is at most mean_ab X_ab^2, by the orthogonal decomposition into row means, column means and a zero-marginal residual. Since u and v are half-integers, both mean squares >=1/4. Put t=|B|<=C<=s. Then a necessary condition is

    [e^(-1/5) ell^2/Delta] (s^2-t^2) <= 1.01(s-C+d^2 Delta/8).

For q>=64, the bracket exceeds 3/4 by ln(1+z)>=z-z^2/2 and Delta<=z^2/(1-z^2), while d^2 Delta/8<0.13. If t<s and s>=2 the LHS is >=1.5(s-t), RHS <=1.01(s-t+0.13), contradiction. Therefore |B|=C=s, so exactly s eps_i are nonzero and all are 1 (or all -1). If any side's marginals are nonconstant, its variance is at least 2/d (integer deviations around the now integral mean omission count, sum zero). The lower bound R-1 is then >=e^(-1/5) ell^2/d > (3/4)Delta/d, whereas upper <=1.01 Delta^2/8, impossible since Delta*d<=1/(q-1). Thus all side marginals are as asserted. Now all exclusive terms are p^T_ab with fixed integer joint total n*s^2-s; discrete convexity gives the exact minimum when joints differ by at most one. Section 2 realizes it. This proves Theorem A with an explicit uniform cutoff, not just fixed-d asymptotics.

## 4. General lower bound and quantitative localization

For d>0 set x=U/(dq), f_d=floor(d^2/4)/d^2. The exclusive-pair geometric mean estimate from the preceding proof (included here for clarity) is E>=exp(-alpha*x-n*Delta*f_d). At one leaf with u common omissions, the average exclusive omitted-color count is 1-u/d and the double-omission fraction <=floor(d^2/4)/d^2; its log factor is H(j-1)-Delta*1_{j=2}. Sum logs and apply AM-GM. The common diagonal sum is at least k-d+U/q by Bernoulli, all other terms nonnegative. Hence

    N/q^n >= k-d+d*x+d^2 a exp(-alpha*x).

For d=0 or x>=1 the lower bound k suffices. For 0<=x<1 set y=d exp(-alpha*x/2). Since alpha<=1+1/[2(q-1)]<=3/2, the derivative of (1-x)exp(alpha*x/2) is <=-1/4 on [0,1]. It follows that

    N/q^n >= k-y+a*y^2+y*x/4
            = L + a(y-D)^2+(1-2aD)(D-y)+yx/4.

The middle linear term vanishes when D<k and is nonnegative when D=k, since y<=k. This proves the continuous lower bound and a quantitative penalty for nonzero x.

## 5. Upper bounds throughout the growing-defect regime

All O constants in this section are absolute. If d even and n even, the four-type balanced witness gives S=d^2 a (1+O(Delta^2)), with no common omissions. If n odd>=2d-3, Section 2 gives S=d^2 a exp(Delta/(2d)) times 1+O(Delta^2). Thus uniformly for d*a bounded, in the growing regime,

    V_d=k-d+d^2*a+O(q^-2),

where all mixed and off-diagonal common contributions together are O(k^2 rho^floor(n/2)), smaller than any inverse power of q when n/q^2->infinity. Indeed d^2 a*Delta/d=O(q^-2), d^2 a*Delta^2=O(q^-3), using d<=k.

For odd d=2s+1 use balanced leaf sizes (s,s+1) or its complement. Take a block of d^2 cyclic shifts of an s-subset of A independently against an (s+1)-subset of B, all pairs of shifts. It has joint count s(s+1) per pair and m_a+m_b=d^2 for every pair. Use complete such blocks, then fill the remainder r<d^2 by complementary pairs of rows, ordered by A shift then B shift, and one final row if needed. Each complete pair adds one omission to each marginal. For a fixed ordered color pair, across a full run of d B shifts with fixed A shift, the joint count is s or s+1, differing from its average 2s(s+1)/d by <1. There are at most d such runs and a final partial run of <d, so each joint count differs from n*f_d by <=2d+2. All pair marginal sums differ from n by at most 1; each individual color is omitted at a rate at most (s+1)/d in the complete blocks. The exclusive log deviations from n*f_d ln p therefore have mean zero and magnitude O(1/q) uniformly (d<=k). Taylor gives

    S <= d^2 p^(n*f_d) (1+O(q^-2)).

For d=k no common/mixed terms occur. If n divisible by d^2 the complete blocks alone attain the geometric lower bound exactly.

Choose the closest even d to D if D<k, or d=k when D=k and k even; the even choices cost L+O(a+q^-2) (when D<k distance <=1). If D=k and k odd choose d=k. Here a<=1/(2k), and k^2(a^(1-1/k^2)-a)=O(ln k/k), uniformly even for extremely small a: the difference is increasing in a on this interval by differentiation, and the bound follows at its right endpoint by exp(t)-1=O(t). The relative witness error is O(q^-2), absolute O(1/k). This proves Theorem B's absolute approximation.

For a minimizing assignment when n/q^2->infinity, x>=1 is impossible since k-L>=D/2->infinity. Section 4 now implies yx=o(1) and y/D->1: if aD>=1/4 the quadratic penalty suffices; otherwise D=k and the linear coefficient is >=1/2. Also d-y=O(yx)=o(1), so d/D->1 and U/q=d*x=o(1). In particular d*a<=1/2+o(1).

If ak<=1/2-epsilon and d<=k-1, Section 4 with y<=k-1 gives N/q^n>=1+a(k-1)^2. The disjoint witness is k^2 a+o(1), smaller by at least 2epsilon+o(1). Thus all minima saturated. It follows along every subsequence of nonsaturated minima that ak>=1/2-o(1), in particular a>=1/(3k) eventually there.

For an even minimizing d the stronger fixed-d lower bound, using exp(-alpha*x)>=1-alpha*x, is

    N/q^n >= k-d+d^2 a+(1-alpha*d*a) U/q.

The coefficient is bounded below by a positive constant, whereas the no-common-omission witness of the same d costs k-d+d^2 a+O(q^-2). Thus integer U must vanish. If d odd and d<k, we have a>=1/(3k) and d~D comparable to 1/a. Consequently g=p^(n*f_d)=a^(1-1/d^2) satisfies g/a->1, and similarly

    N/q^n >= k-d+d^2 g+(1-alpha*d*g)U/q >= k-d+d^2 g.

Both neighboring even defects d-1,d+1 are admissible and their witnesses' average is k-d+(d^2+1)a+O(q^-2). The odd excess is at least a(ln(1/a)-1), by exp(t)>=1+t. This is positive and dominates q^-2, so such odd d cannot minimize. For d=k odd, U=0 automatically. If also ak>=1/2, compare its lower bound L+a ln(1/a) to the closest even witness L+a+O(q^-2); again impossible. This proves all parity and common-omission assertions.

Finally an even d outside the bracketing choices has continuous quadratic cost at least 4a more than the best admissible even choice (if D=k, use monotonicity and the nonnegative linear penalty). Whenever a<1/(3k) the saturation assertion already gives d=k, so in the remaining cases 4a dominates O(q^-2). This proves bracketing. The uniform corollary for n/q^2>=4 ln2+epsilon follows by contradiction and subsequences: bounded n/q^2 has a further subsequence tending to some lambda>=4 ln2+epsilon, to which the previous phase theorem applies (its one/two discrete minimizers are among the actual bracketing even values eventually); unbounded n/q^2 has a subsequence tending to infinity, covered here. Theorem A now supplies exact even-defect counts with no restriction on growth of d. The normalized crossover limits are direct from L.

## 6. Consequences for saturation location

For even k, near the last transition only d=k-2 and d=k can compete. The exact even-defect formula decides both. Uniformly in either parity, in the window ak=1/2+O(1/k), the difference V_k-V_(k-2) is -2+4(k-1)a+O(q^-2), so the transition lies at n=4 ln(2(k-1))/Delta+O(1). This describes a window, not a proof of monotonicity of the optimal defect.

For odd k, if ak<=1/2 then only d=k-1 or k can compete. At ak=1/2+O(ln k/k), the normalized odd-disjoint optimum minus V_(k-1) equals

    2ak-1 + (ln k)/(2k) + O(1/k).

Indeed the odd lower bound differs from k^2 a by a ln(1/a)+O(a ln^2(1/a)/k^2), its witness error is O(1/k), and V_(k-1)=1+(k-1)^2 a+O(q^-2). The saturation boundary is therefore within O(k) leaves of

    4 ln(2k)/Delta + 2 ln k/(k Delta),

rather than just the leading 4 ln(2k)/Delta. More precisely outside a fixed sufficiently large O(k) window on either side the indicated signs force the two respective defects; for parameters not within the displayed ak window the same comparison or the fixed-gap saturation bound applies. No assertion of a unique finite switch inside the O(k) window is made.

## 7. Evidence and limits

[Python regression](growing-defect-check-agent48.py) verifies 300 exact odd-n even-d constructions up to d=100, 360 odd-d witnesses up to d=61 including exact divisible periods, and checks the continuous lower bound on 15,075 finite assignments (the latter is floating-point corroboration; proof is analytic). [Independent integer enumeration code](odd5-exact-agent48.cpp) exhausts all 16,108,764 multisets at d=4, n=5, q=64, with U=0 and gives the exact minimum 4,218,763,809,076, agreeing with V_d*q^n. No computational assumption, Lean replay, or external priority clearance. The source threshold conjecture already has prior work; these stronger minimum-count and structural statements are candidate companion mathematics and require independent review.
