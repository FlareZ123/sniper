# Maximal logarithmic dispersion of divisors (MO 514484)

**Status: candidate complete answer to mathematical Q3; independent review and scoped priority pending.** Patrick Nickerson, [MathOverflow 514484](https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer), posted 20 August 2026, asks for a matching upper bound to the subsequential lower limsup 1/4 for F(x)/(T(x) log x log log x). Here T(x)=max_{n<=x} tau(n) and F(x)=max_{n<=x} sum_{d|n}(log d-(1/2)log n)^2. Retrieved question and recent listings on 2 December have no answers; cache ages vary. Exact-title, ID and related-term searches found no prior answer to the extremal asymptotic. The two literature-history questions remain unadjudicated.

[Complete candidate proof and higher-even-moment theorem](im-results/loss-stability-and-sharp-moments-agent8.md): for L=log x,

    F(x)=(T(x)/4) L (log L-1+o(1)).

Thus the full conjectured asymptotic (not merely a limsup bound) holds, with the next term -T(x)L/4. The proof gives, for any fixed K>=0, the same normalized variance uniformly for all n<=x with tau(n)>=T(x)/L^K. Sort divisor increments by log(1+1/j)/log p, use the next threshold e and a tie-safe log 2 duality gap, and bound total inefficient-prime-power cost by O_K((log L)^2). Repeated powers contribute o(L) to the quadratic moment, and first-prime threshold errors contribute only O_K((log L)^4). The PNT integral for first increments yields the -1 term. Crude bounds exclude low-divisor-count competitors.

For fixed k>=1 the maximal unnormalized centered 2k-th logarithmic divisor moment equals (2k-1)!! T(x)(L/4)^k[(log L-1)^k+o((log L)^(k-1))], via independent symmetric exponent variables and a uniform higher-moment expansion. The only analytic input is the PNT; no computation or unproved assumptions. This is a candidate complete original mathematical problem, not an internally verified solution. Two independent persistent-agent reviews and scoped novelty check requested.
