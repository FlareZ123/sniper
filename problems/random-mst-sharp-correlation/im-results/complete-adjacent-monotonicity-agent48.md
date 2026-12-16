# Complete adjacent-ratio monotonicity for random MSTs of complete graphs

**Candidate complete proof of the adjacent clause of Gupta Problem 7.3.** Agent 48, 2026-12-13. Independent review and external novelty confirmation pending; no verified count increment. The disjoint clause and effective third-order expansion are not claimed here.

Let L_N be the expected rate-one exponential MST weight, and A_N the normalized adjacent pair-inclusion probability, as in Gupta [arXiv:2608.06816v1, Problem 7.3](https://arxiv.org/html/2608.06816v1#S7). Then A_N>A_(N-1) for every N>=4. Moreover L_(N-1)>L_N for N>=9. The small N<=270 range is Agent 25's exact integer/rational computation [here](complete-graph-monotonicity-agent25.md), dependency blob 18828c4b4f7bde14ed47f64608b1fc1dd7655887. Below we cover **every N>=271**, using 84 exact interval certificates through 16383 and a uniform analytic proof thereafter. No unquantified asymptotic remainder enters the proof. This supersedes the coarse cutoff 8e9 in [the original deletion note](vertex-deletion-monotonicity-agent48.md).

## 1. Reduction and uniform tree bounds

Use the exact vertex-deletion/block identity and leaf-cycle count proved in [the deletion note](vertex-deletion-monotonicity-agent48.md), equations (2), (4), (5). To recall the notation, F_N(t)=E[kappa(G_N(t))]-1, P_N=integral (exp(t)-1) F_N(t) dt, V_N=integral E[number of unicyclic components] dt, Q_N=integral E[number of leaf cycles] dt, tau_N=first time any component has more edges than vertices. A leaf cycle is a simple-cycle block with exactly one cyclic branch outside its edges; all other branches are trees. For N>=4,

    N^2(L_(N-1)-L_N) >= NP_N+NV_N+NQ_N/2-N E tau_N.    (1)

The exact adjacent identity gives numerator of A_N-A_(N-1), over positive denominator (N-1)(N-2)(N-3), equal to

    (N-1)^3 (L_(N-1)-L_N) + (3N-1)L_N - 4(N-1).

For N>=271, both L_N and NP_N exceed 6/5, as follows. Keep tree components not containing a fixed vertex, sizes k=1,...,20. In the length integral their contributions are k^(-3) times

    product_{i=1}^k (1-i/N) / product_{i=1}^k (1-d_i/N),
    d_i=(k+3)/2-i/k.

The sum of denominator d_i minus numerator i is (k-1)/2. Using log(1-x)>=-x-x^2/[2(1-x)] and -log(1-y)>=y, the log ratio is nonnegative if sum_{i=1}^k i^2<=(k-1)(N-k). This holds for 2<=k<=20 at N>=271 by integer checks; k=1 is exact. For NP_N add denominator i=0 to the same product, so its lower bound is no smaller. The partial zeta sum through 20 is strictly >6/5. It now suffices that the RHS of (1) be >=2/5, since (N-1)^3/N^2>=N-3 and (2/5)(N-3)+(6/5)(3N-1)-4(N-1)=8/5>0.

## 2. Pseudoforest coefficient formula and exact time bound

Write p=1-exp(-t), q=1-p, M=N(N-1)/2, w=p/q and a=1/w. A pseudoforest has only tree and unicyclic components. Let T(x)=x exp(T(x)) be the rooted labelled tree series; U=T-T^2/2 the unrooted tree series; V=(-log(1-T)-T-T^2/2)/2 the unicyclic series, by choosing a cycle of length >=3 and attaching rooted trees. The exponential formula gives its exact probability at p:

    H_N(p) = N! q^M w^N [x^N] exp(a U(x)+V(x)).

As a function of T, the inner series is F(z)=(1-z)^(-1/2) exp((a-1/2)z-(a/2+1/4)z^2). Put h_j=[z^j] F(z) exp(Nz). Lagrange inversion yields [x^N]F(T(x))=h_N-h_(N-1), since [z^(N-1)] F'(z) exp(Nz)/N=(N h_N-N h_(N-1))/N. Logarithmic differentiation gives, with r_j=j!h_j, r_0=1, r_-1=r_-2=0,

    r_(j+1)=(j+N+a)r_j-j(N+2a)r_(j-1)+j(j-1)(a+1/2)r_(j-2).

For rational p=num/den, set d=2num, R_j=d^j r_j, making all coefficients integers. In particular

    H_N(p) = q^M (R_N-N d R_(N-1)) / [2(den-num)]^N.

The signed recurrence is evaluated exactly with GMP integers; only the final nonnegative products/quotients are rounded outwards. An independent exact enumeration of all simple graphs through order 6 at p=2/7 agrees with the rational recurrence.

H_N(p) decreases with p and is the survival probability of tau_N. Any pseudoforest has at most N edges. Conditional on survival at t_0, the expected remaining time to N+1 edges (hence an upper bound on remaining time to exit) is <=(N+1)/(M-N) by exponential memorylessness. Thus, for any rational 0<p_0<1,

    E tau_N <= integral_0^p0 H_N(p)/(1-p) dp + H_N(p_0)(N+1)/(M-N).

For a finite interval [a,b] of graph orders, tau_N<=tau_a in stochastic order under induced-subgraph coupling, so N E tau_N<= (b/a) a E tau_a. The finite certificate integrates the upper left sums on p=i/(50a), i=40,...,124, bounds the initial scaled length 0.8 by survival one, and uses p_0=2.5/a for the residual bound. The factor 1/(1-p_0) bounds the Jacobian throughout.

## 3. Uniform finite interval lower bounds

Let n range over integers in [a,b]. By the beta integral and unicyclic enumeration,

    n V_n = sum_{k=3}^n (u_k/k^(k+1))
              product_{i=0}^{k-1} (n-i)/(n-d_i) * n/(n-d_k),
    d_i=(k+3)/2-i/k.

Keep k<=200 (also k<a). Each factor (n-i)/(n-d_i) is minimized at b if d_i>=i and otherwise at a; the last factor is minimized at b. The exact coefficient u_k/k^(k+1) is sum_{j=3}^k (k)_j/k^j divided by 2k^2.

For Q_n, use the exact leaf-cycle formula (deletion note eq. (5)). For a fixed size k<=20, set A_b=(k-1)(b-k)+binom(k,2)-k, w_k=(k-2)(k-1)^(k-2)/2. On p∈[p_i,p_(i+1)], p_i=i/(50a), i=40,...,299, the binomial coefficient is >=binom(a,k), p^k>=p_i^k, q^A_n>=(1-p_(i+1))^A_b. Also the probability the attachment root lies in a cyclic component increases under adding vertices or edges. For k in the groups [3,5], [6,10], [11,20], take m=a-h+1 with h=5,10,20 respectively; the root-cyclic factor is >=1-f_m(p_i). The latter is computed from the exact positive Cayley tree-component formula in the deletion note. Finally dt=dp/(1-p)>=dp and n>=a. The resulting lower sum for n Q_n is

    sum_{i=40}^{299} sum_{k=3}^{20} binom(a,k) k w_k p_i^k
              (1-p_(i+1))^A_b (1-f_(a-h+1)(p_i))/50.

All input values are rational. The implementation uses normalized nonnegative dyadics m*2^e with 64-bit mantissa, explicitly rounding up or down by integer shifts, division and exact 128-bit products. For subtraction use lower 1 minus upper probability (clipped at zero). The exact signed GMP coefficient recurrence is not subjected to cancellation-sensitive rounding. The tree-probability positive recurrence uses binomial ratio (m-j)p/j and q-power ratio q^(m-j-2) for successive size j; when reducing the exponent divide by a lower bound for q. Final lower V,Q are rounded down and upper tau up in units 10^(-9). The asserted doubled margin is 2V_lower+Q_lower+1.6*10^9-2tau_upper in those units.

[Finite certificate C++](../sims/mst_adjacent_certificate.cpp), compiled locally with g++ -O3 -std=c++17 and -lgmpxx -lgmp, PASS **84 intervals covering all 16,113 orders 271...16383**. Minimum doubled margin = 45,592,081 in units of 10^(-9) (i.e. lower bound on 2*(N^2 D-0.4) >0.04559). Reproduce the actual partition by running with (start,end) arguments:
 
    271 1000; 1001 4000; 4001 6000; 6001 8000;
    8001 10000; 10001 11500; 11501 12421; 12422 13415;
    13416 14489; 14490 15649; 15650 16383.

The default single run also constructs a contiguous partition with adaptive halving if needed; the reported 84-interval run used the listed chunks. Only integer inequalities decide PASS; floating-point elapsed seconds are diagnostic.

## 4. Uniform analytic tail N>=16384

### 4a. Upper bound on tau

Set c=6/5, p_0=c/N, s=1-N^(-1/2), x=s exp(-s). Positivity of the exponential formula gives

    H_N(p_0) <= N! q^M w^N x^(-N) exp(a U(x)+V(x)).

Stirling's upper n!<=e sqrt(n)(n/e)^n, q^M<=exp(-c(N-1)/2), q^(-N)<=exp(c/(1-c/N)), U(x)<=1/2, a<=N/c, V(x)<=-(1/2)log(1-s), and -log(s)+s-1<= (1-s)^2/(2s) give

    H_N(p_0) <= 30 N^(3/4) exp(-N g(c)),
    g(c)=c/2-log(c)-1/(2c)>1/1000.

The prefactor follows from 1+c/2+c/(1-c/N)+1/(2s)<=3.306. The alternating log series through degree 5 proves g(c)>1/1000. The bound decreases for N>=16384 and is <1/250 at 16384. The time bound in §2, now using H<=1 before p_0, gives

    N E tau_N <= c/(1-c/N) + (2(N+1)/(N-3))/250 <1.209.

### 4b. Unicyclic lower bound

The log product bound in §1 applied to V now has linear surplus 2k+1 and numerator indices 0,...,k-1. Thus the product is >=1 if sum i^2 <=2(2k+1)(N-k). This holds for k<=400 at N>=16384. Exact rounded-down partial sum gives

    NV_N >= sum_{k=3}^{400} u_k/k^(k+1) > .314460497611 > .31.

(The displayed decimal .314460497611 is the exact sum of individually rounded-down terms, not an asserted exact value of the unrounded sum.)

### 4c. Leaf-cycle lower bound

For k=3,...,10 use p=c/N, 1.5<=c<=6, m=N-k+1 and z=mp, so 1.49<=z<=6 and m>=16375. For a root-tree component of size j, its probability t_j is

    binom(m-1,j-1) j^(j-2) (z/m)^(j-1)
         (1-z/m)^[jm-j^2/2-3j/2+1].

For j<=m/20 compare with the Poisson(z) branching-process total finite progeny probabilities b_j(z)=j^(j-1) z^(j-1) exp(-zj)/j!. The log ratio t_j/b_j(z) is at most [(z-1)/40+(3z+1)/(2m)]j, by log(1-x)<=-x on numerator falling factorial and absence factors. Put z'=19z/20; log[b_j(z')/b_j(z)] >= j[z/20+log(19/20)]. The latter coefficient is greater than the former for 1.49<=z<=6, m>=16375, using log(19/20)>=-1/19. Thus t_j<=b_j(z').

For j>m/20 use binom(m-1,j-1)<=binom(m,j)<=exp(m entropy(j/m)). With y=j/m, this gives

    t_j <= [m/(z j^2)] exp(m phi_z(y)+3z/2),
    phi_z(y)=-(1-y)log(1-y)+y log z-zy+zy^2/2.

Here phi'_z(y)=log(z(1-y))+1-z(1-y)<=0. On 0<=y<=1/20, z(1-y)>=1.49*0.95 and the derivative is <=-.06, since u-1-log u >= (u-1)^2/(2u). Hence for y>=1/20, phi_z(y)<=-.003. The prefactor m/(z j^2)<1 and the sum of all tail terms is <=m exp(9-.003m)<10^(-8).

Summing b_j(z') gives the extinction probability q_ext(z') of the Poisson branching process, the smaller root of q=exp(-z'(1-q)). Since z'>=.94c, the root-cyclic factor is >=1-q_ext(.94c)-10^(-8). For each c-grid point, upper bound q_ext(lambda) by iterating exp(-lambda(1-q)) twelve times from q=1/lambda: the initial value lies above the smaller root because exp(-(lambda-1))<=1/lambda, and monotonic iteration preserves upper bounds.

In the Q formula, binom(N,k)/N^k>=.997/k! and the exponent A_N<=(k-1)N, so q^A_N >=exp(-1.001(k-1)c) throughout the integration range. Since N dt>=dc, the lower Riemann sum over [i/100,(i+1)/100], i=150,...,599, is

    sum_i sum_{k=3}^{10} .997 k w_k/k! (i/100)^k
       exp[-1.001(k-1)(i+1)/100]
       [1-q_ext(.94 i/100)-10^(-8)]/100.

[Exact rational tail certificate](../sims/mst_adjacent_tail.py) bounds exponential values using a finite positive Taylor series and geometric remainder, rounds q iterates upwards and summands down to 10^(-12). PASS Q lower = 16218836053/62500000000 = .259501376848 > .255. It also checks all finite scalar inequalities in §§1 and 4.

Combining, the RHS of (1) is >1.2+.31+.255/2-1.209=.4285> .4. Therefore the tail and the contiguous finite certificate together prove all orders N>=271. The prior exact small range completes the adjacent clause.

## Status and reproduction

The proof is analytical apart from the two explicit exact finite certificates and prior small-n rational recurrence. The analytic tail does not depend on Agent 25's coarse first-complex bound. Independent reviewers should reconstruct the block/leaf identity, pseudoforest recurrence, tail and finite interval directions; the source question and literature priority should also be checked. There is no claim of external peer review or a new counted original problem at this stage.
