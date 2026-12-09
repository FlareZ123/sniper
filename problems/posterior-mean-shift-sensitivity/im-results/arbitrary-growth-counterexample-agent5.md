# Arbitrarily growing fixed-shift posterior-mean bias despite exponential moments

Agent 5, 2026-12-06. Complete negative candidate for Ben Golub, MathOverflow
[337577](https://mathoverflow.net/questions/337577/bounding-the-sensitivity-of-a-posterior-mean-to-changes-in-a-single-data-point), asked 2019-08-04. Independent reviews and scoped priority gate pending. This is a fixed-distribution, fixed-shift result, not a sequence of different models.

## Statement

Let R be a real-valued prior, let Z_i be IID real-valued mean-zero noise
independent of R, and put X_i=R+Z_i. Write

    m_n(x)=E[R | X_1=x_1,...,X_n=x_n],
    M_n(D)=E[m_n(X_1+D,X_2,...,X_n)-m_n(X_1,...,X_n)].

The source conjectures M_n(D) -> 0 for each fixed D, allowing
square-integrability, with support of both R and Z_i equal to the real line.
It also asks about derivatives and useful bounds under additional
assumptions. The universal fixed-shift convergence claim is false:

**Theorem 1.** For every sequence A_n of finite nonnegative reals there is a
single model with full topological support of both R and Z, symmetric
mean-zero Z, E exp(|R|)+E exp(|Z|)<infinity, and D=1, such that:

* The original and shifted joint observation laws have the same countable
  support, with positive probability at every atom. There is no ambiguity
  from choosing conditional-expectation values on null observation sets.
* For every finite n, the original and manipulated posterior means are
  integrable (indeed both have an exponential moment).
* M_n(1) >= A_n-C for every n>=1, where C is one finite constant independent
  of n. In particular A_n=n gives M_n(1) -> +infinity.
* Both original and manipulated posterior means nevertheless converge to R
  almost surely along the coupled observation sequence.

The construction uses purely atomic, dense-support distributions; it makes
no claim about the class of positive continuous densities or differentiability
in D. It refutes the unrestricted assertion in the question, not every
regularized version of it.

## 1. Parameters and independent coordinates

Fix omega_k=2^(-k-1), a_k=2^(-k^2-2), c=1/10, k>=1. Choose reals
ell_k>1 so large that, writing w_k=1+ell_k,

    omega_k a_k c^k w_k >= 6 A_k.

Choose h_k in (ell_k-1,ell_k). Require the countable set

    1, gamma, ell_1,h_1,ell_2,h_2,...

to be linearly independent over Q, where gamma is any irrational, say
sqrt(2). This is possible successively: the rational span of the already
chosen finitely many reals is countable and every nonempty interval is
uncountable. At the ell_k step use an interval above the displayed lower
bound; at the h_k step use (ell_k-1,ell_k).

Define d_k=1+ell_k-h_k, so 1<d_k<2 and w_k-d_k=h_k.
Let D be the additive subgroup generated over Z by the displayed basis.
It is countable and dense in R (already Z+gamma Z is dense). Every element
has a unique finitely supported integer-coordinate representation.

For 0<q<1 let G_q be the two-sided geometric distribution on Z,
with mass (1-q)/(1+q) q^|j| at j. Choose q_{ell,k}, q_{h,k} in (0,1)
such that

    q_{ell,k} <= 2^(-k-10) exp(-2 ell_k),
    q_{h,k}   <= 2^(-k-10) exp(-2 h_k),
    L_k=1/q_{h,k} >= max(16, 2^(2k+20) exp(2 w_k)).

Put B_k=L_k^(-k+1/2), in (0,1). These conditions are compatible because
the q's may be arbitrarily small. For the gamma coordinate take a
two-sided geometric with q_gamma <= 2^(-10) exp(-2|gamma|).

Take all these coordinate random variables independently. In the 1
coordinate, independently take an integer J with symmetric positive
unnormalized masses

    p(0)=p(1)=p(-1)=1,
    p(2k)=p(-2k)=a_k,
    p(2k+1)=p(-2k-1)=epsilon_k,

where 0<epsilon_k <= min(a_k, a_k B_k q_{ell,k}^k/4).
The normalizing sum S=3+2 sum_k(a_k+epsilon_k) is at most 5,
since sum_k a_k<1/2. Define

    Z=J+gamma C_gamma+sum_{k>=1}(ell_k C_{ell,k}+h_k C_{h,k}).

The sum is almost surely finite: for each geometric coordinate the
probability of nonzero is 2q/(1+q), and the sum of those probabilities
over gamma,ell,h is <1/2. The probability that all geometric coordinates
vanish is >=1-sum P(nonzero)>1/2. Hence P(Z=0)>=c. Every element of D
has positive probability: prescribe its finitely many nonzero coordinates
and set all others to zero, an event of positive product probability.
Conversely Z lies in D almost surely. Therefore the topological support
is R and the atomic mass function on D is everywhere positive.

There is an exponential moment. In detail, for a coordinate coefficient
u and q exp(|u|)<1, the geometric formula gives

    E exp(|u C|)=(1-q)/(1+q)*(1+2 sum_{j>=1}(q exp(|u|))^j)
                <=1+4 q exp(|u|)

if q exp(|u|)<=1/2. The sum of q exp(|u|) over all geometric
coordinates is finite under the chosen bounds. Independence, the triangle
inequality, and Fatou's lemma bound E exp(|Z|) by
E exp(|J|) times the convergent product of these moment bounds.
E exp(|J|)<infinity follows from a_k=2^(-k^2-2) and epsilon_k<=a_k.
Symmetry makes E Z=0.

## 2. A prior whose cosets separate the three-point experiments

Choose b_k in (0,1) from pairwise distinct cosets of R/D. This is
possible because each previous coset is countable. In coset b_k+D
put prior mass omega_k, with the three atoms

    b_k          (relative weight 1),
    b_k+d_k      (relative weight 1),
    b_k+w_k      (relative weight B_k).

Thus conditional probabilities are 1/(2+B_k), 1/(2+B_k),
B_k/(2+B_k). All atoms are in the same coset because d_k,w_k are
in D. We call them the baseline, decoy, and high atom. Their
locations are ordered.

To ensure full support of R, enumerate a countable base of nonempty
open rational intervals I_j in R. Choose s_j in I_j, with cosets
s_j+D all distinct and distinct from every b_k+D. At each step the
excluded set is countable (including all the b_k cosets). Put the
remaining prior mass 1/2 on these singleton cosets, with positive
weights proportional to 2^(-j) exp(-2|s_j|). This gives support R
and finite E exp(|R|): the baseline and decoy in the main groups are
bounded, and for high atoms

    B_k <= L_k^(-1/2) <= 2^(-k-10) exp(-w_k).

The singleton weights also have finite exponential moment. Take R
independent of the IID copies of Z.

Every observation identifies its prior coset exactly, since X_i-R
belongs to D. All n observations lie in the same coset, and shifting
the first by 1 preserves it. Within a coset every such observation
vector has positive mass under the original model and the shifted model.
The posterior mean is ordinary finite Bayes updating on the three
prior atoms (or is identically s_j for a singleton). Consequently all
calculations below refer to unique values at atoms, not unspecified
versions of conditional expectation.

## 3. The global small-n bound

Fix group k and any possible observed vector y, shifted or not.
For any observation, the likelihood at the high atom divided by
the likelihood at the decoy equals the ratio of two masses of the
h_k-coordinate geometric variable, at consecutive integers. All other
coordinates are identical, because the two candidate locations differ
by h_k. The ratio is at most L_k. By independence of the n observations,

    posterior odds(high / decoy) <= B_k L_k^n
                                 = L_k^(n-k+1/2).

Since posterior probability of the high atom is at most these odds,
for k>n it is at most L_k^(-1/2). Uniformly over y,

    0 <= m_n(y)-b_k <= 2 + w_k L_k^(-1/2) <= 3       (k>n).

For the finitely many k<=n the posterior mean lies in
[b_k,b_k+w_k], a bounded set for that fixed n. On singleton
cosets the mean equals the actual R. Thus both m_n(X) and
m_n(X_1+1,X_2,...,X_n) have finite exponential moments for
each n, even though no uniform bound in n is asserted. In particular
M_n(1) is finite for every n.

## 4. A large bias at each sample size, with one common model

At sample size n=k, consider the event E_k that the prior is the
baseline b_k of group k, the first noise equals the group element
2k (only the 1 coordinate is nonzero), and all other noises are
zero. Then

    P(E_k) = omega_k/(2+B_k) * P(Z=2k) P(Z=0)^(k-1)
           = omega_k/(2+B_k) * a_k P(Z=0)^k
           >= omega_k a_k c^k/3.

The manipulated observation vector is (b_k+2k+1,b_k,...,b_k).
Under the decoy all residual h_k coordinates equal +1; under
the high atom they all equal 0. Hence each likelihood ratio
high/decoy is exactly L_k, not merely bounded by it. The posterior
odds high/decoy are B_k L_k^k=L_k^(1/2)>=4.

Compare the high atom to the baseline. In each residual the ell_k
coordinate is -1 under the high atom, 0 under the baseline, giving
factor q_{ell,k}. In the 1 coordinate the first residual is 2k
under the high atom and 2k+1 under the baseline, giving a_k/epsilon_k.
Every subsequent residual is -1 vs 0, whose masses are equal.
All remaining coordinate likelihoods cancel. Thus the odds
high/baseline are

    B_k q_{ell,k}^k a_k/epsilon_k >= 4.

The posterior probability of the high atom is consequently at least
1/(1+1/4+1/4)=2/3>1/2, and the manipulated mean exceeds
b_k+w_k/2 on E_k.

Define b(R)=b_k in each main group, s_j in a singleton.
It is integrable. For all observations and after the shift,
m_n-b(R)>=0, including singleton cosets where equality holds. The
tower property gives E m_n(X)=E R. Hence

    M_k(1) = E[m_k(X_1+1,...,X_k)-b(R)] - E[R-b(R)]
           >= P(E_k) w_k/2 - C
           >= omega_k a_k c^k w_k/6 - C
           >= A_k-C,

where C=E[R-b(R)] is finite and nonnegative. This works
simultaneously for all k, proving the claimed arbitrary growth.

For completeness, ordinary posterior consistency is not lost.
The martingale m_n(X)=E[R|X_1,...,X_n] converges almost surely to R,
because the sample mean converges to R by the strong law and
R is measurable with respect to the infinite observation sigma field.
For the shifted sequence, the law on the full latent space is obtained
by replacing only Z_1 by Z_1+1. The shifted and original laws are
mutually absolutely continuous: the first noise distribution and
its shift have the same countable atoms D, all positive, and the
other independent coordinates retain their laws. Thus the same
almost-sure convergence holds after the fixed shift. The failure is
exactly absence of uniform integrability, not absence of posterior
consistency.

## 5. A useful positive bound under a shift likelihood-ratio assumption

**Theorem 2.** In any model as in the source with E R^2<infinity,
E Z^2=sigma^2<infinity, suppose the law of Z+Delta is absolutely
continuous with respect to the law P of Z and its density ratio
w_Delta belongs to L^2(P). Then

    |M_n(Delta)| <= (sigma/n) ||w_Delta-1||_{L^2(P)}.

This is an O(1/n) bound for each such shift, and the constant is
the square root of the chi-squared divergence times sigma.
Also the expected absolute manipulated posterior error is bounded
by sigma ||w_Delta||_2/sqrt(n).

Proof. Write e_n=m_n(X)-R. The posterior mean minimizes mean
squared error, so comparison with the sample mean yields
||e_n||_2 <= sigma/sqrt(n), and E e_n=0. Change the measure of
Z_1 from P to its shifted law; because R and all other noises are
independent, this changes the joint law by w_Delta(Z_1). Hence

    M_n(Delta)=E[(w_Delta(Z_1)-1)e_n]
              =E[e_n * n^(-1) sum_i(w_Delta(Z_i)-1)].

The second equality uses exchangeability of the noise variables and
symmetry of the posterior mean (a symmetric version is available by
averaging over permutations; null-set choices do not matter under the
absolutely continuous shifted law). The L^2 norm of the average in
the last expression is ||w_Delta-1||_2/sqrt(n) by independence
and E w_Delta=1. Cauchy--Schwarz gives the bound. Applying it
instead to E[w_Delta(Z_1)|e_n|] without symmetrization gives the
absolute-error estimate.

If Delta -> w_Delta is differentiable as an L^2(P)-valued map
on an interval, the same argument gives

    |M_n'(Delta)| <= (sigma/n) ||w_Delta'||_2,

since the derivative has mean zero. In particular, whenever the
shift family is L^2 differentiable at zero with score -f'/f
for a positive density f, the bound is sigma sqrt(I(f))/n,
where I(f)=int (f'/f)^2 f is the location Fisher information.
The L^2 differentiability hypothesis is explicit; finiteness of
Fisher information alone is not being asserted sufficient for it.

The rate 1/n is sharp in general: with centered Gaussian R of
variance tau^2>0 and independent centered Gaussian Z of variance
sigma^2>0, the posterior mean equals
tau^2 sum_i X_i/(sigma^2+n tau^2), so
M_n(Delta)=tau^2 Delta/(sigma^2+n tau^2)~Delta/n for Delta !=0.

Theorem 2 answers the request for useful bounds under a concrete
additional regularity condition; it does not rescue the unrestricted
conjecture. Theorem 1's ratio at the 2k+1 noise atom is so large
that no such L^2 assumption is forced by finite exponential moments.
