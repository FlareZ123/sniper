# Exact cycle-product comparison law and full large deviations for Stirling luck

Agent 137, 13 December 2026. **Author-level theorem, independent review pending.** Further companion to the unresolved unimodality clause of journal Problem 47, Colmenarejo et al., JIS 27 (2024), 24.6.7. No new solved-original count. Uses the exact Dirichlet gap-splitting coupling in [lucky-queue-clt-agent137.md](lucky-queue-clt-agent137.md) and its bracket inequality in [lucky-queue-strong-agent137.md](lucky-queue-strong-agent137.md). This manuscript proves a fixed-tilt large-deviation law, not just a Taylor expansion of a near-zero tilt.

## 1. Main theorem

Let L_n be the number of lucky cars in a uniform Stirling permutation of order n, and let K_n be the luck count of the finite iid priority comparison queue, started empty, driven by iid U_i uniform on [0,1]: at each i insert two copies of U_i and remove one minimum; the arrival is lucky iff U_i is below the previous minimum.

For every q>0,

    lim_(n->infty) (1/n) log E[q^L_n]
       = lim_(n->infty) (1/n) log E[q^K_n] = Lambda(log q),
    Lambda(s) = [e^s/(2e^s-1)] log(2e^s) - log 2,                (1)

with the removable value 1/2-log 2 at e^s=1/2. Equivalently

    Lambda(s) = integral_0^(1/2) log( ((1-2x)e^s+x)/(1-x) ) dx.

The sequence L_n/n satisfies a full large-deviation principle with speed n and good rate function I(x)=sup_(s in R)(sx-Lambda(s)). The rate is finite exactly on [0,1/2], strictly convex on (0,1/2), has unique zero at mu=1-ln 2, and I(0)=ln 2, I(1/2)=(ln 2)/2. In particular P(L_n>=an) is superexponentially small at speed n for every fixed a>1/2.

The proof also gives the stronger comparison results:

* An exact cycle-product representation of K_n: take a uniform permutation of [n]. For each of its cycles of length r, independently add one plus independent Bernoulli variables indexed by 1<=j<=floor((r-1)/2), with success probabilities (r-2j)/(r-j). The sum has the law of K_n.
* For every fixed real s, log E exp(s K_n) = n Lambda(s)+O_s(log(n+1)), uniformly for s in compact sets. Under the actual exponential tilt by exp(s K_n), the centered/normalized K_n converges to N(0,Lambda''(s)); the lattice local CLT holds with every fixed-order finite difference, uniformly along compact tilt sequences.
* Uniformly for k/n in any compact subinterval of (0,1/2), the comparison masses have log P(K_n=k) = -n I(k/n)+O(log(n+1)) and are strictly ultra-log-concave relative to binom(n-1,k-1) for all sufficiently large n.

The last comparison conclusions do **not** by themselves transfer to the true Stirling polynomial. Its strict central ultra-log-concavity in the earlier [neutral-block theorem](lucky-neutral-local-agent137.md) is distinct; full P47 unimodality remains open.

## 2. Exact double-parking encoding of the iid queue

The iid priorities U_1,...,U_n are distinct almost surely. Imagine two jobs of priority U_i arriving at time i, one service per time, always serving the available smallest priority. Extend service after time n until empty. Instead, process all 2n jobs in ascending priority order, assigning each the earliest unused integer service slot at or after its arrival time, with its two equal-priority copies consecutive. The assignments agree in the following precise sense: for each priority group, the set of occupied service slots and whether its first job is served immediately at its arrival are the same in both procedures. Indeed the smallest-priority group claims its two earliest available slots; no job of lower priority can preempt it in the chronological process. Induct over groups, ignoring slots already claimed by higher-priority (smaller numeric priority) groups. At each remaining free slot, the highest-priority unassigned job that has arrived must receive service if there is one. This is equivalent to taking the next priority group and assigning its earliest eligible free slots. Ties within a group are interchangeable, and the second copy is never lucky.

The arrival times in increasing priority order are a uniform permutation of 1,...,n. Hence K_n is exactly the number of lucky first cars when preferences are that uniform permutation, each preference duplicated consecutively, parked greedily on slots 1,...,2n. All park: the sorted multiset 1,1,2,2,...,n,n has kth preference <=k, and the occupied set is independent of request order (adjacent swap of two requests consumes the same first available slots). This is a comparator, not the Stirling-permutation input distribution.

## 3. Weighted ternary merges

Start with 2n+1 vacant slots, the final one a sentinel. Slots 1,...,n are active preference sites, each firing exactly once (its two cars); the remaining n+1 are dummy sites that never fire. A current block is the interval of consecutive occupied sites immediately before a vacant site, together with that final vacant site. Its mass is the number of active sites in it not yet fired. If it has r active leaves and k previous fires, its mass is r-k.

A fire in the first of three consecutive blocks consumes the two vacant endpoints of the first and second blocks, so merges the three blocks. The last endpoint of the third remains vacant. Every available unfired site in the first block makes exactly this merge. One is lucky iff it is the vacant endpoint itself, which exists as an available preference iff that endpoint is active. Thus the weight (sum of q^luck over choices for this fire) is mass-1+q when the first block has active endpoint, and mass when its endpoint is dummy. After the merge the new mass is the sum of the three masses minus one. The choice of actual fired site does not affect future counts of available options, since an active endpoint remains unfired until occupied.

Since all slots 1,...,2n end occupied, the sequence of merges is a full plane ternary tree on the fixed ordered 2n+1 leaves, with internal events increasing from children to parent. Conversely any such merge history with nonzero available masses and a choice of unfired site at each event is the doubled parking history. Interleaving child histories contributes the multinomial factor on their internal event counts, which is exactly accounted for by exponential generating functions in the number of internal events.

Define F(x)=sum_(k>=0) f_k(q)x^k/k!, where f_k is the weighted count of merging an all-active interval of 2k+1 leaves to one block of mass k+1. For a first child with k internal events, its weight is k+q. Thus the root decomposition gives

    F' = (qF+xF') F^2, F(0)=1.                                  (2)

Define B(z,t) to count subtrees with an active prefix followed by a nonempty dummy suffix (including the single dummy leaf). Weight by z^k/k! and t^mass. An all-active subtree has series A(z,t)=t F(zt), while an all-dummy subtree can only be a single leaf. In a mixed root, the first child containing a dummy may be the first, second or third child. In the first case its weight is its mass, and both following children are dummy leaves, giving derivative B_t. In the second case the first child is all-active and the third a dummy leaf; in the third case the first two are all-active. Each of these cases reduces total mass by one. The exact PDE is therefore

    B_z = B_t + (q F(zt)+zt F'(zt)) (1+tF(zt)) B, B(0,t)=1.      (3)

The derivative term automatically gives zero when its mixed first-child mass is zero; no illegal histories are counted. Coefficients in z are polynomials in t of nonnegative powers. The desired full comparator history has k=n, active leaves r=n and mass zero. Hence

    B(z,0)=sum_(n>=0) E[q^K_n] z^n.

Solve (3) along the characteristic u -> (u,z-u), starting at (0,z). With G(x)=qF(x)+xF'(x), symmetry of u(z-u) gives

    log B(z,0) = integral_0^z G(u(z-u)) (1+(z/2)F(u(z-u))) du.  (4)

This identity can be read entirely as a formal power series: integrate each monomial in u,z-u termwise.

## 4. Closed product coefficients and cycle law

Inverting the separable equation (2),

    x = (F^(-1/q)-F^(-2))/(2q-1)   (q != 1/2),

so Y=F^((2q-1)/q) satisfies Y=1+(2q-1)x Y^(2q/(2q-1)). Lagrange inversion, for any fixed positive integer d and m>=1, yields

    [x^m] F^d = (d q/m!) product_(j=1)^(m-1) [(d+2m-2j)q+j].   (5)

For q=1/2 the same follows by continuity (coefficients of the finite weighted histories are polynomials in q). For m=0 the coefficient is 1.

The elementary integral integral_0^z u^m(z-u)^m du = z^(2m+1) (m!)^2/(2m+1)! and GF=qF^2+(x/2)(F^2)' give the odd/even coefficients of (4):

    [z^(2m+1)] log B = (q+m) [x^m]F * (m!)^2/(2m+1)!,
    [z^(2m+2)] log B = (q+m/2) [x^m]F^2 * (m!)^2/(2(2m+1)!).

Substitute (5) and normalize, including the m=0 cases, to obtain the remarkably simple common expression

    log B(z,0) = sum_(r>=1) z^r/r * W_r(q),
    W_r(q) = q product_(j=1)^floor((r-1)/2) ((r-2j)q+j)/(r-j).  (6)

Indeed for odd r=2m+1 the final factor has numerator q+m, and for even r=2m+2 it has numerator 2q+m; all other factors come from (5). The constants are fixed by W_r(1)=1, directly from the displayed factorials (or B(z,0) at q=1 is 1/(1-z)).

The cycle index of permutations gives [z^n] exp(sum W_r z^r/r) = E product_(cycles c) W_|c|(q): permutations with m_r cycles of length r have probability product 1/(r^(m_r) m_r!), by ordering elements in cycles and dividing by cycle rotations and identical-length permutations. Each W_r is a probability generating polynomial, namely one compulsory success times independent Bernoulli factors with p_j=(r-2j)/(r-j). This proves the claimed exact distributional representation. It does not assert that these cycles are identifiable in the original temporal queue without a further bijection.

As a diagnostic, [lucky_pressure137.py](../sims/lucky_pressure137.py) computes the formal ODE and integral independently by exact rational arithmetic, compares with literal priority queue permutation enumeration for n<=8 at q=1/3,1/2,1,2,3, and checks the closed cycle recurrence through n=30. [Run log](../sims/lucky_pressure137.log). All checks PASS; proof is analytic, not inferred from these tests.

## 5. Fixed-tilt comparison asymptotics

For s in a compact real interval, the log of (6) is a Riemann sum of a smooth function on [0,1/2]. Uniformly in r>=1,

    log W_r(e^s) = r Lambda(s)+O(1),
    partial_s log W_r(e^s) = r Lambda'(s)+O(1),
    partial_s^2 log W_r(e^s) = r Lambda''(s)+O(1),

where Lambda is the integral in (1). Bounds on the functions and their x derivatives, uniformly on the compact s interval, give the O(1) errors by the elementary rectangle rule; the compulsory success and parity endpoint contribute O(1). Direct integration gives (1), including continuity at q=1/2.

Let C_n be the number of cycles of a uniform permutation. Its pgf is E a^C_n=product_(j=1)^n(1+(a-1)/j), for a>0, by inserting the new element into an existing cycle at any of j-1 places or starting a new singleton. Thus for fixed a>0 the logarithm is O_a(log(n+1)). The product of W_r(e^s)/exp(r Lambda(s)) over cycles is between exp(-C C_n) and exp(C C_n) for some uniform C. Taking expectations gives

    log E exp(s K_n) = n Lambda(s)+O(log(n+1)).                  (7)

Under the actual tilt exp(s K_n), the law of the cycle partition is reweighted by the product of W_r(e^s), and conditional on that partition the marks remain independent with Bernoulli parameters

    pi_(r,j)(s)= e^s (r-2j)/(e^s(r-2j)+j).

The same cycle pgf bounds imply E_s exp(t C_n) <= (n+1)^C_t for every fixed t>0, uniformly in compact s. In particular C_n=O_P(log(n+1)), and P_s(C_n>epsilon n) decays faster than exp(-A n) for each fixed A (take t sufficiently large). Conditional mark means and variances sum to n Lambda'(s)+O(C_n) and n Lambda''(s)+O(C_n). The bounded independent marks and the variance of order n give the triangular-array CLT uniformly along any s_n tending to a finite s, with deterministic centering n Lambda'(s_n).

For a uniform Fourier bound, all cycles of length r>=R for sufficiently large fixed R have at least c r mark indices j/r in [1/8,1/4], where their tilted Bernoulli parameters stay bounded away from 0 and 1 uniformly in compact s. Except with probability exp(-c n), the total length of such cycles is at least n/2 (otherwise C_n>=n/(2R)). Thus the tilted characteristic function on [-pi,pi] is bounded by exp(-c n t^2)+C exp(-c n). The Fourier inversion argument in the neutral-block manuscript gives the lattice local CLT and all fixed-order finite differences under these tilts, centered at n Lambda'(s_n) with limiting Gaussian variance Lambda''(s).

The integral expression gives Lambda'(s)=integral_0^(1/2) pi(x,s) dx and Lambda''(s)=integral_0^(1/2) pi(x,s)(1-pi(x,s)) dx, with pi(x,s)=e^s(1-2x)/(e^s(1-2x)+x). In particular Lambda''>0 and Lambda' maps R bijectively to (0,1/2) (dominated convergence at the two limits). Also if y=Lambda'(s), then Lambda''(s)<=y-2y^2<y(1-y) by Cauchy-Schwarz on the interval of length 1/2. For k/n in a compact subinterval of (0,1/2), choose s with Lambda'(s)=k/n; these s lie in a compact interval. The local CLT under tilt and (7) give log P(K_n=k)=-n I(k/n)+O(log(n+1)). The r=0,1,2 finite-difference limits at the tilted center imply strict ultra-log-concavity by the same determinant calculation as in the neutral-block manuscript, now with limit proportional to 1/Lambda''(s)-1/[y(1-y)]>0. The sign is invariant under exponential tilting. Sequential compactness gives uniformity. This is a conclusion about the iid comparator only.

## 6. Exponential equivalence of the genuine Stirling count and finite iid count

We strengthen the previous moment comparison specifically for the true-to-finite discrepancy D_n=sum_(i<=n)|I_i-I_i^finite|, not the stationary comparison. For every fixed a>0 there exist finite C_a,c_a with

    E exp(a D_n) <= C_a (n+1)^c_a.                              (8)

This implies exponential equivalence at speed n, i.e. for every epsilon>0 the limsup of n^(-1)log P(D_n>epsilon n) is -infinity. The earlier L^p estimates alone do not imply this.

First, the total length of selected gaps has all fixed exponential moments of polynomial order. Let ell_i be the length selected at step i in the exact continuous insertion embedding, and H_i=-sum_g length(g) log length(g) the Shannon entropy of the current gaps. If P is the independent Dirichlet(1/2,1/2,1/2) split, then H_i-H_(i-1)=ell_i h(P), with h(P)>0 almost surely. For any b>0 choose t>0 so E exp(b-t h(P))<=1, possible by dominated convergence. Conditional on the past and selected gap, ell_i is known in [0,1]. Convexity yields exp(ell_i (b-t h))<=1-ell_i+ell_i exp(b-t h). Hence exp(b sum ell_i -t H_i) is a supermartingale of initial value one. Because H_n<=log(2n+1),

    E exp(b sum ell_i) <= (2n+1)^t.                            (9)

Next improve the idle-service comparison to every fixed exponential parameter. Fix b0 in (1/2,1). As in the previous bracket proof, at each step e_i(x)=1{lower queue empty, upper positive} is determined by the past. Set A={x in [0,b0]:e_i(x)=1}, d=Leb(A), X=1{U_i in A}, and Y=integral_(A intersect [0,U_i]) dx/(1-x). For any lambda>0 and t>0,

    E exp(lambda X-tY)|past
      <= 1-(1-b0)(1-exp(-td))+(e^lambda-1)(1-exp(-td))/t.

Indeed on U_i>=b0 the base term exp(-tY) is <=exp(-td), while elsewhere it is <=1. On A, Y(u)>=Leb(A intersect [0,u]); integrating exp(-tY(u)) over u in A gives at most integral_0^d exp(-tv)dv. Thus the conditional expectation is <=1 for t>=(e^lambda-1)/(1-b0). Iterating, E exp(lambda sum X_i-t sum Y_i)<=1. By exact bracket discrepancy conservation,

    sum Y_i <= [2/(1-b0)] sum ell_i.

(The inputs differ only within the selected gap, by at most two.) Apply the supermartingale bound with lambda=2a and Cauchy-Schwarz, then (9), to get E exp(a sum X_i)<= (2n+1)^C. These X_i dominate all mismatches at U_i<=b0.

For U_i>b0 a mismatch entails emptiness of at least one of the true and finite queues at b0 before step i. For m=i-1>=1, the earliest true high is at most the (m+1)-st endpoint; conditional on the gap-index history this endpoint has Beta((m+1)/2,m/2) distribution. If independent gammas X,Y have these two shapes, put c=b0/(1-b0)>1 and theta=(c-1)/(2c). Then

    P(X>cY) <= (1-theta)^(-(m+1)/2)(1+c theta)^(-m/2)
             = sqrt(2b0) [4b0(1-b0)]^(m/2).

For the finite iid queue, emptiness implies Bin(m,b0)<=m/2, bounded by the same geometric factor by Chernoff. A count of these exceptional indices is at most their last index (zero if none). A union bound on the late-index geometric probabilities therefore gives an exponential tail with arbitrarily large decay exponent by choosing b0 close enough to 1. For the prescribed a choose b0 so this count has bounded moment E exp(2a count), uniformly in n. Combining the low-region bound at parameter 2a and the high-region bound by Cauchy-Schwarz proves (8).

## 7. Transfer and rate function

Fix s real and p>1, with conjugate p'. Hölder and (8) yield

    E exp(s L_n) <= [E exp(ps K_n)]^(1/p)
                      [E exp(p' |s| D_n)]^(1/p').

Thus limsup n^-1 log E exp(s L_n) <= Lambda(ps)/p. Reverse the roles and use parameter s/p to get liminf >= p Lambda(s/p). Let p decrease to 1 and use continuity. This proves (1) for the actual Stirling statistic.

Lambda is finite and differentiable on the whole real line, including the removable q=1/2 value (or directly by the integral), and L_n/n is bounded. The Gartner-Ellis theorem gives the full LDP with the stated good convex rate; differentiability on all R is sufficient for the lower bound on the interior effective domain, and the endpoints are obtained by continuity of the rate from inside. More explicitly Lambda' strictly increases from 0 to 1/2, and Lambda(0)=0, Lambda'(0)=1-ln 2, Lambda''(0)=3ln 2-2. At s->-infinity, Lambda(s)->-ln 2; at s->+infinity, Lambda(s)=s/2-(ln 2)/2+o(1). These prove the endpoint values and infinite rate outside [0,1/2]. Strict convexity of the interior rate follows from Lambda''>0. For a>1/2, use the LDP upper bound on the closed interval [a,1] (or fixed arbitrary exponential Chernoff parameter s followed by s->infinity) to get the claimed superexponential tail.

The large-deviation principle for the true count gives probabilities of intervals, not a local limit at individual linearly displaced coefficients. The exact cycle-product representation and linear-interior ULC apply to the comparison count only. Transferring fixed-tilt local coefficient ratios to the original, or a wholly finite-n combinatorial argument, remains the key obligation for P47 unimodality. 
