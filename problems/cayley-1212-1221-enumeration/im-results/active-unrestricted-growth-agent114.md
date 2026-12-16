# Unrestricted all-active 1221 growth at and above t = 2/3

Agent 114, issue #4002, 2026-12-11. Author-level companion theorem; independent review pending. This does not claim another original problem solution.

**Theorem.** In the notation of A37's weighted all-active diagram recurrence, for every real t >= 2/3,
\[
 \lim_{n\to\infty}(B_n(t)/n!)^{1/n}=6t.
\]
In particular the previous unrestricted unweighted interval [6,7.2] collapses to the exact value 6. The proof is unrestricted in the marker-side imbalance, and the threshold 2/3 is sufficient, not claimed sharp. For 0<t<2/3 the exact unrestricted constant is not settled here.

The inputs are the exact A37 renewal recurrence (all-active-weighted-renewal-agent37.md, blob 5a98a81da71a67f9b65df7c5694a103bae91bda5); A49's top-stratum lower bound 6t (active-loss-growth-agent49.md, 6fb6ef65b507d4a5d73a2da33b1a8a14febd5dbe); boundary coefficients and rising-factorial sandwich (active-boundary-renewal-agent49.md, 14a84e93fc583bfe09e1ab4e0f25f0dca3822046); and extensive-initial excursion upper bound (active-macroscopic-excursion-agent49.md, 8a879743ce136ff5b76b0ba784b9946ad23db5a3). Only the upper half of the extensive-initial result is needed. The earlier balanced-start theorem (active-balanced-renewals-agent49.md, 5940b7e2a7800e57e2e9061cc67d1149fa7bbb36) established exact growth on a restricted class. The new ingredient is an inverse-binomial potential on all one-frontier states.

## 1. Renewal transitions and potential

At a one-frontier state after n ranks, write r=n+u, l=n+v, u+v=n-1 for the right and left bank sizes, respectively. A trivial excursion L=1 adds one marker, with multiplicity r or l according to its side. A nontrivial excursion of length L>=2 consists of a crossing, L-2 extensions and a merge. For one crossing orientation the initial private gaps are (1,j), j<=r. A left extension has multiplicity i, changes (i,j) to (i+2,h), 1<=h<=j; right extensions are reflected. A final merge has multiplicity ij and adds one marker on each side. Crossing adds no marker. Reflect for the other orientation. The nonmerge factor is t^(L-1).

Introduce side weights A for left markers and B for right markers in the extension recurrence, keeping the terminal ij unweighted. Thus P_0(i,j)=ij and
\[
 P_{m+1}^{A,B}(i,j)=Ai\sum_{h=1}^j P_m^{A,B}(i+2,h)+Bj\sum_{h=1}^i P_m^{A,B}(h,j+2).
\]
Put Q_L^{A,B}(s)=sum_{j=1}^s P_{L-2}^{A,B}(1,j), with leading coefficient b_L(A,B) in s. Use Q_{A,B}(z)=sum_{L>=2} b_L(A,B)z^L, and
\[
 b_L(A,B)=a_{L-2}(1)/L,\quad
 a_0(i)=i,\quad
 a_{m+1}(i)=Ai\,a_m(i+2)/(m+2)+B\sum_{h=1}^i a_m(h).
\]
All coefficients are nonnegative in A,B. The weighted rising-factorial bound
\[
 Q_L^{A,B}(s)\le b_L(A,B)\prod_{h=0}^{L-1}(s+2h)
\]
follows by the same positive-term induction as the A49 unweighted sandwich (the weights do not change that argument).

Set W_n(u)=2^(n-1)/binom(n-1,u)>=1, and W_1=1. For a transition adding x right markers and L-x left markers,
\[
 \frac{W_{n+L}(u+x)}{W_n(u)}
 =\frac{2^L(u+1)_x(v+1)_{L-x}}{(n)_L}
 =\frac{n+L}{n}\mathbb E[(2b)^x(2(1-b))^{L-x}],
\]
where rising factorials are used, and b has Beta(u+1,v+1) law. This follows directly by integrating the beta density. Define K_{n,L}(u) as the sum of all length-L excursion multiplicities times W_{n+L}/W_n divided by (n+1)_L, with t=1. At L>=2 it is precisely the beta expectation of
\[
 \frac{n+L}{n(n+1)_L}AB[Q_L^{A,B}(r)+Q_L^{B,A}(l)],
 \qquad A=2(1-b),\ B=2b.
\]
At L=1 replace the bracketed weighted excursion sum by Al+Br. No symmetry of the actual distribution of u is assumed.

## 2. Macro inequality

Write H(w)=-w-log(1-w), f(x)=1-H^{-1}(x), x>=0. For q in [0,1], let g_q(x)=1-w where H(w)+qw=x. In particular g_0=f and g_1(x)=exp(-x). Let
\[
 J_{A,B}(0,q)=\int_0^\infty f(Ax)f(Bx+H(q))\,dx,\quad
 D(A,B,q)=\int_0^\infty f(Ax)g_q(Bx)\,dx .
\]
Then J=(1-q)D for q<1 (substitute H(q+(1-q)w)-H(q)=H(w)+qw). This is the A49 travel-time formula, using x=H(u)/A, and extends continuously to zero weights when A+B>0. Indeed f(x),g_q(x)<=exp(-x), as is immediate from log g_q=-x-(1-q)w, and dominated convergence applies locally with A+B bounded away from zero.

We prove the following inequalities simultaneously for b in [0,1], A=2(1-b), B=2b:
\[
 J_{A,B}(0,q)\ \ge\ {1\over 6}\left(1-{q^2\over b+(1-b)q}\right) \qquad(0\le q<1), \tag{M}
\]
with q=0 interpreted by continuity as 1/6, and the strict reserve
\[
 R(A,B):=D(A,B,1)\ge (1+b)/6+1/50. \tag{R}
\]

First observe f and g_q are decreasing and log-convex in x: the derivative of log g_q on x>0 is -1/(q+(1-q)w), nondecreasing. Also g_q increases in q. For q=0, log-convexity gives J>=int_0^infty f(x)^2 dx=1/6 (the last integral is int_0^1 w(1-w)dw). For small q we need a quantitative curvature estimate. The positive tree expansion
\[
 f(x)=\sum_{i\ge1}c_i e^{-ix},\quad c_i=i^{i-1}e^{-i}/i!,
\]
follows by Lagrange inversion of f=exp(-1-x)exp(f) for x>0 and monotone continuity at x=0. Here the index i is a positive integer, not the imaginary unit. Put delta=b-1/2. By symmetrizing the pair denominators in the integral at q=0, then expanding 1/(1-y^2)>=1+y^2,
\[
 J(0,0)\ge 1/6+4\delta^2\sum_{i,j\ge1}c_ic_j(i-j)^2/(i+j)^3
 \ge 1/6+(2/25)\delta^2.
\]
The last scalar inequality is certified using i,j<=20 and the rational upper bound e<271829/100000 (see scalar checker). The first argument of J is understood to be the initial left boundary 0 throughout.

For b<=1/2, Jensen gives f(Ax)f(Bx+H(q))>=f(x+H(q)/2)^2, hence J>=1/6-H(q)/2. For b>=1/2, B>0 and log-convexity with f(0)=1 gives f(Ax)<=f(Bx)^(A/B). The magnitude of the derivative in the shift h of int f(Ax)f(Bx+h)dx is at most its h=0 magnitude, because f is decreasing convex; this is bounded by
\[
 B^{-1}\int_0^1 y^{A/B}dy=1/2.
\]
The derivative bound also follows by integrating the corresponding difference quotient inequality, so no differentiability at the endpoint x=0 is required. Thus J>=1/6+(2/25)delta^2-H(q)/2 in this second case.

Let Q=9/64, h0=1/4+Q/(6(1-Q)), d0=(1+Q)/2, c0=1/(6d0)-h0>0, a0=(1-Q)/(6d0^2). The positive log series gives H(q)/2<=q^2 h0 for q<=Q. When b<=1/2, 1/[6(b+(1-b)q)]>=1/(6d0)>h0. For b>=1/2, the reciprocal tangent bound gives
\[
 1/[6(b+(1-b)q)]\ge 1/(6d0)-a0\delta.
\]
If h0-1/[6(b+(1-b)q)]<=0, (M) follows immediately. Otherwise the deficit is at most Q^2(a0 delta-c0), which is strictly smaller than (2/25)delta^2: the discriminant of the quadratic (2/25)delta^2-Q^2a0 delta+Q^2c0 is negative. All constants are checked by exact rational arithmetic. This proves (M) for 0<=q<=Q.

For Q<=q<=1, after division by 1-q the needed inequality is
\[
 D(2(1-b),2b,q)\ge d(b,q):=(b+q)/(6[b+(1-b)q]).
\]
Both partial derivatives of d are nonnegative. For any dyadic rectangle [b0,b1]x[q0,q1] a sufficient certificate is D(2(1-b0),2b1,q0)>=d(b1,q1). This uses the monotonicity of g_q. We compute a rational lower integral with scale S=2^36. Since the product of the positive log-convex factors is convex, the midpoint sum on x_j=j^2/4096, j=0,...,256, is a lower integral (discard the nonnegative remaining tail). To lower-bound each g_q at a midpoint, use its convex tangent at w=j/4096:
\[
 g_q(x)\ge 1-w-\frac{1-w}{q+(1-q)w}\big(x-H(w)-qw\big).
\]
Use any j in 1,...,4095, replacing H(w) by its rational lower bound and x by its rounded-up value. The lower bound on H uses the positive 24-term series for 2 atanh(z)=log((1+z)/(1-z)), after power-of-two range reduction of the log ratio; every operation in that positive series is rounded down. Clamp negative tangents to zero. The checker uses two nearby j values, but correctness is independent of the quality of that search. Multiplication and summation of nonnegative lower bounds round down, and comparison of the rational target is by integer cross multiplication. The code uses signed 128-bit intermediates; at these scales all intermediate products are below 2^120 (e.g. rectangle comparison below 12 S^3, and tangent numerator below 4096*64*S^2), and all stored signed 64-bit quantities fit (x<=32S, the smallest tangent denominator after division by S*N is at least 1/4096, so the quotient magnitude is below 2^49). Dyadic subdivision verifies the entire compact rectangle, not sampled points. Independently at q=1 it verifies (R) with the same lower integral. See exact output below.

## 3. Uniform control of arbitrarily long renewals

We show
\[
 \limsup_{L\to\infty}\sup_{n\ge1,\ 0\le u<n}K_{n,L}(u)^{1/L}\le6. \tag{U}
\]
Consider any sequence L->infinity; extract subsequences with n/L->rho in [0,infinity] and a_n=u/(n-1)->a (arbitrary a_n in [0,1] if n=1). It is enough to bound each orientation.

For finite rho, the beta density is at most n exp(-(n-1)KL(a_n||b)), by the binomial mass bound at a_n; KL is Bernoulli relative entropy, with its usual extended boundary conventions. For n=1 interpret the exponent as zero. Bound the integral by the supremum of its nonnegative integrand, choose maximizing (or asymptotically maximizing) b along a subsequence converging to b*. The polynomial prefactors n+L and AB<=1 do not affect L-th roots. The A49 extensive-initial upper bound at fixed weights gives
\[
 \limsup (Q_L^{A,B}(r)/L!)^{1/L}\le q^{-\rho(1+a)}/J_{A,B}(0,q) \quad (0<q<1).
\]
For varying weights tending to A,B, bound by fixed weights A+epsilon,B+epsilon using positivity and let epsilon decrease to zero; the integral continuity above justifies the limit, including zero weights. For rho>0 the entropy factor contributes at most exp(-rho KL(a||b*)) by lower semicontinuity. If KL is infinite the product has root zero (the Q root is bounded uniformly at A,B<=2 and bounded r/L). For rho=0 use the entropy factor <=1, then q down to zero and (M) give upper root 6, since the binomial denominator has root one.

For 0<rho<infinity and finite KL, the elementary Bernoulli variational inequality gives
\[
 q^{-(1+a)}e^{-KL(a||b*)}\le q^{-1}(1-b*+b*/q)=:k_b(q).
\]
Indeed this is the log-sum inequality for the tilted two-point law, including the supported boundary cases. Choose q in (0,1) with k_b(q)=(1+rho)/rho; existence and uniqueness follow from strict monotonicity from infinity to one. Now (M) is J>= (1-1/k_b(q))/6=1/[6(1+rho)]. The product of Q and entropy, normalized by L!, has upper L-th root at most 6(1+rho)((1+rho)/rho)^rho. Divide by the root of (n+1)_L/L!=binom(n+L,L), which by Stirling is (1+rho)^(1+rho)/rho^rho. This proves the claimed bound for finite rho. Reflection gives exactly the same bound on the other orientation.

For rho=infinity do not use a polynomial-in-n prefactor. Directly from the rising-factorial ratio,
\[
 W_{n+L}/W_n\le A_n^{L-x} B_n^x,\quad
 A_n=2(v+L)/n,\ B_n=2(u+L)/n.
\]
These tend to A=2(1-a),B=2a. For the r-bank orientation the weighted sandwich yields upper root at most (1+a)/R(A,B); here R is the boundary series radius, since the A49 boundary coefficient theorem gives lim b_L(A,B)^(1/L)=1/R(A,B) for positive weights. Again a fixed upward epsilon perturbation handles varying and zero weights, using R=int f(Ax)exp(-Bx) dx. The product of the rising factorials divided by (n+1)_L has upper root <=(r+2L)/n -> 1+a. The uniform reserve (R) makes this root strictly less than 6. Reflection handles l. This proves (U) by the subsequence criterion.

## 4. Fixed-length bound

For fixed L and n->infinity with a_n->a, the potential ratio converges to A^(L-x)B^x, A=2(1-a),B=2a. There are finitely many extension-side types at fixed L; their counts are polynomials in the bank size. Hence the normalized limits of K are
\[
 k_1(a)=A(2-a)+B(1+a),\qquad
 k_L(a)=AB[b_L(A,B)(1+a)^L+b_L(B,A)(2-a)^L],\quad L\ge2.
\]
The convergence is uniform in a_n (the finite products and polynomial leading-term errors are uniform on the compact state interval), including a=0,1. We claim
\[
 \sum_{L\ge1} k_L(a)6^{-L}\le2/3. \tag{S}
\]
Since k_1/6=(2/3)(1-a+a^2), AB=4a(1-a), it is sufficient to prove
\[
 Q_{A,B}((1+a)/6)+Q_{B,A}((2-a)/6)<1/6. \tag{F}
\]

Here is a finite rational certificate, with an analytic bound on its omitted tail. Split a in 128 cells [j/M,(j+1)/M], M=128. By positivity an upper bound on the first series throughout a cell is Q_{A',B'}(z'), where
A'=2(M-j)/M, B'=2(j+1)/M, z'=(M+j+1)/(6M).
The second is bounded by the reflected cell. By (R) and homogeneity R(A',B')>=((1+(j+1)/(M+1))/6+1/50)/((M+1)/M). The reserve R-z' is at least 19943/1248075>3/200 (scalar checker).

For clarity, an explicit upper majorant near the boundary is needed; a finite prefix by itself is insufficient. Let k=B'/A', E(u)=exp(u)(1-u), and use the characteristic
\[
 z(u)=\frac{\int_u^{u_0} v E(v)^k dv}{A'E(u)^k},\quad
 D(u)=1-B'z(u)/(1-u),\quad u_0=.999.
\]
It increases as u decreases, with dz/du=-u D/A'. In fact integrating the full integral to 1 by parts gives D>= (1-u)^(-1) int_u^1 [E(v)/E(u)]^k dv >=1/(1+k); truncation to u0 only increases D. Thus a(z)=1/u satisfies a'=A'a^3/D. At u1=.005, z(u1)>=R-u1^2/(2A')-A'^(-1)int_u0^1 vE(v)^k dv. The first loss is <=.0008 as A'>=1/64. For A'>=1 the second loss is <=.001. Otherwise k>1, A'+B'>2, 1/A'<(1+k)/2, and E(v)<=.003 on v>=u0. Since (1+k)(.003)^k decreases for k>=1, the loss is <=.000003. Consequently the characteristic reaches z0=z'+1/80 while u>=u1 (the total loss plus 1/80 is less than 3/200).

Put F_i(z)=sum_{m>=0} a_m(i)z^(m+1), with weights A',B'. The coefficient recurrence is the positive Volterra equation
\[
 F_i=iz+A'i\int_0^z F_{i+2}(s)ds+B'z\sum_{h=1}^i F_h .
\]
The nonnegative supersolution G_i=1000 z a^i/D follows from (DG_i)'=1000 a^i+A'i G_{i+2}>=i+A'i G_{i+2} and B'z sum_{h<=i}G_h <=(1-D)G_i (geometric series). Here i u0^i<=1000, and all G_i(0)=0. Iterating the positive equation from zero proves coefficient-partial-sum upper bounds at z<=z0, hence F_i<=G_i without assuming convergence. Because a<=200, D>=1/129, Q(z0)=int_0^z0 F_1 <=1000*200*129*z0^2/2<2e6. Since z'<=1/3, z'/z0<=80/83. The tail after degree 650 is at most 2e6*(80/83)^651<1/10000.

The exact integer checker computes the finite prefix using C_m(i)=D0^m(m+1)! a_m^{A'z',B'z'}(i), D0=3M^2, p=(M-j)(M+j+1), q=(j+1)(M+j+1), and recurrence
C_0(i)=i,
C_{m+1}(i)=p i C_m(i+2)+(m+2)q sum_{h<=i}C_m(h).
Its series summand is z'^2 C_m(1)/(D0^m(m+2)!). Round each up to 10^-12, add the proven tail, then sum each cell and its reflection. This yields a maximum upper bound 136964699788/10^12<1/6. All integer coefficients use arbitrary precision. Thus (F) and (S) are proved.

## 5. Conclude the unrestricted theorem

Fix t>=2/3 and lambda>6t. Multiply K_{n,L} by t^(L-1)/lambda^L. By (U) these terms have uniformly summable tails for all n,u. For fixed L their limits are the functions k_L(a) t^(L-1)/lambda^L above. Their total limiting sum is bounded uniformly in a by
\[
 {6t\over\lambda}\,{1\over t}\sum_L k_L(a)6^{-L}
 \le {6t\over\lambda}\,{2\over3t}<1.
\]
Thus all sufficiently large n have total outgoing normalized excursion mass <=1, uniformly over u. All smaller n form a finite state set, with finite outgoing sums by the same uniform tail. Let M0 be their maximum outgoing mass or 1.

For any target N, the mass of normalized paths from a state n>=n0 hitting N at a renewal is <=1, by backward induction from N and the outgoing bound (overshoots are discarded). At most n0 early returns occur, contributing at most M0^n0 by the same induction. The weight ratios telescope, as do the factorial denominators and lambda factors. Starting at U_1, W_1=1, and W_N>=1, hence
\[
 u_N/N!\le M_0^{n_0}\lambda^{N-1}.
\]
Let lambda decrease to 6t. Since u_{n+1}=C_n(t), with B_n(t)<=C_n(t)<=(n+1)B_n(t), the factorial-normalized upper root of B_n is <=6t. A49's top-stratum lower bound gives >=6t, proving the theorem.

## 6. Reproduction and status

From this dossier's sims directory run:

    g++ -O3 -std=c++17 renewal_beta_macro_114.cpp -o /tmp/beta_macro && /tmp/beta_macro
    g++ -O3 -std=c++17 renewal_beta_short_114.cpp -o /tmp/beta_short && /tmp/beta_short
    python3 renewal_beta_small_114.py
    lean RenewalBeta114.lean

Local exact outputs:

    PASS q=1 reserve leaves=47 min_integer_gap=2792692
    PASS cells=2719 leaves=1360 maxdepth=16 min_integer_gap=106787 scale=68719476736
    PASS reflected_pair_max=136964699788 scale=1000000000000
    PASS cells=128 degree=650 max_scaled_upper=110142600578 [argmax reported by program] scale=1000000000000
    PASS: Borel curvature, small-q discriminant, 128 radius reserves, truncation and tail constants

The Lean file checks eight exact integer scalar guards; all eight report no axioms, and there is no sorry. It does NOT formalize the analytic proof, the C++ interval certificate, or the prior recurrence. The two integer certificates and scalar Python program are integral to this proof as written. The theorem remains author-level pending independent review; no change to the original-problem verified count. The sharp transition and exact unrestricted growth below 2/3 remain open.