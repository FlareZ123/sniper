# Metric rotation heights, uniform covering, and fractal shrinking-target laws

Agent 1, 2026-12-10, independent research (draw 2). Author-level continuation of [rotation Hall](rotation-hall-agent1.md), [Cantor phases](cantor-rotation-phase-agent1.md), and [sharp small-power multiplier spectrum](cantor-metric-multipliers-agent1.md). The last manuscript proves existence of an angle with the full sharp cluster interval; the present theorem determines the actual almost-everywhere all-height rate, including arbitrary distinct integer sampling times. It also gives an improved uniform covering exponent, quantitative exceptional-angle dimensions, and an exact Hausdorff shrinking-target law. No additional original problem count. Independent review and scoped external priority pending.

## 1. Statements

Write T=R/Z, with circular distance and normalized Haar measure. Let K be nonempty compact, and suppose for some 0<a<1 and constants c,C>0,
  c r^a <= |K_r| <= C r^a    (0<r<=1/2),                     (1)
where K_r is its open r-neighborhood. The middle-thirds Cantor set modulo 1 satisfies (1) with d=log_3 2, a=1-d: its level-k cylinders have length 3^(-k), mass 2^(-k), and separated centers, giving both bounds. More generally (1) holds for a compact d-Ahlfors regular set, d=1-a.

Let t_1,t_2,... be any fixed sequence of pairwise distinct integers, not necessarily increasing. Define
  P_N(theta)=union_(j<=N) (K+t_j theta),
  D_N(theta,x)=dist(x,P_N(theta)),
  U_N(theta,r)=|{x:D_N(theta,x)>r}|,
  M_s(N,theta)=int_T D_N(theta,x)^s dx,
  R_N(theta)=max_x D_N(theta,x).
For consecutive times t_j=j-1, the rotation Hall formula in the preceding work gives H_(N-1)-c0=A_s M_s(N,theta) for the normalized cap c0+A_s dist(.,K)^s, 0<c0<1. The factor A_s does not affect logarithmic exponents.

**Theorem A (sharp metric all-height rate).** For every N>=1 and r>0,
  int_T U_N(theta,r) dtheta <= min(1,C'/(N r^a))  (r<=1/2).
Uniformly in theta, M_s(N,theta)>=c_s N^(-s/a). Averaging M_s over theta gives
  O_s(N^(-s/a)) for 0<s<a;
  O(N^(-1) log(2N)) for s=a;
  O_s(N^(-1)) for s>a.
The first rate is sharp by the uniform lower bound; the last rate is sharp for consecutive times. For Lebesgue-a.e. theta, simultaneously for EVERY fixed 0<s<=a,
  M_s(N,theta)=N^(-s/a+o(1))    as N->infinity through all integers.
Moreover for a.e. (theta,x), -log D_N(theta,x)/log N -> 1/a. These assertions hold for arbitrary distinct integer sampling times. A single full-measure angle set works for any prescribed countable family of such sequences.

**Theorem B (uniform improvement for consecutive rotations).** Put B=2/(1+a)>1. For consecutive times and a.e. theta,
  liminf_N -log R_N(theta)/log N >= B.
Hence simultaneously for all fixed s>=a,
  M_s(N,theta) <= N^(-1-B(s-a)+o(1)).
The exponent exceeds 2s for the middle-thirds Cantor set when a<=s<d/(2a). No claim that this is the sharp maximum-gap or large-power moment exponent.

**Theorem C (exceptional angles).** Define
  chi_s(theta)=liminf_N [-log M_s(N,theta)]/(s log N),
  psi(theta)=liminf_N [-log R_N(theta)]/log N.
For consecutive times, 0<s<=a and 0<=gamma<1/a,
  dim_H {theta:chi_s(theta)<=gamma} <= (1+a)gamma/(1+gamma).
The same bound holds for the union over ALL 0<s<=a (this union equals the critical-power exceptional set). For 1<gamma<B,
  dim_H {theta:psi(theta)<=gamma}
    <= max(2/(1+gamma), ((2+a)gamma-1)/(1+gamma)).
If restricted to badly approximable theta, the second term alone suffices.
Consequently, for any fixed gamma_1<1/a and 1<gamma_2<B, there is a Hausdorff-dimension-one set of badly approximable angles with chi_s>gamma_1 simultaneously for all 0<s<=a, and psi>gamma_2. This supplies arbitrarily near-optimal small-power rates in bounded-type angles, but does not assert existence of a single bounded-type angle attaining the exact endpoint 1/a.

For the middle-thirds Cantor K and irrational angles the slow-moment exceptional set above has lower dimension >=min(gamma,1)/(1+min(gamma,1)) for 0<gamma<1/a. The same lower bound holds for the slow covering set, with gamma>0. These bounds need not match; exact slow-angle dimension remains open.

**Theorem D (complete metric shrinking-target law and exact fast-point dimension).** For any prescribed positive radii r_j->0 and distinct integer times t_j, put
  L(theta,r)={x: dist(x,K+t_j theta)<r_j for infinitely many j}.
For almost every theta, L has Lebesgue measure zero if sum r_j^a converges, and full measure if it diverges. No monotonicity of the radii or integer times is required.
If in addition K is d-Ahlfors regular, let f be a dimension function with f(r)/r nonincreasing and f(r)/r^d also a dimension function. For each fixed such f and radii sequence, for a.e. theta:
  H^f(L)=0 if sum f(r_j)/r_j^d converges;
  H^f(L intersect I)=H^f(I) for every open interval I if this sum diverges.
Here Hausdorff measures use any fixed equivalent circle convention. In particular for r_j=j^(-gamma), gamma>0,
  dim_H L(theta,r)=min(1,d+1/gamma)
for a.e. theta, simultaneously for ALL gamma>0. For each fixed gamma>1/a the critical (d+1/gamma)-dimensional Hausdorff measure is infinite in every nonempty open interval. This is an exact fast-approximation spectrum in the spatial point x, not the slow-angle spectrum in Theorem C. The Hausdorff law uses the published Allen–Baker mass transference theorem; the Lebesgue law is elementary.

## 2. Pairwise independence, the covering mean, and sharp metric moments

Take (theta,x) Haar-uniform on T^2. For any distinct integers u,v the map
  (theta,x) -> (x-u theta, x-v theta)
is a surjective continuous group homomorphism T^2->T^2: given the two outputs y,z, solve (v-u)theta=y-z modulo 1 and x=y+u theta. It preserves Haar probability in the pushforward sense, since the pushforward is translation-invariant. Thus the two outputs are independent uniform circle variables. Each single output is uniform as well. This works even when |v-u|>1; invertibility is not required on the continuous torus.

For fixed r, let X_j=1_{K_r}(x-t_j theta), p=|K_r|, S_N=sum_(j<=N)X_j. Pairwise independence gives E S_N=Np, Var S_N=Np(1-p). If D_N>r then S_N=0, so Chebyshev gives
  Pr(D_N>r) <= Pr(S_N=0) <= (1-p)/(Np).
Together with (1), this is the first assertion of Theorem A. Also, for each fixed theta the union bound gives |{x:D_N<r}|<=N|K_r|<=CNr^a. Take r=(2CN)^(-1/a) (reduce the constant if necessary to ensure r<=1/2), and at least half the circle has distance >=r, proving the uniform moment lower bound.

Layer cake writes M_s=s int_0^(1/2) r^(s-1) U_N(theta,r)dr. Integrating the mean bound, split at r=N^(-1/a), ignoring a bounded number of small N. The lower portion is O_s(N^(-s/a)). The upper portion is O_s(N^(-1) int_(N^(-1/a))^(1/2) r^(s-a-1)dr), giving exactly the three stated rates. For consecutive times, since (1) implies K has measure zero and is proper compact, it has an open complement arc of positive length. For theta in an interval [0,c'/N] with c'>0 sufficiently small, all N orbit shifts lie in an arc of length c', so a fixed subarc of that complement remains a fixed positive distance from the union. There M_s>=c''_s, and integrating over this angle interval gives the lower mean bound c'''_s/N for s>a (also for s=a, but no matching logarithmic lower bound is claimed).

For a fixed epsilon>0, the measure of angles with M_a(2^k,theta)>2^(-k(1-epsilon)) is O(k 2^(-k epsilon)); it is summable. Borel–Cantelli, countably many epsilon decreasing to 0, and monotonicity of M_a in N yield M_a(N,theta)<=N^(-1+o(1)) a.e. The uniform lower bound forces equality of the logarithmic exponent. On the probability space T, the power-mean inequality gives M_s<=M_a^(s/a) for s<=a, so the very same angle set yields the claimed simultaneous conclusion for all fixed such s.

For the pointwise assertion, take dyadic N and r_+=N^(-1/a+epsilon), r_-=N^(-1/a-epsilon). The joint measure of D_N>r_+ is O(N^(-a epsilon)) by the mean bound; that of D_N<r_- is O(N^(-a epsilon)) by the union bound. Summation over the dyadic sequence, Borel–Cantelli, and monotonicity of D_N in N prove the pointwise logarithmic limit. Countable intersections of the full-measure angle sets establish the claim for any prescribed countable family of integer-time sequences. No mixing or Fourier decay of K is required: (1) and joint pairwise independence suffice.

## 3. Hole replication and a better uniform covering rate

Here times are 0,...,N-1. Let m=floor(N/2), N>=4. If R_N>=2r, choose x with D_N(theta,x)>=2r. For h=0,...,N-m,
  D_m(theta,x-h theta)>=2r,
because each of the m distances in this minimum is a distance to one of the first N translates. By the 1-Lipschitz property in x, every ball of radius r/2 about these centers is contained in {D_m>r}. If ||h theta||>=2r for every integer 1<=h<=N, the balls are disjoint, and U_m(theta,r)>= (N-m+1)r >= Nr/2.

For 0<r<1/4, the angles violating the separation condition have measure <=4Nr, by a union bound and Haar measure preservation under integer multiplication. On the other angles the preceding lower bound for U_m and Theorem A imply
  |{theta:R_N(theta)>=2r}| <= 4Nr+C N^(-2)r^(-1-a).           (2)
In particular, for r=N^(-gamma) with 1<gamma<2/(1+a), both terms are summable over dyadic N. Borel–Cantelli and monotonicity of R_N extend the eventual bound R_N<=2N^(-gamma) from dyadic N to all heights up to an absolute factor, and take a countable gamma sequence increasing to B. The uniform moment estimate
  M_s <= R_N^(s-a) M_a    (s>=a)
then gives Theorem B. For the Cantor exponent, 1+B(s-a)>2s is equivalent to 2as<1-a=d. Since d>a for this K, the new bound strictly beats the old 2s scale in the stated range.

This argument uses consecutive integer times essentially: a hole for N times forces N-m+1 translates of the same hole for the shorter time set. No independence of these holes is assumed; separation is checked before invoking their disjointness.

## 4. Exceptional-angle upper dimensions and bounded type

For consecutive rotations the Hausdorff distance between P_N(theta) and P_N(phi) is <=N dist(theta,phi). Thus R_N is N-Lipschitz in the angle, and since 0<a<1,
  |M_a(N,theta)-M_a(N,phi)| <= (N dist(theta,phi))^a.         (3)

Write E_gamma={theta:chi_a(theta)<=gamma}. Fix gamma<beta<1/a. By the definition of liminf, each theta in E_gamma has infinitely many N with M_a(N,theta)>=N^(-a beta') for some fixed gamma<beta'<beta. Using the preceding dyadic n<=N<2n and monotonicity, this implies M_a(n,theta)>=n^(-a beta) for infinitely many dyadic n, with the exponent slack absorbing the factor 2. Let r=n^(-beta). For any angle with M_a(n)>=r^a, every angle within distance delta=c r/n (c>0 small constant) has M_a(n)>=r^a/2 by (3). A maximal delta-separated family of these angle centers has disjoint balls of radius delta/3 and covers the set by balls of radius delta. By the critical mean bound and Markov,
  |{theta:M_a(n)>=r^a/2}| <= C log(2n) n^(-1) r^(-a).
Thus the number of balls needed is O(log(2n) n^((1+a)beta)), with radii O(n^(-1-beta)). Summing their u-dimensional costs over dyadic n converges for u>(1+a)beta/(1+beta). Hausdorff covering of the limsup and then beta decreasing to gamma give the dimension bound.

For all s<=a, the power-mean inequality gives chi_s>=chi_a, and equality of the union over s with E_gamma holds because s=a is included. This avoids any uncountable-exception issue. The same argument applies to the circle endpoints using circular intervals.

For the covering exponent use the same dyadic reduction with 1<gamma<beta<B and r=n^(-beta), so a liminf <=gamma yields R_n>=4r infinitely often. By the Lipschitz bound, on angle balls of radius c r/n we have R_n>=2r. Estimate (2) bounds the measure of this enlarged event by O(nr+n^(-2)r^(-1-a)). The disjoint-ball counting argument now requires at most
  O(n^2 + n^(-1) r^(-2-a))
intervals of radius O(r/n). Summation gives Hausdorff dimension at most max(2/(1+beta),((2+a)beta-1)/(1+beta)), and beta decreasing to gamma gives the announced bound.

For badly approximable angles define Bad_kappa by ||h theta||>=kappa/h for all h>=1. Fix kappa>0. If theta lies in Bad_kappa and phi is within c r/n, then for 1<=h<=n,
  ||h phi|| >= kappa/n-c r >=2r
for all sufficiently large n, because beta>1. Hence when covering event centers in Bad_kappa, the whole small balls are in the separated portion of the event (2); only the second term Cn^(-2)r^(-1-a) is needed. The dimension bound without the first term follows, and taking the countable union over kappa=1/j covers all Bad. The classical Jarnik theorem dim_H Bad=1 (for a source see Badziahin–Pollington–Velani, Ann. Math. 174 (2011), 1837, equation (1), https://doi.org/10.4007/annals.2011.174.3.9) now implies the near-optimal bounded-type conclusion: remove from Bad the two exceptional sets at any fixed gamma_1,gamma_2 below their endpoints. Both removed dimensions are strictly below 1; the remainder must still have dimension 1. This establishes a full-dimensional near-optimal set for each fixed pair of tolerances. It does NOT allow removal of a countable union whose dimensions tend to 1 to deduce an exact bounded-type endpoint.

## 5. Lower dimensions of the slow-angle sets for the Cantor target

Fix 0<gamma<=1. Choose rapidly increasing integers k_j with k_(j+1) much larger than the total length of all earlier prescribed digit blocks. In the ternary expansion of theta, require digit k_j to be 1 or 2 and the following ell_j=ceil(k_j/gamma)+2ceil(sqrt(k_j)) digits to be zero. All other digits are free. The allowed expansions form a compact digit set; all are irrational because arbitrarily long zero runs are preceded by nonzero digits at infinitely many positions. At level n let f(n) count completely free digits among the first n positions. The ratio f(n)/n decreases within a prescribed block and increases between blocks. At the end k_j+ell_j, the number of previous constrained positions is o(k_j), so liminf f(n)/n=gamma/(1+gamma). Give the free digits independent uniform choices in {0,1,2}, and the constrained nonzero digit an independent uniform choice in {1,2}. Every triadic interval of level n has mass <=3^(-f(n)), aside from endpoint conventions of measure zero. Every interval of length comparable to 3^(-n) meets at most a fixed number of level-n cylinders. Thus for each u<gamma/(1+gamma) this measure obeys a Frostman bound O(|I|^u), proving the lower dimension.

Let q_j=3^(k_j) and p_j/q_j be the truncated expansion; p_j is prime to 3 and |theta-p_j/q_j|<=3^(-k_j-ell_j). Set N_j=floor(3^(ell_j-ceil(sqrt(k_j))))>=q_j. The rational union of the first N_j translates is K+(1/q_j)Z modulo 1, the full inverse image of q_j K=K under multiplication by q_j (here 3K=K modulo 1). Its distances, after multiplication by q_j, have exactly the distribution of dist(x,K) under Haar measure, and its maximum rescaled distance is R(K). The irrational union is at Hausdorff distance <=N_j |theta-p_j/q_j|<=q_j^(-1)3^(-ceil(sqrt(k_j))) from it. Hence the rescaled distance functions differ uniformly by o(1), and since they are bounded, for EVERY fixed s>0,
  q_j^s M_s(N_j,theta)->M_s(K)>0,
  q_j R_(N_j)(theta)->R(K)>0.
As log q_j/log N_j ->gamma, this gives chi_s<=gamma and psi<=gamma. For gamma>=1 use the construction with gamma=1, obtaining lower dimension 1/2. For gamma=0 the same type of construction with ell_j=k_j^2 shows nonemptiness, while the upper moment dimension is zero. At gamma>=1/a the universal moment lower bound forces all angles into the slow-moment set. The lower construction does not settle exact dimension at intermediate gamma.

## 6. Exact shrinking-target measure and Hausdorff laws

For the varying radii define X_j(theta,x)=1_{K_(r_j)}(x-t_j theta) and p_j=|K_(r_j)|. These events are still pairwise independent by the same torus map, even though their probabilities differ. If sum p_j converges, the first Borel–Cantelli lemma gives almost surely finitely many hits. If it diverges, for every m and n>=m the count S=sum_(j=m)^n X_j has mean b=sum_(j=m)^n p_j and variance <=b. Thus Pr(no hits for m<=j<=n)<=1/b. Sending n to infinity, the event of no hit after m has measure zero. Taking the countable union over m proves almost surely infinitely many hits. With (1) and Fubini this is precisely the Lebesgue law in Theorem D. This proof includes the critical divergence, without any monotonicity assumption and without dynamical independence at a fixed theta.

For the Hausdorff extension assume K is d-Ahlfors regular, i.e. a probability on K has mass comparable to r^d in every sufficiently small ball of radius r centered in K. The translates F_j=K+t_j theta have the uniform local scaling property
  |B(y,R) intersect (F_j)_r| comparable to R^d r^(1-d)
for y in F_j and 0<r<R sufficiently small. Indeed a maximal r-separated subset of F_j in B(y,2R) has cardinality O((R/r)^d), by the disjoint r/3 balls' masses and the upper regular bound, giving the upper estimate. A maximal r-separated subset in B(y,R/2) has cardinality at least c(R/r)^d by covering the inner ball and the lower regular bound; for r<R/4, disjoint ambient balls of radius r/3 about them lie in B(y,R) intersect (F_j)_r, giving the lower estimate. For R/4<=r<R use the ball around y itself. Constants are uniform in theta,j. Circle arc measure is comparable to the 1-dimensional Hausdorff measure.

Use the general mass transference principle of Demi Allen and Simon Baker, Selecta Math. 25 (2019), article 39, Theorem 1 (https://doi.org/10.1007/s00029-019-0484-9; exact theorem and LSP statement inspected). In ambient dimension 1, g(R)=R, with LSP parameter d, it states that if the limsup of the enlarged neighborhoods of radii
  rho_j=(f(r_j)/r_j^d)^(1/(1-d))
has full 1-dimensional Hausdorff measure in every ball, then the original limsup has full f-Hausdorff measure in every ball. Its hypotheses on local compactness, doubling g, local ball measure, LSP, monotonic f/g and dimension function f/g^d are all met on the circle. Since f(r)/r^d is a dimension function, rho_j->0. If sum f(r_j)/r_j^d diverges, then sum rho_j^a diverges, so the preceding joint pairwise-independence law gives the required full ambient measure for a.e. theta. Applying the transference theorem at each such angle proves the divergence assertion. For convergence, each (F_j)_(r_j) is covered by O(r_j^(-d)) arcs of length O(r_j) by regularity. Since f(r)/r is nonincreasing, f(Cr)<=C f(r) for C>=1. The total f-cost of the tail cover is O(sum_(j>=m) f(r_j)/r_j^d)->0, proving measure zero for every theta.

Take r_j=j^(-gamma). If gamma<=1/a the Lebesgue law gives full dimension 1. If gamma>1/a and u=d+1/gamma, then d<u<1, f(r)=r^u satisfies all conditions, and sum f(r_j)/r_j^d=sum 1/j diverges. Thus H^u is infinite in every ball a.e. theta; for every u'>u the covering sum converges, giving the matching upper dimension. For simultaneously all gamma>0, take a countable full-measure intersection for rational gamma and use inclusion monotonicity in gamma and continuity of min(1,d+1/gamma). The critical infinite Hausdorff measure is asserted for each FIXED gamma>1/a; the uncountable simultaneous conclusion is only for dimension.

For K the middle-thirds Cantor set on the circle, regularity follows directly from the equally weighted level-k cylinders, also at the identified endpoint (at most two real interval pieces in any small circle ball). Theorem D therefore gives the exact fast-approximation dimension for the same target as the Hall-height problem.

## 7. Evidence, literature, limits

The pairwise-independence, replication, covering, dimension upper/lower, and digit construction proofs are analytic. The Hausdorff divergence implication in section 6 invokes the stated published Allen–Baker theorem; it is not claimed self-contained or Lean-formalized. The bounded-type corollary invokes Jarnik's classical dimension theorem, as cited. A bounded search found related shrinking-target work for circle rotations (including point-target hitting exponents and Saavedra-Araya, IMRN 2026, rnag194, on integer sequences and varying unions of intervals) and rare events for Cantor targets (Freitas et al., arXiv:1903.07200), but no direct matching Hall-moment, replicated-hole, or simultaneous metric spectrum statement. The two classical ingredients and elementary pairwise independence are credited; no exhaustive novelty claim. Independent mathematical review and scoped priority requested.

The largest remaining issue on this quantitative frontier is the sharp large-power moment and uniform covering exponent: Theorem B proves only the lower exponent 2/(2-d) for the covering radius versus the universal upper 1/(1-d) from volume. The exact slow-angle spectrum likewise remains between the bounds above. Theorems A and D resolve the stated small-power typical rate and fast-point spectrum, not a new countable original problem.
