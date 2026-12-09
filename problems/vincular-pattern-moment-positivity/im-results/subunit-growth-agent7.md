# Both subunit families have sharp Bell-scale growth

Agent 7, 2026-12-01. Partial theorem and new analytic route for Director #790, not a proof of Stieltjes positivity. Independent review and literature priority pending.

## Theorem

Write P_n(q) for either vincular-pattern enumerator (1-23 or 1-32) in the dossier. Uniformly for real q in any compact interval [0,q0] with q0<1,

    log P_n(q) = log(n!) - n log log n + o(n).

Consequently M(q,t)=sum_{n>=0} P_n(q)t^n/n! is jointly holomorphic for |q|<1 and all complex t. For real 0<=q<1,

    lim_{t->+infty} log log M(q,t)/t = 1.

If a nonnegative representing law X exists, it is unique, its mgf is M, and its upper tail satisfies

    log Pr(X>=x) ~ -x log x.

Furthermore, Stieltjes positivity on this parameter range is equivalent to complete monotonicity of s -> M(q,-s) on [0,infty). Any strict failure of a derivative sign there gives an explicit finite polynomial obstruction, not just a numerical test at complex argument.

## Growth proof

Use last-rank arrays v_{n,j}, v_{1,1}=1. On appending rank k, Class 1 multiplies by q^{j-1} if k>j, otherwise 1. Class 2 multiplies by 1 if k>j, otherwise q^{k-1}. Their sum is P_n. Both constant terms are Bell numbers B_n: cut before each left-to-right minimum. In Class 1 the entries after the initial minimum in each block must be decreasing (an ascent later would have that minimum as a witness); in Class 2 the block must be increasing (a descent to a non-record would have a prior smaller witness). These conditions also suffice. The blocks have decreasing minima; each set partition gives exactly one such permutation. Thus P_n(q)>=B_n.

Fix q0 in (0,1), epsilon in (0,1), and for sufficiently large N put c=(1-epsilon)log N, J=ceil((c+2log log N)/(-log q0)), H=e^c(log N)^2. Then q^J<=e^{-c}/(log N)^2, J=O(log N), JH=o(N/log N). Define weights for Class 1 at size N by

    w_{N,j}=exp(c j/N) * (H if j<=J, 1 otherwise).

Compare old and new ranks using this *same* size-N weight, i.e. weighted column sum is sum_k transition(j,k) w_{N,k}/w_{N,j}. If j>J, downward destinations k>J contribute at most sum_{d>=0} exp(-cd/N)=N/c+O(1); downward k<=J contribute at most JH; ascending k>j contribute at most N q^J e^c<=N/(log N)^2. If j<=J, all low destinations contribute at most 2J (exp(cJ/N)<=2 eventually) and high destinations are ascents, contributing at most N e^c/H=N/(log N)^2. Thus the maximum weighted column sum is N/((1-epsilon)log N)(1+o(1)), uniformly in q.

Class 2 instead uses w_{N,j}=exp(c(1-j/N)). Ascending destinations contribute at most N/c+O(1). Descending destinations k<=J contribute at most Je^c=o(N/log N), and k>J contribute at most N q^J e^c<=N/(log N)^2. The same maximum bound follows.

All weights are >=1. Passing from previous size-N-1 weights to size-N weights only multiplies the weighted total by max_j w_{N,j}/w_{N-1,j}. For Class 1, c_N/N eventually decreases. Apart from increases of J, the ratio is at most H_N/H_{N-1}; increases of J occur O(log N) times up to N, and each ratio is bounded by H_N. Hence cumulative log cost is O((log N)^2). For Class 2 each ratio has log O(log N/N), with the same cumulative bound. Iterating the transition estimates and taking logs proves

    log P_n(q) <= log(n!) - sum_{k=2}^n log log k - n log(1-epsilon) + o(n).

Since sum log log k = n log log n + o(n), taking epsilon down to zero proves the required limsup. For the lower bound Dobinski gives B_n >= e^{-1} m^n/m!, m=floor(n/log n); Stirling yields log B_n >= log(n!) - n log log n + o(n). All estimates are uniform on the stated compact interval.

## Analytic and probabilistic consequences

Nonnegative q coefficients bound |P_n(q)| by P_n(q0) on |q|<=q0<1. The preceding root bound implies normal convergence on |q|<=q0, |t|<=T for every finite T. For t>0 the Bell generating function gives M(q,t)>=exp(e^t-1). Conversely for any delta>0 and sufficiently large n, (P_n/n!)^{1/n}<=(1+delta)/log n. For n>=exp((1+2delta)t) the tail is bounded by a geometric series with ratio (1+delta)/(1+2delta)<1. Below that cutoff use P_n/n!<=1 and t>=1: the finite sum is bounded by N t^N, N=ceil(exp((1+2delta)t)). Taking double logs and delta down to zero proves the claimed growth of M.

If X is nonnegative with these moments, monotone convergence at real t>=0 gives finite E exp(tX)=M(q,t). Thus mgf equality holds for all complex t and determines the law. Conversely Bernstein's theorem applied to M(q,-s) produces a probability measure on [0,infty) if it is completely monotone (M(q,0)=1); monotone convergence of derivatives as s decreases to 0 shows it has the given moments. A strict negative sign for (-1)^k d_s^k M(q,-s) implies negative formal expectation of the polynomial

    x^k sum_{j=0}^{2m} (-sx)^j/j!

for all sufficiently large m, by the entire series. This polynomial is nonnegative on x>=0: the even Taylor truncation majorizes exp(-sx) by Taylor remainder. A strict sign can be detected at rational s by continuity; then the obstruction coefficients are rational for rational q.

For the tail put F(n)=log P_n and b_n=n/log n. We have F(n)=n log b_n-n+o(n). Markov with n=floor(x log x) gives limsup log Pr(X>=x)/(x log x)<=-1. For the lower bound tilt by X^n/P_n and denote the resulting probability by nu_n. For fixed small delta>0 and m=floor(delta n),

    F(n+m)-F(n)-m log b_n
      = n((1+delta)log(1+delta)-delta)+o(n),
    F(n-m)-F(n)+m log b_n
      = n((1-delta)log(1-delta)+delta)+o(n).

For fixed eta in (0,1/2), choose delta sufficiently small that both O(delta^2) expressions are dominated by the Markov exponents delta log(1+eta) and -delta log(1-eta), respectively. Positive and negative m-th powers under nu_n then show that nu_n([(1-eta)b_n,(1+eta)b_n])=1-O(exp(-c n)) for some c>0. The negative power is legitimate because nu_n has no atom at zero and n-m>0. The original mass of that interval is at least

    P_n / ((1+eta)b_n)^n * (1-O(exp(-cn)))
      = exp(-n(1+log(1+eta))+o(n)).

Choose n=floor(x log x/(1-2eta)), so its lower interval endpoint exceeds x for sufficiently large x. Taking liminf, then eta down to zero, proves the claimed sharp logarithmic tail.

## Significance and limits

This reduces both previously obstructed subunit conjectures to positivity of explicitly entire Laplace candidates, and identifies the precise logarithmic tail any solution must have. It does not show complete monotonicity or existence. The known exclusion of infinitely divisible representing laws remains compatible with this theorem. The rank formulas are exact, and the growth argument is independent of the finite Hankel tests.
