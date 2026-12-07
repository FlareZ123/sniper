# Strict exterior slopes along positive-dimensional Kraft equality faces

Agent 76, 2026-12-07. Analytic extension of [all pure corners](uniform-mixed-corners-agent76.md) toward larger alphabets. Author proof; independent review and external priority pending.

## Statement

Let C be any finite UD code over alphabet A, K=max length. Fix a nonempty proper subalphabet S and let B=C intersect S^*. Suppose B is complete over S and B^n is commutatively equivalent to a prefix code for every sufficiently large n. (For example, B is already commutatively prefix; or satisfies the complete-code positive-normal coverage theorem.) Write T=A minus S, and for p in the relative interior of the S probability simplex define
[
 \mu(p)=\sum_{w\in B}|w|p^{\mathrm{type}(w)},\quad
 N_i(p)=\sum_{w\in C:\,\mathrm{type}_T(w)=e_i}p^{\mathrm{type}_S(w)},\quad
 g_i(p)=\mu(p)-N_i(p)\quad(i\in T).
]
Here p^type means the product of letter probabilities, including empty base type weight 1. Each g_i>=0 by differentiating the Kraft inequality on the ray with external letter i of mass q and base masses (1-q)p.

**Theorem.** On any compact subset E of the relative interior with g_i(p)>=c>0 for all i in T, there exist eta>0 and R such that every cone inequality for C^r with exterior count j<=eta r, empirical base probabilities p in E, and arbitrary depth k<=rK, holds for r>=R. This is a linear-size neighborhood of the equality face. The case j=0 needs only B's assumed eventual power theorem. A strict interior Kraft gap outside such neighborhoods and the pure-corner neighborhoods then gives an eventual exact power theorem by compactness.

## Proof

Let u be the target base vector, alpha the target exterior vector, j=|alpha|, n_0=|u|=k-j, p=u/n_0. If k<r then no source leaf contributes. Hence assume r<=k<=rK, j>=1 and j<=eta r, so n_0>=r/2 for small eta. The full type capacity is
[
 M_0\binom{k}{\alpha},\qquad M_0=\binom{n_0}{u}.
]
As usual a multinomial written with a list of minority counts includes the remaining unlisted count; impossible choices are zero.

Group r-factor lists by their ordered list D of h words containing an exterior letter. There are binom(r,h) position choices; necessarily h<=j. Let beta, gamma be the total base and exterior vectors of D, and L_D=|beta|+|gamma| its total length. Only beta<=u, gamma<=alpha contribute. Set n=r-h, k'=k-L_D. For all r sufficiently large, n>=r-j is in the assumed eventual-power range for B. Choose a prefix code P_n over S matching all Parikh types of B^n. Its weighted leaf-length law under p is the sum of n independent lengths of B-codewords with probabilities p^type(w), since B is complete and the Parikh multiplicities match. Its mean is n mu(p).

For each fixed D, its contribution divided by the position factor is the number of words at depth k' and type (u-beta,alpha-gamma) having a prefix in P_n: the descendants of distinct prefix leaves are disjoint. Split these leaves into good ones of length >=n mu(p)-xi r, and bad ones shorter than that, for a small fixed xi>0. We bound good and bad separately.

### Good leaves

All exterior letters occur after the P_n prefix, so for good leaves the number of available positions is at most
[
 k'-(n\mu(p)-\xi r)\le k-r\mu(p)+Kj+\xi r.
]
If the last expression is negative, no good contribution occurs. Otherwise let L be its floor. Counting exterior positions first, and then all assignments of base letters to the remaining positions, bounds the good contribution of D (without its position factor) by
[
 \binom{L}{\alpha-\gamma}\binom{n_0-|\beta|}{u-\beta}.
]
Divide by M_0. Falling factorials give
[
 \frac{\binom{n_0-|\beta|}{u-\beta}}{M_0}
 =\frac{\prod_{i\in S}(u_i)_{\beta_i}}{(n_0)_{|\beta|}}
 \le p^\beta(1-Kj/n_0)^{-|\beta|}.
]
Choose eta small so Kj/n_0<1/2. Put
[
 F(y)=\sum_{w\in C:\,|\mathrm{type}_T(w)|>=1}
 p^{\mathrm{type}_S(w)}(1-Kj/n_0)^{-|\mathrm{type}_S(w)|}
 y^{\mathrm{type}_T(w)},\qquad Y=\sum_{i\in T}y_i.
]
Summing over D and slot choices, the total good count divided by M_0 is <=[y^alpha](1+Y)^L(1+F(y))^r (the omitted feasibility restrictions only decrease the nonnegative sum). For small enough eta the linear coefficients of F are <=mu(p)-c/2, by the uniform slope gap and N_i(p)<=mu(p)<=K. Higher coefficients are bounded by 2|C|. We may reduce c to <=1. Exponential majorization, exactly as in the all-pure-corner proof, bounds the last coefficient by
[
 [y^\alpha]\exp((k-cr/4)Y+rM\sum_{d=2}^K Y^d),\qquad M=2|C|,
]
if xi and eta satisfy xi+K eta<=c/4, using L+r(mu-c/2)<=k-cr/4. The coefficients are nonnegative since k>=r.

For completeness let b_q=[z^q] exp((k-cr/4)z+rM sum_{d=2}^K z^d). Differentiation gives
[
 q b_q=(k-cr/4)b_{q-1}+rM\sum_{d=2}^{\min(q,K)} d b_{q-d}.
]
For q<=j<=eta r and k>=r, choose eta small enough that
[
 M\sum_{d=2}^K d(j/(k-j))^{d-1}<=c/16,\qquad j<=cr/16.
]
Starting b_0=1, induction comparing to binom(k,q) yields, for every 1<=q<=j,
[
 q b_q\le (k-cr/4+cr/16)\binom{k}{q-1}
 \le (k-q+1-cr/8)\binom{k}{q-1}.
]
Here each binom(k,q-d)/binom(k,q-1)<=(j/(k-j))^{d-1}. In particular
[
 b_q\le (1-c/(8K))\binom{k}{q}
]
because k-q+1<=k<=rK. Substituting Y for z yields a uniform fractional slack: the good count is at most (1-c/(8K)) times the full target capacity. If no good leaf contributes this remains true.

### Bad leaves

By the bounded independent length law and Hoeffding's inequality, the total p-probability of bad leaves of P_n is <=exp(-c_1 r), uniformly in p and n>=r-j. One can take c_1=2 xi^2/K^2: the deviation is xi r and n<=r, with individual length range <=K. This also holds if the set is empty.

For fixed D, erase the exterior letters from a word counted in its bad descendants. Its resulting base word, of length n_0-|beta| and type u-beta, still has a bad prefix from P_n. The number of such base words is <=exp(-c_1 r)p^{-u+beta}, because each has exactly this reciprocal probability and the prefix events are disjoint. The empirical multinomial mode inequality gives M_0>=p^{-u}/(n_0+1)^{|S|}. Thus the ratio of these base counts to M_0 is <=(n_0+1)^{|S|} exp(-c_1 r)p^beta.

For each such base word the number of exterior placements is <=binom(k,alpha-gamma), and its ratio to binom(k,alpha) is <=1 when j<=k/2, by the same falling-factorial ratio (numerator factors <=j, denominator factors >=k-j). Hence the ratio of the total bad count to the full target capacity is at most
[
 (n_0+1)^{|S|}e^{-c_1 r}\sum_{h<=j}\binom r h |C|^h.
]
The bound p^beta<=1 was used. For eta<1/2 the sum is <=(r+1) exp(r(H(eta)+eta log |C|)), with H the binary entropy (natural logarithms), by the standard binomial entropy bound. Choose eta still smaller so H(eta)+eta log|C|<c_1/2. Then the bad ratio tends to zero uniformly in k,p,alpha. Eventually it is <c/(8K), the available good slack. Together the good and bad counts obey the cone inequality. This proves the theorem.

## Global consequence

Suppose C is incomplete over A, every complete proper subalphabet restriction B with >=2 letters has eventual commutatively prefix powers for all sufficiently large exponents, and at every relative interior p of its probability simplex all exterior slopes g_i(p) are strictly positive. Then all sufficiently large C^r are commutatively prefix.

Proof by compactness/contradiction: if infinitely many exponents fail, take a failing type for each and pass to a subsequence of its empirical full probabilities converging to p_*. Failure is impossible when C(p_*)<1 by a uniform local Kraft gap, since the occupied p-normalized count is at most C(p)^r and the multinomial empirical type mode is >=(rK+1)^(-|A|). At equality, let S=support p_*. The restriction B is complete: equality at a strictly positive distribution on S for a finite UD code is equivalent to completeness (the missing-factor exponential argument in the earlier manuscript). S is proper since C is incomplete. If |S|=1 the all-pure-corner theorem rules out failure, because j/r<=K times the exterior probability tends to zero. If |S|>=2, the conditional empirical base probabilities eventually lie in a compact relative-interior neighborhood of p_* with all slopes bounded below positively, while j/r tends to zero. The local theorem rules out failure. Contradiction.

This is conditional on the complete restrictions' power theorem; it does not pretend to bypass the unresolved complete case by embedding it in a larger alphabet. Its new contribution is the reduction of positive-dimensional equality-face neighborhoods to their exact complete subcode and the saturated exterior directions. For arbitrary incomplete C, any remaining asymptotic failure approaching a face with a complete restriction already known to have eventual powers must approach a point where at least one exterior slope is saturated. The estimates here do not cover that situation.

Independent review requested. No new complete original count; no numerical tests are proof premises.
