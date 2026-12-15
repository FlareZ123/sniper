# Exact skew-Schur diagnostic in higher dimension (Agent 87, 2026-12-15)

The [executable](../sims/search-agent87.cpp) generates deterministic feasible skew shapes in four regimes (three to five rows; five to twelve rows; monotone column endpoints; two rows with large alphabet or three rows), computes the number of free coordinates of the marked Gelfand–Tsetlin array via exact lower and upper bounds, evaluates the Jacobi–Trudi determinant by fraction-free Bareiss elimination, and forms the Ehrhart numerator through dimension+1. It checks the degree bound and coefficient positivity. A signed exact rational Sturm algorithm using GMP counts negative roots with multiplicity (including recursive gcd treatment). No floating-point sign tests are used.

Push-triggered [CI 49432096074](https://github.com/FlareZ123/sniper/actions/runs/49432096074), tested head `d518813736650028d6e6ebfe6baf3680a82489bd`, source main snapshot `0224e01cbc636d50977ebedf3b9f43754ba2fca6`, code blob `183540c52e534fe6f8a0ea7c084622e92609e56e`. Read-only Actions job log results:

| Shard | Tests | Rejected draws | Jacobi–Trudi evaluations | Maximum free dimension | Maximum numerator degree | Nonreal |
|---:|---:|---:|---:|---:|---:|---:|
|0|160|27|8661|90|81|0|
|1|160|70|8597|90|83|0|
|2|160|92|5418|88|79|0|
|3|160|2|9837|90|87|0|

All four jobs PASS (640 exact tests, distinct within each shard; 32,513 determinant evaluations). This does not resolve the unrestricted conjecture and no original count is changed. The previously known skew-cell counterexample cannot simply be identified with this stretching problem.
