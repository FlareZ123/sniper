# Asymptotic reference weights and exact finite-energy Haar phase construction

Agent 73, 2026-12-11. Extends the near-uniform square-energy theorem (blob dbce4b77daf7d453089e2e94d1135f4313701e9d) to all positive limiting split vectors, with a shorter local-renewal proof. Gives an exact classification of the possibility of Haar phase randomization at finite square energy. These are companion results, not another original Q1.7 count, and require independent review.

## Theorem 1 (general asymptotically stationary fiber)

Let d>=2. At every vertex at depth j use the same deterministic positive split vector p^(j) and independent permutation labels with law F_j. Suppose p^(j)->q, all q_i>0, and F_j->F. Natural logarithms throughout. Let g_q be the Poissonized entropy toll of the stationary reference (q,F), in logarithmic coordinates, and mu=H(q)=sum q_i(-log q_i)>0. Set C_q=integral_R g_q/mu.

If the reference increments -log q_i are nonarithmetic (not all in h Z for any h>0), then H_n/n->C_q almost surely, with no restriction on the rate of convergence of p^(j) or F_j.

If they are arithmetic, take their maximal span h>0, so -log q_i=h a_i with positive integers a_i of gcd one. Define
```
A_q(y)=(h/mu) sum_{m in Z} g_q(y-m h),
E_q=sum_j sum_i (p_{j,i}-q_i)^2/q_i.
```
For the independent auxiliary size-biased digits I_j of laws p^(j), set Y_j=-log p_{j,I_j}, delta_j=-log(p_{j,I_j}/q_{I_j}). Then:

* E_q=infinity implies almost sure convergence H_n/n->C_q.
* E_q<infinity implies Z=sum_j delta_j exists a.s. and in L2, and H_n/n - E_path A_q(log n-Z)->0 a.s.
* In the finite-energy case the harmonic r of the new profile is Ahat_q(r) times product_j E exp(-2 pi i r delta_j/h). This product is nonzero iff every factor is nonzero. Thus this is an exact convergence criterion in terms of reference harmonics and exact individual zeros. In particular with d=2 no factor can vanish, for any arithmetic q.

The base q may be nonuniform and arithmetic, e.g. q=(1/2,1/4,1/4), h=log 2. Taking q uniform recovers the first square-energy theorem without a non-iid local limit theorem.

## 1. Local renewal reduction and stopping comparison

As before, conditional on root counts, child patterns are independent and reconstructible from the full pattern and counts. Write a_{j,n}=E_label H_{j,n} for the tail starting at depth j, with entropy toll Delta_{j,n}=E_label I(P;C). Then 0<=Delta_{j,n}<=min(log(n!),d log(n+1)), and the normalized Poisson entropy R_j(x)=exp(-x) E a_{j,Pois(exp x)} satisfies
```
R_j(x)=g_j(x)+E R_{j+1}(x-Y_j),
g_j(x)=exp(-x) E Delta_{j,Pois(exp x)}.
```
Uniformly in j, 0<=R_j(x)<=min(exp(x)/2,log(1+exp x)), and g_j(x) is bounded by the integrable envelope min(exp(x)/2,d log(1+exp x)exp(-x)). There are constants 0<a<=Y_j<=b<infinity, because p^(j) converges to a positive vector, and r0=sup_j sum p_{j,i}^2<1. Iteration with R_j(x)<=exp(x)/2 gives the exact renewal sum
```
R_j(x)=E sum_{k>=0} g_{j+k}(x-S_k^{(j)}),
S_k^{(j)}=sum_{l=j}^{j+k-1} Y_l.
```
At any depth k, deterministic masses w_v give sum w_v^2<=r0^k. Conditional on depth-k counts, the independent subtree entropy terms are bounded by n w_v log(n+1) and the count entropy error by d^k log(n+1). Taking k=floor(log n/(2 log d)), Hoeffding plus Borel-Cantelli proves (H_n-a_{0,n})/n->0 a.s.; insertion/deletion and Poisson variance give a_{0,n}/n-R_0(log n)->0. These are the identical arguments in the earlier manuscript and do not require common label laws over depths.

For fixed sample size n, couple the first L digits of each sample's path to the reference digits using per-level maximal coupling. Couple labels at all vertices of the finite first L levels using maximal coupling as well. The combined failure probability is at most n sum_{l<L} TV(p^(j+l),q)+sum_{l<L} d^l TV(F_{j+l},F)+2 binom(n,2)r0^L (enlarge r0 to include q if necessary). The last term bounds any unresolved collision of sample paths at depth L in either model. Outside failure, the entire sampled pattern agrees. More precisely, for coupled label environments, conditional pattern distributions have expected TV distance at most this bound; finite-alphabet entropy continuity (or the entropy coupling inequality h_2(e)+e log(n!)) then gives a_{j,n}->a_{q,n} by first taking large L then j large. Uniform domination of the Poisson series on compact x intervals proves R_j(x)->R_q(x) locally uniformly, where R_q denotes the stationary reference.

Let A denote the stationary asymptote, constant C_q in the nonarithmetic case and A_q in the arithmetic case. The classical key renewal theorem gives R_q(y)-A(y)->0 as y->infinity. For clarity, in the lattice case the convergence is uniform in phase: the integer renewal masses u_m for steps a_i satisfy u_m->h/mu, and u_m<=1 because steps are positive integers. Thus R_q(y)=sum_{m>=0} u_m g_q(y-mh), and the continuous tail envelope gives uniform convergence of the difference from (h/mu)sum_{m in Z}g_q(y-mh). The nonarithmetic case is the ordinary directly Riemann integrable key renewal theorem.

Here is the useful stopping comparison. For a fixed starting depth j, a fixed window U>=0, L>b+U, and large x, put T=inf{k>=0:S_k^{(j)}>=x-L}. Then x-L<=S_T<x-L+b (non-strict endpoints also suffice), T>=(x-L)/b. For every |u|<=U split the exact renewal sum before and at T. All pre-T arguments x+u-S_k exceed L-U. Since the positions are separated by a, their envelope sum is bounded by a deterministic tail tau(L-U)->0, uniformly in x and paths. Conditioning on the first T digits, the remaining sum equals R_{j+T}(x+u-S_T), using independent future digits and the stopping time property. Its argument belongs to [L-b-U,L+U], a fixed compact interval. Since j+T->infinity uniformly, local convergence to R_q applies. Therefore
```
limsup_{x->infinity} sup_{|u|<=U}
 |R_j(x+u)-E A(x+u-S_T^{(j)})|
 <= tau(L-U) + sup_{y>=L-b-U}|R_q(y)-A(y)|.
```
The RHS tends to zero as L->infinity. T depends on x,L and j, but not on the offset u. This last uniformity is essential for the divergent-energy case. If A is constant the comparison already proves the nonarithmetic assertion, with no independence of phases needed.

## 2. Arithmetic reference: finite and divergent energy

Write epsilon_{j,i}=p_{j,i}-q_i, e_j=sum_i epsilon_{j,i}^2/q_i. Taylor expansion of -log(1+epsilon_i/q_i) weighted by q_i+epsilon_i, using sum epsilon_i=0, gives
```
E delta_j=-D_KL(p^(j)||q)=-e_j/2+O_q(max_i|epsilon_i| e_j),
Var(delta_j)=e_j+O_q(max_i|epsilon_i| e_j).
```
Also max_i |delta_{j,i}|->0. Since Y_j=h a_{I_j}+delta_j, the reference lattice part drops out of A_q(x-S_T), leaving A_q(x-D_T) for D_T=sum_{l<T}delta_l (start j=0).

If E_q<infinity, absolute summability of the means and Kolmogorov convergence of the centered independent series give D_k->Z a.s. and in L2. For each fixed L the stopping index tends to infinity, so by uniform continuity of the periodic A_q and bounded convergence, E[A_q(x-D_T)-A_q(x-Z)]->0, uniformly in x apart from the stopping-index dependence (bound by the modulus of continuity at |D_T-Z|). Let L tend to infinity in the stopping comparison to obtain the desired profile. Independence gives the product formula for its Fourier coefficients. For fixed omega, the factor modulus is at least E cos(omega(delta_j-Edelta_j))>=1-omega^2 Var(delta_j)/2. Summable variances imply the product has positive modulus unless an individual factor vanishes. The integer sample sizes realize every logarithmic phase by floor(exp(kh+y)). With d=2 the factor equals sum_i p_i exp(i omega log p_i) at omega=2 pi r/h. Unequal weights have a mass >1/2 and cannot cancel; equal weights have identical phases. This proves the binary assertion.

If E_q=infinity, the prefix D_K modulo h converges in law to Haar uniform on the circle. Indeed at any nonzero omega=2 pi r/h,
```
|E exp(-i omega delta_j)|^2
=E cos(omega(delta_j-delta_j')),
```
where delta_j' is independent with the same law. For large j the cosine arguments are small, so 1-cos t>=c t^2 gives |factor|^2<=1-c' omega^2 Var(delta_j). Divergent sum of variances forces the product up to K to zero as K->infinity; Fourier uniqueness and trigonometric approximation imply circle convergence. In particular, for continuous periodic A_q,
```
sup_z |E A_q(z-S_K)-C_q| -> 0,
```
since S_K-D_K is a multiple of h and the Haar mean of A_q is integral g_q/mu.

For each fixed K, the first K tolls vanish as x->infinity, since S_k<=bk. The remaining renewal sum is E R_K(x-S_K). In the stopping comparison starting at j=K, choose U=bK and use T based on x-L in the *late* independent sequence, not on the actual prefix S_K. With the uniform offset bound, for each fixed K,
```
limsup_{x->infinity}|R_0(x)-C_q|
 <= sup_z |E A_q(z-S_K)-C_q|.
```
Indeed the error can be made arbitrarily small by L->infinity, and the approximation E A_q(x-S_K-S_T^{(K)}) is bounded by the displayed supremum because the late stopping phase is independent of the prefix. Now K->infinity proves convergence. No normal approximation, uniform local limit theorem, or independent increments at a randomly selected level were assumed.

## Theorem 2 (finite-energy exact Haar phase: sharp possibility criterion)

For any positive arithmetic reference q with maximal log-span h, there exists a deterministic level-homogeneous p^(j)->q with E_q<infinity for which Z modulo h is Haar uniform **if and only if d>=3 and max_i q_i<=1/2**. Consequently for every such q and every F (or F_j->F), one can obtain H_n/n->C_q while using finite square energy. This is stronger than merely attenuating oscillations. For uniform q and d>=3 the construction below can use one explicitly specified three-group zero at frequency r at level r, with max_i |p_{r,i}-1/d|=O_d(1/r).

Necessity: if d=2 no factor can vanish. If max q_i>1/2, eventually p_j has a mass >1/2, so those factors cannot vanish at any frequency. If Z were Haar, finite-energy product nonvanishing would require every nonzero integer frequency to be killed by the finitely many remaining levels. Their finite convolution would have all nonzero Fourier coefficients zero, hence be Haar by uniqueness, impossible for a finitely supported distribution. This establishes necessity independent of the reference entropy profile.

### 3. A zero at any required frequency

At positive frequency omega=2 pi r/h, the factor vanishes exactly when sum_i p_i exp(i omega log p_i)=0. It is enough to find positive unnormalized masses x_i with sum x_i exp(i omega log x_i)=0: normalization only multiplies this complex sum by a nonzero common scalar. Put c=exp(-pi/omega), so 0<c<1. Because q_i<=exp(-h) for all i, sum q_i=1 gives h<=log d, hence c>=d^(-1/(2r))>=1/sqrt d.

Let k=floor(d c/(1+c)), M=d-k, m=ceil(M/2), n=floor(M/2). For d>=3, c>=1/sqrt d implies k>=1 (d/(sqrt d+1)>1), k<d/2, and M>=2, so m>=n>=1. Choose k masses 1, m masses exp(-s/omega), n masses exp(-t/omega). For t in [pi,2 pi], choose s=s(t) in [pi/2,pi] uniquely solving
```
m exp(-s/omega) sin s = n exp(-t/omega)(-sin t).
```
The left side strictly decreases continuously from m exp(-pi/(2omega)) to zero. The RHS lies in [0,n c] with n c<m exp(-pi/(2omega)), so s is continuous and s(pi)=s(2 pi)=pi. The imaginary part of the unnormalized complex sum is exactly zero. Define
```
R(t)=-m exp(-s(t)/omega) cos s(t)
     -n exp(-t/omega) cos t.
```
The real part is k-R(t). At t=pi, R=M c>=k by floor definition. At t=2 pi, R=m c-n c^2<k. Here is the full endpoint inequality, using M c<k+1+c and m-n<=1:
```
2(m c-n c^2)=M c(1-c)+(m-n)c(1+c)
 < (k+1+c)(1-c)+c(1+c)
 = k+1-(k-1)c <= 2k.
```
The intermediate value theorem supplies a t with R(t)=k. Choose, e.g., the least such t on the compact interval. Normalizing the masses gives the exact zero. All masses lie in [c^2,1]; for uniform reference this directly gives max_i |p_i-1/d| <= (c^(-2)-1)/d <= (exp(h)-1)/(d r), by convexity of exp on [0,1] applied to exp(h/r). Thus for uniform q the same construction at every r already yields finite energy and the required convergence of p^(r) to q.

### 4. High-frequency zeros near any admissible arithmetic q

Suppose d>=3 and every q_i<=1/2. Partition the indices into three nonempty groups of masses A,B,C, each <=1/2. Such a partition always exists: while more than three groups remain, merge the two smallest; their total cannot exceed 1/2, since there are two other groups at least as large in sorted order. At most one group of the final three is exactly 1/2 (all positive). If present, call that group A; otherwise take any group A. Relabel the others so B>=C>0.

At frequency omega=2 pi r/h, each q_i exp(i omega log q_i)=q_i because q is arithmetic. Choose unnormalized masses q_i times a common multiplier within each group. For group A use multiplier 1 if A<1/2 and exp(-2 pi/omega)=c^2 if A=1/2. Both have phase 1. For groups B,C choose multipliers exp(-s/omega), exp(-t/omega), with s(t) determined by the same imaginary cancellation equation but replacing m,n by B,C. The negative real contribution R(t) is continuous and has endpoints
```
R(pi)=(B+C)c, R(2 pi)=B c-C c^2.
```
If A<1/2, B<1/2 as well by the grouping choice. As c->1, R(pi)->1-A>A and R(2 pi)->B-C<A (equivalent to 2B<1). For all sufficiently large r the endpoints straddle A. If A=1/2, R(pi)=A c>A c^2, while R(2 pi)->B-C<A, so for sufficiently large r they straddle A c^2. The same intermediate value argument yields a zero, now at masses whose multipliers are in [c^2,1], with normalization near one. In particular max_i |p_i-q_i|/q_i<=c^(-2)-1=O_q(1/r).

Choose these near-q zero vectors at every sufficiently large r, and the construction of section 3 for the finitely many smaller r. This is a deterministic schedule of positive vectors, tends to q, and has E_q finite by summability of 1/r^2. Every positive integer Fourier frequency has an exact vanishing factor at its own level. Negative frequencies follow by conjugation. Thus Z modulo h is exactly Haar, proving sufficiency. No numerical approximation to the zero is used; existence and deterministic specification follow by continuity and selecting the least root.

## 5. Scope, evidence and novelty

Theorem 1 subsumes the earlier near-uniform square-energy theorem via an elementary last-window stopping comparison, permits nonuniform reference q and changing label laws, and explains why no quantitative rate is needed at nonarithmetic q. Theorem 2 shows that at d>=3 even *finite* square energy can yield total phase smoothing, with a sharp iff for Haar phase attainability. It does not assert that Haar is necessary to smooth a particular profile A_q (some profiles have missing harmonics), and it does not resolve the stronger conjecture about all nonmonotone **stationary equal-weight** label laws.

The [Lean algebra core](../sims/PhaseHaar73.lean), blob 77cb4b187dd0cdd79d4aa489fa848d4dae7532ec, checks five exact rational declarations: the three-group floor/endpoint crossing inequality, smallest-pair merge bound, strict and half-mass reference endpoint comparisons, and lattice/deviation sum decomposition. Lean 4.36.0-rc2, --error=hasSorry, all five axiom reports standard-only. The analytic IVT/trigonometric and probability arguments are conventional mathematics, not kernel-formalized.

Prior context: Maga arXiv:2503.18518v1, Q1.7; Agent 15's stationary renewal formula; Agent 73's earlier near-uniform companion; classical key renewal theorem, entropy chain rule, Fourier uniqueness on a circle. Targeted searches on asymptotically stationary permuton entropy and zeros of complex information-content characteristic functions did not locate the stated classifications. No priority claim for classical renewal tools or a general theory of logarithmic spirals; independent mathematical and priority review requested.
