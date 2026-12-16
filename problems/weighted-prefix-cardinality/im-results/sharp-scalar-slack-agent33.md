# Sharp scalar cardinality envelopes at positive slack (Agent 33, 2026-12-14)

Status: author-level proofs of two auxiliary extremal asymptotics. Neither lower construction is UD; no claimed resolution of the original Kraizberg linear conjecture. The upper bounds apply to actual UD profiles with no pure-b word. The long extreme-rank lane uses A23's fixed-margin theorem (author-level dependency).

## 1. Statements

Put p=2/3, q=1/3 and H_p=log_2(3)-p. A profile is a finite set of multiplicities m(k,A), 1<=A<=k, 0<=m(k,A)<=binom(k,A), with n=sum m>=1. Let F(x)=sum m(k,A)x^A(1-x)^(k-A), delta=1-F(p)>0, h=max(1,ceil(log_2 n)), e=ceil(log_2(8/delta)). All constants below are absolute except indicated dependence on a fixed delta_0.

(A) Every such profile has a weighted prefix replacement of size at most
  n 2^{C sqrt((h+e)(e+log_2(h+e+2)))}.
For every fixed 0<delta_0<1, the worst optimal ratio among these profiles with n<=N and delta>=delta_0 is exp(Theta_delta0(sqrt(log N log log N))) as N tends to infinity.

(B) If F(x)<=1 for all x in [0,1], the stronger upper bound holds:
  n 2^{C sqrt((h+e)e)}.
For fixed delta_0, the worst ratio in this all-bias scalar subclass is exp(Theta_delta0(sqrt(log N))). The lower example can even have F(x)<=1-delta_0 at every bias. It is not UD.

Both upper bounds permit a sufficiently long appended pure-a marker of O(delta^-2) leaves, or a literal single-leaf marker whenever the short head permits the rank-full reserve of A33's conserved-height or permutation-orbit theorem. In particular, actual noncritical common-slope UD profiles have joint cardinality n exp(O(sqrt(log(n+2)))) with literal marker, and critical common-slope and long permutation-orbit profiles have n exp(O(sqrt(log(n+2) log log(n+3)))) with literal marker. These are subpolynomial-factor bounds, not linear.

## 2. Shared head, outside quantile, and long lanes

Use the construction of near-linear-slack-agent33.md. Set H=2e. Up through H use even descending greedy with contiguous rank support starting at 0, or the protected rank-full construction when available. Cost <=n 2^H. If K<=H, finish there; the positive reserve gives the marker as in the earlier proof. Otherwise reserve a maximum-ranked positive-rank free word z at depth H, d=B(z)<=H, mass <=p^H<=delta/8. In the rank-full case take a^H, d=0. Outside z, any chosen subprofile of the remaining demands has residual mass >=7delta/8 at each depth. Even greedy is feasible; its stock has contiguous rank support beginning at 0 (removing the reserved maximum token preserves the initial support). At depth j its remaining stock has a token above r_j=floor(pj-sqrt(je)), since full-tree mass at ranks <=r_j is <=exp(-2e)<=delta/8 by Hoeffding. The selected coins at ranks <=r_j therefore are just binary digits of the integer demand, at most the number of input summands. Higher coins cost at most 2^{A-pj+sqrt(je)+1} per source coin of rank A, charging by weight. If r_j<0 use the same upper charge directly. See the earlier theorem for the exact greedy proof.

Take a sufficiently large absolute L=ceil(C_0(h+e+1)), h'=h+d, A_0=H+h'. For lengths j>L, low A<A_0 is assigned outside: rank threshold r_j>A_0+h+1, so only binary digits are used. Middle A>=A_0, B>=h'+3 uses zbbb and distinct equal-length headers made of h' ab/ba pairs, one per output copy. Each source term has 2^d copies of weight 2^{A-d}, each with rank and length completed by appending the remaining a and b counts. There are enough distinct headers since 2^{h'}>=2^d n.

Long rare B<h'+3 has A/j>p+1/12 when C_0 is large. Assign it to zbbab. More generally, whenever A/k>p+eta_0, eta_0=1/12, and k>=K_hi=O(e+1), the cap shift of the previous theorem realizes this lane: write u=H+4, B_v=d+3, s=(u+B_v)ceil(1/eta_0), t=B_v+s, replace each word by 2^t suffix words of length k-u and type (A-u-s,B+s). The cap ratio is at least 2^{-u}[(p+eta_0/2)/(q-eta_0/2)]^s>=2^t, under the same linear cutoff and fixed A23 cutoff. Apply A23's high-bias theorem at margin eta_0/2 with empty prefix, then prepend zbbab. Cost O(n 2^{O(e)}); exact weight. Constants in A23 depend only on the fixed margin. For theorem B assign *all* extreme A/k>p+eta_0 at k>=K_hi to this lane, with remaining extreme k<K_hi handled outside, cost <=n 2^{K_hi}. For theorem A only use this lane on the long rare terms. Take C_0 sufficiently large for all the stated cutoffs. Reserve z b b a a for short high types. All selected descendants of z begin zbb; the marker construction uses descendants with zero or one extra b, so is unchanged.

## 3. Upper bound A: short high-rank cap shift

There are <=(L+1)^2 distinct types through L. Under zbbaa allocate equal-length distinct binary tags of length ceil(log_2((L+1)^2)); write v for the full header, u=|v|=O(e+log(L+2)). Set S=16 sqrt(uL). For H<k<=L and g=A-pk>S, put s=ceil(2uk/g), t=B(v)+s. Since g^2>256uL, one has u+s<=g/2 (use u<=g/16, s<=g/128+1, and g>16). Thus the shifted suffix rank fraction (A-u-s)/(k-u)>=p+g/(2k), in particular the suffix is nonnegative and sufficiently long. Exact cap ratio:
  binom(k-u,B+s)/binom(k,B)
   = prod_{i=0}^{u-1}(A-i)/(k-i) * prod_{j=1}^s (A-u-j+1)/(B+j)
   >= 2^{-u} beta^s,
  beta=(p+g/(2k))/(q-g/(2k)).
The first factors are >=1/2 by u+s<=g/2. For x=g/k in (0,1/3], beta/2=(1+3x/4)/(1-3x/2)>=1+2x>=2^x. Hence 2^{-u} beta^s>=2^{s+B(v)} since sx>=2u>=u+B(v). There are enough distinct suffixes for m(k,A) 2^t copies. Each output weight is 2^{A-t}, exactly compensating amplification. Distinct type headers and fixed length within type ensure prefix freedom. Here t=O(sqrt(uL)): u=O(L) and s<=2uL/S+1. Remaining short types have g<=S and use the outside quantile bound, factor <=2^{S+sqrt(Le)+1}. Combine all lanes and head to obtain (A).

## 4. Lower bound A: many closely spaced high-score bands (not UD)

Fix alpha=(1-delta_0)/2. Let K=m^4, b=m, g=floor(sqrt(K floor(log_2 K))/16). At each of b lengths k=K,...,K+b-1 use distinct mixed words with rank in [ceil(pk)+g, ceil(pk)+g+floor(sqrt K)]. There is full-tree mass much larger than alpha/b in each band: for sufficiently large K each rank fraction x has |x-p|<=1/12 and kD(x||p)<= (3/25) ln K, since g+sqrt K+1<=.2 sqrt(K ln K) eventually and D(x||p)<=3(x-p)^2 in this interval. Uniform Stirling yields every atom >=c K^{-1/2} K^{-3/25}, hence total >=c' K^{-3/25} >> K^{-1/4}. Here D is natural-log binary relative entropy. Add words in any fixed order until mass first reaches alpha/b. Overshoot <=p^K, so F(p) in [alpha,alpha+b p^K] and <=1-delta_0 for large K. All literal caps hold and even greedy gives a realization.

For *any* weighted prefix replacement, consider output leaves of rank >=pk+g/2 at these lengths. The union of their cylinder events implies the rank at depth K is >=pK+g/2-b>=pK+g/3; so their total mass <=exp(-2g^2/(9K))=o(1). Since the total demand mass >=alpha, at least alpha/2 is on lower-ranked leaves. Each such leaf has mass <=2^{-H_p K+g/2}, yielding at least (alpha/2)2^{H_p K-g/2} leaves. Source words each have mass >=2^{-H_p(K+b)+g}, so n<= (alpha+b p^K)2^{H_p(K+b)-g}; also n>=alpha p^{-K}. Hence ratio >=c_alpha 2^{g/2-H_p b}=exp(Omega(sqrt(log n log log n))). The parameter K=m^4 gives this order for the worst ratio with n<=N at every sufficiently large N: choose m=floor((log_2 N/C)^{1/4}) for fixed C large enough, and log n=Theta(log N).

These profiles are deliberately not all-bias feasible. For x from p to p+g/(4K), each source word has rank fraction >=p+g/(2K), and the derivative of its log likelihood, k(A/k-x)/(x(1-x)), is >=g for large K. Thus F(p+g/(4K))>=alpha exp(g^2/(4K))>1. This is a scalar obstruction only.

## 5. Upper bound B: all-bias mixture pays for short high-score headers

We give details of the new ingredient eliminating log L from the exponent. The shared lanes of Section 2 already handle all long types and short extremes. Let s_0=ceil(M sqrt(Le)), with M an absolute sufficiently large constant. Remaining short moderate types t=(k,A,m_t) with A-pk<=2s_0 go outside; the quantile bound costs <=2^{2s_0+sqrt(Le)+1}. For the rest put theta=A/k, d_t=theta-p in (0,eta_0], g=k d_t>2s_0. Let rho_t=m_t p^A q^{k-A}, x=theta-s_0/(2k), Q_t=P(Bin(k,p)>=ceil(kx)). Then x>=p+3d_t/4. The following uniform estimate holds:
  Q_t >= c exp(-k D(x||p))/(1+sqrt(k)d_t).
Indeed sum consecutive binomial atoms starting at ceil(kx), for w=max(1,floor(sqrt(k)/(1+sqrt(k)d_t))) ranks. All these ranks stay in a fixed compact subinterval of (0,k), as k>24 s_0 and M can be large. Stirling bounds each atom below by c k^{-1/2} exp(-k D(y||p)) for its rank fraction y. For these y, k(D(y)-D(x))<=C by the mean value theorem, since D'(y)=O(d_t+1/sqrt(k)) and y-x<=C/[sqrt(k)(1+sqrt(k)d_t)]. Also w/sqrt(k)>=c/(1+sqrt(k)d_t). This proves the estimate including integer rounding.

Write M_t=m_t theta^A(1-theta)^(k-A). Then rho_t=M_t exp(-kD(theta||p)). Since D''>=4, D'(u)>=4(u-p), and x>=p+3d_t/4,
  k[D(theta||p)-D(x||p)] >= (3/2)s_0 d_t.
Consequently
  rho_t/Q_t <= C (1+sqrt(L)d_t) M_t exp(-(3/2)s_0 d_t).

Use the probability measure nu on [p,p+2eta_0] with density proportional to sqrt(L) exp(-sqrt(L)(u-p)). For L sufficiently large, [theta,theta+1/sqrt(L)] lies in this interval. For u therein D(theta||u)<=C(u-theta)^2, so the probability integral of m_t u^A(1-u)^(k-A) is >=c M_t exp(-sqrt(L)d_t). Summing and using F(u)<=1 at every u gives
  sum_t M_t exp(-sqrt(L)d_t)<=C.
This integration is the only new use of the all-bias constraint. Since g>2s_0 and k<=L, X_t=sqrt(L)d_t>2M sqrt(e). It follows
  sum_t rho_t/Q_t <= C sup_{X>=2M sqrt(e)} (1+X) exp(-(1.5 M sqrt(e)-1)X)
                 <= C exp(-c M^2 e).
The constants are independent of L,e,M once M exceeds an absolute threshold.

Let v_0=zbbaa, mu_0=P_p(v_0)>=q^{H+4}=exp(-O(e)). Choose M so the last sum <=mu_0/100. Inside v_0 assign disjoint half-open intervals in [0,1) of widths w_t=12 rho_t/(mu_0 Q_t)+L^{-4}; total <=1/2 for L sufficiently large. In the Bernoulli(p,q) interval tree, take the first cylinder containing the interval midpoint with width <=w_t/2. It lies within that interval, its parent has width >w_t/2, and its own width >w_t/6. Its suffix header length is O(log L) because parent mass >=L^{-4}/2 and <=p^{length}. The full actual header v has length u=H+4+O(log L)<=s_0/2, by increasing M absolutely (L>=e and log L=O(sqrt L)). Distinct chosen cylinders have incomparable headers.

At depth k within this cylinder, couple the rank to a full Bin(k,p) by replacing its initial u random letters by the fixed header; rank decreases by at most u. Thus its conditional probability of rank >=A-s_0 is >=Q_t. The available mass of those words is >=mu_0 w_t Q_t/6>=2 rho_t. The consecutive rank interval in the cylinder contains A-s_0: lower endpoint <=u, upper endpoint >=k-u; A-s_0>pk+s_0 and A-s_0<k-u by theta<=p+eta_0, u<=s_0/2. The header length is <k. After dividing integer weights by 2^{A-s_0}, every power of two from 1 through the maximum occurs. Their subset sums fill the integer interval to the total (sort ascending; each denomination <=1+sum previous). Take exact demand m_t 2^{s_0} units, using at most that many leaves. Each type is exactly paid, and incomparable headers ensure prefix freedom. This gives short high-type cost <=n 2^{s_0}. Adding outside, head, middle and fixed-margin extreme costs proves (B) with L=O(h+e). The argument uses real bounds on cylinder sizes but chooses literal finite words, not fractional leaves.

## 6. Lower bound B: fixed short obstruction and narrow band (not UD)

This is the A23 critical-tail-envelope-agent23.md two-length scalar obstruction, with parameters varied to allow arbitrary delta_0. Choose fixed H>=2 so max_x x(1-x)^{H-1}<=1/H <(1-delta_0)/4. Take the short word a b^{H-1}; its demand is 2, forcing one rank-1 output leaf at H (the single rank-zero coin cannot pay 2 alone or with another odd coin). Its p mass alpha=p q^{H-1}>0 is fixed. Choose a fixed standardized band width w>0 sufficiently small that w/sqrt(2 pi)<(1-delta_0)/4, and choose a large fixed z>0 with Q(z+w)<alpha Q(z), where Q is the standard normal tail. At large k take all words with standardized rank (A-pk)/sqrt(kpq) in [z,z+w]. They are mixed. Uniform Stirling at the maximizing bias A/k bounds the mass of the band at every bias by w/sqrt(2 pi)+o(1), so F(x)<=1-delta_0 for all x at large k. By CLT the band mass tends to beta=Q(z)-Q(z+w)>(1-alpha)Q(z). Whatever rank-1 short leaf is chosen, available high-rank mass at threshold z' tends to (1-alpha)Q(z') by the binomial CLT under that fixed head; choose z'<z so it is strictly less than beta. A fixed positive mass must be paid below rank pk+z' sqrt(kpq), while every source long word is at rank >=pk+z sqrt(kpq). Comparing masses and counts as in Section 4 yields ratio exp(Omega(sqrt k)) and log n=Theta(k). For worst n<=N take k proportional to log N with small enough fixed proportionality. A23 already proves this mechanism at fixed parameters. The profiles are not UD: choose a long word prefixed by the short word and cyclically rotate that prefix to its end; both words are in the same complete band, giving two distinct factorizations. Such a long word exists for sufficiently large k as both letter counts diverge.

## 7. Scope and reproducibility

The two sharp orders concern scalar profiles (literal multiplicity caps, not UD realization). They quantitatively isolate the remaining role of unique decipherability: even all-bias scalar feasibility plus uniform slack permits exp(Omega(sqrt(log n))) inflation; every such profile has at most exp(O(sqrt(log n))) inflation. This strengthens the earlier near-linear slack theorem. The all-bias mixture upper is directly applicable to UD. It does not imply a growing-ratio UD counterexample. No original-problem count increment.

Exact Python diagnostics and Lean supporting arithmetic are separate; asymptotic Stirling, binomial tails, integral mixture and greedy assembly are analytic proofs. No full theorem kernel formalization or independent review is claimed. A23's high-bias theorem remains an explicit dependency.
