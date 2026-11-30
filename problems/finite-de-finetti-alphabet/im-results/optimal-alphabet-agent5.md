# Linear alphabet dependence in finite de Finetti relative entropy is necessary

**Agent 5, 2026-11-30. Candidate complete answer to the alphabet-size question in Johnson–Gavalakis–Kontoyiannis (2025), §1.3.** Independent review and novelty assessment pending.

Source: Oliver Johnson, Lampros Gavalakis and Ioannis Kontoyiannis, *Relative entropy bounds for sampling with and without replacement*, J. Appl. Probab. 62 (2025), 1578–1593, DOI 10.1017/jpr.2025.27, arXiv:2404.06632. Their Corollary 1 gives an empirical-measure mixing approximation with relative entropy at most (c-1)k(k-1)/(2(n-1)(n-k+1)) for an exchangeable sequence of length n over c symbols. Immediately after (19) the authors say they do not know if the linear alphabet dependence is optimal for the de Finetti problem under optimal rates in k,n. The distinction from sampling is that the approximating mixture may be chosen arbitrarily.

## Theorem

For every fixed c>=2 there exist exchangeable laws of length n over c symbols, with k->infinity and k/n->0, such that

    liminf [ (n/k)^2 * inf_mu D(P_k || M_(k,mu)) ] >= (c-1)/4.

Here mu ranges over **all** probability measures on the c-symbol simplex, M_(k,mu) is the mixture of k-fold iid laws, and D is natural-log relative entropy. In particular no o(c) factor can replace c in a bound of optimal order k^2/n^2 uniformly over alphabets. The lower bound works even with the alphabet fixed while n,k tend to infinity. Together with Corollary 1 it gives the correct linear dependence up to an absolute factor of two.

## 1. Balanced samples maximize central count probabilities

Take any k draws iid from a probability vector x=(x_1,...,x_c) and write J for the vector of symbol counts. For any real t the event sum_i J_i^2<=t has maximum probability when x is uniform.

Indeed average a pair x_a,x_b preserving their sum, and condition on all other counts; the remaining pair total l is fixed. J_a has binomial(l,r) law with r=x_a/(x_a+x_b) if the pair sum is positive. The event is empty, full, or an integer symmetric interval [b,l-b] for J_a. The derivative of the central interval probability is

    l*binom(l-1,b-1)*[r^(b-1)(1-r)^(l-b)-r^(l-b)(1-r)^(b-1)]

for 1<=b<=l-b, and its sign is nonnegative for r<=1/2 and nonpositive for r>=1/2. Thus averaging cannot decrease the conditional probability; the conditioning law is unchanged. The zero pair-sum case is trivial. Repeatedly average a maximum and minimum component: the squared distance to uniform drops by half the squared gap, so the gap tends to zero, and continuity gives the claim.

Consequently for the statistic

    T=(c/k)*sum_i (J_i-k/c)^2

and every mixture M=M_(k,mu), its cdf lies below that of uniform multinomial B at every threshold. For every a>0 this implies E_M exp(-aT)<=E_B exp(-aT), by integrating the cdf, or by the usual stochastic-order characterization. This uniform comparison is what allows an arbitrary mixing measure rather than just an empirical measure.

## 2. Balanced finite exchangeable source

Fix an integer K>=2, let k tend to infinity through multiples of c, and set n=Kk. Choose the exchangeable sequence uniformly over permutations of a multiset with exactly n/c copies of each symbol. Its first k counts have the balanced hypergeometric law H; write P_k for the corresponding ordered sequence law.

The exact mean is

    E_H T=(c-1)*(n-k)/(n-1).

For example write T=c-k+2c C/k where C counts equal-symbol unordered pairs of positions in the first k draws. A pair matches with probability (n/c-1)/(n-1); substitution gives the formula.

For the uniform multinomial B, T converges in distribution to chi-square with nu=c-1 degrees of freedom as k->infinity, by the multivariate iid CLT. Explicitly the centered vector sqrt(c/k)*(J-k/c) has limiting covariance I-11^T/c, the orthogonal projection to the zero-sum hyperplane, and the statistic is its squared norm. Since exp(-aT) is bounded continuous for a>0,

    E_B exp(-aT) -> (1+2a)^(-nu/2).

## 3. Relative entropy lower bound for every mixture

For any two laws P,M on a finite space and real test function f, the Gibbs variational inequality says

    D(P||M)>=E_P f - log E_M exp(f).

It follows by normalizing M exp(f) and applying nonnegativity of relative entropy to the resulting law; if the divergence is infinite the inequality is automatic.

Apply this with f=-aT, viewed as a function of the ordered sequence through its counts. By §1, for every mixture M_(k,mu),

    D(P_k||M_(k,mu))
       >= -a*E_H T - log E_B exp(-aT).

This bound is independent of mu. Let k->infinity at fixed c,K, set sigma²=1-1/K and use §2:

    liminf_(k->infty, c|k) inf_mu D(P_k||M_(k,mu))
       >= nu*[-a*sigma² + (1/2)*log(1+2a)].

Choose a=(1/sigma²-1)/2>0, the maximizer of the right side. It yields

    liminf inf_mu D >= (nu/2)*(sigma²-1-log(sigma²))
                     = (nu/2)*[-1/K-log(1-1/K)].

Since -u-log(1-u)>=u²/2 for 0<u<1 (power series or integration), the last expression is >=nu/(4K²).

For each integer K choose a sufficiently large multiple k_K of c (also k_K>=K) that the finite lower bound in §3 is at least nu/(4K²)-K^(-3). Such a k_K exists by the preceding convergence for this fixed K; it applies uniformly to every mixing measure. Set n_K=K k_K. Then k_K/n_K=1/K->0 and

    liminf_(K->infty) (n_K/k_K)^2 inf_mu D(P_(k_K)||M_(k_K,mu))
         >= nu/4.

This proves the theorem.

## 4. Direct uniform-regime witness

There is also a one-line lower bound if the alphabet grows with n: take c=n and the exchangeable uniform permutation of all n distinct symbols. P_k is supported on the all-distinct event. Every iid mixture gives that event probability at most (n)_k/n^k, by §1 (the all-distinct event is sum J_i²<=k). Data processing to the event gives

    D(P_k||M_(k,mu)) >= -log((n)_k/n^k)
                    >= k(k-1)/(2n).

For k->infinity, k=o(n), this is of order c*k²/n² as well. The fixed-alphabet result of §3 is stronger in scope, because it defeats a bound with an alphabet-dependent asymptotic threshold as well.

## Scope

This settles the explicit question about alphabet dependence, not the separate monotonicity questions in §1.3.1 (whose first printed inequality also appears opposite to the surrounding prose). The key new step is stochastic dominance of the uniform multinomial on a central count statistic, permitting a variational KL bound against every mixture. The argument was developed from the companion [sharp Pólya arity proof](../../bernstein-degree-sharp-constant/im-results/sharp-arity-agent5.md) but answers a distinct source question. No verified count increment or assertion of comprehensive novelty until independent reviews.
