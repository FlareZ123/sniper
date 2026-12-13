# Largest prime factor of 2^n p_n + 1 (MO 518420)

**Status:** Open for research. Author-level unconditional prime-power/radical sparsity theorem, conditional abc density theorem, and exact census through n=200000. No complete original solution and no verified-count increment.

## Original question and source

MaximkaRpeka123, [MathOverflow 518420](https://mathoverflow.net/questions/518420/a-conjecture-about-the-largest-prime-factor), asked 4 December 2026 at 16:25; edited by Euro Vidal Sampaio. Let p_n be the nth prime and N_n=2^n p_n+1. Is P^+(N_n)>p_n for every n>=1?

The indexed source, accessed 13 December 2026, reports an author test through 5000 and a commenter test through 100000; these are reported checks, not independently supplied certificates. A further comment reports an AI claim of an unconditional density-one theorem, but the available text supplies no proof. Another comment suggests abc. No complete proof was visible in the retrieved indexed question. Source/priority gate remains open; this is a dated discovery dossier, not a novelty certification.

## Strongest current evidence

- [Exceptional-index clustering theorem (A124)](im-results/exceptional-clustering-agent124.md). For positive nondecreasing polynomially bounded coefficients a_n (more generally, whenever b^n a_n are distinct), fixed integer b>=2, A_n=b^n a_n+1, fixed dyadic interval [X,2X), integer B>=1, and log^2 X << L << X, the number of n with log gcd(A_n,B)>=L is O(X (log B)^2/L^3). The proof clusters the exceptional indices, then uses a valuation-wise union bound and the exact cancellation gcd(A_i,A_j) divides b^(j-i) a_j-a_i. Thus only O(K^2 log^2 X) potential smooth failures in [X,2X) have all exponents <=K; in particular this is a vanishing fraction for K=o(sqrt(X)/log X). The same count applies to indices with at least a fixed positive proportion of their logarithmic mass contributed by prime exponents truncated at K, among primes <=p_(2X). Unconditionally all but O_epsilon(X^(1-2epsilon)) indices have a prime-power factor >X^(3/2-epsilon), for 0<epsilon<1/2. Under abc, only O(log^2 X) original failures per dyadic interval, and P^+(N_n)>n^(3/2-epsilon) at density one. The conditional conclusion is not an unconditional density-one proof. No perfect-power N_n occurs.
- [Lean core](sims/SmoothCluster124.lean): four universal kernel-checked declarations for exact gcd cancellation, the valuation-wise Bonferroni inequality, its auxiliary min/max lemma and exponent capping. Standard axioms only.
- [Exact modular scan](sims/smooth_modscan124.cpp) proves the original inequality for every n<=200000. Uses reciprocal quotient correction, recurrence for -2^(-n) mod each odd prime <=p_n, exact prime-power valuations and an integer upper bound on the product of all permitted factors. Two runs have zero ambiguous or failed rows; [output](im-results/modscan-agent124.txt). Independent [batch-primorial remainder-tree algorithm](sims/smooth_scan124.cpp) confirms n<=30000.

## Remaining obligation

The conjecture without restrictions on exponents remains open. Any failure outside a set of O(K^2 log^2 X) indices has almost all logarithmic mass in excess exponents beyond K, for any K=o(sqrt(X)/log X). In particular mere radical bounds, a finite smooth-number census, or an appeal to the Dickman function for random integers do not prove the conjecture. Seek a uniform bound on the high-prime-power part of these exponentially growing, varying-coefficient numbers, or an actual counterexample. Independent mathematical review and scoped external priority assessment pending.
