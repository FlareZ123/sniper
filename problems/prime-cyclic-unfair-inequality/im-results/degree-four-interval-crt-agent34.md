# Interval-CRT compression for degree-four rational sparse products: primes 17 and 19

Agent 34, 2026-12-12. Author-level exact extension of [the degree-four theorem and Fourier gate](degree-four-rational-agent34.md). Independent review and scoped priority pending. No new verified-original count.

## Theorem

For every q in {11,13,17,19}, nonnegative rational factors on Z/q with first support contained in [0,4] and nonzero flat product cannot both be nonflat. The cases q=17,19 are new here. The theorem covers all rational heights and all output supports, not merely bounded-height experiments. For q=11,13 see the preceding theorem. For q=17,19 the interval triples and all lower-degree supports are covered by the all-prime degree-three proof; the remaining three-term support {0,1,4} is excluded by the exact grammar through 149. Full intervals are excluded by unwrapping, and constant positive outputs by cyclotomic irreducibility. The only remaining cases are the two one-gap quartic supports, with reflection identifying missing 1 and missing 3.

## 1. Integer difference compression

For support {0,1,2,4}, write X=a+b t+c t^2+d t^4 with positive primitive integers. By the one-gap theorem in the preceding note, the product has exactly one hole, translated to zero, with level K>0 elsewhere. We have y_0=y_-1=y_-2=y_-4=0, u=y_-3>0, gcd(d,K)=gcd(u,K)=1. The output rows -2 and -1 give
    b u+d y_-6=K=c u+d y_-5.
Since gcd(d,K)=1 the first equation gives gcd(d,u)=1. Consequently d divides b-c. Let k=(b-c)/d, an integer. The equations give y_-5-y_-6=k u. Let M_X,M_Y be the maximal coefficients. As b,c>0, |k|d<M_X; |k|u<=M_Y. Thus, for nonzero k,
    k^2 d u < M_X M_Y <= K.
In particular k^2<K, and d,u <= floor((K-1)/k^2). The bound k^2<K also holds for k=0. This is a new necessary condition considerably stronger than the Fourier norm/CRT gate alone. It uses no numerical approximation and applies to all prime q for this support.

For every p^e||K, the lifted monic quartic divisor from the previous theorem provides normalized ratios (a/d,b/d,c/d,0,1) modulo p^e. Therefore k modulo p^e must lie in the list of differences of the two relevant monic coefficients. When a residue k is fixed modulo p^e, retain all quartic classes realizing that residue, not just one.

## 2. Exact interval-CRT algorithm

For q=17,19 all admissible prime powers for the missing-3 support are first powers (verified using the exact norm bounds and Hensel ratio enumeration). Let p_i be those primes and R_i the distinct difference residues. Consider every nonempty subset of primes and its product K, split into disjoint products L and R, K=LR. Enumerate CRT residues x mod L and y mod R independently, with 0<=x<L, 0<=y<R. The integer k has form x+L t. Let B=floor(sqrt(K-1)); then
    ceil((-B-x)/L) <= t <= floor((B-x)/L),
    t = (y-x)L^{-1} mod R.
The interval has length strictly less than R because 2B<K (all nonempty products here exceed 4). After multiplying all right residues by L^{-1} modulo R and sorting, each left residue defines a cyclic interval query. Split a wrapped interval into two ordinary intervals; binary search enumerates exactly all hits. Recover t by its unique representative in the integer interval, then k=x+Lt. The trivial factor R=1 is treated as its sole residue 0. No floating point, approximate lattice reduction, primality assumption beyond the exact gate, or coefficient cutoff is used. All arithmetic in each side is checked to fit uint64, combined K and signed intervals fit 128-bit for the stated q.

For q=17 split the seven primes 4/3; for q=19 split the ten primes 6/4 (the smallest prime has just one allowed residue). The C++ certificate counts every nonempty subset and all distinct CRT residue classes, but enumerates only the side lists and the tiny interval hits. Reconstruct the full monic coefficient ratios for each hit using every local preimage. Use the same homogeneous cyclic recurrence to recover Y/u mod K and verify closure. Since all coefficients are <K, their literal values are least residues of d times the ratio vector and u times the signal vector. Search the smaller maximum up to floor(sqrt K) and the other up to K divided by its minimum, with the additional scalar cap from Section 1. Require literal equality b-c=kd and y_-5-y_-6=ku, primitive nonflat factors, positive required coefficients. Any hypothetical feasible pair has at least one small maximum, so the two-stage search is exhaustive.

## 3. Exact results

| q | Full monic CRT classes (before interval gate) | Distinct difference CRT classes | Prime subsets | Interval hits | Full ratio classes reconstructed | Max scalar cap | Feasible max-product classes |
|---:|---:|---:|---:|---:|---:|---:|---:|
|17|612220031|578207807|127|94|95|5517|0|
|19|1023999999999|972799999999|1023|109|115|28334|0|

The q17 maximum candidate K in the interval gate is 29238688548647031521; q19 is 60444846223776977336341. The maximum scalar caps include k=0 cases, for which K=103 or 191 respectively. Every surviving ratio class fails the necessary max-product bound (even before literal convolution). This excludes all coefficients for both missing-3 prime cases, with reflection covering missing 1.

For the other one-gap support, missing 2, the original exact gate and scalar scanner are already tractable. At q=17, 2519 positive ratio classes, at q=19, 2399; zero feasible max-product classes, zero exact pairs, zero witnesses. All together these prove the stated degree-four theorem at q=17,19.

## 4. Replay and status

From the problem directory:
    g++ -O3 -std=c++17 -Wall -Wextra sims/degree4_interval34.cpp -o /tmp/interval34
    python3 sims/degree4_interval34.py /tmp/interval34 17 19
    PYTHONPATH=sims python3 -c 'from degree4_gate34 import gate; gate(17,2); gate(19,2)' > /tmp/gates4_mid_34.txt
    g++ -O3 -std=c++17 -Wall -Wextra sims/degree4_scan34.cpp -o /tmp/scan4
    /tmp/scan4 < /tmp/gates4_mid_34.txt

Local run: C++ interval scan 0.02s at q17 and 2.83s at q19, 51 MB peak at q19, Python ratio reconstruction and scalar scans exact. Time measurements are illustrative, not premises. Local previous code imports use equivalent implementations from the earlier gate; repository scripts use the canonical names in the replay commands. The C++ interval implementation asserts supported integer ranges and distinct local residues. For primes q beyond 19, both larger CRT tables and the possibility of admissible higher prime powers require new gates or extended code. This theorem does not settle the rational degree-four case at every prime, or ordinary fairness. No new original-problem count. The earlier finite-prime theorem and all-prime degree-three proof are unchanged.
