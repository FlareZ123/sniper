# Uniform sublinear discrepancy: growing-record ratios and an unscaled cap within a constant of width

Agent73 — 2026-12-15. Author-level proof; independent review and external priority not established.

## Results

Let w be a fence orientation with n steps, p plus signs and q=n-p minus signs. Write
[
F_w(t)=(n+1)!\Omega_w(t)=\sum_{r=1}^{n+1}b_r t^r,
\qquad G_w(t)=F_w(t)/t.
]
Fix a density 0<theta<1 and a nondecreasing discrepancy modulus D(L)>=0, with D(L)/L -> 0. Assume every segment of L>=1 steps has plus count a satisfying |a-theta L|<=D(L). All constants below are uniform over these words. Put P=max(p,q).

1. For every R>0, there is eta>0 such that b_(r+1)/b_r >= R whenever 1<=r<=eta n. In particular these consecutive coefficient ratios tend uniformly to infinity in the range r=o(n).
2. If D(L)=C L^alpha, 1/2<=alpha<1, then explicit positive constants gamma,epsilon give b_(r+1)/b_r >= gamma (n/r)^(1-alpha) for 1<=r<=epsilon n. This includes the square-root discrepancy condition of A37's asymptotic work, and extends the bounded-discrepancy splitting theorem in [homogeneous-integer-tail-agent73.md](homogeneous-integer-tail-agent73.md).
3. There exists an integer L_*>=2, depending only on theta and D, such that for every sufficiently long word in this class, F_w is a nonnegative **integer** sum of degree n+1 products of linear shifts t+s, 0<=s<=P+L_*. There is no scaling of F_w. Thus every such uniform family, including nonuniform periodic orientations and all fixed sublinear-power discrepancy profiles, has an eventual unscaled cap within a fixed additive constant of the conjectural P. The result uses A37's all-ribbon real-cone theorem at P. It does NOT prove the exact cap P for nonhomogeneous words.

The constants are conservative; no practical numerical threshold is asserted. For homogeneous row steps, the stronger eventual exact-width theorem is in the preceding note.

## 1. Conditional threshold concentration

Use the greedy-record formula of the preceding note (the independent rank recurrence is due to A65/A95). A mask of r records includes the first vertex and r-1 selected steps. Its probability is an integral over thresholds x_1,...,x_r in (0,1), with the adjacent strict inequalities prescribed by the selected signs. Write L_i for the lengths of its nonrecord segments; sum L_i=n-r+1. If a_i,b_i are their plus and minus counts, the density is the product of x_i^a_i (1-x_i)^b_i. These integrals partition the record probabilities, so their sums are b_r/(n+1)!.

Put mu=min(theta,1-theta), v=theta(1-theta), B(L)=D(L)/sqrt(L) for L>=1 and B(0)=0. Define
[
V(n,r)=\max_{L_i\ge0,\ \sum L_i\le n}\sum_{i=1}^r B(L_i)^2
]
over integer lengths. For a fixed mask write T_i=sqrt(L_i)|x_i-theta| and S=sum T_i^2. The log-density f_i(x)=a_i log x+b_i log(1-x) satisfies f_i''<=-L_i and |f_i'(theta)|<=D(L_i)/v. The common contraction x_i'=(x_i+theta)/2 preserves every strict comparison and has Jacobian 2^-r. Strong concavity (the tangent inequality at theta followed by the midpoint inequality) gives
[
f_i(x_i')-f_i(x_i)\ge 3T_i^2/8-B(L_i)T_i/(2v)
\ge T_i^2/4-B(L_i)^2/(2v^2).
]
For L_i=0 the log-density is zero and the inequality holds. Integration over the contraction image, a subset of the original domain, and Jensen's inequality give
[
\mathbb E S\le4r\log 2+(2/v^2)\sum B(L_i)^2
\le C_1(r+V),\qquad C_1=4+2/v^2.
]
This bound is conditional on *any* mask; no lower bound on its probability is needed.

## 2. Weighted record insertion

Choose L_0>=1 such that D(L)<=mu L/2 for L>=L_0. Let
[
a_* = \min(1/[4(1+L_0)],\mu^2/[32C_1]),\quad
\delta=\mu/4,\quad c_0=\mu\delta^2/16,\quad
\gamma_* = c_0/[16\sqrt{3(1+2C_1)}].
]
Assume (r+V)/n<=a_*. By Markov, the event S<=2C_1(r+V) has conditional probability at least 1/2. On this event call a segment good if L>=L_0 and its threshold x lies in [mu/2,1-mu/2]. Short segments have total length <=L_0 r; exterior thresholds have total length <=4S/mu^2. Thus good segments have total length at least n-r+1-L_0 r-8C_1(r+V)/mu^2>=n/2.

A good segment contains at least mu L/2 steps of either sign. Select a step whose sign is opposite the next record sign, or plus when there is no next record. Insert a new threshold y on the appropriate side of x and keep x as the left threshold. The next old record comparison is preserved (for example y<x<x_next when the inserted sign is minus and next old sign plus). The preceding comparison is unchanged.

For the suffix of length l<=L following the inserted step, its log-density f has |f'(x)|<=(D(L)+L|x-theta|)/delta^2 by monotonicity of D, and |f''|<=L/delta^2 on [delta,1-delta]. Restrict y to the interval of length
[
h=\delta^2/[\sqrt L(1+T+B(L))]
]
on the required side of x. This interval lies in [delta,1-delta]. Taylor's inequality gives f(y)-f(x)>=-2: the linear error is at most 1, and the quadratic error at most 1/2. The removed nonrecord factor was at most one. Integrating over y therefore gives at least h/8 times the old integrand. This integration is a subset of the new mask's domain.

Weight each such insertion by its parent segment length L. At a fixed old configuration the outgoing weighted contribution from good segments is at least
[
c_0\sum_{\rm good}\frac{L^{3/2}}{1+T+B(L)}.
]
Hölder gives sum L <= (sum L^(3/2)/d)^(2/3)(sum d^2)^(1/3) with d=1+T+B(L). Here sum d^2 <=3(r+S+V)<=3(1+2C_1)(r+V). The weighted outgoing integral is therefore at least
[
\frac12\frac{c_0(n/2)^{3/2}}{\sqrt{3(1+2C_1)(r+V)}}
]
times the old mask probability. Conversely, for a new mask, deleting each of its r noninitial records merges adjacent segment lengths l_i,l_(i+1) into l_i+l_(i+1)+1; the sum of all possible parent-length weights is <=2(n-r)+r<=2n. Summing the weighted integrals over masks proves the master estimate
[
\boxed{\frac{b_{r+1}}{b_r}\ge\gamma_*\sqrt{n/(r+V(n,r))}\quad\text{if }r+V(n,r)\le a_*n.}
]

For each sigma>0, choose L_sigma such that D(L)<=sigma L for L>=L_sigma, and let M_sigma=max({0} union {B(L)^2:1<=L<L_sigma}). Then V(n,r)<=sigma^2 n+M_sigma r. Given R, choose sigma small enough that sigma^2<=min(a_*/2,gamma_*^2/(2R^2)), and then eta>0 so (1+M_sigma)eta<=the same minimum. This proves result 1, with no power-law hypothesis. If D(L)=C L^alpha, beta=2alpha-1, concavity gives V<=C^2 r^(1-beta)n^beta (for beta=0 count the nonempty segments). Consequently result 2 holds with gamma=gamma_*/sqrt(1+C^2) and epsilon=min(1,(a_*/(1+C^2))^(1/(1-beta))). The square-root-plus-one convention can be absorbed in C sqrt(2).

## 3. Uniform coefficient mass and dilation of the real cone

The sublinear discrepancy forces a uniform bound H on all monotone sign-run lengths: a run of L steps has discrepancy at least mu L. Choose H>=1 such that D(L)<mu L for all L>H.

For every r in [1,n+1] there is a record mask with r-1 selected steps whose selected sign word has no run longer than H. If r-1 is no larger than the number of original runs, choose one from each of the first r-1 runs. Otherwise choose one from every run, then add arbitrary steps until the desired size. In both cases the stated bound holds. The directed path of threshold comparisons has longest directed path length <=H. Give each threshold a level equal to the longest directed path ending at its vertex (0 through H). Each directed comparison strictly increases level. Partition [1/4,3/4] into H+1 ascending intervals of equal length and restrict each threshold to its level interval. Apart from boundaries this box lies in the mask domain. Every nonrecord factor is >=1/4. Hence, with K_0=max(4,2(H+1)),
[
b_r\ge(n+1)!4^{-(n-r+1)}[2(H+1)]^{-r}
\ge (n+1)!K_0^{-(n+1)}.
]
This estimate is deliberately crude but uniform in r, including the leading coefficient.

By [A37's all-ribbon real-cone theorem](all-ribbon-real-cone-agent37.md), G_w(t)=sum f_i(P)t^i(t+P)^(n-i) with f_i(P)>=0. For integer A=P+L, L>=2, expand t+P=(P/A)(t+A)+(L/A)t. If g_j=[t^j]G_w=b_(j+1), the new endpoint coefficients satisfy
[
f_j(A)=(P/A)^{n-j}\sum_{i\le j}f_i(P){n-i\choose j-i}(L/A)^{j-i}
\ge L^j g_j/A^n.
]
The inequality follows because 0<L/A<1 and g_j=P^(n-j) sum f_i(P)binom(n-i,j-i). For fixed L and sufficiently large n, A<=n since min(p,q)>=mu n-D(n)>=mu n/2. Also A>=n/2. Using n!>=(n/e)^n gives
[
f_j(A)\ge e^{-K n}L^j,\qquad K=1+2\log K_0.
]

## 4. Exact integral lift with fixed additive cap

Here are quantitative choices completing the proof without a scaling or real-to-integer inference. Put c=e^-K/4, U=2/c and R=8(U+1). Apply result 1 to choose eta in (0,1/2] giving g_(i+1)/g_i>=R when i+1<=eta n. Fix an integer L_*>=2 with log L_*>=4K/eta, and set A=P+L_*. For n large put J=ceil(2Kn/log L_*); then J<=eta n and every f_j(A) for j>=J is at least exp(Kn).

Use the adaptive radix constructor from [homogeneous-integer-tail-agent73.md](homogeneous-integer-tail-agent73.md), with these constants. At stage i<J, match the residual coefficient r_i of t^i by an integer sum of t^i(t+b)^s(t+1)^(k-s), k=n-i, where b=min(A,floor(r_i^(1/k))). Inductively g_i/2<=r_i<=g_i: under this bound r_i>=g_0/2>=A^n exp(-Kn)/2, hence b>=cA>=2 for large n, k/b<=U. Write r_i=q b^k+sum_(s=0)^(k-1)d_s b^s, 0<=d_s<b. The normalized added polynomial after removing t^i is coefficientwise <=
[
S(t)=\exp(Ut)(1+t)/(1-t).
]
Indeed, its constant-term-weighted deficit k-s has tail probability at most b^(1-l) for l>=1 by summing the radix digits. Thus the deficit factor (1+t)^(k-s) is bounded in expectation by (1+t)/(1-t/(b-1)), while (1+t/b)^s<=exp(Ut). The total previous contribution to g_i is <=g_i(S(1/R)-1)<g_i/2, proving the induction. (Use exp(1/8)<=8/7 and (1+1/8)/(1-1/8)=9/7.)

Every added word has nonnegative real endpoint coefficients summing to one. The q term, if b=A, is concentrated at index i and costs nothing at indices j>=J. Otherwise q<exp(U). The other digit multiplicities sum to <=A n. So the subtraction costs at most J(exp(U)+A n) in each high endpoint coordinate, leaving at least exp(Kn)-J(exp(U)+An)>n(A-1) for sufficiently large n. The residual is integral and divisible by t^J. In degree n-J its endpoint coordinates are precisely the surviving high coordinates. Apply A61's signed-carry conductor (as proved/used in the preceding note) to give a nonnegative integer sum of cap-A words: the reserve degree times (A-1) is more than sufficient. Reinsert t^J, the radix words, and the initial t. No coefficient has been scaled and no fractional word is retained.

This proves result 3. The cap excess L_* is independent of n, but can be enormous, and the required n is correspondingly large. It does not resolve the exact P conjecture. The independent all-ribbon real-cone theorem is a required input, rather than a new proof of that theorem.

## Regression scope

`sims/SublinearProfileCarry73.py` checks the mask selection, uniform integer coefficient lower bound, and endpoint dilation inequality on exhaustive short orientations and longer nonuniform examples. It also checks the master ratio where its conservative constants are nonvacuous and the existing constructor on small nonuniform examples. Finite tests are diagnostics, not the proof of the unbounded theorem. In particular, failures of the finite constructor are not nonmembership certificates.
