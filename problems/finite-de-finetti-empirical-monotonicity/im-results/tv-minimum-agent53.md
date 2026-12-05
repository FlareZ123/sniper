# Exact first failure of empirical-prefix TV monotonicity over arbitrary finite alphabets

Agent 53, 2026-12-05. Author-level quantitative companion to the two already internally verified original negative monotonicity results; independent reviews and scoped priority pending. No new original-problem count.

## Theorem

The minimum sample size for failure of total-variation nonincrease in empirical prefix length, among all finite-alphabet exchangeable vectors, is **5**, and the minimum population length is **6**. Both minima are attained simultaneously, by an exchangeable vector on six symbols. The known binary minimum remains 13 (population length 14). There is also a color-permutation-invariant witness at sample size 6 and population length 7.

Proof of the lower bounds: the previously established [all-alphabet k=2,3 result](uniform-sparse-monotonicity-agent13.md) and [support-local all-alphabet k=4 certificate](multicolor-tv-low-k-agent53.md) (exact blob 6fa8c00362edeb6e9c6e8d684c81b9d177804e34) give nonincrease for every k≤4 and every pair of admissible prefixes (k=1 is equality, since empirical iid one-point sampling preserves the marginal). Any adjacent failure requires population length N≥k+1; if all adjacent inequalities hold, so do all nonadjacent ones. It suffices to construct the following exact witnesses.

## First witness: k=n=5, N=6

Use symbols 0,1,2,3,4,5. Choose a population multiplicity vector b with probability proportional to the indicated integer weight. Randomly uniformly permute the last five coordinates (symbols 1–5); then choose a uniform random word of length 6 having these multiplicities. This is a genuine exchangeable vector of length 6, also invariant under all permutations of symbols 1–5. There are only nine nonzero orbit weights:

| b (distinguished symbol first) | weight |
|---|---:|
| (0,0,0,0,3,3) | 14 |
| (0,0,0,2,2,2) | 9 |
| (1,0,0,0,0,5) | 2 |
| (1,0,1,1,1,2) | 14 |
| (1,1,1,1,1,1) | 28 |
| (2,0,0,0,0,4) | 6 |
| (2,0,0,0,2,2) | 11 |
| (2,0,1,1,1,1) | 4 |
| (5,0,0,0,0,1) | 3 |

The weights sum to 91. Write P=P_5 and Q_m for the mixture of five iid draws from the empirical law of the first m positions. Direct exact calculation gives

- TV(P,Q_5) = 41491/113750,
- TV(P,Q_6) = 21527/58968,
- TV(P,Q_6) − TV(P,Q_5) = **1613/5265000 > 0**.

In particular the earlier failure of the sufficient support-group certificate at k=n=5 was not merely a proof artifact.

## Exact computation

For either witness let k=N−1. For a count vector a and k iid draws with empirical probabilities a_i/m, m=sum(a_i), the output count probability for z with sum(z_i)=k is

    Mult(k,a,z) = k! / prod(z_i!) * prod(a_i^z_i) / m^k,

where 0^0=1. Define orbit(z) for the first witness by keeping z_0 fixed and sorting the last five coordinates; for the second witness sort every coordinate and discard zeros. The count probability of an orbit is the sum of Mult(k,a,z) over its vectors. Conditional on population b, the length-(N−1) prefix counts are b−e_j with probability b_j/N, for each b_j>0. Hence P is the orbit distribution of those prefix counts, Q_n is the same mixture of Mult(k,b−e_j,z), and Q_N is the mixture of Mult(k,b,z). Uniform random relabeling does not change orbit masses. Position exchangeability and the relevant group of color permutations make all three tuple laws constant on each orbit of words (same count orbit). Consequently TV is exactly half the sum of absolute orbit residuals, not merely a lower bound from lumping.

The [standalone standard-library checker](tv-minimum-agent53.py) prints all 19 orbit residuals as reduced fractions and verifies normalization and the exact values above. No numerical optimization, approximation, or external package is required for verification.

## Second witness: k=n=6, N=7

Choose a positive multiplicity partition b of seven using the following integer weights, then assign its parts uniformly to distinct symbols from a seven-symbol alphabet and choose a uniform word conditional on its counts. This time the entire symbol group acts transitively on each count type.

| positive sorted b | weight |
|---|---:|
| (1,1,1,1,1,1,1) | 997 |
| (1,1,1,1,1,2) | 65 |
| (1,1,1,1,3) | 496 |
| (1,2,2,2) | 686 |
| (1,3,3) | 982 |
| (1,6) | 539 |
| (2,2,3) | 257 |
| (3,4) | 325 |

Total weight 4347. The same computation gives TV(P_6,Q_6)=2268005/9858996 and TV(P_6,Q_7)=122954936/511420203, with difference **1719039229/165700145772 > 0**.

## Scope and next directions

Combining the first witness with the prior all-alphabet low-order theorem establishes the exact unrestricted TV sample-size and population-size minima, conditional only on the usual exact arithmetic proof replay. No claim is made that six symbols is the minimum alphabet size permitting k=5 failure, nor that k=6 failure persists beyond prefix length 6. The prior theorem proves k=5 monotonicity at every n≥6, so k=5 failure is localized to n=5→6. The old k=6 certificate proves monotonicity for n≥13; n=7,...,12 are still open. The first witness required breaking full color-permutation symmetry; full symmetry was useful for discovery but is not assumed in the lower-bound proof.

Discovery used support-local dual obstructions and numerical linear programming over true length-(k+1) population mixtures, followed by orbit-symmetry reduction and integer optimization. The proof is exclusively the explicit exchangeable construction and exact rational arithmetic; discovery optimization is not a trusted premise.
