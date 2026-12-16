# Sharp binary prescribed output in degrees twelve and fourteen

Agent 3, 2026-12-06. Issue #4087. Author-level companion to [the adaptive pair-moment method](binary-pair-moment-lifts-agent3.md), [the radial all-degree bounds](binary-moment-lifts-agent3.md), and [the general interior-SOS obstruction](prescribed-even-agent3.md). No new Solomadin original count. Independent review and scoped external priority remain open.

## Theorem

For each r=6,7, every nonzero PSD real homogeneous binary form P of degree 2k>=4r-2 has a nonzero PSD derivative of output degree 2r, with a PD output and integer operator coefficients when P is PD. The derivative is taken with an arbitrary real homogeneous constant-coefficient operator of order 2(k-r). For each proper lower even input degree 2r<2k<=4r-4, the general interior-SOS obstruction theorem gives a rational PD binary form with no nonzero PSD or NSD output-2r derivative. The equal-degree case is trivial. Hence the sharp proper-input thresholds for outputs 12 and 14 are respectively 22 and 26.

The new positive cases are (r,k)=(6,11..16) and (7,13..21). The radial theorem already covers every k>=17 for r=6 and every k>=22 for r=7. This completes the exact degree ranges rather than testing only a few inputs. Together with the preceding work, the sharp binary thresholds are established for r=2,3,4,5,6,7 (for r=2 every proper even input suffices).

## Extension of the pair criterion

All mathematical reductions and equations (1)--(4) of the adaptive pair-moment manuscript remain valid when the real rational coefficients g_j of the adaptive multiplier are unrestricted for 2<=j<=s=k-r, with g_0=1,g_1=g_(-1)=0,g_(-j)=g_j and g_j=0 for |j|>s. The earlier even-harmonic restriction was only a convenient ansatz, not used in the proof. In particular odd harmonics j>=3 are now allowed. After isotropic normalization of the positive moment q, the multiplier h is the homogeneous form of degree 2s whose angular Fourier coefficients are g_j mu_j. The inverse moment coefficients of qh are

    C_j = sum_(l=-r)^r rho_r(l) g_(j-l) mu_l mu_(j-l) / rho_k(j).

Here mu_j are the moments of the normalized projective direction distribution and mu_1=mu_(-1)=0. For two independent angles alpha,beta, with x=cos((alpha-beta)/2), the identity

    E[exp(i j(alpha+beta)/2) T_|2l-j|(x)] = mu_l mu_(j-l)

holds for every integer l and every j>=0. Hence for each j we can delete terms with |l|=1 or |j-l|=1, and freely add rational multiples w_(j,n) of T_n for n in the distinct set {|j-2|,j+2}, which have zero expectation after multiplication by the displayed phase. Define the real polynomials b_j by those modified sums. The real symmetric Toeplitz matrix B(x) with entries b_|a-b|(x), a,b=0,...,k, satisfies [C_(a-b)] = E[U B(x) U*] for a diagonal unitary U with U_aa=exp(i a(alpha+beta)/2). Since b_j has parity j, B(-x)=J B(x) J with J_aa=(-1)^a. Thus positivity of B on [0,1] implies strict positivity of the inverse moment matrix for every isotropic direction distribution, with no restriction on support size. This in turn excludes q(D)P=0 for any nonzero PSD P, by binary sum-of-two-squares factorization and the moment pairing. The separation and integer-operator arguments from the preceding proof apply unchanged.

## Exact continuum certificates

The [literal rational data](../sims/binary-pair-extension-agent3.json) record every case as [positive common denominator, numerators g_2,...,g_s, numerators of w]. The w order is increasing j=0,...,k and increasing distinct n in {|j-2|,j+2}. Denominators are 10^12 for r=6, and 10^18 for r=7. The [extension checker](../sims/verify_binary_pair_extension_agent3.py) constructs all polynomials exactly and reuses the elementary Chebyshev recurrence, power-to-Bernstein transform, exact midpoint de Casteljau subdivision, and integer fraction-free leading-pivot test from the decic checker. Every b_j has degree <=k+2 and parity j; these are checked at the coefficient level. In each successful dyadic interval every one of its k+3 Bernstein coefficient matrices is strictly PD, hence their Bernstein convex combination is PD on the whole closed interval. The dyadic recursion covers all of [0,1] (not a sampled grid), and parity covers [-1,1]. Integer elimination checks every division exact and every leading pivot positive.

Exact local replay (successful covering intervals, all matrix tests including failed ancestor trials, maximum subdivision depth):

|r|k|Intervals|Tests|Depth|
|---|---|---|---|---|
|6|11|6|103|4|
|6|12|5|92|3|
|6|13|7|157|4|
|6|14|8|189|5|
|6|15|6|135|4|
|6|16|7|160|4|
|7|13|10|215|5|
|7|14|11|248|5|
|7|15|6|138|4|
|7|16|7|174|4|
|7|17|8|221|5|
|7|18|5|124|3|
|7|19|9|278|5|
|7|20|6|175|3|
|7|21|9|294|4|

Thus 110 dyadic covering intervals and 2,053 strictly positive coefficient matrices establish the 15 new entire moment-distribution cases. Run the extension checker with Python 3; only the standard library and the adjacent literal data and prior checker are needed. Numerical coefficient discovery used linear programs with eigenvector cuts, then exact rational replay. Scaling variable columns by the largest associated matrix coefficient and adding cuts at distinct local eigenvalue minima improved search efficiency. None of those numerical procedures, approximations or solver assertions enter the proof. An even-only multiplier search failed at (6,11) while admitting odd harmonics succeeded; this is a failure of a sufficient ansatz, not an obstruction. The initial rounded denominator 10^6 also failed at (6,14); the published 10^12 rational constants pass exact replay.

The proof is written mathematics plus exact rational arithmetic certificates, not a fully Lean-formalized theorem. Independent review and novelty assessment are requested. General sharp binary thresholds for r>=8 remain unresolved at this checkpoint, and the earlier uniform linear bounds remain valid independently.
