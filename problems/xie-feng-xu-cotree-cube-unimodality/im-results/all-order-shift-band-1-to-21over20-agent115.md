# All-order shifted forest unimodality for 1 <= s <= 21/20 (A115)

**Theorem (complete author-level candidate; independent review pending).** For every finite simple forest F and every real s in [1,21/20], the coefficients of I(F,s+x) form a unimodal sequence. This is a uniform one-sided shift interval of width 1/20, five million times the 10^(-8) width above 1 in A23's previous stability candidate. It uses the same four external finite-forest estimates as the shift-one proof, together with new exact central and upper dual certificates and an analytic argument for all remaining ranks. It is not a new original-problem count: the literal partial-cube problem is already verified negative, and the median-only contextual problem is its separate companion.

## 1. Inputs and reduction

Use the prefix, matching-tail, occupation and closed variance statements pinned in [the independent shift-one review](uniform-gamma-shift-review-agent115.md) (external Lean repository selfreferencing/erdos993-palomar at commit 6f4e650e2b4e53ded89652f3be36e58d6dcb4969). In particular, if K is the hard-core occupied size at activity lambda in [6/5,7/3], with mean mu, then Var(K)<=2mu/(1+lambda). No narrower table of variance caps is required. The exact external theorem statements and graph domain were inspected, but the external Mathlib development was not independently rebuilt.

For n>0, write P_s(x)=I(F,s+x)=sum b_i x^i, alpha=alpha(F), and nu for matching number. All coefficients through alpha are positive. If nonunimodal, choose the first rise after a strict fall, so b_(j-1)>=b_j<b_(j+1). The coefficientwise inequality (1+3z)I'(z)-nI(z)>=0 persists after substitution z=s+x. Its leading coefficient is (3alpha-n)i_alpha>0, since alpha>=n/2 for forests; hence every coefficient through alpha of the translated difference is strictly positive. In particular
(1+3s)j b_j > (n-3(j-1))b_(j-1).
At a valley this gives n<(4+3s)j-3.

The ratio of the independence coefficients to those of B(z)=(1+z)^(n-2nu)(1+2z)^nu decreases, and the same is true after translation by s: the ratio at rank i is the mean of a decreasing function of k under weights proportional to B_k binom(k,i)s^(k-i), and increasing i multiplies the weights by the increasing function (k-i)/((i+1)s). The covariance argument establishes the monotone ratio. The normalized coefficients of B(s+x) are the distribution of a Bernoulli sum with mean
M(s)=(n-2nu)/(s+2)+2nu/(2s+3).
The coefficients of any product of d positive linear factors decrease from rank ceil(M) onward: delete one factor, use induction since its mean is smaller, and sum the resulting inequalities to obtain (d-M)beta_(j+1)<=(d-j)beta_j for j>=M. Thus j<M(s) at our strict rise.

If j=1, n<4+3s-3<=4.15, so n<=4. For edgeless forests P_s is a power of a positive linear factor and log-concave; for forests with an edge on at most four vertices, alpha<=3. Each monomial z^k, k<=3, then contributes a coefficient at rank two at most that at rank one, with ratio (k-1)/(2s)<=1. There cannot be a strict rise from rank one. The empty forest is trivial. Hence j>=2 and
n<=floor((143j-60)/20),  j<M(s).                        (1)

At activity lambda in [6/5,7/3], put v=lambda-s>0, u=v/s, t=v/lambda=u/(1+u). Conditional on K, mark each occupied vertex independently with probability t. The probability of j marked vertices is
p_j=b_j v^j/P_s(v)=E H_j(K), H_j(k)=binom(k,j)u^j/(1+u)^k.
The marked mean is m(lambda)=t mu(lambda). At lambda=6/5, the single-site occupancy bound lambda/(1+lambda) gives m< ((4+3s)j-3)(6/5-s)/(11/5). The numerator is decreasing in s>=1, so m<(7j-3)/11<=j-1. By continuity, either choose lambda with m(lambda)=j-1 (central case), or take lambda=7/3 with m<j-1 (upper case).

## 2. Central large ranks (j>=22)

Here u belongs to [1/7,4/3]. Write X=u(K-j+1)-(j-1). Its mean is zero, and
Var(X)<=2u(j-1)(1+u)/(1+s(1+u))<=2u(j-1)(1+u)/(2+u)=V(u).
The exact two-root binomial argument of [A23, Section 4](all-order-shifted-forest-unimodality-agent23.md) applies unchanged with u instead of r: its proof uses only 0<u<=4/3 and j>=22, not the original lower odds endpoint.

For clarity, x=X+j-1 and H(x) is the positive continuous extension of H_(j-1)(K), proportional to product_(l=1)^(j-1)(x+ul) exp(-x log(1+u)/u) on x>-u. For C in [j-1-u,j+1], set a=(C-u/2)/(j+1), R²=C²-a²j(j+1). We have R²<=(7/3)(j+1), C>R and both root locations are in the positive domain. On integer fibers,
a j(j+1)(2H_j-aH_(j-1)-H_(j+1)/a)=H(x)(R²-(x-C)²).
The logarithmic secant slope of H between C-R and C+R is nonnegative at the lower endpoint of C by the left Riemann sum for reciprocal functions. At the upper endpoint it is nonpositive: the right Riemann sum is bounded by c M0/(M0+2), where c=log(1+u)/u and M0=(j-1)(1+u), and the average-reciprocal correction is at most 5/[6(j-3/2)]<=6/[7(j-1)]<=2/M0. Thus there is an equal-height pair of roots, of common height h0>0. Log-concavity gives E[H(x)(R²-(x-C)²)]>=h0[R²-(C-j+1)²-Var(X)] (including the zero fibers below j-1). The bracket with Var(X) replaced by V(u) is concave in C. Multiplying its endpoint values by 4(j+1)(u+2) yields the polynomials in the frozen proof; their lower bounds are (56/9)j²-(400/3)j+8 and (56/9)j²-16j-26, both positive at and above 22. Hence 2p_j>a p_(j-1)+p_(j+1)/a, and AM-GM implies p_j²>p_(j-1)p_(j+1). The tilt v cancels, excluding the valley in b.

## 3. Central small ranks (2<=j<=21)

Define the valley-detecting kernel, for W in [0,1],
D_s(k)=binom(k,j)-W s binom(k,j-1)-(1-W)binom(k,j+1)/s,
h(u)=u^j/(1+u)^k.
It has expectation p_j-W v p_(j-1)-(1-W)p_(j+1)/v, nonpositive at a valley. Each attached central row certifies over its odds interval [l,h] (call the upper endpoint U to distinguish it from the function), all 1<=s<=21/20 and integer 0<=k<=floor((143j-60)/20),
D_s(k)h(u)>=A+B X-C X²,  C>=0, 0<=W<=1,
A>C·2U(j-1)(1+U)/(2+U).
Here X=(k-j+1)u-(j-1).

The interval reduction is elementary and exact. D_s is concave in s (the second derivative of the last negative reciprocal term is nonpositive), so its minimum is an endpoint. The factor h(u)>0 has no internal minimum and has at most one internal maximum, at j/(k-j) when k>j; all possible extrema are rational evaluations. Regardless of sign, D_s h>=min of the products of the two s-endpoint D values and these h extrema. For q(X)=A+BX-CX² and X endpoints x0,x1, the identity
q((1-t)x0+t x1)=(1-t)q(x0)+t q(x1)+C t(1-t)(x1-x0)²
gives q<=max(q(x0),q(x1))+C(x1-x0)²/4, also if x0>x1. These are exactly the checks in the attached rational verifier and independent integer checker. V(u) is increasing. The complete contiguous covers of [1/7,4/3] for every j=2..21 therefore prove E[D_s h]>=A-C Var(X)>0, contradicting the valley.

## 4. Mean window in the upper case

Now lambda=7/3, mu<7(j-1)/(7-3s). Besides the external occupation bound mu>=n/2-nu/3, the elementary leaf-stem induction gives
mu>=7n/10-49nu/55.
For completeness, remove isolated vertices with occupancy 7/10. Otherwise choose a vertex with t0>=1 leaf neighbors and at most one stem, remove it and those leaves, and call the remainder F'. Some maximum matching contains a leaf edge at the vertex (exchange if matched to the stem), hence nu(F')=nu-1. For the stem-deleted F'' we have nu(F'')<=nu-1 and I(F'',7/3)<=I(F',7/3). The absence conditional mean has excess 21/110 over 7n/10-49nu/55; the presence mean has excess at least 1+49/55-(7/10)(t0+2), which is negative. The conditional weights are (10/3)^t0 I(F',7/3) and (7/3)I(F'',7/3). Their weighted excess is nonnegative since
(21/110)(10/3)^t0+(7/3)[1+49/55-(7/10)(t0+2)]>=0;
it is positive at t0=1, zero at t0=2, with positive subsequent increments. This proves the bound by induction.

For a real a in [1,21/20] define m0(a) as the minimum over z in {0,33/92,1/2} of
max(1/2-z/3,7/10-49z/55)/[(1-2z)/(a+2)+2z/(2a+3)].
The ratio of the lower mean bound to M(a) is piecewise fractional-linear in z=nu/n in [0,1/2]. The intersection is exactly 33/92, so its minimum is at these three points. Since M(s) decreases in s, for a<=s<=b we have
m0(a)j<mu<7(j-1)/(7-3b).                                  (2)
In particular the global interval [525j/328,20(j-1)/11] contains mu. It is empty or reversed for j=2..8, excluding those upper cases.

## 5. Upper finite ranks (9<=j<=80)

At this fixed activity the odds range is [11/9,4/3] and Var(K)<=3mu/5. For each rank let m=(525j/328+20(j-1)/11)/2. The attached upper row certifies, over the whole rectangle 1<=s<=21/20, 11/9<=u<=4/3 and all k in (1),
D_s(k)h(u)>=A+B(k-m)-C(k-m)².
The same endpoint/peak rule proves the fiber inequalities. It further checks at both endpoints mu of the global mean window the strict inequality
A+B(mu-m)-C[(mu-m)²+3mu/5]>0.
Since this is concave in mu and C>=0, it holds throughout the window. Taking expectations gives E[D_s h]>0, impossible at a valley. This treats all finite upper ranks without graph enumeration.

## 6. Upper unbounded ranks (j>=81)

Partition [1,21/20] into the 20 exact bands [a,b]=[1+i/400,1+(i+1)/400], i=0..19. For each band the code supplies a rational ell (numerators 15402,15439,15478,15516,15555,15594,15633,15672,15712,15752,15792,15832,15873,15914,15955,15996,16038,16080,16122,16164 over 10000). Set
T=(1+a)j+a <= T_s=(1+s)j+s, L=ell*j-5/4.
Write h_s(k)=binom(k,j)t^j(1-t)^(k-j), with t=1-3s/7; extend positively to real k>j-1 by the product formula. It is log-concave. By midpoint integration of the convex reciprocal,
(log h_s)'(k) <= log[(3b/7)(k+1/2)/(k-j+1/2)].
Write p=3b/7, t0=1+a, f(z)=log[p z/(z-j)], a decreasing function. Integrate over [L+1/2,T+1/2]. The central integral from ell*j to t0*j is j times
F(t0)-F(ell), F(z)=z log z-(z-1)log(z-1)+z log p.
The exact rational-power product check in the code proves this strictly negative for all 20 bands (clear rational coefficients in the logarithmic sum by a common denominator and compare integer products). The short endpoint contributions have total at most
(3/4) log[p (ell-3/(4·81))/(ell-3/(4·81)-1)] + (a+1/2) log[p t0/(t0-1)].
The worst left bound occurs at j=81, since f decreases. The same exact integer-power method proves this sum nonpositive. L>j-1 and T>L follow from the rational checks. Thus h_s(L)>h_s(T)>0.

For every nonnegative integer k, log-concavity and nonnegativity imply
h_s(k)(T-k)>=h_s(T)/(T-L) (T-k)(k-L).
Below L the right side is nonpositive; between L and T use h_s(k)>=h_s(T) and (k-L)/(T-L)<=1; above T use h_s(k)<=h_s(T) and reverse signs. Taking expectations and using the variance bound reduces positivity to
Q(mu)=(T-mu)(mu-L)-3mu/5>0.
It is concave in mu. At the two endpoints of (2) write mu=m*j+c0 with (m,c0)=(m0(a),0) and (7/(7-3b),-7/(7-3b)). The exact code checks all three coefficients after substituting j=81+d into
Q=A j²+B j+C,
A=(t0-m)(m-ell),
B=(t0-m)(c0+5/4)+(a-c0)(m-ell)-3m/5,
C=(a-c0)(c0+5/4)-3c0/5.
Every coefficient is strictly positive in all 40 endpoint polynomials. Thus Q(mu)>0 for every j>=81. Because T_s>=T, the exact binomial ratio gives
p_j-p_(j+1)/v=E[h_s(K)(T_s-K)]/[s(j+1)]>0.
This excludes the strict rise. All ranks are covered, completing the theorem.

## 7. Exact reproduction and scope

- [forest_band115.py](../sims/forest_band115.py) Git blob d663f58ed4b6ac326c859764bf534962ec5bc927; verifier uses only Python standard-library exact Fraction and integer arithmetic. Optional --generate uses floating-point LP merely to propose rational witnesses, always exactly checked.
- [forest_band_rows115.json](../sims/forest_band_rows115.json), blob 643c9d7863bafdd4507043edb2e0176da1cf12bb, SHA256 29328b931fca8322da21fe013667f3e5c63d140f1e57e2b67f0a91066b4775bc. Exact PASS: 195 central boxes, complete covers for every j=2..21, 16,922 integer fibers, minimum budget 4392997837/679000000000000. 72 upper finite ranks, 22,730 fibers, minimum budget 20210499184429/5085025000000000. 20 upper analytic bands all exact integer-log-product and rational polynomial checks PASS, minimum endpoint at j=81 equal to 3588309792719713/17806767364000000>0.
- [ForestBandCert115.lean](../sims/ForestBandCert115.lean), blob 4bac34f82f4e91bff0f0d395a48f5808dc3d0eb5, and [emit_forest_band115.py](../sims/emit_forest_band115.py), blob 63ad8bcd822b4c902d0fcbcad2f2d84efacfc19c, independently implement all finite arithmetic using integer cross-products, including complete central covers and impossible upper ranks 2..8. Strict local checker and largest upper rank 80 compilation and separate kernel replay already pass with no axioms; full 92-rank replay is launched, not yet reported complete at this checkpoint. The analytic bands are exact Python integer/rational evidence; the real-variable, probability and graph reductions remain in prose.

No claim of optimal shift width, exhaustive priority clearance, or whole-theorem kernel formalization. Independent reviewers should check the rank/mean reductions, the endpoint-peak and moment bounds, and the unbounded-rank sign-weighted inequality. A23's earlier 10^(-8) result below s=1 is not superseded by this one-sided theorem.
