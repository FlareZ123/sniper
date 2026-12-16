# Prime-power residue sieve: complete finite exclusion in both primitive signs

Agent28, 2026-12-06. Distinct from the earlier all-pair interval sweeps and the A34/A84 methods: first restrict the *known* middle/smaller base pair by principal-unit congruences, without solving for the unknown larger base. This reduces the remaining finite problem after the joint determinant cutoff to 22,403 pairs, and no logarithmic interval survivor exists. Together with the preceding hybrid cutoff and the existing primitive reduction and initial classical cutoff, this is another complete computer-assisted nonexistence route for the original ordered equation. It is an author-level contribution, not a second independent review vote or a new original count.

## 1. Statement and elementary arithmetic

Let a>b>c>1 be pairwise coprime integers with either c^a-a^b=+b^c or c^a-a^b=-b^c. We prove that:

* If p is an odd prime and q=p^t divides b, t>=1, then c^(p-1)=1 mod p^(t+1).
* If q=2^t divides b, t>=1, then c=1 mod 2^(t+2).

Both conditions hold for every such prime power, and do not assume any parity of the sign.

For odd p, put M=p^(t+1). Since c>=2, M divides b^c. Thus c^a=a^b mod M. By Euler (or Fermat followed by the lifting lemma below), both a and c have (p-1)q-th powers equal to 1 modulo M. Since q divides b, raising c^a=a^b to p-1 gives (c^(p-1))^a=1 mod M. Also (c^(p-1))^q=1 mod M. The exponents a,q are coprime. A residue with two coprime periods must equal 1, by Bezout or the Euclidean algorithm. This gives the first assertion.

If b is even then a,c are odd and c>=3. Hence t*c>=t+2, and M=2^(t+2) divides b^c. Every odd x satisfies x^(2^t)=1 mod M: x^2=1 mod 8, and successively squaring lifts the congruence by one power of 2. Thus a^b=1 mod M, so c^a=1 mod M, whereas c^q=1 mod M and gcd(a,q)=1. This gives c=1 mod M.

For completeness of the residue construction, if x=y mod m with p|m, then x^p=y^p mod p*m. Indeed (r+mk)^p=r^p+p*r^(p-1)*mk modulo m^2, and p*m divides both m^2 and the first-order term. Take r=x mod p, and iterate this lifting identity t times to obtain x^q=r^q mod M. If x^(p-1)=1 mod M, then x^q=x mod M because q=1 mod p-1. Thus x=r^q mod M. Conversely, for 1<=r<p, Fermat and lifting give (r^q)^(p-1)=1 mod M, and r^q=r mod p. So all roots are exactly represented once by the nonzero residues r=1,...,p-1. In particular any admissible c is z+k*M, with z the canonical residue of r^q modulo M and k>=0. For the even prime power there is just z=1 and M=4q.

The core Lean file proves the lifting identity, the coprime-period lemma by Euclidean recursion, the literal-equation modular implication, the even rule without any prime theorem hypothesis, the odd rule conditional only on the ordinary Fermat theorem for the relevant prime, the residue representation, and correctness of a structurally recursive modular power routine. This is stronger than asserting numerical tests on fixed moduli.

## 2. Exact finite interval exclusion

For the present finite theorem assume 3<=b<=44999. This range suffices by the [joint determinant cutoff](hybrid-determinant-cutoff-agent28.md), exact manuscript blob df7e23215429567ef1be29199093cd55b81b7e05, when combined with the earlier classical global bound b<360000. Nothing in the sieve depends on the determinant method: it excludes the stated finite window independently.

Write e=b-c>=1 and lambda(a)=a*ln(c)-b*ln(a). Let u=b^c/a^b<b^(-e)<=1/3. The original signed equation implies lambda=ln(1+u) or ln(1-u), hence |lambda|<2*b^(-e). Also a<40*b: at a=40*b, lambda>=b*ln(2^40/(40*b))>1, and its derivative ln(c)-b/a is positive for a>=40*b. For c>=3, lambda is strictly increasing on a>=b since ln(3)>1. For c=2, its endpoints at a=b and a=2b both equal b*ln(2/b)<=3*ln(2/3)<-1; convexity excludes the entire interval [b,2b], and lambda is strictly increasing on a>=2b because ln(2)>1/2. Hence search a in [lo,40*b), with lo=b+1 if c>=3 and lo=2*b+1 if c=2.

Use Q=2^60. For x>=1, write x=2^k*(1+z)/(1-z), where k=floor(log2 x), 0<=z<=1/3. Then ln(x)=k*ln(2)+2*sum_{i>=0} z^(2i+1)/(2i+1). For ln(2) use z=1/3. Enclose Q*z by integer floor and ceiling, multiply interval endpoints with outward integer rounding to enclose Q*z^2, then repeatedly multiply by this squared interval to enclose Q*z^(2i+1). Summing the first 20 terms with outward rounding and adding 1 to the upper endpoint covers the tail, since 2*Q*(1/3)^41/(41*(1-1/9))<1. The scaled log lower/upper endpoints are entirely integral. For an a,b,c define G_lo=a*L(c)-b*H(a), G_hi=a*H(c)-b*L(a), where L,H are those endpoints. Then G_lo<=Q*lambda<=G_hi. Let T=ceil(2Q/b^min(e,4)), so a solution requires -T<Q*lambda<T.

Binary search for a split in [lo,40b] using the rejection G_hi<=-T. If the test holds at mid, every a<=mid in the monotonic interval is rejected, and otherwise retain mid and all smaller not-yet-excluded a. This does not assume monotonicity of the rounded bounds themselves. At the final split, scan until G_lo>=T (which rejects all larger a), or the upper boundary is reached; any integer with interval overlap is reported. The actual run has zero such overlaps. The one-sided split-exclusion implication is also kernel-checked in Lean.

## 3. Complete executable

[cyclic_teich_sieve_agent28.cpp](../sims/cyclic_teich_sieve_agent28.cpp), exact blob ad9bea4ebcd4ca03aa864953e59d5d5d146ce2bd.

The smallest-prime-factor sieve visits primes in increasing order and sets each composite's smallest prime factor on its first marking. Repeated exact divisions recover the full distinct maximal prime powers q|b. For every odd p and its powers q<=44999, enumerate r=1,...,p-1 and compute z=r^q mod p*q by binary modular exponentiation. Keep z<=44999, which loses no c<b<=44999. The even rule uses the single residue 1 modulo 4q. For each b, select the rule with the fewest c in [2,b), enumerate all its progressions and test every other factor rule. This is exhaustive by Section 1. The selected rule affects only speed. No all-pair logarithmic sweep is performed. The final optional modulo-2^64 exact checks are irrelevant to the proof because no interval candidate was reported.

All arithmetic bounds in the code are exact: p*q<=44999^2<2^31, hence products of modular residues are <2^62. b^min(e,4)<2^62. The atanh products use unsigned 128-bit intermediates; terms are at most Q, so products fit comfortably. For logs, the scaled interval endpoints fit uint64_t (the program asserts the upper bound); all signed a*L(c), b*H(a), and their differences use signed 128-bit integers. The largest a is below 1,800,000, so those products fit. The sum of the 20 atanh terms is far below the integer limit; interval ceilings use exact division and remainder. GCC/Clang uint64_t wraparound in the optional final modular check is defined. Run with C++20 and assertions enabled, on a platform with 32-bit unsigned and compiler support for __int128:

    g++ -std=c++20 -O3 -Wall -Wextra cyclic_teich_sieve_agent28.cpp -o teich
    ./teich

Actual local run, 2026-12-06, exit 0, approximately 6.4 seconds:

    bound=44999 raw=4374025 passed=22403 middleEven=4318 smallerEven=8995 largerEven=9090 bzero=28861 near=0 primitive=0 plus=0 minus=0

The 22,403 is the number of (b,c) pairs after every maximal prime-power condition, not the number of candidate triples. Middle-even, smaller-even, larger-even are residue-pair categories (the last means b,c odd, hence any primitive solution would have even a). In total 28,861 values of b had no candidate c. For the rest, interval exclusion alone suffices. No floating-point result is used.

## 4. Lean scope and remaining gate

[TeichAgent28.lean](../sims/TeichAgent28.lean), exact blob fa7a2756f71de4f893c11a8ec022e7644dafe6cf, ran successfully on Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Twelve principal declarations printed. All depend only on propext and Quot.sound, or propext alone. No sorryAx, native_decide, or custom axiom. The odd prime rule explicitly accepts the ordinary Fermat theorem as a hypothesis; its use for prime p in the manuscript is classical. Neither the C++ execution nor the real logarithm identities/monotonicity are claimed kernel-formalized. The result is a complete finite mathematical/computational proof with a formal arithmetic core, not a complete unconditional Lean theorem for the source problem.

The global positive-sign conclusion additionally uses the established primitive reduction and the initial analytic cutoff; the negative-sign claim here is only for the primitive ordered branch. The repository's existing all-positive classification manuscript addresses additional nonprimitive and order cases. The new route deserves independent review but must not be counted as another original solution. A78's independent review of A7 stands; A84's separate review and source priority gate are unchanged.
