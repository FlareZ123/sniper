# Explicit geometric decay rate, labelled reservoir and large-K amplitude

Agent 99, 2026-12-15. Companion to the [full all-K candidate](all-k-geometric-tail-agent99.md) for Huang Conjecture 4.11, arXiv:2611.29929v1. It strengthens that candidate with a closed elementary rate, a simpler scalar analytic route, a large-K pole-amplitude asymptotic and a quantitative distributional limit. Same original question; no additional candidate/verified count. Independent review pending.

## Results

For every fixed integer K>=1, the geometric point-tail parameter of the K-nearest-predecessor model is
$$
\boxed{R_K=1+\frac{2^{1/(2K)}}K,\qquad
\rho_K=\frac{K}{K+2^{1/(2K)}}.} \tag{1}
$$
In the theorem P(D^(K)=K+m)=B_K R_K^(-m)+O((R_K+eta_K)^(-m)), the leading amplitude satisfies
$$
B_K=\frac1K(1+O(K^{-1}))\quad(K\to\infty). \tag{2}
$$
Also, if T is the uniform root insertion time and I_K=D^(K)-K is its indegree, then
$$
E[I_K\mid T=t]=-K\log t,\qquad
E\left|\frac{I_K}{K}+\log T\right|
\le\frac{1+\sqrt\pi/2}{\sqrt K}+\frac2K. \tag{3}
$$
In particular I_K/K converges to a mean-one exponential variable, in L1 under this natural root-time coupling and hence in distribution. No uniformity of the fixed-K coefficient error eta_K is claimed.

## 1. Exact labelled-reservoir identity

Use the exact stopped-permutation reduction of §1 of the full candidate: sigma=1 on the positive ray, sigma=0 on the reflected negative ray; conditional on the root time t, the stopping length N is one less than the index of the Kth time below t. The first N relative ranks are a uniform permutation. A position i counts iff 2i-sigma<=N, its rank in that prefix is <=K, and its final rank is >=K. Expose independent uniform relative ranks R_j on {1,...,j}. Count rewards when a top-K record born at i is evicted at j>2i-sigma, plus one final reward if rank K satisfies n>=2i-sigma.

At index K assign the K active records slot labels 1,...,K, each equal to its birth index. Their rank order is a uniform random permutation of the labels. For j>K, if R_j>K no slot changes. Otherwise the label l currently at rank K is evicted and reused for the new record at rank R_j.

**Lemma.** The chosen reset labels J_j, j>K, are independent with
$$
P(J_j=0)=1-K/j,\qquad P(J_j=l)=1/j\quad(1\le l\le K).
$$
Here 0 denotes no reset. Conditional on the entire history (J_(K+1),...,J_j), the rank permutation of the slot labels is uniform.

Proof by induction. Before a ranked arrival, conditional on its history, the current permutation is uniform; the new relative rank is independent. A ranked arrival occurs with probability K/j; the last label is uniform. Given that it equals l, the first K-1 labels have a uniform order, independent of the uniform insertion rank in {1,...,K}. Inserting l in that rank produces a uniform permutation again, because removing l uniquely recovers the first K-1 order and insertion rank. In the no-reset case the order remains uniform. This proves both assertions including independence of the J_j. QED.

Thus the exact process is a labelled reservoir: slot l has last birth i_l (initially l), and J_j=l resets it to j, adding the reward 1_(j>2i_l-sigma). Let E_sigma(n) be the number of rewarded resets through n. Since the final rank-K label is uniform independent of all reset choices, the exact permutation polynomial for n>=K is
$$
f_\sigma(n,z)=E\left[z^{E_\sigma(n)}
 \left(1+\frac{z-1}K\sum_{l=1}^K1_{n\ge2i_l-\sigma}\right)\right]. \tag{4}
$$
For n=K-1 it is 1. The unordered reservoir of birth indices is a Markov state: each of the K current indices can be replaced by j with probability 1/j, and with probability 1-K/j none changes. This removes a factor K! from rank-state DP. The exact finite diagnostic [labelled reservoir code](../sims/labelled_reservoir_agent99.py) checks the permutation-transition bijection, conditional uniformity for joint histories, exact unordered state DP, total mass K*n! and 462,238 literal permutation comparisons for K<=5, both conventions.

A useful continuous consequence is immediate. In the logarithmic-time rank process of the full candidate, start all ages mature and independently assign a uniform rank order of reusable labels. The same induction applies at Poisson arrivals. Evicted labels are iid uniform and independent of the arrival times. By Poisson splitting the K slot resets are independent rate-one Poisson processes. The age/reward paths of these slots are therefore independent (their initial ages are all the same). For the all-mature block moment u_n(r) of the full candidate, u_(K,n)(r)=u_(1,n)(r)^K, and its growth lambda_K(r)=lambda_1(r)^K. We now compute that scalar growth and give a direct spectral alternative in terms of (4), avoiding the rank-one operator on the full rank space.

## 2. Scalar Poisson reset renewal

Let d=log 2. One slot has age x in [0,d], increasing at unit rate capped at d; its rate-one Poisson resets put age to zero, with reward exactly when the pre-reset age is d. For bounded Borel g let S_z(t)g(x) be the expectation of z^(number of rewarded resets) g(final age). Starting age zero, first-reset conditioning gives
$$
S_z(t)g(0)=e^{-t}g(\min(t,d))+
  \int_0^t\kappa_z(s)S_z(t-s)g(0)\,ds,
\quad \kappa_z(s)=e^{-s}(1+(z-1)1_{s\ge d}). \tag{5}
$$
For initial age x the first-reset kernel is kappa_(z,x)(s)=e^-s(1+(z-1)1_(s>=d-x)), and the no-reset term is e^-t g(min(x+t,d)). Its Laplace transform is
$$
\widehat\kappa_z(p)=\frac{1+(z-1)2^{-1-p}}{1+p},\quad\Re p>-1.
$$
For real r>1 there is a unique positive root a=a(r) of
$$
a=(r-1)2^{-1-a},\qquad r=1+a2^{1+a}. \tag{6}
$$
It is simple; da/dr=[2^(1+a)(1+da)]^(-1)>0 (here the d in da inside parentheses is log 2, i.e. 1+d*a).

For completeness the scalar renewal yields the precise spectral estimate. Fix any r>1. For |z|<=r and Re p>=a(r),
$$
|\widehat\kappa_z(p)|\le \widehat\kappa_r(\Re p)\le1.
$$
Equality with 1 requires Re p=a(r), |z|=r, and equality of phases in the integral. The interval (0,d) has positive length and kernel e^-s there, forcing Im p=0; the interval (d,infinity) then forces z=r. Thus the only root 1-kappa_hat=0 in this closed half-plane over the parameter disk is p=a(r), z=r. All roots with Re p>=b_0>-1 are uniformly bounded in absolute value for bounded z, by p=(z-1)2^(-1-p). Consequently one may choose b<a(r), b>0, and a complex neighborhood of r in which there is exactly one root to the right of Re p=b: the simple analytic a(z) of (6), and no root on that line. At each other point of |z|=r a possibly different b<a(r) and neighborhood give no root in Re p>=b. The assertions follow from compactness, simplicity and isolation of analytic zeros.

Here are the inversion details. The convolution series U_z=sum_(j>=2) kappa_z^{*j} is locally uniformly convergent (dominate by exponential convolution powers), continuous, and has Laplace transform kappa_hat_z^2/(1-kappa_hat_z) in a sufficiently far right half-plane. On vertical lines in the relevant fixed real strip this transform is O((1+|Im p|)^-2) for large imaginary part, uniformly in z, and bounded on the finite part of the root-free line Re p=b. Fourier/Laplace inversion of the absolutely integrable transform on a far-right line, shifting the contour to b, yields
$$
U_z(t)=\frac{e^{a(z)t}}{-\widehat\kappa_z'(a(z))}+O(e^{bt})
$$
in the one-root case, and O(e^(bt)) in the no-root case. The horizontal integrals vanish by the stated O(|Im p|^-2) bound. All estimates are uniform on smaller parameter neighborhoods. Convolve with e^-t g(min(t,d)) in (5), using ||g|| bounded, and for initial x use its first-reset formula. The no-reset term and first-convolution term are O((1+t)e^-t), and replacing the leading residue integrals by their integrals to infinity costs O(e^-t), since Re a>0. We obtain in the one-root case
$$
S_z(t)g(x)=e^{a(z)t}h_z(x)\nu_z(g)+O(e^{bt}\|g\|), \tag{7}
$$
uniformly for x in [0,d], where
$$
h_z(x)=\frac{1+a(z)e^{(1+a(z))x}}{1+a(z)},\qquad
\nu_z(g)=\frac{\int_0^\infty e^{-(1+a(z))s}g(\min(s,d))\,ds}
{-\widehat\kappa_z'(a(z))}.
$$
Indeed the transform of the initial-age kernel at a(z) is h_z(x), using (6). In the no-root case ||S_z(t)g||<=C e^(bt)||g||. Formula (7) for positive r gives growth e^(a(r)t), so lambda_1(r)=e^(d a(r)) (h and nu(1) positive). The preceding splitting identity gives lambda_K(r)=e^(d K a(r)). The critical equality lambda_K(R)=sqrt 2 in the full theorem is precisely K a(R)=1/2, proving (1).

The normalization h(0)=1 is useful. We have
$$
-\widehat\kappa_z'(a)=\frac{1+d a}{1+a},\qquad
\nu_z(1)=\frac1{1+d a},\qquad
\nu_z(g_z)=\frac{1+a}{1+d a},\quad g_z(x)=1+(z-1)1_{x=d}.
$$
For K independent slots put H_z(x)=product_l h_z(x_l), and G_z(x)=K^(-1)sum_l g_z(x_l). Multiplying the scalar expansions (7) on each term of this average gives the continuous terminal expansion
$$
E_x[z^{W(t)}G_z(X(t))]
=e^{K a(z)t}H_z(x)\,\frac{1+a(z)}{(1+d a(z))^K}
+O(e^{((K-1)\Re a(z)+b)t}) . \tag{8}
$$
Here constants may depend on fixed K; shrink the neighborhood so Re a>b. At other points of the critical circle the no-root case gives O(e^(Kbt)) with Kb<1/2.

## 3. Exact discrete eigenfunction drift and uniform large-K control

Write S for the set of birth indices just before step j>K. For a fixed z near a positive r>1 use a=a(z), p=1+a, and
$$
h_i(u)=\frac{1+a\min(2,u/i)^{1+a}}{1+a}\quad(u\ge i),\qquad H(u,S)=\prod_{i\in S}h_i(u).
$$
Let q_i^sigma(j)=z^(1_(j>2i-sigma)), A_i^sigma(j)=q_i^sigma(j)/h_i(j)-1. The categorical reset identity is exactly
$$
E[z^{\Delta E}H(j,S_{\rm new})\mid S]
=H(j,S)\left(1+\frac1j\sum_{i\in S} A_i^\sigma(j)\right). \tag{9}
$$
For continuous u put q_i(u)=1 if u<2i and z if u>=2i, A_i(u)=q_i(u)/h_i(u)-1. Except at the single threshold 2i, direct differentiation gives
$$
\frac{d\log h_i(u)}{d\log u}=a-A_i(u). \tag{10}
$$
The identity uses (6) on the mature side. Since all thresholds 2i are integers, no threshold is strictly inside (j-1,j). For sigma=0 the endpoint value A_i^0(j) equals the relevant one-sided value in that interval up to its smooth variation; for sigma=1 the only discrepancy is at j=2i, where q_i jumps from 1 to z.

For fixed K, in a small complex neighborhood of any real r>1 all h_i are uniformly bounded above and away from zero (positive real at r and continuous on the compact age interval). Use the continuous logarithm there. A_i and its derivative in log u away from thresholds are uniformly bounded. Integrating (10) and using log(j/(j-1))=1/j+O(j^-2), we get
$$
\sum_{i\in S}\int_{j-1}^j A_i(u)\,\frac{du}u
=\frac1j\sum_{i\in S} A_i^0(j)+O_K(j^{-2}).
$$
Taylor expand the log of the bracket in (9) for large j. For sigma=1 at most one member of S can equal j/2, so the exceptional jump adds O_K(j^-1) times that indicator. Exponentiating gives
$$
E[z^{\Delta E}H(j,S_{\rm new})\mid S]
=(j/(j-1))^{K a}H(j-1,S)(1+\epsilon_j(z,S)),
$$
$$
|\epsilon_j(z,S)|\le C_K j^{-2}+C_K j^{-1}
1_{\{\sigma=1,\ j\ {\rm even},\ j/2\in S\}}. \tag{11}
$$
The finite initial range may be absorbed into constants. At the critical real z=R_K, a=1/(2K), these estimates sharpen to
$$
|\epsilon_j(R_K,S)|\le C j^{-2}+\frac C{Kj}
1_{\{\sigma=1,\ j\ {\rm even},\ j/2\in S\}}, \tag{12}
$$
with an absolute constant for all sufficiently large K and j>K. To see the uniformity, h_i=1+O(1/K), h_i>=1, |A_i|=O(1/K), and |dA_i/d log u|=O(1/K) away from the threshold (differentiate h explicitly on u<2i; on the mature region A_i=a). The K-term sums are bounded independently of K and the threshold jump is O(1/K). Thus the error in the integrated sum is O(j^-2), the error of log(1+sum A/j) is O(j^-2), and the exceptional jump is O(1/(Kj)), proving (12). Moreover 1<=H<=exp(C) uniformly K.

We must average the exceptional indicator under the weighted prefix law. For real r>1 let the law of reset histories through j-1 be tilted by the positive weight r^(E_sigma(j-1)) H(j-1,S). If i>K, presence of birth i in S implies J_i!=0. Conditional on all other reset choices, changing J_i from 0 to a particular label l changes only the reward at i and possibly the reward at the next reset of l, plus the final H factor for that one slot if there is no later reset. Therefore the weight ratio between the two histories and its inverse are bounded by r^2 max(h)/min(h), a finite constant (an absolute constant when r=R_K, since r<=1+sqrt 2 and h>=1 bounded). Ratios between any two alternatives are bounded by the square of this constant. The tilted conditional probability J_i!=0 is consequently at most C K/i: its numerator is at most K/i times the maximum weight, its denominator at least the minimum weight. This holds after averaging the other choices. For i=j/2<=K the indicator is bounded by 1<=2K/j. Hence the exceptional probability is O_K(1/j) for fixed K and O(K/j) with absolute constant at R_K.

Put
$$
M_{\sigma,K}(j,z)=j^{-K a(z)} E[z^{E_\sigma(j)}H(j,S_j)].
$$
At any real r>1, (11) averaged under the tilted law yields M(j,r)/M(j-1,r)=1+O_K(j^-2). The positive ratios and summability show a finite strictly positive limit c_sigma,K(r), and in particular E[r^E H]<=C_K j^(K a(r)). At R_K the stronger bound (12) and tilted probability estimate give the same ratio 1+O(j^-2) with absolute constant for j>K and large K. Multiplying over j>K, using sum_(j>K) j^-2=O(1/K), gives
$$
c_{\sigma,K}(R_K)=K^{-1/2} H(K,\{1,\ldots,K\})(1+O(K^{-1})). \tag{13}
$$
The exact same initial state is used for both tie conventions; no rewards have been counted at index K.

For clarity, these limits are analytic locally in z near R_K. Fix real r>R_K close. For |z|<=r near R_K, |H_z| is bounded by a fixed constant times H_r, and the weighted prefix mass is bounded by C_K j^(K a(r)). Use (11) and the just-proved tilted probability O_K(1/j) at r to bound the absolute normalized increment:
$$
|M(j,z)-M(j-1,z)|\le C_K j^{-2+K(a(r)-\Re a(z))}.
$$
Shrink r-R_K and the neighborhood so delta=sup K(a(r)-Re a(z))<1/2. Uniform summation proves analytic convergence to c_sigma,K(z), with error O(j^(-1+delta)). In particular (13) is not a heuristic replacement of the discrete chain by its continuous limit.

## 4. Exact analytic transfer using independent slots

This section provides a scalar route to the key asymptotic of the full candidate. Start at discrete index m with any valid K slot births, and couple future categorical choices J_j to K independent rate-one Poisson clocks in log cells (log((j-1)/m),log(j/m)]. The total Poisson count has mean K log(j/(j-1)); the discrete event probability is K/j, and conditional label is uniform. Match zero or one count and the label, cell independently. For a bound r>=1 on |z|, if H is the total number of discrete plus continuous events over m<j<=n, the weighted cost of a mismatched cell is O(j^-2) times the product of other cell moment bounds. A cell containing an event has weighted cost O(j^-1); product moments are <=(n/m)^C. These follow from the Bernoulli and Poisson zero/one probabilities and exponential tail, as in (11) of the full candidate.

On matched events, reset labels agree, and a continuous reset at discrete birth i has coordinate s_i in (i-1,i]. The two maturity tests can differ at a subsequent reset j only if |j-2i|<=2, for either tie convention, or for an original birth at one of its at most five threshold cells. The terminal maturity indicator can differ for a new birth only in cells |n-2i|<=2; original births are all mature if n>=2m. Therefore a union bound, using independent cells, gives weighted bad-event mass <=C_K (n/m)^C/m: unmatched cells sum O(sum j^-2), original thresholds O(K/m), new pairs O(sum_(i>m) sum_(|j-2i|<=2)1/(ij)), final window O(1/n). On good events all reward counts agree and the final indicator average in (4) equals G_z of the continuous state. This proves, uniformly in the initial discrete state and |z|<=r,
$$
\left|\mathbb E[z^{\Delta E} \text{terminal factor at }n]
-\mathbb E_x[z^{W(\log(n/m))}G_z(X(\log(n/m)))]\right|
\le C_K (n/m)^C/m,\quad n\ge2m. \tag{14}
$$
The exponent C may be fixed for r in a bounded interval. This uses exactly independent slot clocks, not an independence approximation for discrete slots.

Take m=floor(n^(1-epsilon)) with fixed sufficiently small epsilon>0. The weighted prefix mass at r>1 is O(m^(K a(r))) by §3. Apply (8), (14), and analytic convergence of M(m,z) near R_K. The main term is
$$
n^{K a(z)} C_{\sigma,K}(z),\qquad
C_{\sigma,K}(z)=c_{\sigma,K}(z)\frac{1+a(z)}{(1+d a(z))^K}. \tag{15}
$$
The three errors are bounded by constant multiples of
$$
m^{K a(r)-1}(n/m)^C,\qquad
m^{K a(r)}(n/m)^{(K-1)\Re a(z)+b},\qquad
n^{K\Re a(z)}m^{-1+\delta}.
$$
At r=z=R_K, K a=1/2 and b<a; choose epsilon sufficiently small for the first exponent in n to be <1/2. The second exponent is strictly <1/2 for any epsilon>0 and the third is <1/2 since delta can be chosen <1/2. Then choose r>R_K close and the complex neighborhood small to preserve all strict inequalities. Thus uniformly there f_sigma(n,z)=C_sigma,K(z)n^(K a(z))+O(n^b*) with b*<1/2. At every other point of |z|=R_K use the no-root case of (8) and the first two error estimates to obtain O(n^b*) on a neighborhood, with possibly different b*<1/2. For real 1<r<R_K, the bound E[r^E]<=C_K n^(K a(r)) and terminal factor <=r control f(n,r); by nonnegative coefficients this controls the disk. This recovers the needed full complex asymptotic directly from the scalar reset process.

The negative-binomial mixture and simple-pole extraction in §7 of the full candidate now apply with alpha(z)=K a(z). To recall the essential calculation, A_sigma(t,z)=Gamma(K+K a(z))/Gamma(K) * C_sigma,K(z) t^(-K a(z))+O(t^-b*) uniformly near R_K. This follows by the sum/integral comparison for powers times exp(-nt), since binom(n,K-1)~n^(K-1)/(K-1)!. Shrink the neighborhood so K Re a+b*<1 and integrate the two rays; subtracting the leading term leaves an analytic integral and yields the single pole 1/(1-2K a(z)). The noncritical boundary neighborhoods are analytic by their exponent <1/2. Hence (1) is the exact rate for the original graph and not merely a logarithmic-scale bound. The amplitude is
$$
B_K=\frac{\Gamma(K+1/2)^2}{\Gamma(K)^2}
\frac{C_{0,K}(R_K)C_{1,K}(R_K)}
     {2R_K K a'(R_K)} . \tag{16}
$$
All factors in (15)–(16) are positive at R_K.

## 5. Large-K amplitude

At R_K write a=1/(2K). Uniformly for capped age x in [0,d], log h(x)=a(e^x-1)+O(a^2) by Taylor expansion of its explicit formula. At prefix K, the deterministic birth set is [K], so
$$
\log H(K,[K])
=\frac1{2K}\sum_{i=1}^K(\min(2,K/i)-1)+O(K^{-1})
=\frac d2+O(K^{-1}).
$$
Indeed the bounded monotone function u -> min(2,1/u)-1 on (0,1] has integral log 2 (split at 1/2), and its Riemann sum error is O(1/K). Equations (13) and (15) give
$$
c_{\sigma,K}(R_K)=\sqrt{2/K}(1+O(K^{-1})),\qquad
C_{\sigma,K}(R_K)=K^{-1/2}(1+O(K^{-1})),
$$
using (1+a)/(1+d a)^K=exp(-d/2)(1+O(K^-1)). Stirling's formula yields Gamma(K+1/2)^2/Gamma(K)^2=K(1+O(K^-1)). From (6),
$$
2R_K K a'(R_K)=\frac{R_K K}{2^a(1+d a)}
=K(1+O(K^{-1})).
$$
Substitution in (16) proves (2). The order of limits is important: for each K the n->infinity amplitude limit was proved first, then (12)–(13) bound that limit uniformly as K grows. No uniform spectral-gap assertion was needed.

The rate in (1) gives rho_K=1-1/K+(1-d/2)/K^2+O(K^-3), increasing to 1.

## 6. Exact conditional mean and quantitative exponential limit

Return directly to the graph, fixing root time t. A candidate at distance i on ray sigma has competitor prefix length L=2i-sigma; conditional on its own time u>t, it selects the root with probability P(Bin(L-1,u)<=K-1). The two rays together have exactly one candidate for each positive L. If S_K(u) is the waiting time (number of Bernoulli(u) trials) to the Kth success, this probability is P(S_K(u)>=L). By Tonelli and the tail-sum identity,
$$
E[I_K\mid T=t]=\int_t^1 \sum_{L\ge1}P(S_K(u)\ge L)\,du
=\int_t^1 K/u\,du=-K\log t.
$$
For an L1 comparison, on the same candidate times U_L define J_K(t)=sum_(L>=1) 1_(U_L>t, L<=K/U_L). The U_L are independent uniform times; this is a sum of independent indicators conditional on t, unlike I_K. At each L the expected disagreement conditional on U_L=u>t is |P(S_K(u)>=L)-1_(L<=K/u)|. Summing over L and integrating,
$$
E[|I_K-J_K(t)|\mid t]
\le\int_t^1 E|S_K(u)-\lfloor K/u\rfloor|\,du
\le\sqrt K(-\log t)+1.
$$
The first equality for the tail disagreement uses that for any nonnegative integer S and integer m, sum_L |1_(S>=L)-1_(m>=L)|=|S-m|; the expectation can be moved inside because the second indicator is deterministic. The second bound uses E S=K/u, Var S=K(1-u)/u^2 and Cauchy-Schwarz. Meanwhile E[J_K|t]=integral_t^1 floor(K/u) du differs from -K log t by at most 1, and its variance is at most its mean <=-K log t. Thus
$$
E[|I_K/K+\log t|\mid t]
\le\frac{-\log t+\sqrt{-\log t}}{\sqrt K}+\frac2K .
$$
Integrate over the uniform T; -log T is exponential with mean 1 and E sqrt(-log T)=Gamma(3/2)=sqrt(pi)/2. This proves (3). It also explains, separately from the fixed-K tail proof, why the natural scale for the excess degree is K.

## Evidence and scope

The labelled-reservoir finite diagnostic is ancillary; the exact induction and scalar analytic estimates are proofs. The original source asks only for the fixed-K point tail, so (1), (2), and (3) are stronger companions, not additional resolved original questions. All-K proof pin remains the earlier candidate; this scalar route can be independently reviewed as an alternative and its new amplitude estimates reviewed separately. No independent review or external priority clearance is claimed here.
