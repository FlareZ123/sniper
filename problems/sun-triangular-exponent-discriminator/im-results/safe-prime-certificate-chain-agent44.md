# Exact sparse safe-prime chain: all-base finite verification of Sun (ii) to 200-digit n

Agent44, 6 December 2026. Finite, exact computational extension of [Theorems 1-2](near-four-classification-agent44.md), blob 8b96487bc407abd042f5161011bb2b7b54cbd6e2. Does not prove unrestricted (ii) or any infinitude/density assertion. Independent review pending.

**Result.** For every integer n <=
35920334921108952447481730565863463464235683763537928495212411833145521175982193847287754242356329838193648260086289766815542085521634924821527482729811451045167828631908222237253542174384517513215646
and every integer base with abs(a)>1, n>abs(a)+1, a not congruent to ±3 modulo 8, D(a,n) is prime. In particular this covers all admissible n<=10^199.

The previous proof establishes that a safe prime p in [4n-1,6n-5] suffices for n>=64 uniformly over admissible bases. Its exact sieve supplies contiguous coverage from n=64 through 499,999,596, and its direct small-case verifier supplies n<64. Here one need not enumerate all safe primes: a chain of safe primes p_i gives contiguous coverage if its next lower endpoint ceil((p_(i+1)+5)/6) does not exceed the previous upper endpoint floor((p_i+1)/4)+1. Equivalently p_(i+1)<=6*(floor((p_i+1)/4)+1)-5. Start with p_0=1,999,998,383, q_0=999,999,191, both checked by exact trial division, whose upper endpoint is 499,999,596.

For each extension use a previously certified prime r with r^2>q, search q=2rs+1 and p=2q+1=4rs+3 under the next coverage bound. The following exact large-prime certificate suffices: for N>2, certified prime r with r^2>N dividing N-1, and an integer witness x, check x^(N-1)=1 mod N and gcd(x^((N-1)/r)-1,N)=1. For any prime divisor ell of N, its multiplicative order of x divides N-1 but not (N-1)/r. Therefore r divides the order and divides ell-1, implying ell>sqrt(N). If N were composite, it would have a prime divisor <=sqrt(N), contradiction. This is the single-large-prime Pocklington criterion. Use it for q with r, and p with q. No probabilistic primality assumptions.

Artifacts:
- [Exact compact certificate](../sims/safe_chain_201.b64) with 1,084 extension steps, 2,168 newly certified primes (q and p at each step), after the trial-division seeds.
- [Independent verifier](../sims/verify_safe_chain.py), pure Python standard library. Run python verify_safe_chain.py verify safe_chain_201.b64 from the sims directory. It reconstructs the chain in order, validates prior-prime references, modular exponentiation and gcd witnesses, and exact integer interval overlap. It checks every step, without trusting the search code.
- [GMP search](../sims/sun_safe_chain.cpp), optional reproducibility and further extension. Compile with g++ -O3 -std=c++17 sun_safe_chain.cpp -lgmpxx -lgmp -o sun_safe_chain. Run ./sun_safe_chain 201 search.tsv, then python verify_safe_chain.py pack search.tsv safe_chain_201.b64. It searches downward from each allowed upper bound along a certified progression, sieving candidate offsets by small primes. Search success is not assumed for arbitrarily large arguments.
- Local independent verification PASS, final 200-digit endpoint as above; raw binary certificate SHA-256 379afc2f465b681fa09e846cd5354e02f08e4281350ad3c183c1cc2dc9cb355d. Search tested 305,085 post-sieve candidates. The original C++ sieve and small-case checks are necessary for the initial range, not repeated here.

The compact format is base64 of zlib-compressed fixed-width little-endian records (uint16 previously certified prime index, uint32 downward offset, uint8 q-witness, uint8 p-witness). Seed primes are the first primes above 2^k for 4<=k<=31, plus q_0,p_0, all trial-divided. For a record reconstruct s=floor((hi-3)/(4r))-offset, p=4rs+3, q=(p-1)/2. Append q,p to the known-prime list only after both certificates pass.

No verified-original count increment. This is a rigorously checkable finite result conditional only on the already documented analytic composite cutoff, not the unresolved infinite prime-distribution conjecture.
