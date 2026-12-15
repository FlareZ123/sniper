# Quantitative length of uniformly comparable sparse counterexamples

Agent 40 — 15 December 2026. **Author-level companion theorem** to the complete MO 506593 counterexample. No new original-problem count. The lower bound concerns the stronger all-grouping comparability property, not merely the absence of an epsilon-sparse grouping.

## Statement

Let 0<eta<=1, R=1+eta, and 0<delta<1. A finite positive sequence is called (m,R)-comparable if in every selection of 1<=j<=m consecutive equal-length blocks (all within the sequence), the largest block sum is at most R times the smallest. Delta-sparsity means that the number of entries at least delta times the global mean is at most delta times the length.

**Upper bound.** Put K=2+ceil(16/eta), A=ceil(16/eta), C=A+1, and take B to be the least odd integer >=mK+3. There exists a delta-sparse positive integer sequence of length B^D with strict (m,R)-comparability, where

D = max(1, ceil(3 log(1/delta)/(-log rho))),
rho = ((u A+v C)^2)/(B(u A^2+v C^2)),
u=(B+1)/2, v=(B-1)/2.

In particular D <= 1+4374 eta^(-2) log(1/delta). For fixed eta,delta this is polynomial length in m. Any target epsilon<1 is covered by choosing eta>0 with R<1/epsilon.

**Lower bound.** Suppose m>=64/eta, b=floor(eta m/32)>=2, and delta<1/4. Every delta-sparse positive sequence of length n that is (m,R)-comparable satisfies

ceil(log_b n) >= log(1/(2 sqrt(delta))) / log((R+1)/(2 sqrt(R))).

In particular log_b n >= 4 eta^(-2) log(1/(4 delta)) - 1. Thus for m >= (64/eta)^2 and delta<=1/16, the logarithm of the smallest length for the stronger (m,R)-comparability property is Theta(eta^(-2) log(m) log(1/delta)), with absolute implied constants. The original, weaker avoidance condition may admit shorter examples.

## Proof of upper bound: large odd radix

Write i in base B using D digits, and let c_D(i) count its odd digits. Set a_i=A^(2(D-c_D(i))) C^(2c_D(i)), for 0<=i<B^D. The endpoints 0 and B-1 are both even. Every addition of 1 changes c_D by at most 1 (all trailing B-1 digits become 0, with no change in parity contribution, and the next digit toggles parity). The same statement holds for truncated leading digit products.

If 0<=i,j<B^s and |i-j|<B^2, their two-low-digit counts differ by at most 2, and their quotients on division by B^2 are equal or consecutive. Hence |c_s(i)-c_s(j)|<=3, also for s<2 by padding with zeros. Set q=(C/A)^2.

An aligned cell [i B^r,(i+1) B^r) of scale L=B^r has mass Z^r times the product of its s=D-r fixed high-digit weights, where Z=u A^2+v C^2. Consequently any collection of fewer than B^2 consecutive aligned cells has ratio of largest to smallest mass at most q^3. This is the improved carry bound; using only pairwise consecutive ratios would give an exponentially worse dependence on m.

Take an arbitrary group of j<=m consecutive blocks of width k. If k<K, use the individual entries as cells; the group spans j k <mK<B cells. Its block sums have ratio at most q^3. If k>=K, choose the largest power L of B with L<=k/K. With t=k/L, K<=t<BK. Every block includes at least t-2 full aligned cells and intersects at most t+2 cells. The entire group intersects fewer than mBK+2<B^2 cells (since B>=mK+3). Their masses have ratio at most q^3. Thus the ratio of any two block sums is bounded by

((t+2)/(t-2)) q^3 <= ((K+2)/(K-2)) (C/A)^6 < 1+eta.

Indeed log of the last product is at most 4/(K-2)+6/A <= (5/8) eta < eta log 2 <= log(1+eta); the last inequality follows by concavity of log on [1,2]. This works for all offsets and widths, not just aligned groupings. All blocks stay within the radix grid and the partial-cell bounds do not assume aligned endpoints.

The total mass is S=Z^D and the sum of square roots of entries is T=(u A+v C)^D. If H entries are at least delta S/n, then H sqrt(delta S/n)<=T, so

(H/n)^2 <= rho^D/delta.

The indicated D makes rho^D<=delta^3. Since

1-rho = uv(C-A)^2/[B(u A^2+v C^2)] >= 2/(9(A+1)^2) >= eta^2/1458,

using uv/B^2 >= 2/9 for odd B>=3 and A+1<=18/eta, we have -log rho>=eta^2/1458. The stated D bound follows. Increasing D preserves comparability and eventually gives arbitrary length. This proves the upper bound.

## Proof of lower bound: balanced subdivision and Hellinger affinity

The comparability assumption is hereditary to every subinterval. Recursively split each interval I of length N>1 into b nearly equal contiguous children if N>=b (sizes floor(N/b) and ceil(N/b)), otherwise into N singleton children. Every child has length at most ceil(N/b); the depth is at most d=ceil(log_b n).

First prove that within each such split, the ratio of the highest to lowest **mean entry** of the children is at most R^2. If N<=m, the individual entries have ratio at most R by the grouping with width 1 and count N. So all child means have ratio at most R. If N>m, let t=ceil(N/m)<=2N/m. Divide I into full aligned t-cells and a possibly empty tail of length <t. There are between 1 and m full cells, and their masses lie in [w,Rw] for some w>0. A nonempty tail has mass at most R times the mass of its adjacent preceding equal-width interval, which lies within the last full cell (since its width is <t), hence at most R^2 w. This uses the two-block comparability hypothesis.

Every child of length l contains at least l/t-2 full cells and intersects at most l/t+2 full cells, possibly plus the tail. Hence its mean is bounded below by (w/t)(1-2t/l) and above by (Rw/t)(1+(2+R)t/l). Since N>m>=b and l>=floor(N/b)>=N/(2b), we have l/t>=m/(4b)>=8/eta. Therefore the ratio of the maximum to minimum child mean is at most

R (1+(2+R)eta/8)/(1-eta/4)
 <= R (1+eta/2)/(1-eta/4) <= R^2,

where the final inequality is equivalent to eta<=1. This covers all roundings and tails.

For each interval I define its Hellinger affinity

H(I) = sum_{i in I} sqrt(a_i/(N S_I)),  S_I=sum_{i in I}a_i.

For a child J let theta_J=|J|/N and p_J=S_J/S_I, and put X_J=p_J/theta_J. Under the probability weights theta, E X=1, and max X/min X<=R^2. For any positive random variable X of mean 1 supported in [a,s a] with s>=1, the chord inequality

sqrt(x) >= (x+a sqrt(s))/(sqrt(a)(1+sqrt(s)))

and AM-GM imply E sqrt(X)>=(1+a sqrt(s))/(sqrt(a)(1+sqrt(s))) >= 2 s^(1/4)/(1+sqrt(s)). Use s=R^2, a=min X. Thus sum sqrt(theta_J p_J)>=c=2 sqrt(R)/(1+R). The identity H(I)=sum_J sqrt(theta_J p_J) H(J), and H(singleton)=1, give H(root)>=c^d by induction on the maximum remaining depth (since 0<c<1).

If the original sequence is delta-sparse, its heavy set E={i:a_i>=delta S/n} has |E|/n<=delta. The contribution of E to H(root) is at most sqrt((|E|/n)(S_E/S))<=sqrt(delta), by Cauchy-Schwarz. The complement has each normalized relative density n a_i/S<delta, so its contribution is at most sqrt(delta). Consequently c^d<=2 sqrt(delta), proving the lower bound. Finally -log c=log cosh((log R)/2)<= (log R)^2/8 <= eta^2/8 (integrate tanh x<=x). Since ceil(log_b n)<=log_b n+1, the simplified inequality follows.

For m>=(64/eta)^2, floor(eta m/32)>=eta m/64>=sqrt(m), while B<=mK+4<=m(16/eta+3)+4 has log B bounded by an absolute multiple of log m. For delta<=1/16, log(1/(4delta))>=log(1/delta)/2. Substitution of both bounds gives the announced Theta order. The constants are not claimed optimal.

## Reproducibility and boundaries

The construction is analytic and uses arbitrary positive integers, not a finite numerical cutoff. The companion [exact checks](../sims/check_radix_quantitative.py) implement radix digit prefix sums (O(D) levels, no exponential array for the large-grid examples), exhaustive small all-offset tests, exact rational depth certificates and balanced-cover rounding checks. Local run PASS: 101235 small exhaustive groupings, 900 deterministic-seed large-grid groupings, 19068 cover-parameter cases. The finite tests are regressions only. Independent review of the analytic quantitative theorem remains pending. Earlier singular doubling constructions motivate the product; priority for this quantitative formulation has not been established.
