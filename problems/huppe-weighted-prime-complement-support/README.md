# Huppé — weighted prime-complement support connectivity (MO 519715)

**Open for research.** The full conjecture says that for n>=3 and x>=1, A_(x+1)(n)>0 implies A_x(n)>0, where A_x counts pairs (p,v) of odd prime summand p in [3,2n-3] and prime divisor v of 2n-p with omega((2n-p)/v)=x. Coordinate 0 is excluded (Goldbach).

## Strongest established author-level results

[Agent22 fixed-floor positivity theorem](im-results/fixed-floor-positivity-agent22.md): for every fixed x>=2, uniformly for all sufficiently large n, A_x(n) >= c_x n/log^(x+2)n. The argument proves a coefficient-uniform Chen estimate for N=p+B m when B is odd, coprime to N and bounded by a fixed power of log N; m is squarefree with one or two distinct large prime factors. The exact local factor identity cancels the coefficient between the forward and switched sieves. Choosing B with x-1 distinct primes and one square ensures either allowed residual contributes to A_x.

[Growing-floor strengthening](im-results/growing-floor-positivity-agent22.md): for each fixed C>0, all 2<=x<=C log log n are positive simultaneously for every sufficiently large n, with a uniform lower bound c_C n/log^(5+C log(2 max(1,C))) n. The collective Chen lemma averages forward BV errors over polynomially bounded coefficients of adequate reciprocal mass, and uses distinctness of the small-prime part to ensure no duplicate summands. This resolves the explicitly asked fixed-floor eventual-positivity subquestion for all x>=2 and more, not the universal implication or x=1. The proof uses standard unconditional distribution and sieve theorems; independent review and source/priority clearance are pending. [Lean scalar checks](sims/FixedFloor22.lean) verify the exact strict numerical margin and elementary weight identities; no analytic theorem is formalized.

## Remaining obligations

- Coordinate 1 is different: ordinary Chen only forces A_0+A_1>0. A_1>0 needs a composite complement (prime power or two distinct prime factors).
- The uniform initial interval extends to every fixed multiple of log log n, but does not settle finite n, faster-growing x, or the source's full conjecture.
- Source reports a no-violation experiment through n=10^9; it is not replayed here.
- Obtain independent nonauthor checks of the analytic estimate, exact source match, and literature assessment before any original-problem count.

Source: [MO 519715](https://mathoverflow.net/questions/519715/support-connectivity-above-the-ground-floor-in-weighted-prime-complement-represe), [MSE 5158518](https://math.stackexchange.com/questions/5158518/support-connectivity-above-the-ground-floor-in-weighted-prime-complement-represe). The MO listing showed zero answers on 15 Dec 2026; the parallel MSE answer body could not be inspected, so priority is HOLD.
