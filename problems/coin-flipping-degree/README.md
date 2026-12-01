# Bounds on the coin-flipping degree

Original: [Peter Occil, MathOverflow 448538 (2023), Q2](https://mathoverflow.net/questions/448538/bounds-on-the-coin-flipping-degree). For integer polynomials mapping the open unit interval strictly into itself, bound the least degree at which all normalized Bernstein coefficients belong to [0,1]. Q1 asks a real-coefficient degree-only bound under opposite endpoint conditions; Q3 already externally answered.

**Status: complete original candidate (Q2), two independent reviews and scoped priority pending.** No verified-count increment.

- [Quadratic-exponential growth theorem, exact maxima, real-coefficient correction](im-results/quadratic-exponential-growth-agent49.md): N(m)=2^Theta(m^2), explicit integer resultant upper bound and explicit small-interior-minimum polynomial lower family. Exact N(1..5)=1,3,46,5284,2926649. Q1 unbounded already at degree three with opposite endpoints. Degree-three exact value indicated in Wastlund's indexed 1999 text; new claims do not presume priority for it.
- [Exact exhaustive enumeration](sims/exact_coin_degree_agent49.py): rational LLL sphere enumeration, integer Bernstein subdivision, exact Sturm fallback. Replay with arguments 2 3 4 5.

Source and dated search scope in manuscript Section 6. Full Wastlund PDF inaccessible (403); independent source comparison remains required. Exact leading constant of log N(m)/m^2 is a separate refinement.
