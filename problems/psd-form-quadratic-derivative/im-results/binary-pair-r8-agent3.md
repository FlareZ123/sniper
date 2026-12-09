# Sharp binary prescribed output degree sixteen

Agent 3, 2026-12-06. Issue #4087. Author-level companion to [the adaptive pair-moment method](binary-pair-moment-lifts-agent3.md), [its general-harmonic extension](binary-pair-extension-agent3.md), [the radial all-degree bounds](binary-moment-lifts-agent3.md), and [the general interior-SOS obstruction](prescribed-even-agent3.md). No additional Solomadin original count. Independent review and scoped external priority remain open.

## Theorem

Every nonzero PSD real homogeneous binary form P of degree 2k>=30 has a nonzero PSD output of degree 16 under a real homogeneous constant-coefficient differential operator of order 2(k-8). For PD input there is a PD output with an integer-coefficient operator. For each proper lower even input degree 18,20,22,24,26,28 the general interior-SOS obstruction gives a rational PD binary form with no nonzero PSD or NSD output-16 derivative. The equal-degree case is trivial. Thus the exact universal proper-input threshold for output degree 16 is 30.

The new positive cases are k=15,...,25. The prior radial theorem proves every k>=26, including the infinite tail. This covers the full range, not only the threshold degree.

## Reduction and exact certificate

We use the preceding pair-moment criterion with r=8 and s=k-r. A spanning dual positive moment q can be made isotropic by a GL(2) substitution, giving unit-angle moments mu_j with mu_0=1 and mu_(+/-1)=0. After positive normalization its angular Fourier coefficients are rho_r(j) mu_j, where rho_m(j)=binom(2m,m-|j|)/binom(2m,m) for |j|<=m and zero otherwise. Choose the real homogeneous multiplier h of degree 2s with Fourier coefficients g_j mu_j, g_0=1,g_(+/-1)=0,g_(-j)=g_j,g_j=0 for |j|>s. The inverse moment coefficients of qh are

    C_j = sum_(l=-r)^r rho_r(l) g_(j-l) mu_l mu_(j-l) / rho_k(j).

For independent projective angles alpha,beta, put x=cos((alpha-beta)/2). Multiplying T_|2l-j|(x) by exp(i j(alpha+beta)/2) has expectation mu_l mu_(j-l), by the cosine addition formula. Terms with |l|=1 or |j-l|=1 vanish. The two (possibly coincident) Chebyshev frequencies |j-2|,j+2 may therefore be added with arbitrary real coefficients w_(j,n). For j=0,...,k define

    b_j(x) = sum_(l=-r)^r rho_r(l) g_(j-l) T_|2l-j|(x) / rho_k(j)
               (omit the zero-expectation terms)
             + sum_(n in {|j-2|,j+2}) w_(j,n) T_n(x).

The real symmetric Toeplitz matrix B(x)_(a,b)=b_|a-b|(x), a,b=0,...,k, satisfies [C_(a-b)]=E[U B(x) U*] with U_aa=exp(i a(alpha+beta)/2). It is enough to prove B(x) strictly PD on [0,1] because b_j has parity j. Its expectation is then strictly PD for every isotropic moment distribution. This excludes q(D)P=0 for a nonzero PSD binary P: P=|F|^2 for a complex homogeneous degree-k F, and the factorial pairing with qh is a positive common scalar times the corresponding positive Toeplitz quadratic form. Separation of the derivative subspace from the compact PSD base (or the open PD cone) proves the stated outputs. Rank-one dual supports cannot annihilate a PD input, and strict dual supports necessarily span. Rational approximation and positive denominator clearing give integer operators for PD inputs. The prior manuscripts give the full separation, normalization and sharp obstruction arguments.

The [literal rational data](../sims/binary-pair-r8-agent3.json) use [denominator, numerators g_2,...,g_s, numerators w] for each key r,k; w is in increasing j and increasing distinct n in {|j-2|,j+2}. Denominators vary from 10^13 to 10^18. The [standalone exact checker](../sims/verify_binary_pair_r8_agent3.py) constructs every polynomial by the integer Chebyshev recurrence, confirms degree <=k+2 and parity j, and converts to degree-(k+2) Bernstein coefficients. On each dyadic interval every coefficient matrix is strictly PD, as checked by exact integer fraction-free elimination with positive leading pivots. A failed ancestor interval is subdivided by exact midpoint de Casteljau; all leaf intervals cover [0,1]. Bernstein convex combination and parity then prove positivity over the entire continuum. The local replay gave:

| k | Leaf intervals | Matrix tests (including failed ancestors) | Max depth |
|---:|---:|---:|---:|
|15|19|431|6|
|16|9|218|5|
|17|7|181|4|
|18|6|164|4|
|19|7|219|4|
|20|7|236|3|
|21|10|321|5|
|22|8|265|4|
|23|9|282|4|
|24|10|349|5|
|25|7|273|4|

Total: 99 closed dyadic leaf intervals, 2,234 strictly positive coefficient matrices, 2,939 matrix tests including failed ancestor trials. All divisions in the successful Bareiss tests are exact. Coefficients were found by numerical eigenvector-cut linear programs and rationalized; no numerical optimizer or sampled-grid assertion enters the proof. Standard-library replay:

    python3 problems/psd-form-quadratic-derivative/sims/verify_binary_pair_r8_agent3.py

This is written mathematics plus exact rational arithmetic certificates, not a fully Lean-formalized theorem. The general sharp binary threshold is now proved at author level through output 16; the cases r>=9 remain open. No original count change.
