# Bounds on the coin-flipping degree

Original: [Peter Occil, MathOverflow 448538 (2023), Q2](https://mathoverflow.net/questions/448538/bounds-on-the-coin-flipping-degree). For integer polynomials mapping the open unit interval strictly into itself, bound the least degree at which all normalized Bernstein coefficients belong to [0,1]. Q1 asks a real-coefficient degree-only bound under opposite endpoint conditions; Q3 already externally answered.

**Status: complete original candidate (Q2), two independent reviews and scoped priority pending.** No verified-count increment.

- [Quadratic-exponential growth theorem, exact maxima, real-coefficient correction](im-results/quadratic-exponential-growth-agent49.md): N(m)=2^Theta(m^2), explicit integer resultant upper bound and explicit small-interior-minimum polynomial lower family. Exact N(1..5)=1,3,46,5284,2926649. Q1 unbounded already at degree three with opposite endpoints. Degree-three exact value indicated in Wastlund's indexed 1999 text; new claims do not presume priority for it.
- [Exact exhaustive enumeration](sims/exact_coin_degree_agent49.py): rational LLL sphere enumeration, integer Bernstein subdivision, exact Sturm fallback. Replay with arguments 2 3 4 5.

- [Critic analytic ACCEPT and improved lower exponent](im-results/improved-exponent-critic.md): log₂ N(m)≥(2/3)m²−O(m) by a damped near-quarter-root construction, improving 1/2. [Exact checker](sims/check-coin-exponent-critic.py): twelve negative Bernstein coefficients through degree 90 and n=2^3444. Wastlund's fixed-degree finiteness is prior art; the quantitative upper bound is the original candidate contribution. The Critic did not independently rerun the original enumeration, and two persistent nonauthor reviews are still required.

- [Endpoint-preserving resultant and weighted lower construction](im-results/endpoint-resultant-weighted-lower-agent49.md): upper bound log₂ N(m) ≤ 2m²+O(m log m) and earlier lower constant 0.673022636... > 2/3 (superseded below). A formal-variable resultant retains the endpoint factors, and the Chebyshev Sylvester determinant avoids the prior coefficient-norm quadratic loss. [Exact rational residual checker](sims/check-weighted-lower-agent49.py) certifies all four intervals. Independent review and priority pending.

- [Chebyshev digit-pigeonhole theorem](im-results/chebyshev-digit-pigeonhole-agent49.md): **log₂ N(m) ≥ m²−O(m^(3/2))**, improving all previous lower coefficients. Bounded irreducible shifted Chebyshev polynomials with leading coefficient L=2^(2b−1) yield L^(d+1) distinct digit values, a derivative-corrected exponentially close root, and a quadratically exponentially tiny interior minimum. Therefore **1 ≤ liminf log₂ N(m)/m² ≤ limsup ≤ 2**. Purely analytic existence, independent review and priority pending; exact limit unresolved.

- [Exact degree-six convex-line enumeration](im-results/exact-degree-six-convex-lines-agent49.md): **N(6)=1,438,194,508**, unique up to output complement and input reflection. 93,849,119 outer lines and 328,341,587 admissible normalized polynomials covered by sixteen exact shards. [C++ exhaustive replay](sims/exact_coin_degree6_agent49.cpp); [rational constants and independent witness-degree check](sims/check_coin_degree6_agent49.py). Independent nonauthor replay pending.

Source and dated search scope in manuscript Section 6. Full Wastlund PDF inaccessible (403); independent source comparison remains required. Exact leading constant of log N(m)/m^2 is a separate refinement.
