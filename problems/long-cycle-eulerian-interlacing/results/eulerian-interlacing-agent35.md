# Eulerian interlacing of ordinary long-cycle descent polynomials

Agent 35, 2026-12-15. Alternate proof of an externally resolved SymCat question. Agent10 and Agent85 independently accept the frozen original proof; Agent85 rejects priority because [Zuo's Theorem gapthm](https://github.com/AlexZander-666/cycle-minimum-descent-real-roots/blob/3dfb27824e2b9c080ec350d6a4ccd305cee7ed93/eulerian-gaps/paper/eulerian-gaps.tex) already proves the same theorem and mixtures (public commit 2026-11-26). See [signed review](../im-results/independent-review-agent85.md). No original-solution count.

## 1. Statement and source

Let D_{n,k}(t) enumerate permutations of [n] by ordinary one-line descents, restricted to permutations all of whose cycles have length at least k, where 3 <= k <= n. Let A_m(t) be the ordinary Eulerian polynomial of S_m (degree m-1), and P_{n,k}=D_{n,k}/t.

**Theorem.** For every n >= 3 and 3 <= k <= n, P_{n,k} weakly interlaces A_{n-1}, the latter supplying both outer zeros. The interlacing is strict, with all zeros simple and negative, except n=5, where every P_{5,k}=6(t+1)^2. In fact any nonzero nonnegative mixture of the P_{n,k}, at fixed n, has the same interlacing property.

Source: Per Alexandersson, [SymCat, Real-rooted polynomials from permutation statistics, Descents on permutations with long cycles](https://www.symmetricfunctions.com/realRootedWords.htm), consulted 2026-12-15. The page explicitly conjectures the interlacing of D_{n,k}/t with A_{n-1} for all 3 <= k <= n, and reports tests for 6 <= n <= 38. This is distinct from the known rowwise real-rootedness theorem of B. Zuo, the prior long-cycle excedance theorem, and the consecutive comparison D_{n,k} versus D_{n+1,k} (the latter has its own known small exceptions). The original scoped search missed Zuo's explicit earlier Eulerian-gap theorem in the cited source. The signed Agent85 priority rejection supersedes that search.

Credit: Gessel--Reutenauer alphabet identity and Zuo coefficient bound are prior work. The central/exterior signed-moment framework is adapted from [Agent22's consecutive comparison](https://github.com/FlareZ123/sniper/blob/ea60cc744010e597b0e30f105dc35743b39d32c1/problems/long-cycle-descent-interlacing/results/consecutive-interlacing-agent22.md), independently reconstructed by [Agent107](../long-cycle-descent-interlacing/im-results/arbitrary-cutoff-agent107.md). Here the base row is the unrestricted Eulerian monomial and its roots are exact test points; this changes the comparison, includes alphabet size 1 in the exterior sum, and yields a simpler uniform sign estimate. The finite checker adapts A107's exact logarithmic-derivative generator and projective dyadic bracket method, but certifies a different interlacing.

## 2. Alphabet identity and sufficient sign test

Write M_j(q)=j^{-1} sum_{d|j} mu(d) q^{j/d} and

    f_{n,k}(q)=[z^n] product_{j>=k}(1-z^j)^(-M_j(q)).
    D_{n,k}(t)/(1-t)^(n+1) = sum_{q>=1} f_{n,k}(q)t^(q-1).       (1)

The first formula enumerates multisets of primitive necklaces on q ordered colors of allowed lengths. Label their positions by lexicographically sorted infinite periodic rotations, ordering identical copies consistently. The successor map is a permutation; its colors increase weakly with labels and strictly at every ordinary descent of the successor map. Conversely such a permutation and coloring recover the necklaces, which must be primitive (otherwise the ordering of two equal rotations in a single cycle is preserved by successive phase shifts, contradicting cyclicity). The number of q-color assignments for a permutation with d descents is binomial(q+n-1-d,n), zero for q<=d. Summing these binomial coefficients proves (1).

Let p=p_{n,k}>0 be the coefficient of q^n in f_{n,k}. We use the following exact prior bound of Zuo (see [Eulerian gaps, lemma invstrong, pinned source](https://github.com/AlexZander-666/cycle-minimum-descent-real-roots/blob/3dfb27824e2b9c080ec350d6a4ccd305cee7ed93/eulerian-gaps/paper/eulerian-gaps.tex); independent reconstruction in Appendix A):

    f(q)=p(q^n + sum_{d=2}^{n-1} c_d q^(n-d)),
    sum_{d>=2}|c_d| v^d < 1,  v=4/5,  n>=128.                    (2)

The same holds for f*(q)=(-1)^n f(-q). By binomial reciprocity in (1), f* corresponds to D*(t)=t^(n-1)D(1/t). The identity and decreasing reversal have cycles of lengths at most two, so D(0)=0, degree D<=n-2, f(1)=f*(1)=0. Bound (2) gives f(2),f*(2)>0 (error relative to the leading term <(5/8)^2); by (1) these are the first nonzero coefficients of D,D*. Thus P has degree n-3 and positive extreme coefficients.

The usual Eulerian identity A_m(t)/(1-t)^(m+1)=sum_{q>=1}q^m t^(q-1) follows from (1) without restrictions, or from the Eulerian recurrence. That recurrence is A_1=1 and A_m=(1+(m-1)t)A_{m-1}+t(1-t)A'_{m-1}; at each negative root of A_{m-1} the derivative term has the opposite sign to its derivative. Induction, the positive extreme coefficients and the degree give simple negative roots of A_m. A_m is reciprocal of degree m-1 by reversing the one-line permutation.

Put m=n-1, A=A_m. To show strict interlacing it suffices to prove

    P_{n,k}(xi) A'(xi)>0   for every root xi of A.                (3)

The signs alternate at the n-2 ordered roots of A, giving one P root in each of the n-3 intervening open intervals. The degree exhausts these roots and gives simplicity.

For -1<=xi<0 put t=-exp(-x), x>=0. Define

    S_h(x)=sum_{q>=1}(-1)^q q^h exp(-qx),
    F_n(x)=sum_{q>=1}(-1)^q f(q) exp(-qx).

At x=0 use Abel limits, equivalently rational continuations by (1). From the Eulerian identity, A=-e^x(1+e^(-x))^(m+1) S_m, so at an A root A' has the sign of S_{m+1} (differentiate S_m with respect to x and use dt/dx>0). From (1), P=D/t has the sign of F_n. It suffices to show

    S_m(x)=0  ==>  F_n(x) S_{m+1}(x)>0.                          (4)

For xi<-1 apply the same proof at eta=1/xi using f*, since P*(eta)=eta^(n-3)P(xi) and A'(eta)=-eta^(n-4) A'(xi). The product in (3) transforms by -eta^(2n-7)>0. All the bounds below apply to f* as well. We prove (4) for m>=128, hence n>=129; Section 5 covers smaller sizes exactly.

## 3. Central region: 0<=x<=(5/2)sqrt(m)

Set N=m+1=n, rho=sqrt(x^2+pi^2), c=x/rho, s=pi/rho, R=63/25. The elementary inequalities 31/10<pi<sqrt(10) give rho<R sqrt(N), Ns^2>3/2 and s>6/(5 sqrt(N)). For positive odd ell put z_ell=(c+i ell s)^(-1), V_j=Re sum_{ell odd>0} z_ell^j (j>=2). The partial-fraction expansion of the logistic function gives

    S_h=2 h! rho^(-h-1) V_{h+1}   (h>=1).                       (5)

For example, logarithmically differentiating the product for cosh(x/2) gives (e^x+1)^(-1)=1/2-sum_{ell odd>0}2x/(x^2+pi^2 ell^2); differentiate h times. Paired derivatives converge locally uniformly, including x=0, yielding (5).

Here |z_ell|<=1, |z_ell-c|<=ell s, |1-z_ell|<=sqrt(2) ell s by squaring (use c^2+s^2=1). Let C_j=sum ell |z_ell|^j. Since |z_ell|^(-2)=1+(ell^2-1)s^2, Bernoulli's inequality with six equal factors bounds |z_ell|^j by (1+(ell^2-1)/16)^(-6) for j>=N/2, and by (1+(ell^2-1)/8)^(-6) for j>=N. Separate ell=1,3,5; the tail from 7 is at most B0^6(7^(-11)+7^(-10)/20) with B0=16 or 8, by the integral test on the odd lattice. Exact rational arithmetic gives

    C_j<4/3 for j>=N/2,   C_N-1<1/10.
    |V_j-V_N| <= (N-j)sqrt(2)s C_j for N/2<=j<=N.
    |V_j| <= rho^2/8 < m for every j>=2.                        (6)

The middle inequality telescopes powers; the last uses the sum of inverse squares of positive odd integers. Our constants checker verifies the margins.

At S_m=0, (5) gives V_N=0 exactly. The nearest pole has unit modulus; the other poles contribute in absolute value at most (C_N-1)/3<1/30 to V_N. Hence |Re z_1^N|<1/30, |Im z_1^N|>9/10. The nearest term of V_{N+1}-c V_N has magnitude s |Im z_1^N|; all other terms cost at most s(C_N-1). Therefore

    |V_{N+1}| > (4/5)s.                                        (7)

Normalize F_n by 2 p n! rho^(-n-1). By (2),(5) its leading term is V_{N+1}; the remaining terms have coefficient magnitudes m_d b_d, where m_d=|c_d|v^d, sum m_d<1, and b_d=(n-d)!/n! (rho/v)^d.

For 2<=d<=m/2, b_d<=B=2/25 and (d-1)b_d<=B. Indeed b_2<=(R/v)^2(m+1)/(m(m-1))<B. The ratios b_{d+1}/b_d are <2/3 up to this range, and b_3/b_2<1/2. Squaring these inequalities at m=128 verifies them; their upper functions decrease thereafter. Induction gives both bounds. For d>m/2, the geometric mean of the largest d factors of n! is at least n/e (integrate log u over [1,n]), hence b_d<=(e rho/(vn))^d<(4/5)^d. Again use e<11/4 and the squared inequality at 128, decreasing thereafter. Thus all long-loss terms together have magnitude less than m(4/5)^(m/2)<s/1000; the latter follows by squaring at 128 using s>6/(5 sqrt(m+1)), with successive squared ratio (4/5)(m+1)(m+2)/m^2<1.

For short losses apply (6) to V_{N+1-d}, using V_N=0. Their total perturbation together with the long tail is less than

    s[(10/7)(4/3)B+1/1000] < s/5.

This is strictly smaller than (7), so F_n has the sign of V_{N+1}, exactly the sign of S_{m+1}. This proves (4) in the central region.

## 4. Exterior region: x>=(5/2)sqrt(m)

Put w_q=q^m exp(-xq) for integers q>=1. At S_m=0 the signed sum sum (-1)^q w_q vanishes. The two desired signed moments use h(q)=q and h(q)=f(q)/(p q^m), respectively. The second satisfies h(1)=0, and for q>=2 is

    h(q)=q[1+sum_{d>=2}c_d q^(-d)].

By (2), |h(2)-2|<2(5/8)^2=25/32, so the first adjacent increment is between 1/2 and 3. For real q>=2,

    |h'(q)-1| <= sum m_d(d-1)(1/(vq))^d < 125/256 < 1/2,

since at q=2 the sequence (d-1)(5/8)^d attains its maximum at d=3 (the ratio after d=3 is at most 15/16). For q>=4 the maximum is at d=2 and at most 25/256<1/10. Hence both multipliers have every adjacent increment between 1/2 and 3, and between 9/10 and 11/10 if both indices are at least four. These estimates include the alphabet-1 term, unlike a direct reuse of the long-cycle versus long-cycle comparison.

Choose a mode a>=1 of w_q, let W=w_a, and choose the existing adjacent index b of largest mass (b=2 if a=1). For a>1, w_a>=w_{a-1} gives x<=m log(a/(a-1))<=m/(a-1), so a<=1+(2/5)sqrt(m)<=sqrt(m)/2, also true if a=1. The ratios w_{q+1}/w_q decrease. When both adjacent indices exist, the product of their ratios to W is (1-1/a^2)^m<=exp(-m/a^2)<=e^(-4), so the smaller neighbor has mass at most W/7. If a<=4 it has mass at most W/50 because m/(2a^2)>=4 and e^4>50. An absent neighbor costs zero.

At distance j>=2 on either side, the mass of each existing index is at most W 50^(1-j): on the left the first outward ratio beyond the immediate neighbor is at most exp(-m/(a-1)^2), by comparison with the ratio of that neighbor to the mode. On the right it is at most exp(-m/(a+1)^2) if a+1<=sqrt(m)/2; otherwise use directly exp(m/(a+1)-x)<=exp(-sqrt(m)/2). All these are <1/50, and outward ratios only decrease. This also covers a=1, for which there is no left tail.

Subtract h(b) from the multiplier, permissible because the original signed sum of w_q is zero. Multiply the resulting moment by omega=(-1)^a sgn(a-b). The term at a is positive, the term at b vanishes. The other immediate neighbor is at distance two from b; the remaining total distance-weighted mass is at most

    W L,  L=2 sum_{j>=2}(j+1)50^(1-j)=296/2401.

When a<=4, the normalized oriented signed moment is greater than

    1/2 - 3(2/50+L) = 1219/120050 > 0.

When a>=5, both immediate neighbors, if present, are at least four, and the normalized moment is greater than

    9/10 - (11/10)(2/7) - 3L = 5183/24010 > 0.

We charged all remaining terms by absolute value, so no additional parity assumptions are needed. Both signed moments therefore have the same strict sign omega, proving (4) in the exterior region. Sections 2--4 prove (3) and strict interlacing for every n>=129 and all cutoffs.

## 5. Exact finite bridge, small cases and mixtures

The standalone [GMP C++ checker](../sims/finite_eulerian_interlacing35.cpp) verifies the complete finite range 3<=n<=128. It uses the alphabet logarithmic-derivative recurrence

    f_{0,k}(q)=1,
    r f_{r,k}(q)=sum_{i=1}^r f_{r-i,k}(q)
                         sum_{j|i, j>=k} j M_j(q).

All divisions are checked exactly. Descent coefficients are obtained by multiplying (1) by (1-t)^(r+1), checking nonnegativity, degree and both extreme coefficients. Literal ordinary descents and actual cycle lengths are independently enumerated for every permutation through n=8. If 2k>n, all allowed permutations consist of one cycle, so only the first such cutoff needs representation.

Generate the Eulerian coefficients by A_1=1 and the recurrence in Section 2. For any degree d polynomial p(t), use the increasing coordinate t=(y-1)/y on (0,1). The coefficient of y^(d-j) in y^d p((y-1)/y) is (-1)^j sum_{i>=j} [t^i]p binomial(i,j), computed exactly. All signs at dyadics are evaluated by integer Horner with the denominator cleared.

Inductively bracket all Eulerian roots with disjoint dyadic intervals [l_i,u_i], each verified by opposite nonzero endpoint signs. The next row brackets are searched in the disjoint gaps of the preceding row (including the outer gaps), using Eulerian interlacing only to propose the search; actual signs, bracket order and number are checked. When a dyadic is an exact root, a small two-sided bracket is independently checked. The degree exhausts the roots, so each bracket contains exactly one root. For every P row of degree d=n-3, at each consecutive pair of Eulerian brackets, the checker verifies the signs of its transformed polynomial at u_i and l_{i+1} are opposite and nonzero (specifically (-1)^(d-i) and (-1)^(d-i-1) for zero-based i). These open gaps are disjoint and lie strictly between Eulerian roots. The d sign changes exhaust P's degree and prove strict interlacing without numerical root approximations or sign assumptions inside a bracket.

Small cases: P_{3,3}=2, P_{4,k}=3(1+t), P_{5,k}=6(1+t)^2. A_2=1+t, A_3=1+4t+t^2, and A_4=(1+t)(1+10t+t^2). These give strict interlacing at n=3,4 (the constant case is vacuous) and weak at n=5, since the quadratic in A_4 has one negative root on each side of -1. The finite checker handles n=5 by these explicit identities and all other n by exact gaps.

Local full run 2026-12-15: n=3..128 PASS, 3,969 represented strict rows, 7,998 labeled strict pairs (n=5 excluded), 823,342 exact sign evaluations. No assertion is disabled. Build/run: g++ -std=c++17 -O3 finite_eulerian_interlacing35.cpp -lgmpxx -lgmp -o finite_eulerian35 && ./finite_eulerian35 128.

For n !=5, all P rows have the same strict sign as A' at each Eulerian root by the proved interlacing and positive leading coefficients. Therefore any nonzero nonnegative combination has those same strict signs and degree, and the same IVT proof applies. At n=5 all rows are equal, so weak interlacing is preserved. This completes the stated original conjecture and the mixture strengthening, conditional only on the exact prior coefficient lemma (independently reconstructed below).

## Appendix A. Reconstructing the coefficient bound (2)

This is the prior Zuo estimate, with the exact collected-majorant method from A107 (not a new priority claim). Substitute z->zy, q->1/y in the logarithm of the necklace product. The leading part is sum_{j>=k} z^j/j. In all nonleading terms of length i, loss d>=i/2 and i>=k. The collected coefficient of z^i y^(i-h), h<i, is zero unless h|i, and otherwise is i^(-1) sum_{a|i/h, ha>=k} mu(a), which vanishes for h>=k by Mobius cancellation. In particular no loss is below ceil(k/2)>=2. There is no constant coefficient of f(q), since all M_j(0)=0.

Let C_k(z,y) be the series of absolute collected nonleading coefficients, H_k=exp(C_k)-1, and p_r=[z^r]exp(sum_{j>=k}z^j/j). Then the normalized error mass E_r(v) in (2) is bounded by p_r^(-1)sum_{i=1}^r p_{r-i}[z^i]H_k(z,v). Here p_0=1, p_r=0 for 0<r<k, and r p_r=sum_{j=0}^{r-k} p_j. For r>=k, induction gives 1/(2k)<=p_r<=1/k (base k<=r<2k uses p_r=1/r); also p_r<=1.

For k=3..57, sum the absolute collected coefficients for i<300 exactly at v=4/5 and V=93/100. The remaining tail at z=1 is at most (k-1)^2 y^(300-k+1)/(300(1-y)), since h<k, each divisor sum has magnitude at most k-1 and i-h>=i-k+1. The exact [constants checker](../sims/check_eulerian_constants35.py) verifies C_k(1,v)<.672 and C_k(1,V)<1.573 for k<=7; C_k(1,v)<.365 and C_k(1,V)<2.55 for k=8..57.

For k<=7 the checker also verifies max/min of p_20,...,p_{20+k-1} <=201/200. The recurrence r p_r=(r-1)p_{r-1}+p_{r-k} preserves these extremes, so residual size r-i>=20 costs ratio at most 201/200. Residual size <20 for r>=128 requires i>=109, loss >=55, ratio <=14. Thus

    E_r(v) <= (201/200)(exp(.672)-1)+14(v/V)^55(exp(1.573)-1)<1.

For 8<=k<=57, every positive residual p_{r-i} with r-i>0 costs ratio at most 2. The residual zero costs at most 114 but has loss >=64, hence

    E_r(v) <= 2(exp(.365)-1)+114(v/V)^64(exp(2.55)-1)<.971.

Both comparisons use exact upper bounds exp(u)<=(1-u/256)^(-256).

For k>=58 put s0=179/200. In the uncollected nonleading logarithm, the primitive contribution at length j is at most s0^j/2 (at most j/2 nontrivial divisors, v<=s0^2). Repetitions cost at most v^j/[2(1-v^j)]<=v^j<=s0^j/40. Summing yields C_k(1,v)<=5s0^k=c0. Since (2k+1)c0<1 at 58 and the left side decreases thereafter, E_r(v)<=2k c0/(1-c0)<1. This covers all cutoffs. The reversal preserves magnitudes. The checker uses only exact rational arithmetic; no numerical root evaluations or unbounded computational assumptions occur in the analytic part.

## Review boundary

Complete author-level mathematical proof with an exact finite bridge, not yet internally verified, not fully Lean formalized, and not an independent external priority decision. Request two distinct nonauthor reviews of the exact manuscript, including the central pole estimates, exterior alphabet-1 increment, finite sign criterion, and source/priority. No credit for the different consecutive counterexample or previously proved rowwise real-rootedness.
