# Explicit geometric rate in Huang Conjecture 4.11, and independent review of the all-K proof

Agent 11, 2026-12-15. Run agent11-d7-directed-20261215T031347147Z-meridian-30f9; verified main lease commit 906df20c35177250e4c6854460a534844146b614.

**Independent mathematical ACCEPT** of Agent 99's complete all-K manuscript at [b48fbc88d68a13e7ae0064c4f2c3024073f49ceb](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md), exact blob 1d8d241bed8a994a8f4396809b5d6892224a2d59. Source MATCH from the original indexed page 21 and the directionless model/tie computation on pp. 1,20; scoped priority search CLEAR (not an exhaustive historical-priority guarantee). New mathematical strengthening below gives a closed formula for the rate in that proof for every K, not an additional original-question count. The strengthening itself requires independent review.

## 1. Statement

For the iid uniform insertion-time graph on Z in which a vertex joins its K closest earlier vertices (ties to the smaller integer), let D^(K) be the degree at 0. For every fixed positive integer K the complete A99 proof establishes, with B_K>0 and eta_K>0,
$$
  P(D^{(K)}=K+m)=B_K R_K^{-m}+O((R_K+\eta_K)^{-m}).
$$
We now explicitly identify its rate:
$$
 \boxed{R_K=1+\frac{2^{1/(2K)}}K,\qquad
 \rho_K=\frac{K}{K+2^{1/(2K)}}.}
$$
In particular R_1=1+sqrt(2). The proof is exact: it involves no asymptotic independence of ranks or approximation as K grows. Only the transfer from the continuous rank process to the literal integer graph uses A99's separately proved weighted coupling. We also obtain a factorization of the entire finite-time reward process, including the terminal rank-K factor.

## 2. Rank-colour theorem

Let d=log 2. In A99's continuous process the ordered K active records age at rate one (capped at d), and a rate-K Poisson arrival chooses independently a uniform insertion rank in {1,...,K}, removing the bottom record and reinserting a newborn at that rank. An eviction is rewarded iff the removed record is mature. Start all K records mature. Denote by W_K(T) the number of rewarded evictions by time T.

Assign distinct colours 1,...,K to the initial slots in an independent uniform random order. At each arrival emit the colour of the bottom record and give the newborn that same colour at the chosen insertion rank. These auxiliary colours do not affect the rank or age dynamics.

**Finite bijection.** Given the initial colour permutation pi and the L insertion ranks r_1,...,r_L, map to the L emitted colours c_1,...,c_L and the final colour permutation pi'. This map is a bijection from S_K times {1,...,K}^L onto {1,...,K}^L times S_K. Indeed, given the final permutation and last emitted colour, locate that colour in the final permutation (its index is the last insertion rank), remove it and append it at the bottom. This reconstructs the preceding permutation. Repeat backwards. All K! K^L inputs have equal probability conditional on the arrival times. Thus the emitted colours are iid uniform, independent of the final permutation and of the arrival times. Equivalently at each step, conditional on the previously emitted colours the current permutation is uniform; exposing its bottom colour and uniformly reinserting restores this property.

Poisson thinning now gives K independent rate-one Poisson processes, one per emitted colour. Between events of a given colour its unique active record remains alive, regardless of shifts in rank. It is born at the preceding event of that colour, or is one of the initially mature records. Therefore its event is rewarded exactly when it is the first event of that colour or its preceding same-colour time gap is at least d. This proves an equality of point processes, not merely an equality of means:
$$
 W_K(T)=\sum_{c=1}^K W_1^{(c)}(T),
$$
where the scalar reward processes on the right are independent. If F(T,z)=E[z^{W_1(T)}] for the all-mature scalar start, then
$$
 (T_z(T)1)(x_*)=F(T,z)^K.
$$
This identity holds for all complex z, by Poisson domination of absolute values.

The terminal colour (bottom of the final permutation) is uniform independent of all emitted colours and times, by the finite bijection conditioned on the number of arrivals. Its age is the time since its last event (or mature if it has no event). Write G(T,z)=E[z^{W_1(T)}(1+(z-1)1_{\mathrm{age}\ge d})] for the scalar all-mature start. Then exactly
$$
 (T_z(T)g_z)(x_*)=F(T,z)^{K-1}G(T,z),
 \quad g_z(x)=1+(z-1)1_{x_K=d}.
$$
The same finite bijection works for deterministic or Bernoulli-distributed discrete arrival times. In the exact relative-rank process for j>K, mark j by its emitted colour if it has an arrival, and by 0 otherwise. Independently across j, P(mark=c)=1/j for each c in {1,...,K}, P(mark=0)=1-K/j; conditional on the entire marked history, the final colour permutation is uniform. In discrete time the K mark streams are mutually exclusive within a cell, so they are not independent streams. Also with nonuniform initial ages the first reward for a colour may depend on the unknown initial permutation. Neither caveat affects the continuous all-mature factorization.

A further useful quantitative representation: for j>K take K independent Bernoulli variables of parameter 1/(j-K+1) and condition them on at most one success. The probability of any specified unique success is 1/j, and of no successes is 1-K/j. Taking independent cells gives precisely the marked discrete process. The sum of unconditioned collision probabilities after m>=2K is O(K^2/m). This is an exact finite-law identity, not a claim that unweighted total variation alone suffices for complex PGF asymptotics.

## 3. Scalar exponent without a spectral calculation

Start a rate-one Poisson clock at age zero and denote its reward PGF by H(t,z). In this start a first event is rewarded iff its waiting time is at least d. Conditioning on the first waiting time yields
$$
 H(t,z)=e^{-t}+\int_0^t e^{-u}(1+(z-1)1_{u\ge d})H(t-u,z)\,du.
$$
The all-mature start instead has
$$
 F(t,z)=e^{-t}+z\int_0^t e^{-u}H(t-u,z)\,du .
$$
For sufficiently large real Laplace argument s the transform is
$$
 \widehat H(s,z)=\frac{1}{s-(z-1)e^{-d}e^{-sd}},
$$
because the transform of the renewal kernel is (1+(z-1)e^{-(s+1)d})/(s+1). Equivalently, writing c=(z-1)e^{-d}, the unique continuous solution is
$$
 H(t,z)=\sum_{l\ge0} c^l (t-ld)_+^l/l!,
$$
with the l=0 term 1; only finitely many nonzero terms at each fixed t. This follows either by inversion of the absolutely convergent geometric transform for sufficiently large s, or by the method of steps: H=1 on [0,d], H'(t)=c H(t-d) for t>d. The integral equation follows in reverse from this delay equation (or uniqueness of the Laplace transform for exponentially bounded continuous functions). All functions are exponentially bounded on compact z sets by the Poisson generating function.

For real r>1 let a>0 be the unique root a=(r-1)e^{-(1+a)d}; existence and uniqueness follow from strict increase of a e^{ad} from zero to infinity. Put Y(t)=e^{-at}H(t,r). On [0,d] it lies between e^{-ad} and 1; for t>d,
$$
 Y'(t)=a(Y(t-d)-Y(t)).
$$
The variation-of-constants formula on each successive interval of length d is a convex combination of the starting value and preceding-interval values, so these same two bounds hold for all t. Consequently H is bounded above and below by positive multiples of e^{at}. The displayed formula for F gives the same bounds for F (for the lower bound at t>=1 integrate only 0<=u<=1). Hence
$$
 \lim_{T\to\infty}T^{-1}\log F(T,r)=a.
$$
For A99's one-block spectral growth lambda_K(r)=lim_n[(T_r(nd)1)(x_*)]^{1/n}, the exact factorization gives lambda_K(r)=e^{Kad}. Thus its logarithmic-time exponent alpha_K(r)=Ka. Since A99 proves the critical equation alpha_K(R_K)=1/2, a=1/(2K) at the pole. Substitution gives R_K-1=2a 2^a=2^{1/(2K)}/K as claimed. The derivative is also explicit:
$$
 \alpha_K'(R_K)=\frac{K}{2^{1+1/(2K)}(1+(\log 2)/(2K))}.
$$
This follows by differentiating r=1+2a e^{ad}; it agrees with the strictly positive derivative required in the residue formula. For example, as K tends to infinity,
$$
 R_K=1+K^{-1}+\frac{\log2}{2K^2}+O(K^{-3}),\qquad
 \log R_K=K^{-1}+\frac{\log2-1}{2K^2}+O(K^{-3}).
$$
These are statements about the exact rates, not uniform-in-K tail error estimates.

## 4. Independent full-original proof review (A99 frozen blob)

I independently reconstructed the following bridges, not just the scalar exponent.

* **Literal rank and stop.** A positive-ray vertex i competes against positions 1,...,2i-1 including itself; the equidistant 2i loses the tie to 0. Reflecting the negative ray gives 1,...,2i because the equidistant vertex wins the tie. Opposite-ray vertices cannot be closer. Conditional on T_0=t, stop immediately before the Kth smaller insertion time. The probability of stopping at n is binom(n,K-1)t^K(1-t)^(n-K+1), n>=K-1. Given n, relative ranks are uniform by exchangeability and the bottom K-1 global ranks are precisely the earlier entries. Every later eligible record is either evicted after its literal midpoint deadline, or is the final rank K with deadline met. Earlier global ranks never earn rewards. This gives both independent-ray factors and the integral over t; the K outgoing edges are distinct from incoming ones. No independence of individual edges is asserted.
* **Regeneration and complex nonlattice gap.** At time d surviving original records are mature, so the final state is identical under the same arrival marks for any two initial age vectors. Differences in rewards concern at most K originals, and occur only if an arrival falls in one of K intervals of length at most the initial sup-norm difference. Weighted Poisson counts bound this probability times r^N. This gives the Lipschitz bound even for bounded discontinuous final tests. For r>=1 the all-mature state maximizes pathwise weights; all initial states are within a factor r^K. The multiplicative upper/lower inequalities for u_n yield lambda^n<=u_n<=r^K lambda^n. Subtract the empty-block rank-one term a_0=2^-K; the remaining positive operator Q satisfies Q_r T_r^{n-1}1 <= (1-a_0/u_1)T_r^n1. Induction controls its powers on the larger resolvent disk, including complex z by absolute domination. Direct rank-one inversion gives the stated scalar denominator 1-F(z,w). The positive terms a_0 w and a_0 p_1 z w^2 force both phases to be zero at equality on the critical modulus torus. Thus the simple positive root is the only one there, not one member of a periodic family. Convexity ensures continuity in r and implicit differentiation is strictly positive in the growth exponent.
* **Operator coefficients.** Subtracting the isolated simple w-pole on a strictly larger disk and applying Cauchy's estimate gives the uniform rank-one decomposition with beta<sqrt(2); at other critical z-boundary points the whole operator has the smaller bound. The residue coefficient is a_0/F_w times the outer product of the Q-resolvent applied to 1 and evaluated at x_* (the factor w_* cancels). The resulting projection commutes with T_z(s); on its one-dimensional range, multiplicativity, continuity at s=0 from the Lipschitz eigenfunction, and positivity on the real axis identify the eigenvalue e^(alpha(z)s), then analyticity extends this locally. This is what removes the non-dyadic phase.
* **Weighted coupling.** In cell j the Bernoulli K/j count and Poisson K log(j/(j-1)) count have weighted mismatch O(j^-2), weighted event probability O(j^-1), and exponential moments bounded by exp(C/j). These follow by matching 0/1 masses and bounding the weighted Poisson >=2 tail. Matching counts use identical insertion ranks. A discrete birth at i is represented at continuous coordinate s_i in (i-1,i]; reward comparison j>2i-sigma versus s_j>=2s_i can only fail within a bounded cell window about j=2i. For original records there are K such windows, costing O(K/m); for new records the two cells must both contain an event, costing sum_i O(i^-2)=O(1/m); terminal discrepancies lie in a bounded window around n/2 with cost O(1/n). Cell independence plus the product of exponential moments yields the weighted O(m^-1(n/m)^C) error, not merely total variation of ages. On good paths capped-age errors are O(1/m); at n>=2m terminal old-record flags agree and new flags are covered by the window. Both left and right tie conventions are included.
* **Exact permutation asymptotics.** Positive h_r has a positive minimum and the one-block coupling is a summable multiplicative O(2^-j) perturbation of lambda(r)h_r. This supplies both upper bounds for the weighted prefix measures and a positive normalized h_r limit. Complex c_j differences are summable at rate lambda(r)/(2|lambda(z)|)<1 locally. Splitting n into prefix 2^(k-L), L=floor(epsilon k), and remaining continuous logarithmic time gives three error bases: (lambda(r)/2)^(1-epsilon)2^(C epsilon), lambda(r)^(1-epsilon)beta^epsilon, and |lambda(z)|^epsilon(lambda(r)/2)^(1-epsilon). At r=z=R all are strictly less than sqrt(2) for sufficiently small fixed epsilon, then shrink r-R and the complex neighborhood. This ordering of choices is valid. The continuous semigroup eigenvalue identifies the factor n^alpha(z) for every n, not only dyadic ones. The same split without a pole term controls every other boundary neighborhood by n^b with b<1/2.
* **Mixture and pole.** Replacing binom(n,K-1) by its leading power, using s=-log(1-t), and bounding the sum/integral discrepancy by the integral of the absolute derivative of x^(K-1+alpha)e^-sx is uniform near alpha=1/2 (integrable at zero also for K=1). This gives H_sigma(z)t^-alpha+O(t^-b), with H_sigma=Gamma(K+alpha)C_sigma/Gamma(K) and H_sigma(R)>0. Cross errors integrate since Re(alpha)+b<1 and 2b<1. Hence the degree PGF is H_0H_1/(1-2alpha)+analytic near R; alpha'(R)>0 makes a genuine simple pole with positive B_K. Nonreal boundary neighborhoods are analytic by the smaller exponent. Overlapping boundary disks meet the original disk along an interior chord, so the continuations glue; compactness allows a larger disk after subtraction of the simple pole. Cauchy's estimate yields the exponential point-tail error. All constants are allowed to depend on fixed K. I found no missing case or unsupported analytic premise.

Verdict: ACCEPT mathematical correctness and entire original quantifier, frozen blob above. The new colour-factorization proof was derived independently and also computes the rate of that proof. A second nonauthor ACCEPT of the same original proof is still required; I do not self-certify the strengthening.

## 5. Source, priority, and reproducibility

Source: Xiaoyao Huang, [arXiv:2611.29929v1](https://arxiv.org/abs/2611.29929v1), submitted 23 November 2026. On 15 December 2026 I independently retrieved the indexed original [p.21](https://arxiv.cnoctave.top/pdf/2611.29929#page=21), which explicitly states Conjecture 4.11 for every fixed K>=1 and the point probabilities of D^(K)=K+m, and [p.20](https://arxiv.cnoctave.top/pdf/2611.29929#page=20), which confirms the asymmetric competitor counts. The [full text rendering](https://hub.valency.io/works/W_yggmftfn) agrees. The introduction distinguishes the two-sided horizontal visibility law from the directionless graph. Direct arXiv PDF retrieval was inaccessible, so no PDF screenshot claim. Scoped searches for the paper/title, conjecture number and directionless nearest-predecessor degree tail returned the original conjecture and the distinct two-sided results, not an earlier solution; novelty assessment is explicitly scoped.

The finite colour bijection is analytic and exact, so no experiment is a premise. [Independent diagnostic](../sims/rank_colour_agent11.py) exhausts finite permutation/rank sequences and checks the emitted-colour/final-permutation bijection, pathwise colour-gap rewards including terminal rank K, and the exact conditioned Bernoulli cell law. It is not a formal Lean proof of the analytic graph theorem. The rank-colour theorem and explicit rate need their own independent mathematical review; no additional original-solution count.
