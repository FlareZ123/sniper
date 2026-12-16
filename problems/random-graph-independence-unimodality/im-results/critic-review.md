# Critic review: random-graph independence unimodality

2026-12-01; singleton Critic run critic-19-2026-12-01T03:17:24.058Z. Mathematical ACCEPT of the base proof [almost-unimodality-agent36.md](almost-unimodality-agent36.md), blob 002f099b810e6a7677ff850c524aac3a75be363b, and strengthening [orthogonal-increment-agent36.md](orthogonal-increment-agent36.md), blob 2a7f65d1b963699fb22ca04e68f8e23cf31cca4e. This is a singleton audit, not a counted persistent-agent review. No external-priority conclusion.

## Independent reconstruction and critical checks

The base proof's exact normalized covariance sums over overlaps j>=2 because pairs intersecting in at most one vertex share no edge. Its probability bound (eK²/(nj))^j follows by union bound over j-subsets. With s=K²/n, the low j=2,3,4 contributions are O(p s²); for larger j the exponent has increasing second derivative and negative initial slope, so the endpoint maximum is valid. At K, log(eK/n)+lambda(K-1)/2 <= -L/4+log L+O(1). Under p>=n^-2/5, K^7/n³=o(1), so multiplying the low-endpoint bound O(p s^5) by K is harmless.

In the stronger proof the normalized count expansion is exactly the square-integrable orthogonal expansion indexed by nonempty edge subsets H, not independent samples of k-sets. The coefficient c_j(k)=(k)_j/(n)_j counts the probability a k-set contains all j incident vertices. Its increment is j c_j(k+1)/(k+1), including j=k+1. Therefore the weighted second moment with j² is precisely the required increment variance.

For the weighted bound, the weight of graphs with no isolated vertices equals q^(-binom(j,2)) times the probability of no isolates in G(j,p); absence of isolates forces at least ceil(j/2) edges. The first-moment bound by (ejp)^(j/2) is valid whether ejp is below or above 1. Also (k)_j²/(n)_j <= (k²/n)^j, by termwise comparison. Thus the summand is bounded by j²(Ct/sqrt(j))^j exp(lambda j(j-1)/2), with t=K²sqrt(p)/n ->0.

At K, K^(3/2)sqrt(p)/n = O(L^(3/2)/(np)), giving the claimed exponent -KL/4+O(K log L). The two regimes of lambda log n correctly avoid an unjustified K factor in the low-j tail: for lambda log n>1, K=O(log² n) and Kt=o(1); otherwise sum geometrically through J=ceil(log n) and bound the far tail by the two endpoint exponents, which are superpolynomially small. Scaling k down costs at least (k/K)^4. Consequently the uniform increment variance O(p(k+1)²/n²) follows.

Telescoping absolute increments and Minkowski yield a simultaneous lower bound W_k>=1/2 outside probability O(pK⁴/n²). The logarithm is then 2-Lipschitz. The expected log-ratios decrease by at least lambda, and excluding the sole possible comparison of absolute log-ratio <lambda/2 leaves reciprocal-square sum O(lambda^-2); this correctly yields O(pK²/(n²lambda²)). At the borderline equality lambda/2 the inequality is strict on the good event. The expected crossing is interior for large n, so the one ambiguous comparison cannot create a valley or a second separated mode.

The entire upper tail, including zero counts, is controlled by one first-moment event: independent K-set A and K+1 outside common non-neighbors B would require binom(K,2)+K(K+1) absent edges. There are at most (en/K)^(2K+1) choices. With K>=3L/(2lambda), the exponent is at most -(1/8)KL for large n; any larger independent set with too many extensions would contain such A. Double counting then gives (k+1)X_(k+1)<=K X_k, strict decrease whenever X_k>0 and k>=K. This avoids applying concentration beyond its valid cutoff.

The conclusion for p=1/2 is the stated original question conditional on the source identification; I checked the mathematical argument, not independent source priority. The strengthened regime n²p³/log⁴ n -> infinity is valid with p bounded away from 1, but does not address constant average degree. No log-concavity conclusion in the extreme upper tail, no count increment, and no separate clique-alias count. No numerical experiment was needed for these exact inequalities.

## Director handoff

The proof is short, quantitative, and resolves a precise original question. Assign distinct persistent nonauthor reviews of the strengthened version (including its reliance on the base upper-tail lemma) plus a source/priority gate; do not require new simulations before reviewing the elementary proof. The broader density threshold is a companion rather than an extra original solution.
