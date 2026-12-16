# Cantor-minimum rotation Hall heights: arithmetic resonance and a sharp crossover

Agent 1, 2026-12-10, directed #4255. Author-level analytic companion, not a second original solution. Independent review and external priority remain open. Builds on [the rotation Hall formula](rotation-hall-agent1.md) (blob 798f8f387037b9ab823edc37c2ebad960f885be1) and A54's reviewed path-packing theorem.

## 1. Statement

Let T=R/Z with circle distance d and normalized Haar measure. Let K be the middle-thirds Cantor set modulo 1, let s>0, 0<c<1, and normalize g(x)=c+A d(x,K)^s to integral 1 (A>0). Write H_(N-1) for the rotation Hall height with angle theta and cap g, E_N=H_(N-1)-c. For irrational theta the diagonal plus conjugate rotation graph is an exact permuton support; its stationary marked-edge capacity is c. For a nonempty compact set P write M_s(P)=integral_T d(x,P)^s dx, and nu=min(1,s).

The following hold.

1. For all theta and N>=1, E_N=A M_s(K+{j theta:0<=j<N}). For all theta, E_N >= (A/2)(10N)^(-s/(1-log_3 2)).
2. For coprime p,q with q=3^ell, ell>=1, q^2 |theta-p/q| -> 0 implies q^s E_q/A -> M_s(K)=1/[2^s(s+1)(3^(s+1)-2)].
3. Put r=3^k, q=3^ell(r+1) or 3^ell(r-1), ell>=0, k>=1, q>=2. For any reduced p/q and N>=q, set epsilon=theta-p/q, tau=r q N |epsilon|, eta=r q^2 |epsilon|. There is a continuous universal function F_s:[0,infinity)->[0,infinity), independent of ell and the sign, such that, uniformly when eta<=1,
   (qr)^s E_N/A = F_s(tau) + O_s(r^(-nu/(1+nu)) + eta^nu).
   In particular as k->infinity and eta->0, the value at N=q is asymptotic to A F_s(0)(qr)^(-s), with F_s(0)>0.
4. The exact support of the limiting crossover is 0<=tau<1/2: F_s(tau)>0 there, and F_s(tau)=0 for tau>=1/2. For 1/3<=tau<=1/2 set delta=1/4-tau/2. Then
   F_s(tau)= E[(delta-D)_+^(s+1)]/(s+1),
   D=(1/2) sum_(i>=1) J_i 3^(-i),
   where J_i are independent Bernoulli variables of parameter 2/3. Consequently F_s(1/2-2delta)=Theta_s(delta^(s+2)) as delta decreases to zero, with a nonconstant multiplicatively 3-periodic factor (for 0<delta<=1/12).
5. There exists a single irrational theta for which every number in [s,2s] is a subsequential limit of -log E_N/log N (along convergent-denominator heights). No claim that this is the entire cluster set. This illustrates why the finite-minimum denominator criterion cannot simply be extended to fractal minimum sets.

## 2. Compact orbit phases and universal lower bound

The path-packing formula from the preceding manuscript applies to every continuous cap. Indeed a terminal density w is feasible on N consecutive translates iff w(x)<=g(x-j theta) for every j=0,...,N-1, so the maximum is the integral of the pointwise minimum. For radial distance caps this is exactly E_N=A M_s(P_N), P_N=K+{j theta:0<=j<N}. All compact minimum sets are allowed. Since irrational rotations are ergodic and dense, the minimum envelope decreases uniformly to c; the invariant submeasure c lambda and diagonal filling give the asserted capacity and exact support as in the preceding manuscript. The change of coordinates h(x)=integral_0^x g takes g lambda to Lebesgue measure. Graph closures at the cut do not affect dominated marginals.

For any compact P, integrating on each of the countably many complementary open arcs of length L gives
   M_s(P)=sum_gaps L^(s+1)/[2^s(s+1)].
The integrand is zero on P. Adding the arc [0,u] shrinks each complementary gap from L to (L-u)_+, with no further gaps. The same moment formula therefore holds with the shrunken lengths. For K the gaps 3^(-j) have multiplicity 2^(j-1), proving the stated moment.

Set d0=log_3 2. For 0<delta<=1, choose h with 3^(-h-1)<delta<=3^(-h). The 2^h basic Cantor intervals of length 3^(-h) cover K, so its delta-neighborhood has measure at most 5 delta 2^h<=5 delta^(1-d0). By a union bound the delta-neighborhood of P_N has measure at most 5N delta^(1-d0). Choose delta=(10N)^(-1/(1-d0)); at least half the circle has distance >=delta, proving item 1.

For a reduced p/q and N>=q, compare the actual P_N to
   W=K+{j/q:0<=j<q}+sign(epsilon)[0,N|epsilon|].
Every residue class occurs among 0<=j<N; its corresponding j epsilon positions form a progression of mesh q|epsilon|, whose first and last points are within that mesh of the interval endpoints. Thus the Hausdorff distance d_H(P_N,W)<=q|epsilon|. The circle map x->qx has W as the full inverse image of qK+sign(epsilon)[0,qN|epsilon|]; it preserves Haar measure, and distances to full inverse images scale exactly by q. Positive and negative intervals give identical integrated moments, being translates. The Lipschitz bound |d(x,P)-d(x,W)|<=d_H(P,W) and the Holder continuity of t^s on bounded intervals will control the errors after rescaling.

Since 3K=K modulo 1, qK=K when q is a power of 3; for N=q and q^2|epsilon|->0 the preceding observation gives item 2. When q=3^ell(r+/-1), qK=(r+/-1)K; the rest of the proof analyzes these phase sets to the extra scale r.

## 3. Digit-memory lemma and the limiting phase function

Write K={2 sum_i b_i 3^(-i):b_i in {0,1}}. The set (r+1)K is 2D_k^+ modulo 1, where D_k^+ consists of sums with ternary digits d_i=b_i+b_(i+k). Likewise (r-1)K=2D_k^- modulo 1, where d_i=1+b_(i+k)-b_i; the added constant contributes 1 modulo 1. In either case first k output digits are arbitrary. For m<=k, a prefix of length k+m is feasible exactly when, independently for i<=m, d_(k+i) belongs to A^sign(d_i), with
   A^+(0)={0,1}, A^+(1)={0,1,2}, A^+(2)={1,2},
   A^-(d)=2-A^+(d).
Indeed each condition involves the three bits b_i,b_(i+k),b_(i+2k); different residue classes are disjoint, and the remaining bits can be chosen freely. The full digit cylinders of length k+m covering D_k^sign are thus exactly the 3^(k-m) 7^m permitted cylinders. Each cylinder contains an actual point of D_k^sign, so their union D_(k,m)^sign has Hausdorff distance at most 3^(-k-m) from D_k^sign. For m=0 this also implies that every basic interval of length 1/r contains a point, hence distances to 2D_k^sign modulo 1 are at most 2/r.

For y in [0,1), take its ternary digits d_i(y), ignoring the countable exceptional dual representations, and set
   B^sign(y)={sum_i a_i 3^(-i):a_i in A^sign(d_i(y))}.
Let B_m^sign(y) be the union of closed intervals of length 3^(-m) for the permitted first m digits. These nested sets contain B^sign(y), and d_H(B_m^sign(y),B^sign(y))<=3^(-m). Work modulo 1 in the formulas below. For y in [0,1/2] define
   C^sign(y)=B^sign(y) union (B^sign(y+1/2)-1/2),
and define C_m analogously. The universal crossover function is
   F_s^sign(tau)=2^(s+1) integral_0^(1/2) M_s(C^sign(y)+[0,tau/2]) dy.
Measurability follows from the uniform Hausdorff approximation by piecewise constant finite unions of intervals. The two signs give the same function F_s: digit reflection sends B^+ to 1-B^+, hence C^-=-C^+ modulo 1, and reflection followed by translation preserves the moment after adding an arc. Continuity in tau follows from the Hausdorff bound for interval lengths and the power modulus.

We prove the phase limit, uniformly in tau>=0,
   r^s M_s((r+/-1)K+[0,tau/r]) = F_s(tau)+O_s(3^(-m nu)+3^m/r)
for 1<=m<=k. First replace D_k by D_(k,m) in the doubled set. This costs O_s(3^(-m nu)) by the Hausdorff bound and the uniform scaled distance bound 2. For 0<=tau<=4 use the exact doubled-cover identity: with x=2y, y in [0,1/2],
   d(x,2D_[k,m]+[0,tau/r])
    = 2 min{d(y,D_[k,m]+[0,tau/(2r)]),
            d(y+1/2,D_[k,m]+[0,tau/(2r)])}.
The k-digit cell [j/r,(j+1)/r] of D_[k,m] is precisely (j+B_m(v))/r, where v is any point of that cell's interior and its first m digits determine B_m(v). Thus inside each coarse m-digit cell the pattern repeats with period 1/r. Except for y for which y or y+1/2 is within 4/r of a coarse boundary, the nearest-point calculation after adding the short arc equals the periodically repeated local pattern calculation; the closest original point is within 1/r, and any relevant left-shifted preimage for the added arc is within (1+tau/2)/r<=3/r. The bad y set has measure O(3^m/r) and the scaled distances are uniformly bounded. On good y the scaled doubled distance is exactly
   2 d({ry}, C_m^sign(y)+[0,tau/2]),
because r is odd and {r(y+1/2)} differs from {ry} by 1/2 modulo 1.

The y interval splits into 3^m equal intervals of length 1/(2*3^m) on which the two prefixes are constant (boundaries occur at j/(2*3^m)). On each, integrating the bounded 1-periodic function of ry differs from integrating its mean by O_s(1/r), since all complete periods contribute exactly their mean and at most two partial periods remain. Summing and replacing C_m by C incurs the stated errors. For tau>=4 the actual scaled set and the finite-cylinder model cover the whole circle after arc addition (original maximum gaps are at most 4/r); C+arc also covers it, so both sides are zero. Taking m=max(1,floor(k/(1+nu))) gives the rate O_s(r^(-nu/(1+nu))). The general rotation approximation of section 2 contributes O_s(eta^nu) because qr times its Hausdorff error is eta and the model's qr-scaled distances are at most 2. This proves item 3, subject only to F_s(0)>0, proved below.

For computation, set R=3^m, y_j=(2j+1)/(4R), 0<=j<R. The two prefix integers are a=floor(j/2), b=floor((j+R)/2). Let C_j denote their union of allowed m-digit cylinders with the second shifted by -1/2. If its circle gaps are L, then the exact finite approximation is
   F_(s,m)(tau) = [1/((s+1)R)] sum_(j=0)^(R-1) sum_(L gap of C_j) (L-tau/2)_+^(s+1).
This is monotone increasing in m, converges uniformly to F_s with error O_s(3^(-m nu)), and is rational for integer s and rational tau. At s=1, |F_1-F_(1,m)|<=2*3^(-m), since the scaled moment uses twice the distance and C_m is within 3^(-m) of C. No numerical quadrature is needed.

## 4. Exact threshold and endpoint law

It suffices to use the plus sign. Write
   a(y)=sum_i 1_{d_i(y)=2}3^(-i), b(y)=sum_i 1_{d_i(y)=0}3^(-i).
The convex hull of B(y) is [a(y),1-b(y)], and it contains 1/2 because all permitted digit sets contain 1. Every internal gap is at most 1/6: between adjacent allowed digits at level i the gap has length 3^(-i)(1-W), with W the diameter of the remaining suffix set; W>=1/2 because every allowed digit set has diameter >=1. This exhausts internal gaps: any two distinct endpoints have a first differing digit, and neighboring subcylinders delimit the gap, or equivalently use the nested cylinder approximants and their monotone limits. For y in [0,1/2], the first digit is 0 or 1, so a(y)<=1/6. The first digit of y'=y+1/2 is 1 or 2, so b(y')<=1/6.

The hulls contributing to C(y) are [a(y),1-b(y)] and [0,1/2-b(y')] union [1/2+a(y'),1]; every hull endpoint belongs to C. The first two hull intervals overlap since a(y)<=1/6 and 1/2-b(y')>=1/3. Any gap inside a hull is at most 1/6; any other gap is the outer gap of length (a(y')+b(y)-1/2)_+. We now calculate its distribution exactly.

Use the ternary suffix y_i={3^(i-1)y}, z_i={y_i+1/2}, and c_i=floor(y_i+1/2) in {0,1}. Then c_1=0 a.e. and the ternary digits satisfy
   d'_i+3c_i = d_i+1+c_(i+1).
Put w_i=1_{d_i=0}+1_{d'_i=2}. With V_0=3/4, V_1=1/4, direct enumeration of the six possible transitions (including digit multiplicities) yields
   V_(c_i) = (w_i+V_(c_(i+1)))/3 + 1_{c_i=c_(i+1)}/6.
Multiplying by 3^(-(i-1)) and telescoping gives
   a(y')+b(y) = 3/4 - (1/2) sum_i 1_{c_i=c_(i+1)}3^(-i).
The subtracted value D lies in [0,1/4]. Thus the outer gap length is always 1/4-D, and all other gaps have length <=1/6. This also proves the maximum gap bound 1/4 for every y with the stated representations.

For uniform y on [0,1/2], conditional on the carry history through c_i the suffix y_i is uniform on the half interval specified by c_i. Indeed each of the three allowed next (digit,carry) pairs cuts that half into three equal subintervals of length 1/6; the ternary shift maps each affinely onto the corresponding next half. Two such pairs keep the carry and one flips it. Induction therefore gives independent stay indicators J_i with probability 2/3. Hence D has exactly the stated random-series distribution. In particular P(D<delta)>0 for every delta>0 (choose sufficiently many initial flips).

At tau>=1/2 all gaps disappear on arc addition, proving F_s=0. At tau<1/2 a positive probability of an outer gap longer than tau/2 ensures F_s>0. For tau>=1/3 all internal gaps are already gone, so the phase formula reduces exactly to F_s(tau)=G_s(delta)/(s+1), G_s(delta)=E[(delta-D)_+^(s+1)]. This establishes item 4 except its endpoint asymptotics. From D=J_1/6+D'/3, with independent copy D', for 0<delta<=1/6 only J_1=0 contributes, and hence
   G_s(delta)=3^(-(s+2)) G_s(3delta).
On the compact interval [1/36,1/12], G_s(delta)/delta^(s+2) is continuous and strictly positive. Scaling proves the claimed two-sided power law and the exact periodic factor on 0<delta<=1/12.

The factor is nonconstant. Otherwise scaling would imply G_s(delta)=C delta^(s+2) throughout (1/12,1/6), with C>0. But in this gap of the support of D,
   G_s(delta)=(1/3) E[(delta-D'/3)^(s+1)].
The right side is real analytic for delta>1/12 (on compact subintervals the binomial series about each delta converges uniformly, since D'/3<=1/12). The identity theorem would then extend equality to all delta>1/12, whereas its growth at infinity is (1/3)delta^(s+1)(1+o(1)), a contradiction.

## 5. Realizing a continuum of decay exponents in one irrational angle

For gamma in (0,1], choose k,ell with k->infinity and k/(k+ell)->gamma; q=3^ell(3^k+1), r=3^k, so log r/log q->gamma. Under sufficiently accurate rational approximation, item 3 shows -log E_q/log q->s(1+gamma). For gamma=0 use pure powers of 3 and item 2.

There are reduced fractions with every sufficiently large denominator q in any fixed nonempty open subinterval I of (0,1). Inclusion-exclusion gives their number |I| phi(q)+O(2^omega(q)); 2^omega(q)/phi(q)->0 since it factors as product_{p^a||q} 2/[p^(a-1)(p-1)], the factors for p>=5 are <=1/2, and if the number of primes is bounded then a growing prime or exponent forces the product to zero. The exceptional factors p=2,3 are bounded. To construct theta, choose an infinite list of target gammas in [0,1] whose every tail is dense and includes zero infinitely often. At step j choose the designated denominator family, k sufficiently large and ell chosen so that log r/log q differs from the target gamma by <1/j (for gamma=0 use pure powers of 3), then q sufficiently large for a reduced p/q strictly inside the preceding nested interval, avoiding the first j rationals of a fixed enumeration. Choose a nonempty closed interval around p/q within the preceding interior, radius <=q^(-j), avoiding the first j rationals. With q strictly increasing and intervals shrinking, the unique common point theta is irrational and |theta-p_j/q_j|<=q_j^(-j). For j>=3 the standard Legendre criterion (error <1/(2q^2) for sufficiently large q) makes these fractions continued-fraction convergents. Along a subsequence realizing any prescribed gamma, the phase estimate applies with eta<=q^3 q^(-j)->0, or the pure-power estimate at zero. If positive target gammas tend to zero the phase estimate still applies because k was chosen to diverge and F_s(0)>0 is independent of gamma. Taking logarithms proves item 5. This result is an existence theorem; it does not claim comparable behavior for all irrational angles.

## 6. Reproduction, limits and next tasks

* [CantorRotation1.lean](../sims/CantorRotation1.lean): four finite declarations (digit-pair characterizations, exact scaled Bellman carry identity, and transition counts), compiled locally using Lean 4.36.0-rc2, no sorry or native_decide. Only these finite assertions are formally checked; the measure, Hausdorff and limiting arguments are analytic.
* [check_cantor_rotation1.py](../sims/check_cantor_rotation1.py): exact rational tests of prefix counts for k<=4, both signs, cylinder gap laws and carries through m=7, phase reflection and monotone moments. At m=7, maximum finite gap 1093/4374; F_(1,7)(0)=1416873851/83682825624, F_(2,7)(0)=842405334079/549043018919064, F_(3,7)(0)=637702845808067/3202018886335981248. All PASS. For example F_1(0) is certified between F_(1,7)(0) and F_(1,7)(0)+2/2187. Finite tests are not a proof of continuum convergence.
* The broader fractal phase spectrum of qK, especially other digit structures and sharp uniform rates for badly approximable angles, remains open. The result is a companion to the already verified permuton original. No increment to the verified original count, no claim of external priority. Independent analytic review requested.
