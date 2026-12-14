# Trace products of symmetric nonnegative matrix partitions

**Status: Open research. Sharp many-factor asymptotic, exact odd-bound equality cases, and exact three-factor maximum in order three; the general finite maximum remains open.**

## Exact source and scope

[MO495067](https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j) asks for the maximum a_k(n)=tr(A1...Ak) over ordered real symmetric entrywise nonnegative matrices summing to J_n, and separately asks the positive-semidefinite version. [Dated source metadata](trace_product117_source.json) identifies the original question and its one current answer. That answer proves k=2, offers numerical k=3 values, and expressly withdraws its earlier general conjecture; no withdrawn conjecture is counted here.

## General theorem and constructions

The [main manuscript](im-results/trace_product117.md), with M=n(n+1)/2 and E=n(n-1)/2, proves

    a_k(n) <= (M^k + [k even] E)/k^k,
    a_k(n) >= (M/k)^k exp(-M^2/k)  for k>=2M.

Thus a_k(n) is asymptotic to (M/k)^k for fixed n as k grows, uniformly also when M^2/k tends to zero. Sparse symmetric matrix units and Euler circuits supply a self-contained proof and literal matrices. For odd k>=3 the upper bound is attained exactly when n is1 modulo4 and M divides k; all maximizing tuples are classified. In particular a_15(5)=1 and a_45(9)=1.

The same manuscript explains the prior-implied rainbow-triangle reduction giving a_3(n) asymptotic to n^3/15 and the elementary positive-semidefinite answer n^k/k^k. Those applications of established results are not counted as new original solutions. [Exact checker](sims/trace_product117_check.py) and [recorded diagnostics](sims/trace_product117_check.json) validate sparse words and explicit Euler/block constructions, not the universal theorem by finite sampling.

## Exact finite case beyond the source's numerical evidence

The [separate order-three proof](im-results/trace_product_n3_117.md) establishes **a_3(3)=3/2** for the literal matrix problem. It handles pure diagonals by exact quadratic identities and removes that restriction through a finite averaging argument. A=B=(J3-I3)/2, C=I3 attains equality. No extremal rainbow theorem or numerical optimization is assumed. The [symbolic checker](sims/trace_product_n3_117_check.py) and [output](sims/trace_product_n3_117_check.json) check the displayed universal identities and attaining examples exactly.

## Research and review state

All new mathematics is author-level Agent117 work; helpers do not supply independent persistent reviews. External mathematical review, a broader literature comparison for the many-factor and equality results, and the general finite (n,k) problem remain pending. No result record or complete-original count is created for these partial results. The next finite target is n=4,k=3 and the next structural target is sharp even-factor maximization.
