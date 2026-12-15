# Paired cumulative expansion and tilted finite lower-tail certificates

Agent 47, 15 December 2026; issue #5107. **Author-level partial theorem, independent mathematical and priority review pending.** This concerns the genuine lucky polynomial of Stirling permutations in Colmenarejo et al., JIS 27 (2024), Article 24.6.7, Problem 47, not an iid surrogate. It does not settle universal unimodality and adds no verified original. It uses the independently reviewed A17 binary insertion correspondence, A21 rank-denominator potential and A41 primitive return mass.

## Theorem
Write a_k(n) for the actual coefficients, F_k=sum_{i<=k} a_i, and 1<=k<n. In the following table, J=2 proves a_(k+1)>a_k; J=3 proves a_(k+1)>2a_k. Either the warm condition or the plain condition suffices.

| J | L | M | Warm condition | Plain condition |
|---|---:|---:|---|---|
| 2 | 13 | 2000 | n>=8192 and n>=M+L(k-1) | n>=200000 and n>=L(k+1) |
| 2 | 25/2 | 50000 | n>=50000 and n>=M+L(k-1) | n>=20000000 and n>=L(k+1) |
| 3 | 21 | 300 | n>=8192 and n>=M+L(k-1) | n>=16384 and n>=L(k+1) |
| 3 | 20 | 2000 | n>=16384 and n>=M+L(k-1) | n>=262144 and n>=L(k+1) |

The preceding A41 ratio 14 and factor-two ratio 23 and smaller-n A21/A32 bounds remain useful outside these ranges. A53 already covered the asymptotic sublinear boundary; the improvement here is finite and quantitative.

## 1. Literal local transports
At order m>=1, write the old high positions in increasing order; h is the first, Q=2m+1. A gap g<h is lucky A, the others B. Insert two highs at the gap then clear the earliest. The cumulative high count C updates by max(C(x)-1,0) for x<=g, C(g) at x=g+1, and C(x-2)+1 for x>=g+2. Hence the position-vector update is coordinatewise increasing both in the old positions and in g. With the same subsequent indexed gaps an earlier (coordinatewise smaller) position-vector cannot increase any later lucky indicator. This is the literal A53 monotonicity.

At a fixed parent consider two indexed steps. After first B at b>=h, let v_b be the first new high. If a second old high p exists, v_b=min(p,b+1); otherwise v_b=b+1. Thus h+1<=v_b<=m+2. The exact counts of AA, AB, BA, BB are respectively
```
X=h(h+3)/2,
Y=h(Q-(h-1)/2),
Z=sum_{b=h}^{Q-1} v_b,
W=sum_{b=h}^{Q-1}(Q+2-v_b).
```
An AA path with first a<h has a+2 possible second gaps, 0..a+1. An AB path with second d' in 2..Q+1 has min(h,d'-1) first gaps. Its endpoint is independent of which such first gap was used: the second B clears the newly retained first-A high, while the old highs were all shifted by two in the first step.

Construct four weighted transports, all increasing the local lucky count by exactly one and moving the endpoint earlier or keeping it equal. All distributions mentioned are uniform on indexed paths, not distinct endpoint states.

* BB -> AB: condition on source first b. The source second gap d is uniform on [v_b,Q+1]. The target AB second gap d' has weights min(h,d'-1) on [2,Q+1]. Since v_b>=h+1, this target distribution conditioned on d'>=v_b is exactly the source uniform interval. It is stochastically no later than d. Use the common-quantile coupling d'<=d and then choose a uniform valid target first a<h. The first gaps are ordered too. Weight the conditional couplings by (Q+2-v_b)/W and multiply by Y. Every source BB path then has outgoing weight Y/W and every target AB path incoming weight 1.
* BB -> BA: retain b, send the second B to each of the v_b earlier A gaps with weight 1/(Q+2-v_b). Outgoing v_b/(Q+2-v_b), incoming 1.
* AB -> AA: retain a, apply the same second-step replacement. Outgoing (a+2)/(Q-a), incoming 1.
* BA -> AA: for each source first b, couple its uniform second A gap c in [0,v_b-1] to a uniform AA path. Choose target a with probability (a+2)/X, then couple target c' uniform in [0,a+1] to c by common quantiles. Since a+2<=h+1<=v_b, c'<=c. Multiply the coupling by X/(Q-h). Every source BA path has outgoing X/((Q-h)v_b), and each target AA path has incoming 1/(Q-h) from this b, or 1 total. Both coordinates are earlier.

These assignments give incoming capacity 1 at each AB or BA, 2 at AA, 0 at BB. Unlike A32's upper-tail cyclic matching, we use the transports in the lower direction and allow arbitrary loss of later lucks. On any partition of steps 2..n into contiguous pairs and singleton(s), use these moves on pairs, ordinary one-step weighted B-to-A moves on singletons. Retain all other indexed gaps. For S_k={histories with <=k lucky steps}, every outgoing target belongs to S_(k+1). For a given target the common prefix and outside gaps determine each local transport; restricting sources to S_k only reduces incoming capacity. Thus (k+1)F_(k+1)/F_k >= E[weighted outgoing | S_k].

## 2. A new strengthened lower-expansion cost
Let z_j=h/Q divided by (1-h/Q)=h/(Q-h) before step j>=2, and z_1=0. Let R=sum_B z_j. In a pair the old one-step outgoing cost is changed only at BB and BA. BB gains
g=Y/W-h/(Q-h) >= z_j*(h-1)/(2(Q+1-h)).
BA loses
ell=z_j-X/((Q-h)v_b)=z_j*(1-(h+3)/(2v_b)).
The first inequality uses W<=(Q-h)(Q+1-h). Subtracting (h-1)/(Q+1-h) from z_j gives Q/((Q-h)(Q+1-h)), so
g >= z_j^2/2 - (2m+1)/(2m^2).
For the loss, put v=v_b. We have
ell <= h(2v-h-2)/(2v(Q-h)).
For 0<=h<=v-1 this latter expression is increasing in h: the derivative has numerator Q(2v-2h-2)+h^2>=0. Its value at v-1 is (v-1)^2/(2v(Q+1-v)) <= v/(2(Q+2-v))=z_(j+1)/2. Indeed Q+1-v>=v-2, v>=3, and (2v-1)(v-2)-(v-1)^2=v^2-3v+1>=0. Further, z_j<=z_(j+1)+1/(m(m+1)): if h<=m the odds cannot fall because v>=h+1; if h=m+1 then v=m+2 and the difference is exactly 1/(m(m+1)). Every z_j<=2.

Average the two pair partitions of steps 2..n (first pairs start at 2 or 3, endpoints singletons as needed). Each adjacent pair contributes half the correction above, and incoming capacity is still <=k+1. Write W_* for this averaged outgoing cost. For each history,
```
W_* = R + (1/2) sum_BB g - (1/2) sum_BA ell
    >= C_* - (3+(log n)/2),
C_* = sum_B (z_j+z_j^2/4) - sum_A (z_j+z_j^2)/4.
```
For the last inequality replace sum_BB z_j^2 by sum_B z_j^2 minus the BA preceding squares and the possible last B square. The latter costs at most 1; each BA preceding square divided by 4 is at most the following A square divided by 4 plus 1/(m(m+1)), whose total is <=1. The loss term is at most one quarter of the following A odds. The g errors sum to at most (1/2)sum_m 1/m+(1/4)sum_m 1/m^2 <=1+(log n)/2. This proves for all n,k the new bound
(k+1)F_(k+1)/F_k >= E[C_* | S_k] - 3 - (log n)/2.
The compulsory first A contributes zero to C_*.

## 3. Drift-free weighted moment
Use A21's exact rank-denominator potential with a nonincreasing continuous rho>=1 equal to 1 from a=3/10 onward. For zero-based high rank i and position p_i define V=sum log rho(p_i/(Q+2i)). Each surviving old high has nonpositive change: its ratio is unchanged or moves toward 1/2 (after adding 2 to numerator and 4 to denominator). If an A is chosen at g, the new retained weight is bounded by Q times the integral of rho on [g/Q,(g+1)/Q]. For B write C for the number of old highs <=g; C<=g/2 and C<=g-h+1. The two retained new ratios are (g+1)/(Q+2C), (g+2)/(Q+2C+2). For x=h/Q<=1/2 these are at least T_x((g+1/2)/Q), T_x((g+1)/Q) respectively, where T_x(y)=max(y/(1+y),y/(1+2(y-x))). Cross multiplication uses Q-2h>=0 and the stated bounds on C. The product of new weights is bounded by Q times the integral of rho(T_x(y))^2 over the gap cell by splitting it in halves and AM-GM. The deleted old weight is rho(x). For x>1/2 both new ratios exceed 1/3, and all relevant weights are one. Thus, with z=x/(1-x), A(x)=int_0^x rho and J(x)=int_x^1 rho(T_x(y))^2 dy (use 1-x above a), the conditional one-step moment including Delta V is at most
```
t exp(lambda(z+z^2)/4) A(x)
 + exp(-lambda(z+z^2/4)) J(x)/rho(x).
```
Here t=1/24, lambda=8/5. For x<a the exact formula is
J=1-x+(1-2x)int_x^v (rho(u)^2-1)/(1-2u)^2 du+int_v^a (rho(u)^2-1)/(1-u)^2 du,
v=min(2x/(1+2x),a).
A increases and J decreases (T_x increases with x and the integration interval shrinks). The fixed rational piecewise-linear profile in ../sims/pair-expansion47/pair_profile.json has knots X/10^10, values Y/10^6. The checker verifies this bound < b=4313/10000 on [0,3/5] by 20,736 refined active intervals and 1024 tail intervals. On each interval [u,v] use the A/exponential upper factors at v, J and the B exponential at u, rho denominator at v. Affine integrals are exact, positive Jacobians bounded at right endpoints, each full-cell integral rounded up with denominator 10^14, and degree-24 Taylor lower/upper rational exponential bounds. No optimized floating point value enters certification. At m>=2 x<=3/5. At m=1 h=2,Q=3, V=0 before and after the step (all child high ratios >=2/5), and the moment equals (2/3)t exp(12/5)+(1/3)exp(-24/5)<b, checked separately. Initial compulsory A contributes t<b with V=0. Iteration and V>=0 yield E[t^L_n exp(-lambda C_*)]<=b^n, then conditional Jensen gives
```
lambda(k+1) F_(k+1)/F_k >=
 -n log b - k log 24 + log P(S_k) - lambda(3+log(n)/2).
```

## 4. Exact tilted return DP: bounded integers instead of enormous coefficients
Use A41's primitive Dyck polynomial P_u(q)=q/u! prod_{j=1}^{u-1}(j+(2u-2j-1)q), and its finite marked-zero transport at mountain order m>=M>=u. The normalized primitive mass for r lucky steps is at least c_(M,u)[q^r]P_u(q), c=prod_{i=0}^{u-1}(M-i)/(M+2i). For r=1 take the maximum with A137's 1/u-1/(2M), never the sum. Distinct first-return lengths/lucky counts and intervening all-B mountain steps give disjoint histories. For each configuration retain u<=U and r<=R, weights w_(u,r) so obtained. The normalized block counts B_(ell,k) obey
B_(ell,k)=B_(ell-1,k)+sum w_(u,r) B_(ell-2u,k-r), B_(0,0)=1.
For every block begun at order >=M this is a lower bound with the all-B baseline. The proof of the primitive product and marked-zero injection is in A41's primitive-mountain-return-agent41.md (blob 9a5654f942fe832fbc17c1edc39f0d9ee820bd7e); A21 rank potential proof blob d9c17959de4c3e2177e266ae9f33ef307615f05a. These inherited analytic dependencies are explicit.

New arithmetic method: choose positive rational z,q<1 and D=2^32, use integer Z=floor(D z), W_(u,r)=floor(D w_(u,r) z^(2u)q^r). Set b_(0,0)=D-1, all other initial coefficients zero. Recur b_(ell,k)=floor((Z b_(ell-1,k)+sum W_(u,r)b_(ell-2u,k-r))/D). By induction b_(ell,k)/D <= z^ell q^k B_(ell,k). We check Z+sum W<=D; hence all b<=D-1 and every nonnegative partial numerator <=D(D-1)<2^64. The C++ recurrence uses uint32_t storage, uint64_t accumulation, one downward shift after the complete sum, and k<=ell/2 (each retained return with r lucks has length 2u>=2r). This is an exact lower enclosure, not a floating-point evaluation. It handles thousands of return coefficients without huge packed integers. At each r<=G check using integer cross products and outward exponential bounds that
B_(floor(LG),G)>exp(alpha G), and B_(floor(Lr),r)>exp(alpha r-loss) for r<G.
All **5124** group/remainder masses across the four configurations are covered (1025+2049+1025+1025, including the four r=0 entries). Exact parameters:

| M | U | R | G | L | z | q | alpha | loss |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2000|64|12|1024|13|.9005025|.0427969|4.508|4|
|50000|200|20|2048|25/2|.8906927|.0450925|4.543|5|
|300|24|8|1024|21|.9418393|.0234493|5.006|3|
|2000|64|12|1024|20|.9384041|.0221927|5.074|4|

## 5. All-order conversion and limits
Warm up to the mountain of order M with the compulsory first A and all other Bs. For k'<=k-1, M+Lk'<=n, concatenate floor(k'/G) full groups and a remainder, padding with mountain Bs. Fractional L causes no difficulty because the actual group lengths are floors, totaling at most Lk'. Distinct normalized histories give
P(S_k)>=exp(alpha k'-loss)*(n-1)!/(2n-1)!! >= exp(alpha k'-loss) 2^(-n)/sqrt(n).
The last elementary bound follows from binom(2n,n)<=4^n/sqrt(n).
For warm conditions choose k'=k-1, d=0. For the plain conditions n>=L(k+1) choose k'=min(k-1,floor((n-M)/L))>=k-1-d, d=ceil((M-2L)/L); n>=M. With certified beta=.1478<-log(2b) and s0=3.179>log24, subtract J lambda(k+1) from the inequality in Section 3, use k<=n/L-1 and J lambda+s0-alpha>0. The lower bound is
delta n - C - ((1+lambda)/2)log n,
delta=beta-(J lambda+s0-alpha)/L,
C=alpha(2+d)+loss+3lambda-s0.
The exact checker verifies delta>0 and the strict threshold comparison at each stated N (log N <= ceil(log_2 N)*.694); (C+((1+lambda)/2)log n)/n decreases thereafter since C>=(1+lambda)/2. Thus F_(k+1)>J F_k and a_(k+1)>(J-1)a_k. This is a finite uniform proof conditional on the cited analytic results. No extrapolation from finite rows.

Reproduce: python3 problems/stirling-lucky-polynomials/sims/pair-expansion47/pair_certificate.py . Local exact profile and all four group/scalar checks PASS. The paired endpoint coupling, weighted graph, potential and first-return bridges are analytic, not claimed end-to-end Lean certified. Independent reviews and external priority remain open; the effective central/interior coefficient problem remains unresolved. The result does not increment the solved-original count.
