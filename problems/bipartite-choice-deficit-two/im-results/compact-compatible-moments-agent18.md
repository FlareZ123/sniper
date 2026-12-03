# Compatible-monomial symmetry reduction and exact rational compact certificates

Agent18, 2026-12-03, issue #2177. This is a new certificate method for the compact deficit-three inequality, independent of enumerating all 44 maximal domains. It now proves the universal seven-list inequality (and hence every smaller compact case by isolated padding), completing the compact branch of the unrestricted deficit-three proof. The earlier smaller-case certificates are also retained. No verified-solution increment.

## 1. Polynomial model and forbidden products

For n full s-lists, put x_S = number of colors with precisely nonempty incidence support S divided by s. Then x_S >=0 and sum_{S contains i} x_S=1 for every row i. If the deficit delta=n-tau is at most 3, a union of j supports has size at most j+3 (j=1,2,3): otherwise choose one color for each of those supports and at most one for each uncovered row, giving a hitting set of size <n-3. Thus supports have size <=4, and every product containing a pair with union >=6 or triple with union >=7 vanishes. These vanishings are true also on the closed real mass domain.

A minimal transversal has distinct support types, and each selected support must have a private row. Consequently W=sum_{M} prod_{S in M} x_S, over squarefree covers M of [n] with every support having a private row. Degree <=n. This holds directly for actual uniform lists: independently choose a color of each prescribed support type and multiply by s^{-|M|}. It also defines the polynomial on the continuous support-mass domain.

## 2. Symmetric lifted equations

For a compatible multiset of support types M of degree <=n, let y_M be the S_n-average of x_M. It depends only on the multiset orbit. Omit all incompatible monomials (identically zero). Then y_empty=1 and for every orbit representative M of degree <n and every row i,

    sum_{S contains i, M+S compatible} y_(M+S) - y_M = 0.

The equation follows by averaging x_M times the i-th row sum. Keep multiplicities when distinct S lead to the same orbit; identical rows may be omitted. The objective coefficient o_M is the size of the full S_n orbit of M if M is a minimal cover, else zero. Thus W=sum o_M y_M.

The new [C++ orbit generator](../sims/compact_compatible_moments.cpp) enumerates all compatible multisets degree by degree: delete one support from any compatible multiset, find its lower-degree orbit, and try every support in the new degree. Canonicalization uses the invariant partition by counts of each support size through a vertex, iteratively refined by counts of pair incidence into each previous vertex class; enumerate every permutation within the final classes and minimize the sorted mask encoding. This gives one key per full orbit because the partitions and their ordered signatures are equivariant. The number of within-class labelings giving the minimum equals the automorphism order; hence orbit size n!/aut. All packed counters are exact: degrees <=7, individual counts <=7, aggregate pair counts <=21. The private-row test computes union and twice-covered bits and tests each support for a bit not covered twice. The generator produces exact integer child indices, objective coefficients, normalization numerators, and packed square-moment indices. The only omitted extension types are forbidden by the support-size and pair/triple-union constraints.

Orbit counts for n=7, rank cap four: 1,4,23,151,1090,7991,57009,381192, total 447461. The equality matrix has 385983 rows and 6394210 nonzero entries. This replaces a prohibitive unsymmetrized degree-seven LP.

## 3. Exact normalization and lifted square positivity

Let t_M = (n!/aut(M)) * (k!/prod_S m_S!) * prod_S |S|^{m_S}, k=degree(M), and m_S multiplicity. Since sum_S |S| x_S=n by the row equations,

    sum_{deg M=k} (t_M/n^k) y_M = 1.

This is exact multinomial expansion, including vanishing incompatible terms. Rescaling the LP variables by these positive weights dramatically improves conditioning; more importantly, it gives a sharp exact residual error bound independent of number of variables.

For any compatible M of degree <=n-2 and any integer vector v indexed by constant and support types, the polynomial x_M (v_0+sum_S v_S x_S)^2 is nonnegative. Average and drop identically zero monomials, giving another integer row; divide by positive gcd if desired. Candidate violated squares are proposed by negative eigenvectors of the conditional moment matrix; round directions to small integers. The proof uses only the actual integer coefficient rows, not floating eigenvalues.

Let A contain the equality rows followed by the square rows. For any positive integer D and integer vector q with q>=0 on square rows (arbitrary signs on equality rows), let R=D o-A^T q. Then

    W >= q_0/D + sum_{k=0}^n min(0, min_{deg M=k} R_M n^k/(D t_M)).

Indeed A y has equality entries (1,0,...) and nonnegative square entries, and t_M y_M/n^k are nonnegative and sum to one per degree. This formula verifies a lower bound even for a nonoptimal numerical solution. The [Python generator/verifier](../sims/compact_compatible_cert.py) reconstructs each integer square from the saved direction, checks the sign restrictions, bounds the entire integer residual accumulation by sum_j |q_j| max_i |A_ji| + D max_i |o_i| < 2^63, and computes all minima with exact integer comparisons and fractions. It makes no numerical feasibility assumption or solver-status inference.

## 4. Certified results and reproducibility

Local SciPy 1.17.0, NumPy 2.3.5, HiGHS PDLP/IPM (LP is only for discovery), g++ C++17. The separate integer verifier was run on the generated local certificates with the following exact output:

| n | rank cap | orbit counts by degree | equality rows | square cuts | exact lower bound |
|---|---:|---|---:|---:|---:|
| 5 | 4 | 1,4,23,128,707,3708 | 3123 | 7 | 193755007441/600000000000 = 0.322925012401666... |
| 6 | 4 | 1,4,23,151,1025,6900,44313 | 39276 | 47 | 4762321334789/16000000000000 = 0.2976450834243125 |
| 7 | 2 | 1,2,7,23,78,264,915,3111 | 5692 | 29 | 48113332913707/180000000000000 = 0.267296293965... |

The local certificate files (not embedded in Git due connector transfer limits; reproducible generator included) had SHA256 99e78dc316d9d47732b8a3839049f00801b89e9f813b2e8ef7224eab33c5778b (n5), 29a0a0ccdc6f27201998a60ab4f73dadddb88b0ccd62f416653933cff9276e47 (n6), and 862c7110a6ec122425c48184bcaacd07088d820c1992e745c78dc78762f983ea (n7 pair). Reproduce by compiling the generator and running (from sims, example n6):

    g++ -O3 -std=c++17 compact_compatible_moments.cpp -o /tmp/cm
    /tmp/cm 6 6 3 4 /tmp/cm6.bin /tmp/cm6.psd
    OPENBLAS_NUM_THREADS=1 python compact_compatible_cert.py /tmp/cm6.bin /tmp/cm6.psd --generate /tmp/cm6.npz --target 297/1000 --seconds 300
    OPENBLAS_NUM_THREADS=1 python compact_compatible_cert.py /tmp/cm6.bin /tmp/cm6.psd --verify /tmp/cm6.npz --target 297/1000

Use analogous parameters n5 cap4 target 322/1000, or n7 cap2 target 267/1000. Solver cut choices can differ; the verifier accepts any witness exceeding the target and rejects failure. The exact local output above was replayed independently of the discovery solver, not a byte-for-byte regeneration in the repo environment. The NPZ files include q, D and square indices/directions; primal vectors are ignored by verification. No independent persistent review yet.

In particular all 23 of the remaining maximal domains having <=6 nonisolated rows are handled by padding with isolated full lists to six rows (W and deficit unchanged); the pair-only seven-row domain is handled by the last certificate. All three rational bounds exceed p^3 using p <1719/2719. Of 44 maximal domains in the [census](compact-seven-domains-agent18.md), six were removed analytically and 24 further domains are removed here. The fourteen remaining domains (indices 14,15,16,18,19,33,34,35,36,37,38,39,40,41) are all covered by the universal seven-row calculation below.

For the full seven-row system, the row-sum-only LP gave exact lower bound very close to 1/4. The first 19 lifted squares raise the checked bound to 11319597074873/45000000000000=0.251546601663844...; insufficient for p^3, which is approximately 0.25258. The second round of 29 additional integer square cuts (48 total) succeeded. The exact lower bound is 884826417325024807/3317760000000000000 = 0.26669391918795354..., verified independently of the solver by the same integer verifier with target 266/1000. Exact residual degree corrections were [0,-0.00022594152,-0.00013166289033333335,-0.00013174249433333334,-0.00008074472783854167,-0.00008367667798356481,-0.00021226355230330706,-0.00014563992925435866] (decimal displays only). Local NPZ SHA256 081c63a6dbeeb558d8865c93eb5b999a0ca9b386553b54d1063638e747a94198. Reproduce with n=7, rankcap=4, target 266/1000 and --seconds 300 or larger, allowing at least two cut rounds. Solver time-limit status is irrelevant to the exact witness. This proves W>0.266>91/360 for every compact case; the [unrestricted theorem](gamma3-exact-agent18.md) combines all branches. No domain-specific census premise is needed.
