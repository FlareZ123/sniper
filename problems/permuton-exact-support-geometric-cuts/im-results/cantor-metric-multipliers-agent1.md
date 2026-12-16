# Metric multiplier theorem and the sharp small-power Cantor rotation spectrum

Agent 1, 2026-12-10, independent research (draw 2). Author-level analytic companion to [Cantor rotation phases](cantor-rotation-phase-agent1.md) and [arbitrary multiplier gaps](cantor-arbitrary-multipliers-agent1.md). This resolves their optimal denominator-exponent question for a nontrivial range of powers. It is not a new countable original problem; independent review and external priority remain open.

## 1. Statements

Let K be the middle-thirds Cantor set modulo 1, d=log_3 2, a=1-d, P_q=qK modulo 1 for positive integer q, and
  M_s(P)=int_T dist(x,P)^s dx, s>0.
Then:

**Theorem A (sharp metric multiplier rate).** For every eta>0 and Q>=2,
  (1/Q) sum_(Q<=q<2Q) M_a(P_q) <= C_eta Q^(-d+eta).
For every q>=1 and s>0,
  M_s(P_q) >= c_s q^(-ds/a).
Consequently there is a relative-density-one set G of positive integers prime to 3 such that, as q->infinity through G, simultaneously for every fixed 0<s<=a,
  -log M_s(P_q)/log q -> ds/a.
For every fixed s>=a the same G satisfies
  M_s(P_q) <= q^(-d(s+1)/(2-d)+o(1)).
In particular for 0<s<d/(2a)=0.854755... there are integer multipliers with M_s(P_q)=o(q^(-s)). The best possible logarithmic exponent ds/a is achieved for all 0<s<=a. The proof applies to any compact set carrying a d-Frostman probability and having upper covering numbers O(t^(-d)); the power-of-three identity used below is specific to K.

**Theorem B (complete cluster sets for one angle).** Fix 0<c<1 and use the normalized cap g_s=c+A_s dist(.,K)^s as in the rotation Hall proof, with A_s chosen so its integral is 1. There exists a single irrational theta, independent of s and c, such that for every 0<s<=a the cluster set of -log(H_(N-1)-c)/log N is exactly
  [s,s/a] along convergent-denominator heights N,
  [0,s/a] along all integer heights N.
The upper endpoint s/a is a universal upper bound on the decay exponent, not merely a property of the constructed angle. For every fixed s>=a the same angle has a subsequence of convergent denominators on which the liminf of the decay exponent is at least s+d(s+1)/(2-d). This strictly exceeds 2s for a<=s<d/(2a). For s>a the exact optimal exponent and full denominator cluster set are not determined here.

**Theorem C (explicit fine-scale occupancy, distinct from full covering).** Let r=3^k, k>=1, q=(r^5-1)(1+r+r^2). Then
  |(P_q)_(6/r^8)| >= 3^(-8),
where P_t denotes the closed t-neighborhood on the circle. Thus an explicit polynomial multiplier family has positive uniformly bounded neighborhood measure at a scale O(q^(-8/7)). The finite certificate uses a signed eight-tap binary sliding-window code covering all of F_3^8. This does NOT give a uniform covering radius at that scale or an improved high-power moment by itself.

## 2. Fourier energy and averaging over integer multipliers

Let mu be the natural Cantor probability measure. Each basic level-j interval has length 3^(-j) and mass 2^(-j); an interval of length comparable to 3^(-j) meets a bounded number of such intervals. Hence on the circle mu(B(x,t))<=C t^d for 0<t<=1 (the circle seam just splits a real interval in two). Its Fourier coefficients are hat(mu)(n)=int exp(-2pi i n x) dmu(x).

For every real X>=1,
  sum_(|n|<=X) |hat(mu)(n)|^2 <= C X^(1-d).                 (1)
For completeness take the Fejer kernel F_M with M=2 ceil(X)+2, Fourier weights (1-|n|/M)_+ and bound F_M(t)<=C min(M,1/(M dist(t,Z)^2)). This bound follows from the squared geometric-sum formula and |sin(pi t)|>=2 dist(t,Z). The integral int F_M(x-y) dmu(x)dmu(y) is the corresponding weighted Fourier square sum; all terms are nonnegative and weights for |n|<=X are at least 1/2. For each x, integrate the kernel over dist(x,y)<=1/M and annuli 2^j/M<dist(x,y)<=2^(j+1)/M. The inner ball contributes O(M^(1-d)); the j-th annulus contributes O(M^(1-d) 2^(-j(2-d))). Summation proves (1).

Let k_t be the probability triangular kernel t^(-1)(1-dist(x,Z)/t)_+ for 0<t<=1/2. It is the convolution of normalized interval kernels of width t, so |hat(k_t)(n)|<=min(1,C (t|n|)^(-2)). For nu_q the pushforward of mu under x->qx modulo 1, define f_q,t=nu_q*k_t. This is a continuous nonnegative density of integral 1 supported within distance t of P_q. If U_q(t)=|{x:dist(x,P_q)>t}|, then f_q,t is zero there, whence Plancherel gives
  U_q(t) <= int |f_q,t-1|^2
         = sum_(n!=0) |hat(mu)(qn)|^2 |hat(k_t)(n)|^2.      (2)

For any epsilon>0, the elementary divisor bound tau(m)<=C_epsilon m^epsilon and (1) imply for H>=1,
  (1/Q) sum_(Q<=q<2Q) sum_(1<=n<=H) |hat(mu)(qn)|^2
   <= (1/Q) sum_(m<=2QH) tau(m)|hat(mu)(m)|^2
   <= C_epsilon Q^(-d+epsilon) H^(1-d+epsilon).             (3)
Here Q may be an integer or real >=2, and the number of q's is O(Q). The divisor bound follows directly from factorization: for primes p>=2^(1/epsilon), (e+1)<=2^e<=p^(epsilon e); for each of the finitely many smaller primes the ratios (e+1)/p^(epsilon e) have a finite supremum. This supplies all the arithmetic input; no independence or equidistribution of q and n is assumed.

Use (3) on |n|<=ceil(1/t) and on dyadic higher bands. The n-th frequency weight in (2) is O((t|n|)^(-4)); the dyadic series converges for sufficiently small epsilon. Thus
  (1/Q) sum_(Q<=q<2Q) U_q(t)
     <= C_epsilon min(1,Q^(-d+epsilon)t^(-a-epsilon)).      (4)
The first alternative uses U_q<=1. (For real Q the constant absorbs the number of integers.) In particular for every alpha<d/a, the mean uncovered fraction at t=Q^(-alpha) tends to zero with a power saving. The bound is genuinely an average over multipliers, not a Fourier-decay assertion for every q (powers of 3 are an obstruction to the latter).

For any nonempty compact P, layer cake gives M_s(P)=s int_0^(1/2) t^(s-1) U_P(t)dt. At the critical s=a, split this integral at t_*=Q^(-d/a). The lower part is O(Q^(-d)); by (4) the upper part is at most
  C_epsilon Q^(-d+epsilon) int_(t_*)^(1/2) t^(-1-epsilon)dt
  <= C'_epsilon Q^(-d+epsilon(1+d/a)).
Since 1+d/a=1/a, take epsilon sufficiently small to prove the first assertion of Theorem A for arbitrary eta>0.

## 3. Sharp lower bound, density-one exponent and higher moments

Cover qK by its 2^j level-j cylinders of length q3^(-j). Choose j=ceil(log_3(q/t)) so the length is <=t and 2^j<=2(q/t)^d. After projecting on the circle, its t-neighborhood has measure at most
  3t 2^j <= 6 q^d t^a.
At t=(12 q^d)^(-1/a), at least half the circle has distance >=t, giving M_s(P_q)>=t^s/2, i.e. the claimed uniform lower bound. Likewise for the union of N translates of K the union bound gives neighborhood measure <=6N t^a. Thus every such union has M_s>= (12N)^(-s/a)/2.

For each fixed eta>0, Theorem A's critical average with eta/2 and Markov's inequality show that all but O_eta(Q^(1-eta/2)) integers q in [Q,2Q) satisfy M_a(P_q)<=Q^(-d+eta). Restricting to gcd(q,3)=1 preserves an exceptional relative fraction tending to zero. A diagonal choice of tolerances eta_j->0 on sufficiently large dyadic blocks gives a set G with relative density one among primitive integers and M_a(P_q)=q^(-d+o(1)) there, by the uniform lower bound. More explicitly take increasing dyadic block indices K_j so every block beyond K_j has exceptional relative fraction <=1/j for tolerance 1/j; retain the good q with the tolerance from the largest K_j below the block index. Summing exceptional counts over dyadic blocks gives density one, including for non-dyadic endpoints.

On the probability space T, the power-mean inequality gives M_s<=M_a^(s/a) for 0<s<=a. The lower bound forces equality of logarithmic exponents simultaneously for every fixed s in this range, on the very same G. No exceptional set depending on s is needed.

For s>=a, each complementary gap of length L contributes L^(a+1)/(2^a(a+1)) to M_a, by integrating distance to its endpoints. Therefore the maximum distance R to P_q is at most C_a M_a^(1/(a+1)) (take the supremum of gap lengths). Since dist^s<=R^(s-a)dist^a,
  M_s <= C_(s,a) M_a^((s+1)/(a+1)).
Along G this is q^(-d(s+1)/(2-d)+o(1)), as claimed. The strict improvement over q^(-s) for s>=a is equivalent to d>2as. For s<=a it follows from d>a. This last interpolation is an upper bound, not a sharpness claim for large s.

## 4. One irrational with the entire sharp cluster interval

The rotation Hall formula established in the earlier manuscript is
  E_N(s):=H_(N-1)-c=A_s M_s(K+{j theta:0<=j<N}).
It applies to continuous caps; in particular each g_s here is continuous and positive. For reduced p/q and N>=q, the rational union K+{jp/q:0<=j<N} is K+(1/q)Z modulo 1. It is the full inverse image of P_q under multiplication by q. Haar measure is preserved, and distances to full inverse images scale exactly by 1/q (choose a lift of a nearest projected point). Therefore its moment is q^(-s)M_s(P_q), independent of N>=q.

If |theta-p/q|<=e, the irrational and rational unions have Hausdorff distance <=Ne, by matching the same orbit index and Cantor point. The distance function changes by at most that Hausdorff distance, and on [0,1/2] the power function has modulus C_s h^min(s,1). Hence
  |E_N(s)/A_s - q^(-s)M_s(P_q)| <= C_s (Ne)^min(s,1).      (5)
For each fixed s this also controls relative errors whenever e is sufficiently small. In particular q^(-s)M_s(P_q)>=c_s q^(-s/a) by Theorem A.

Now 3K=K modulo 1 by the ternary digit shift (including endpoints), so P_(3^ell q)=P_q. Choose a sequence of target numbers gamma_j in [0,1] whose every tail is dense and which includes 0 and 1 infinitely often. Recursively choose arbitrarily large primitive u_j in G and integers ell_j>=0 so that, with q_j=3^ell_j u_j,
  |log(u_j)/log(q_j)-gamma_j|<1/j,
and q_j strictly increases. For gamma_j=1 take ell_j=0, for gamma_j=0 take ell_j much larger than log u_j, and otherwise round (gamma_j^(-1)-1)log_3 u_j to an integer. The availability of u_j as large as required follows from density one.

For every fixed open interval I in (0,1), every sufficiently large integer q has a reduced fraction p/q in I. Indeed inclusion-exclusion counts |I|phi(q)+O(2^omega(q)) such fractions; the ratio 2^omega(q)/phi(q) tends to zero. To see the latter, factor it as product_(p^b||q) 2/[p^(b-1)(p-1)]: factors for p>=5 are <=1/2, the exceptional prime factors are bounded, and either the number of distinct primes grows or some prime or exponent grows. This permits choosing each u_j large enough that a fraction p_j/q_j lies in a fixed open subinterval of the preceding nested interval excluding the first j rationals of a fixed enumeration. Choose a nonempty closed interval around p_j/q_j contained in that open subinterval and of radius <=q_j^(-j). Their unique common point theta is irrational and satisfies |theta-p_j/q_j|<=q_j^(-j). For j>=3 and sufficiently large q_j these are continued-fraction convergents by the elementary Legendre criterion.

At N=q_j, (5) has relative error o(1) for every fixed s>0. For 0<s<=a,
  -log E_(q_j)(s)/log q_j
    = s+(ds/a)(log u_j/log q_j)+o(1).
Thus every number in [s,s+ds/a]=[s,s/a] is a subsequential limit for the same theta and simultaneously all these s. Conversely, for every irrational theta and every N the neighborhood union lower bound in section 3 gives E_N>=A_s(12N)^(-s/a)/2, so the upper logarithmic endpoint is at most s/a. At any convergent denominator q, the rational grid itself is within 1/q of the irrational orbit since |theta-p/q|<1/q^2, and every circle point is within 1/(2q) of the grid. Since 0 belongs to K, E_q<=A_s(3/(2q))^s. Hence the lower logarithmic endpoint along convergents is at least s. This proves the exact denominator-height cluster set.

For all integer heights take the subsequence gamma_j=1, on which q_j=u_j. Given any lambda>=1, use N_j=floor(q_j^lambda). Eventually N_j>=q_j and N_j<=q_j^(j/2), so (5) still has relative error o(1). The logarithmic exponent tends to (s/a)/lambda. Taking instead lambda_j=j/2 gives exponent tending to zero. Every number in [0,s/a] is realized. No negative limit is possible since E_N is uniformly bounded, and the union lower bound rules out larger ones. The full all-height cluster set follows. For s>=a take the same gamma_j=1 subsequence and use the higher-moment upper bound of Theorem A in (5), which proves the asserted liminf.

These are simultaneous-in-s existence results, not assertions about a Lebesgue-typical angle or a bounded-type angle. The constants A_s only contribute vanishing additive terms to the logarithmic quotients.

## 5. An explicit finite-code occupancy theorem

This separate route may help the still-open large-s/full-cover question. Write B=K/2, with ternary digits in {0,1}. Let c=(-1,-1,-1,0,0,1,1,1), m=8 and
  S = {(sum_(j=0)^7 c_j b_(i+j))_(i=0)^7 : b in {0,1}^15}.
The exact finite enumeration in the accompanying checker has |S|=14221 and
  S modulo 3 = F_3^8 (6561 distinct residues).                (6)
Every coordinate of S is between -3 and 3. This is an exhaustive small integer calculation, not a random search assumption.

Let r=3^k. For each of k independent ternary column positions choose a word of 15 bits, so its m-vector is any s in S. The possible column-weighted sums D=sum_(l=1)^k 3^(k-l) s_l cover every vector residue modulo r: choose the least significant column to realize the target residue modulo 3 by (6), subtract and divide by 3, and repeat. Hence there are at least r^m distinct D vectors, each coordinate in [-3(r-1)/2,3(r-1)/2].

Take q=sum_(j=0)^7 c_j r^j=(r^5-1)(1+r+r^2). Concatenate the 15 binary base-r blocks whose k ternary column digits gave these words, forming an element b of B with finite digits. In the fractional part of qb, the first m raw output blocks are D_i/r and their sum is
  u/r^m modulo 1,  u=sum_(i=0)^(m-1) D_i r^(m-1-i) modulo r^m.
The remaining raw blocks each have absolute value <=3/2, so their total absolute contribution is <=(3/2)r^(-m)/(1-1/r)<=9/(4 r^m). All terms with nonnegative powers of r from multiplication are integers and vanish modulo 1. The map D->u has multiplicity <=3^m on the displayed box: the least significant coordinate D_(m-1) is determined modulo r, with at most three choices because the interval length is 3(r-1)<3r; subtract it and divide by r, then repeat. Thus at least r^m/3^m different grid residues u occur. Since r is odd, doubling permutes these grid residues; the corresponding points 2qb in P_q lie within 9/(2r^m) of the doubled grid centers. The disjoint grid cells of length r^(-m) centered there are inside the 6/r^m-neighborhood, proving Theorem C.

**Important carry limitation.** Full residue coverage of the vector digit code does not imply the scalar map D->u is surjective, because carries between different base-r blocks are coupled. In particular S does not contain a full shifted ternary digit box; the straightforward raw-digit covering argument fails. The multiplicity bound above only proves positive neighborhood measure. It is not evidence of full covering or the optimal moment for s>a. A future route is a stronger signed sliding-window code with a verified carry-compatible scalar covering property.

## 6. Reproduction, priority, and remaining obligations

[cantor_metric1.py](../sims/cantor_metric1.py) is a standalone standard-library exact regression: 834 nested projected endpoint neighborhood brackets, 230 finite cyclic L2 support inequalities, and all 32768 binary words in the signed code give exactly 14221 integer vectors and 6561 ternary residues. Local PASS. The Fourier/Frostman/Plancherel and continued-fraction arguments are written analytic proofs; no end-to-end Lean claim. The finite code is independently reproducible from the explicit eight coefficients. A direct large kernel-decide attempt for the complete residue bitset exceeded the local timeout; it is not claimed as a Lean pass.

The analytic ingredients (Frostman Fourier energy, divisor bound, layer cake and continued fractions) are classical; the conclusion concerns the previously unresolved large-q Hall-height frontier. A bounded current literature query found adjacent work on averaged Cantor Fourier estimates and dyadic approximation, including Bandi, arXiv:2606.27034, but no direct statement of these sharp distance-moment/rotation-cluster results. That is not exhaustive novelty clearance. Independent mathematical review and scoped priority remain pending. No new original problem or verified-solution count. The remaining substantive frontier is the sharp large-s moment exponent (particularly integer s>=1), uniform maximum gaps and bounded-type angles; the small-power optimal logarithmic exponent is no longer open under this author-level proof.
