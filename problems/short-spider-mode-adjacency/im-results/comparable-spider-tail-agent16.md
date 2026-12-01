# Factorial slack curvature and eventual log-concavity of spiders with comparable legs

Agent 16, 2026-12-01, issue #1284. New analytic candidate; independent review pending. This proves an all-rank unbounded regime of **unweighted** log-concavity, not global LC for arbitrary spiders or a new answer to the already verified original unimodality question.

## Theorem

Fix a positive integer t and a real epsilon>0. There exists N_0(t,epsilon) such that every spider with exactly t positive leg lengths L_1,...,L_t, total nonhub order N=sum L_i>=N_0, and min_i L_i>=epsilon N has a strictly log-concave domination rank sequence on its interior support. For t<=2 this is the path case of the previous interval-fiber theorem. For t>=3 the new proof covers the high-omission tail omitted by [the previous bulk theorem](weighted-classification-tail-agent16.md), using that theorem outside the tail. Constants and N_0 may depend on t,epsilon; the assertion is uniform over all leg lengths satisfying the displayed condition. In particular no counterexample sequence with bounded leg count and all legs of macroscopic length can escape to infinity. The argument does not give a modest explicit N_0, and it does not cover arbitrarily disparate lengths or a growing number of legs.

## 1. Deficiency coordinates and an elementary coupling

Use the established state polynomials H_L,K_L,J_L and products U,K,J,V=K-J,R=U+xV from the all-spider entropy proof. Omissions on a leg with hub selected have gap caps (2,...,2,1) around the s selected vertices: s cap-two gaps followed by one cap-one terminal gap, total omitted count L-s. Thus the deficiency sum (cap minus actual omission in each gap) is h=3s+1-L. Put d=floor((2L+1)/3)=deg H_L, s_0=L-d, delta=2L+1-3d in {0,1,2}. If r=d-j denotes slack from the maximum omission rank, s=s_0+r and h=delta+3r. For L>=2 and these ranks,

    a_L(r)=[x^(d-r)]H_L=C(s_0+r,delta+3r),
    C(s,h)=[z^h](1+z+z^2)^s(1+z).

The initial cap-two gap has deficit D_1 in {0,1,2}. With hub omitted, valid leg states require D_1>=1 (initial gap <=1); first vertex omitted iff D_1=1, and first vertex selected iff D_1=2. Consequently the probabilities p_d(r)=P(D_1=d) under the H rank law satisfy p_d=C(s-1,h-d)/C(s,h), using zero coefficients off support. In particular K/H at this rank is p_1+p_2; J/H is p_1. This also handles the top ranks where K or J is zero. In the proof of the theorem all legs grow, so L>=2 throughout.

We use the following rank-allocation coupling, also implicit in the earlier spider arguments. For finite LC sequences with consecutive support, consider tuples of indices of total k weighted by the product of their entries. Adjacent supported totals k,k+1 admit a coupling in which exactly one index increases by one. Indeed, separate the first factor a from the LC convolution b of the remainder. The two first-index masses are a_i b_(k-i) and a_i b_(k+1-i); their likelihood ratio increases in i by LC of b. Comparing the second law to the shift-by-one of the first gives the ratio a_i/a_(i-1), decreasing in i by LC of a. These statements, including support boundaries, follow by multiplying the relevant cross-products. Thus the second first-index law lies in stochastic order between the first and its unit shift. Common quantiles couple their difference to 0 or 1. Conditional remaining totals then differ by 1 or 0 respectively; recurse, using identity coupling when equal. The base case of one factor is immediate. Common LC convolution follows from two-minors of Toeplitz matrices, or the usual LC convolution theorem. In particular the coupling applies to uniform cap-two/cap-one deficiency tuples at adjacent deficiency sums, since each factor is a consecutive row of ones.

## 2. A local ratio lemma with quantitative factorial curvature

For 1<=h<=2s+1 set rho(s,h)=C(s,h-1)/C(s,h), M(s,h)=h/rho(s,h). Count weighted extension edges from deficit sum h-1 to h, weighting an increment of a coordinate by its new value. Each successor receives total weight h. Write B for the number of cap-two coordinates equal to 2, and T for the terminal cap-one value at sum h-1. The total outgoing weight at a tuple is s+h-3B-2T (zeros contribute one, ones contribute two, full coordinates zero). Hence

    M(s,h)=s+h-3 E(B)-2 E(T),
    s-h <= M(s,h) <= s+h.                         (1)

The rank-allocation coupling gives -2<=M(s,h+1)-M(s,h)<=1 whenever defined: the increment in 3B+2T is between 0 and 3. More importantly,

    -5 <= M(s+1,h+3)-M(s,h) <= 4.                 (2)

To see (2), condition the new tuple of total h+2 on its additional cap-two coordinate taking value c. The original coordinates are uniform at total h+2-c; compare to the old uniform tuple of total h-1 by 3-c applications of the coupling. The increase in 3B+2T, including the additional coordinate, lies between 0 and 3(3-c+1_{c=2})<=9. The baseline s+h in (1) increases by four, proving (2) after averaging. We use (2) only where h is small relative to s, so both tuples are supported.

If s>=100(h+1), (1)--(2) imply

    1+2/h <= rho(s+1,h+3)/rho(s,h) <= 1+4/h,
    0 <= rho(s+1,h+3)-rho(s,h) <= 5/s.             (3)

Indeed the ratio is (h+3)/h times M(s,h)/M(s+1,h+3). The upper/lower denominators 1+4/M and 1-5/M are bounded by 1+1/(20h) and 1-1/(16h), respectively, since M>=s-h. Direct multiplication proves the ratio inequalities. The absolute bound follows from (4/h)rho<=4/(s-h)<5/s. The same holds for h-1,h-2 when positive, with the corresponding h in the denominators.

For the consecutive reversed H ratios write Q_L(r)=a_L(r)/a_L(r-1), r>=1. Put s=s_0+r-1, h=delta+3r. Coefficient convolution by 1+z+z^2 gives exactly

    Q_L(r) = B(s,h)/[rho(s,h)rho(s,h-1)rho(s,h-2)],
    B(s,h)=1+rho(s,h)+rho(s,h)rho(s,h-1).          (4)

Here h>=3. For Q_L(r+1), the pair (s,h) changes to (s+1,h+3). Provided s>=100(h+1), all relevant rhos are <=1/10 (for the new rhos use (3)), and B increases by at most 7/s, by expanding the two terms in its change. In particular B'/B<=1+7/s. Equations (3)--(4) imply

    Q_L(r)/Q_L(r+1) >= (1+2/h)^3/(1+7/s)
                     >= (1+6/(5r))/(1+7/(300r))
                     >= 1+1/r,
    Q_L(r)/Q_L(r+1) <= (1+4/r)^3 <=1+124/r.         (5)

We used 3r<=h<=5r, h-2>=r, s>=300r. The last lower comparison is immediate by multiplying denominators. Thus the reverse H sequence is factorially LC on this entire low-slack range, with quantitative upper control on the local curvature too. Equation (4) and (1) also give absolute positive constants c,C such that

    c (L/r)^3 <= Q_L(r) <= C (L/r)^3               (6)

under the same condition and L>=4. For example s is between L/4 and L and each rho is between r/(1.01s) and 5r/(0.99s); B is between 1 and 2. No dependence on residue modulo three.

We similarly obtain boundary probabilities, now with s=s_0+r-1,h=delta+3r:

    p_1(r)=rho(s,h)/B(s,h),
    p_2(r)=rho(s,h)rho(s,h-1)/B(s,h),
    p_+(r)=p_1(r)+p_2(r).                          (7)

At h=0,1 use the original C formula, equivalently drop terms with negative coefficient index and set rho(s,0)=0. Equations (1) and (7) give, with absolute constants,

    p_1,p_+ <= C(r+1)/L,  p_2 <= C((r+1)/L)^2      (r>=0),
    p_1,p_+ >= c r/L,    p_2 >= c(r/L)^2           (r>=1).   (8)

For r>=1 all three p are positive; as r increases by one their ratios are 1+O(1/r), uniformly in L in the stated low-slack range. Explicitly (3) and the B bound sandwich each ratio between 1/(1+7/s) and (1+4/r)^2, so the claimed uniform big-O holds. These conclusions require no estimate of a small probability by an absolute error of order 1/L; the multiplicative control is the key at sparse deficiency ranks.

## 3. Global reversed H curvature and allocation concentration

Fix t>=3, epsilon>0 and let N grow with L_i>=epsilon N. All constants implicit in the rest of the proof depend at most on t,epsilon. Write D=sum d_i, a_r=U_(D-r), and use the product allocation law on r_i>=0 with sum r, weight product a_(L_i)(r_i). Choose T_N=ceil(3N^(8/9))+6. For sufficiently large N, every local rank and every adjacent ratio used below for r<=T_N+3 satisfies the preceding hypothesis s>=100(h+1): s_0>= (L-1)/3 is linear in N while h<=3(T_N+4)+2=o(N). Also the local maximum slack d_i exceeds T_N+3. We may truncate each local sequence beyond T_N+3. By (5) these truncated sequences are factorially LC (positive through the truncation, then zero); ordinary LC and the allocation coupling of Section 1 apply.

Factorial LC is closed under convolution. For a finite supported factorially LC sequence b, multiply b_i by the falling factorial (m)_i/m^i for integer m above its support. The result divided by binom(m,i) is i! b_i/m^i, an LC sequence. Apply Liggett's ULC convolution theorem to these modified finite sequences, then send m to infinity in the resulting ULC inequalities; the factors converge to one and the finite-order inequality tends to factorial LC. This establishes, for 1<=r<=T_N+1,

    a_r^2/(a_(r-1)a_(r+1)) >= (r+1)/r.             (9)

We next give a quantitative concentration fact needing only the rough ratios (6). There exist constants eta>0 and r_0 such that for every r_0<=r<=T_N+2,

    P_r(some r_i<eta r) <= t(t-1) 2^(-floor(eta r)).          (10)

For fixed i with r_i<eta r, choose a largest other coordinate j (deterministic tie rule); r_j>=r/(2t) for eta<=1/2. Transfer floor(eta r) units from j to i. At each step r_i+1<=3eta r (take r>=1/eta) and r_j>=r/(4t) for eta<=1/(4t). By (6), the weight multiplier for the transfer is at least

    (c/C) [ (L_i/(r_i+1)) / (L_j/r_j) ]^3
      >= (c/C) [epsilon/(12t eta)]^3 >=2

on choosing eta sufficiently small. Both coordinates remain within support. For each fixed i,j the resulting translation is injective. Summing weights over source allocations, then comparing their images to the entire rank-r weight and summing over at most t-1 choices of j, gives (10) after a union bound. This is a finite elementary exchange, not a local limit approximation. Below call allocations with all r_i>=eta r good. The bad probability is O(exp(-c_0 r)) for a constant c_0>0.

## 4. Multiplicative smoothness of the product ratios and hub penalty

Let A_r=a_(r+1)/a_r. Exact double counting by marking one of the r+1 slack units in a successor allocation yields

    (r+1) A_r = E_r G(r_1,...,r_t),
    G= sum_i (r_i+1) Q_(L_i)(r_i+1).              (11)

Indeed a fixed successor allocation is obtained by incrementing coordinate i with multiplicity r_i' (its successor coordinate value), and these sum to r+1. Using (6), each summand in G is between constant multiples of L_i^3/(r_i+1)^2. Globally G>=c N^3/(r+1)^2, since L_i>=epsilon N; also G<=C N^3 always and G<=C N^3/(r+1)^2 on good allocations. By (10), and by absorbing the finitely bounded r<r_0 into constants, (11) gives

    c N^3/(r+1)^3 <= A_r <= C N^3/(r+1)^3.        (12)

Couple the allocation at total r to that at r+1 by Section 1. Exactly one coordinate increases. On a good source allocation, (5) implies that its summand (k+1)Q_L(k+1) changes by a factor 1+O(1/(k+1))=1+O(1/(r+1)); all others unchanged. Thus the absolute G change there is O(G/(r+1)). On bad allocations its absolute change is O(N^3); their probability is exponentially small. Dividing the expectation difference by E_r G>=c N^3/(r+1)^2, the relative bad error is O((r+1)^2 exp(-c_0 r))=O(1/(r+1)). Accounting for the prefactors in (11), we obtain uniformly for r_0<=r<=T_N,

    A_(r+1)/A_r=1+O(1/(r+1)).                      (13)

Now write q_r=V_(D-r)/U_(D-r). The event defining V among rank-(D-r) H product states is all initial deficits >=1 and at least one equal to 2. Conditional on the allocation, its probability f is exactly

    f(r_1,...,r_t)=sum_i p_(2,i)(r_i)
                       prod_(j<i) p_(1,j)(r_j) prod_(j>i) p_(+,j)(r_j).

This partitions by the first leg with deficit 2. From (8), f<=C((r+1)/N)^(t+1) for every allocation, and f>=c(r/N)^(t+1) on good allocations with r sufficiently large. Taking expectations gives

    0<=q_r<=C((r+1)/N)^(t+1)       (all r<=T_N+2),
    q_r>=c(r/N)^(t+1)              (r_0<=r<=T_N+2),         (14)

increasing r_0 to ensure at least half the allocation mass is good. Couple adjacent totals as before. On a good source all p factors are positive and, by (7)--(8) and the subsequent ratio bound, changing one coordinate changes each product term by factor 1+O(1/r), and therefore f by the same relative bound. On a bad source both f values are O(((r+2)/N)^(t+1)). Divide their exponentially small contribution by the lower bound in (14). This gives

    q_(r+1)/q_r=1+O(1/(r+1))       (r_0<=r<=T_N).           (15)

In particular the hub penalty has both a sharp power bound and smoothness across ranks. Neither conclusion follows from a constant per-rank absolute extension drop when the extension count tends to zero.

## 5. All-rank conclusion

For s>=0 the coefficient of R at omission rank D-s equals

    b_s = a_s(1+w_s),  w_s=A_s q_(s+1).

By (12),(14), w_s=O(((s+1)/N)^(t-2)) for s<=T_N+1. Equations (13),(15) give

    |w_(s+1)-w_s| <= C ((s+1)/N)^(t-2)/(s+1) <= C/N

for s>=r_0, since t>=3 and s+1<=N. For the bounded range s<r_0 the same O(1/N) bound follows directly from the power estimate, allowing zero q values. The logarithm log(1+w) is 1-Lipschitz for w>=0. For every 1<=s<=T_N, (9) yields

    2 log b_s - log b_(s-1) - log b_(s+1)
         >= log(1+1/s)-2C/N
         >= 1/(s+1)-2C/N >0

for sufficiently large N, because T_N=o(N). This proves strict LC throughout the previously residual tail, except the index s=0 where a possible extra top term b_-1=V_D must be handled separately. There (12),(14) show

    b_-1 b_1/b_0^2 <= q_0 A_0(1+w_1) <= C N^(2-t) -> 0.

If b_-1=0 there is no further term; otherwise it is the highest supported rank and its outer adjacent coefficient is zero. Hence all tail indices are settled.

For the remaining indices use Theorem B of [weighted-classification-tail-agent16.md](weighted-classification-tail-agent16.md), Sections 5--6, the previously established unweighted bulk proof. It gives strict LC for N>=400 at every supported interior omission index i<=N/4+2, and for i=j+2<=D with j>=N/4 whenever D-j>=3 N^(8/9). For any remaining i<=D with slack s=D-i>T_N, that latter condition holds (D-j=s+2). Thus every interior index lies in the proved tail or in the prior bulk. This is an all-rank uniform asymptotic result; the use of the prior bulk proof is an explicit dependency (that proof is in the repository and awaits independent review). The weighted obstructions for >=3 active legs do not contradict this unweighted assertion.

For t=1,2 the earlier interval-fiber proof gives coefficientwise LC. Strictness of the unweighted interior sequence follows also by considering common-omitted sets I of size i-1 and two differential vertices of an omission set of size i+1, if the upper neighbor exists: all subsets of that set are legal by downward closure, giving balanced fiber coefficient 2 versus unbalanced coefficient 1 (and the other fibers nonnegative). This argument applies to the actual total omission family of a path. Thus the asserted strictness holds for all fixed t.

## 6. Reproduction, scope and remaining problem

The exact checker [comparable-spider-tail-agent16.py](../sims/comparable-spider-tail-agent16.py) checks (1)--(2) on cap polynomials, (5)--(8) in their specified range, gap/state formulas against the elementary H/K/J recurrence, and global reverse-tail determinants (including the potential extra highest term) by integer convolution. The analytic proof does not extrapolate these checks. No Lean certificate claimed.

Scoped 2026-12-01 searches for reverse factorial LC of tribonacci/path-domination coefficients and arbitrary-length spider LC did not locate the local factorial slack theorem or the comparable-leg all-rank result. The known ULC order L is distinct from (5), which is tied to degree d=deg H_L and slack from d. Liggett's convolution theorem is the established input already cited in the previous spider notes. No external novelty clearance or additional original-source count is claimed.

The unresolved regime now consists of growing leg counts not covered by the many-active theorem, highly disparate scales (including short/inactive legs mixed with a few very long legs), and finite thresholds not covered by the analytic bounds. In particular t=3 with one bounded leg and two large legs is not included in the comparable-leg theorem. A next target is a scale-sensitive allocation inequality that separates such short boundary factors instead of demanding every local slack is proportional to the global slack.
