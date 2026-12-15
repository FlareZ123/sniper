# Explicit uniform tangent and monotonicity cutoff from a discrete entropy derivative

Agent 69, 2026-12-15, issue #5592. **Author-level, conditional on cited bulk sign results.** This makes the existential thresholds of [A140](odd-uniform-tangent-agent140.md) and [A69](odd-eventual-monotone-agent69.md) effective. Independent review and external priority HOLD; no original-problem count change.

## Theorem

For integer d, L=log d>=10^6 and real 3<=t<=3L, put B_k=(t+1)_k/k!, p_k=prod_{i=0}^{d-1}(B_k+i)/d!, l_k=log p_k, Delta_k=l_k-l_{k-1}, kappa_k=Delta_k-Delta_{k+1}, lambda=max_{k>=1} l_k/k and n its least maximizer. All maximizers are n or n,n+1, with n<=ceil(d^(2/5)). The exact generic/near-breakpoint cluster charts of [A69](odd-eventual-monotone-agent69.md) apply for EVERY such real pair, with explicit prefix, curvature, and response bounds below. Their nonreal count and least tangent index are nonincreasing in t. Every active critical transition has M'_j(t)>P v_j/(200j)>0, where v_k=partial_t l_k, P=p_j r_c^j and M_j=(-1)^j(S(-r_c;t)-1), S(z;t)=sum p_k z^k. Thus each continuous transition loses exactly two nonreal roots, with one double negative root at equality.

For odd integer t>=49 the cluster equals the total polynomial nonreal count N(t,d), using the explicit parity-free A140 bulk theorem and Section 5 below; the real chart glues to [A69 log-linear](odd-loglinear-agent69.md) on 2L<=t<=3L. Consequently L>=10^6 suffices for exact one-minimum classification and monotonicity over all odd t>=49. The companion [effective small-t bulk](odd-small-t-effective-bulk-agent69.md) supplies the remaining fixed odd 3<=t<=47 for L>=10^12. Together they give the explicit universal d0=ceil(exp(10^12)), N(t+2,d)<=N(t,d) for all odd t>=3 and d>=d0, with exact one-minimum classification and all roots simple except a possible double negative equality. The threshold is deliberately enormous; the contribution is effectivity, not numerical practicality.

## 1. Discrete entropy derivative

Write S(B)=sum_i B/(B+i), Y_k=B_k/d, delta_k=log(1+t/k),
\[
 F_k=k\Delta_{k+1}-l_k,\qquad
 R(Y)=1+\frac{\log(1+Y)}{Y\log(1+1/Y)}.
\]
Then l_(k+1)/(k+1)-l_k/k=F_k/(k(k+1)), F_(k+1)-F_k=-(k+1)kappa_(k+1). The map b -> log(prod_i(e^b+i)/d!) has positive increasing derivative S(e^b). Increasing-log integral comparisons give l_k<=d psi(Y_k) with psi(Y)=(1+Y)log(1+Y)-Y log Y. The decreasing-function left sum gives S(B_k)>=dY_k log(1+1/Y_k). Convexity yields
\[
 \boxed{F_k\ge S(B_k)[k\delta_{k+1}-R(Y_k)].}\tag{1}
\]
Also F_k<=d[k delta_(k+1)-log(B_k/d)]<=d[t-log(B_k/d)], since S<=d and p_k>=(B_k/d)^d.

R is strictly increasing: writing A=log(1+Y), h=log(1+1/Y), the derivative of A/(Yh) has sign A+h(Y-(1+Y)A). If the parenthesis is negative, h<1/Y bounds this below by 1-A/Y>0, otherwise positivity is immediate. For Y<=d^(-1/2), R(Y)<=1+2/L. For k>=2,t>=3, k delta_(k+1)>=2 log 2>1.3, using monotonicity of x log(1+t/(x+1)) from log(1+u)>=u/(1+u). Therefore F_k>0 if k>=2,B_k<=sqrt d. For k=1, put A_2=B_2-1=t(t+3)/2>=3t. Then l_1<=t(1+L), and
\[
 l_2=\sum_{i=1}^{d}\log(1+A_2/i)
 \ge A_2\log((d+A_2+1)/(A_2+1))
 \ge3t[L-\log(6L^2)]>2t(1+L),
\]
since A_2+1<=6L^2. Thus F_1>0.

## 2. Two cutoff bands, prefix gap, and explicit curvature

Set U=ceil(d^(2/5)) and
\[
 (Y_0,Y_1)=
 \begin{cases}(5t/4,7t/5),&3\le t\le L/100,\\
 (d^{1/2000},d^{1/1000}),&L/100<t\le3L,
 \end{cases}
 \quad m_a=\min\{k:B_k/d\ge Y_a\},\ a=0,1. \tag{2}
\]
For q=floor t>=3, B_U>=binom(U+q,q)>=(U/q)^q. Since log q<=log(3L)<.01L, log(B_U/d)>=(.39-1/3)qL>t, and exceeds both log Y_1 thresholds. Thus m_1<=U and F_U<0.

Slow band: if B_k>=sqrt d, q=ceil t<=L/100+1 and B_k<=binom(k+q,q)<=[e(k+q)/q]^q give log(1+k/q)>=L/(2q)-1>=48, hence k>1000(t+1). So k delta_(k+1)>=tk/(k+t+1)>.999t. For Y<=7t/5, monotonicity and log(1+1/Y)>=1/Y-1/(2Y^2) at Y=7t/5 yield
\[
 R(Y)\le1+(42/37)\log(1+7t/5)<.98t.
\]
At t=3 use log(26/5)<5/3 and 1+(42/37)(5/3)<.98*3; the derivative of the upper bound is <=(42/37)/(3+5/7)<.31. Thus F_k>t S(B_k)/100 for sqrt d<=B_k<dY_1.

Fast band: for any t<=3L, B_k>=sqrt d implies k>L/10, since for q=ceil t and k<=L/10, log B_k<=k[1+log((k+q)/k)]<=(L/10)[1+log(31+10/L)]<L/2, by increasing dependence on k. For t>L/100, k delta_(k+1)> (L/10)(L/100)/(11L/100+1)>.009L. For Y<=d^(1/1000), monotonicity, log(1+Y)<=log Y+log2 and Y log(1+1/Y)>=1/2 at Y=d^(1/1000) give R(Y)<=1+2log(1+d^(1/1000))<.003L. Thus F_k>.006L S(B_k) for sqrt d<=B_k<dY_1. Together with Section 1, F_k>0 for all 1<=k<m_1.

For k>=m_0 the [exact factor curvature identity](odd-eventual-monotone-agent69.md) is
\[
 \frac{(B_{k-1}+i)(B_{k+1}+i)}{(B_k+i)^2}=1-g_k f_{k,i},\quad
 g_k=\frac{t}{(k+1)(t+k)},\quad f_{k,i}=\frac{1-i(t-1)/B_k}{(1+i/B_k)^2}.
\]
In both bands Y_0>=5t/4 (fast: exp(L/2000)>15L/4), so f<=1 and f>(1/5)/(1+4/15)^2>1/10. Hence
\[
 \kappa_k>dg_k/10\quad(k>=m_0). \tag{3}
\]
The strict decrease of F on this tail and F_U<0 show n is the first index with F_n<=0, with m_1<=n<=U and sole possible tie F_n=0 with n+1. The preceding strict comparison gives Delta_n>=lambda>=Delta_(n+1).

Slow band: m_0>1000(t+1), B_(m_0)/d<(5t/4)(1+t/m_0)<1.26t. Therefore .1<log(10/9)<=log(B_(m_1)/B_(m_0))<=t sum_(k=m_0+1)^m_1 1/k<=t log(m_1/m_0); in particular (m_1-m_0)/m_0>.1/t. Fast band: m_0>L/10, B_(m_0)/d<31 d^(1/2000), so the analogous log ratio exceeds L/2000-log31>L/3000 and (m_1-m_0)/m_0>1/9000. In both bands m_1>=m_0+2. Also S(B_k)>=dY_k/(1+Y_k)>3d/4 for k>=m_0, so F_k>d/100 for m_0<=k<m_1. Summing increments of l_k/k gives
\[
 \lambda-l_{m_0}/m_0>\frac d{100}(1/m_0-1/m_1)>G:=\frac{d}{10^7 L U}. \tag{4}
\]
The slow lower bound is d/(1000tU), the fast d/(900000U). By prior F positivity, l_k/k<=l_(m_0)/m_0 for 1<=k<m_0. In particular lambda>G, and for |x-lambda|<=10L,
\[
 l_k-kx\le-k(G-10L)<-100(U+1)L\quad(1<=k<m_0). \tag{5}
\]
Indeed U,U+1<=2d^(2/5), and d^(1/5)>8*10^9 L^2 by endpoint and increasing log margin, so G/2>100(U+1)L. For m_0<=k<=U+2, (3), k+1,t+k<=2d^(2/5) give
\[
 \kappa_k>(3/40)d^{1/5}>100L. \tag{6}
\]
These explicit bounds replace subsequence localization entirely.

## 3. Response margin

Use exact formula and inequality of [A69](odd-eventual-monotone-agent69.md), Section 1:
\[
 v_k=H_k S(B_k),\quad H_k=\sum_{i=0}^{k-1}(T+i)^{-1},\quad
 v_{k+1}/v_k\le(1+a_k)(1+b_k),
\]
where T=t+1, a_k=1/((T+k)H_k), b_k=t(d-1)/((k+1)(B_k+d-1)). For j=n-1,n we have j>=m_0. In the slow band H_j>=log(1+j/T)>log1001>6, ja_j<1/6, jb_j<t/Y_j<=4/5, and ja_j b_j<1/(6j)<1/1000. Their sum is <.99. In the fast band 1/(T+i)>=1/(T+j)+(j-i)/(T+j)^2 gives ja_j<=[1+(j+1)/(2(T+j))]^(-1)<64/65, because j>L/10,T<=3L+1 imply j/(T+j)>1/32. Also jb_j<=t/Y_j<=3L exp(-L/2000)<1/1000, and a_j<1. Hence
\[
 \boxed{j(v_{j+1}/v_j-1)<99/100\qquad (j=n-1,n).} \tag{7}
\]
This sign orders the least tangent maximizer: at an adjacent tie the derivative of l_(j+1)/(j+1)-l_j/j is strictly negative. Locally only those two indices can maximize (strict F outside, strict tail and prefix persist), so all index changes with increasing t are downward.

## 4. Explicit charts and centered derivative

The rising series S(z;t) is jointly locally analytic for |z|<1 and real t>=3: coefficients are polynomials in t with nonnegative coefficients, majorized on bounded complex t neighborhoods by p_k(M')=O(k^(M'd)) for a fixed sufficiently large real M'. The [earlier chart proof](odd-eventual-monotone-agent69.md), Sections 4-5, now applies with explicit margins, as follows.

At slope x interior to the k-th dominance interval with outward ratio <=q, strict tail concavity bounds the other tail sum, even weighted by 1+i/k, relative to the central modulus by 4q/(1-q)+q/(1-q)^2 (geometric series and first moment). Prefix terms at |x-lambda|<=10L satisfy (5); whenever a central log modulus has absolute value <=10(U+1)L, the weighted prefix sum relative to that modulus is <d^(-90), since there are at most U terms each <=2 exp(-90(U+1)L). All chart slopes are positive by lambda>G.

Generic chart (both gaps >2L): at x=lambda+-L central index n has ratios <=1/d and modulus d^(+-n), opposite sign in exponent to slope perturbation. Nonconstant weighted remainder <7/d. Rouche with constant at inner radius and central monomial at outer gives zero and n total roots; derivative counts n-1 on both disks. Thus no repeated cluster zero, at most one negative real zero by Rolle, none positive, and 2 floor(n/2) nonreal roots by conjugation. Outer negative-axis sign (-1)^n.

Near chart (one gap <3L): unique breakpoint Delta=Delta_(j+1), j=n-1 or n, by (6). At slope Delta both j,j+1 terms have log modulus D_j=n(lambda-Delta). At x=Delta+6L,Delta-6L respective central indices j,j+1 have log moduli D_j-6jL<=-jL, D_j+6(j+1)L>=jL. Their absolute logs <=10(U+1)L and |x-lambda|<9L, outward ratios <=d^(-6) by (6). Same Rouche tests give zero and j+1 total roots, j-1 and j derivative roots. The unique derivative root in annulus is simple and negative by conjugation and positive coefficients. For G_t(r)=S(-r;t), derivative signs are (-1)^j and (-1)^(j+1); function signs positive and (-1)^(j+1). Thus j even gives j nonreal roots, j odd gives j-1 if the unique minimum V<=0, j+1 otherwise, with a double negative root only at equality. All nonreal cluster roots simple.

The charts overlap: near outer radius exceeds generic outer radius, with total disk counts j+1 vs n differing by at most one. A sole extra zero must be real by conjugation, so nonreal counts coincide. With fixed m_0 strict tail and prefix bounds persist locally; generic n locally fixed, near chart only j,j+1 can maximize since F_j=-D_j and F_(j-1)=F_j+j kappa_j>0, F_(j+1)=F_j-(j+1)kappa_(j+1)<0. Strict chart margins persist, so local analytic implicit critical branches are valid even at a cutoff band switch or maximizer tie.

At the near critical radius r_c use r_0=j p_j/((j+1)p_(j+1)). On r_0(1+-d^(-2)) the slope differs from Delta by <1, j,j+1 ratio u=p_(j+1)r/p_j lies in [.9,2] since j>=m_0>L/10, and other adjacent ratios <=e*d^(-100) by (6). The weighted omitted sum <d^(-90) relative to P=p_j r^j on this interval, using geometric sums and (5) with |log P|<=4(U+1)L. The normalized two-term derivative is exactly 1-r/r_0; strict opposite endpoint signs persist, hence |r_c/r_0-1|<d^(-2), u>.9, and the same error bound holds there.

At stationarity subtract the linear response i v_j/j:
\[
 M'_j(t)=\sum_{i\ge1}(-1)^{i-j}(v_i-i v_j/j)p_i r_c^i.
\]
The j term vanishes. By (7), the j+1 term exceeds uP v_j/(100j). Others total <2djP d^(-90), since v_i<=di, v_j/j<=d. Since v_j/j>=1/(T+j)>=1/d and j<=U<d, this error is <P v_j/(250j). Therefore
\[
 M'_j(t)>P v_j/(200j)>0. \tag{8}
\]
For odd j, V=1-M_j strictly decreases with t, so each transition loses exactly two nonreal roots with the double root at equality; other charts locally constant. Local monotonicity everywhere implies global monotonicity on the interval by a finite subcover/partition on compact subintervals.

## 5. Exterior degree exhaustion, odd integer t>=49

Use [A140 parity-free bulk/falling theorem](odd-joint-log-regime-agent140.md), Section 1, for integer t>=48,d>=64. Write E=t(d-1), K=floor(E/2), s=min{k:B_k>=d}, J=ceil(v_*), C(v_*)=3/2, X(v)=d sum_(i=1)^t 1/(v+i), C(v)=d sum_(i=1)^t 1/(v+i)^2. Inherited ordered strict signs (-1)^k for h_+,h_- from J to K start at slope X(J), with 1.37<C(J)<=1.5, complete falling discrete grid s,...,J-1, and base curvature d log(B_k^2/(B_(k-1)B_(k+1)))>1.42 for k<J.

Let k_0=n or j+1 be chart outer count. C(J)>=d/(J+1)^2 implies J>=sqrt(2d/3)-1, so k_0<=U+1<J-1. For k_0<k<=d^(9/20), (3) gives kappa_k>(3/40)d^(1/10)>100L. For k>d^(9/20), t<=3L, t>=49, log B_k>=t(log k-log t)>.44tL>3L, so B_k>d^3, f_(k,i)>.999, g_k<.001. Since -log(1-g)<=g/(1-g), actual curvature >=.999(1-.001) times base, >1.40. Thus all k_0<k<J have kappa_k>1.40.

Centered slopes x_k=(Delta_k+Delta_(k+1))/2 for k=k_0+1,...,J-1 are strictly below chart outer slope and strictly decreasing. Adjacent ratios <=exp(-.70)<1/2; each alternating decreasing tail side has signed absolute sum <=its first term. Margin 1-2exp(-.70)>.006 exceeds early prefix and constant relative errors: these were <.001 of central term at chart outer radius and only decrease relative to the chart central term as slope decreases. Each new central term dominates chart term by tail concavity. Thus strict signs (-1)^k continue. For seam write R_k=sum_i log(1+i/B_k)<=d^2/(2B_k), l_k=d log B_k-log d!+R_k. J-2>d^(9/20) gives R_(J-2)<1/(2d); integrate X with derivative -C and C decreasing on [J-2,J] to obtain
\[
 x_{J-1}\ge X(J)+C(J)-R_{J-2}/2>X(J).
\]
Therefore the grids join. Exact odd reciprocity h_+(z)=z^E h_-(1/z), degree h_+=E-s and constant 1 imply k_0 disk roots plus K-k_0 distinct exterior negative roots rising side, K-s reflected falling, and E-2K central roots by parity/endpoint signs. Total E-s exhausts degree; all exterior roots are real simple.

## 6. Matching large t and remaining fixed t

For 2L<=t<=3L take k=ceil(7L/5). Decreasing-function integral bound for b(k)=sum_(i=1)^k log(1+t/i) gives b(k)-k delta_(k+1)>=t log(1+k/t)-log(1+t)-1, using antiderivative u log(1+t/u)+t log(1+u/t) from 1 to k+1. Since t log(1+k/t) increases in both variables, it is >=2L log(17/10)>1.05L. Hence b(k)>L+L/1000, k>=m_0, and F_k<=d[L-b(k)+k delta_(k+1)]<0. Thus n<=ceil(1.4L), k_0<=n+1<ceil(1.5L). Centered slopes k_0+1,...,m=ceil(1.5L) have curvature >100L by (6) and strict alternating signs as above. The final radius sqrt(p_(m-1)/p_(m+1)) is exactly the outer disk of the A69 log-linear theorem (undo its T^d scaling). That disk has m roots; intervening signs give m-k_0 distinct real roots, so counts agree. This gives the global real interpolation and odd t>=49 theorem at L>=10^6.

For odd t=3,5,...,47 the companion [effective small-t bulk](odd-small-t-effective-bulk-agent69.md) proves J=ceil(sqrt(td)/3)+10, ordered bulk and falling signs and strict seam for L>=10^12, with the very same chart hypotheses. The degree exhaustion gives equality with the polynomial count for these t as well, completing the effective all-odd theorem. The written analytic proofs and inherited bulk are not fully Lean formalized; the [exact scalar checks](../sims/effective_tangent69.py) and [Lean inequalities](../sims/EffectiveTangent69.lean) check constants only. Neither implies independent acceptance, exact near-tie elimination, or new original-problem count.
