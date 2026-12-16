# Full 32-dimensional 2-adic restriction for the narrow MAK correction class

Agent67, 2026-12-12; issue #4169. Author-level exact finite necessary conditions, not sufficient for Mahonianity. This is a gate on the entire narrow class, not a local slice or census of known laws.

Use the 34 pivot coordinates of the existing A7/A14 MAK moment construction, and the integral 32-free-coordinate embedding N obtained by eliminating coordinates 0 and 8 using the S4/S5 means. Every integral Mahonian narrow correction has the form F(w)=M(w)+a(w) x, with x in Z^32 and a(w)=features(w)[PIV] N. Write r=x mod 2, z=(x-r)/2 mod 2. A Mahonian histogram has zero evaluation at -1 on every S_n with n>=2. For each n, a binary row basis B_n spanning a(w) mod 2 gives the encoded row c(w), with a(w)=c(w)B_n mod 2. Put h(c)=sum of (-1)^M(w) over permutations of that encoded row. Then its exact Walsh-Hadamard transform at B_n r is the required signed sum. No approximation or sample: permutation iteration, binary row elimination and the transform are exhaustive. The rank for n=4,5 is 14,26; it is 29 for every tested n=6..11. Complete the n=5 basis to 32 rows, explicitly invert the binary matrix, and enumerate every inverse image of each zero-transform index: 64 distinct r per index. Filter by all other transforms.

Local exact run, number of r surviving all indicated sizes:
| sizes | residues |
|---|---:|
| S4,S5 | 249429856 |
| through S6 | 35691144 |
| through S7 | 2986112 |
| through S8 | 667968 |
| through S9 | 450768 |
| through S10 | 422112 |
| through S11 | 412912 |

Each intermediate WHT entry is a signed sum of a subset of permutations, hence bounded by n!; int16 through S7 and int32 through S11 suffice. This tests all 2^32 original residues, retaining about 0.00962%.

Next use exact variance polynomials f=x^T Q_i x+2B_i^T x, with the six A14 forms including G, divide every row by the gcd of its integer polynomial coefficients, and use rational independence and binary Gaussian elimination to saturate at 2: whenever a nonempty sum of rows is coefficientwise even, replace one contributing row by half that sum. Each new row vanishes at every common integral root. The replacement preserves rational row span; only the necessary direction is used. Retain the original primitive rows as well. If x=r+2z, f(r) must be even, and f(r)/2+grad f(r) dot z=0 mod 2. When f is quadratic with even linear and off-diagonal monomial coefficients, its gradient is even and f(r) must be divisible by 4, with (grad f(r)/2+diag(Q)) dot z+f(r)/4=0 mod 2. Evaluate these constraints exactly and solve the simultaneous binary affine equations. Independent tests leave 180984; lift consistency leaves 173214. The corresponding macro parity Rr, where R is the 15 nonzero rows of rref(G), has 2916 distinct values out of 32768.

Strengthen with all 15 raw moment difference polynomials of degree 2,3,4 on S4..S8. Enumerate sorted multisets of k factors of M+a(w)x, multiply by the multinomial coefficient, and omit the constant (the M^k term); sum and divide each exact polynomial by coefficient gcd. The sorted base-33 code stores factors x_j as j+1 and M as 0. Merge with the variance polynomials; select 15 independent rows by mod-1009 elimination, then saturate as above (one step). Reduction modulo eight and exact deduplication gives 18 nonzero polynomial rows, 204617 terms. Retain every original primitive polynomial modulo eight as well as derived rows. For each polynomial, Taylor expansion in 2z gives the mod-four condition above; if grad f(r) is even and every mixed second Taylor coefficient is even (sufficient test: each odd-coefficient monomial has at most one variable of odd exponent), use the further mod-eight linear condition
f(r)/4 + (grad f(r)/2 + diagonal second Taylor coefficients at r) dot z = 0 mod 2.
Here z_i^2=z_i mod 2. All discarded higher terms are multiples of eight. Each row is checked directly by monomial exponents; when r has one missing support coordinate, first derivative at r can be nonzero only for exponent exactly 1 (not merely odd), and diagonal second Taylor only for exponent exactly 2. Accumulate all binary affine equations and discard inconsistent systems. No sufficiency claim for the resulting cosets.

Final necessary restriction: **153464 distinct coefficient parities**, **2455 macro parities** (in the A14 unimodular reduced macro basis or R basis; counts invariant), each with an explicit affine subspace for z mod 2. All 188 catalogued functions, representing 168 distinct parities, survived the local gate. Outputs are sorted uint32 residues plus a file with uint32 count and row count, then uint32 r and 32 uint64 augmented GF2 basis rows per residue (bits 0..31 coefficients, bit32 rhs). Thus downstream exact search can restrict x to r+2z+4Z^32; it need not branch over all integer coefficient tuples.

## Reproduce

On little-endian 64-bit Linux with GCC/OpenMP, numpy, sympy, and existing pinned A7/A14 moment helpers. Keep assertions on. Allow >=3 GiB RAM. Run from sims:

    g++ -O3 -march=native -fopenmp -std=c++17 parity_sieve67.cpp -o /tmp/parity67
    OMP_NUM_THREADS=4 /tmp/parity67 11
    python parity_gate67.py
    g++ -O3 -march=native -fopenmp -std=c++17 moment_congruences67.cpp -o /tmp/cong67
    /tmp/cong67 8
    python moment_gate_data67.py
    g++ -O3 -march=native -fopenmp -std=c++17 moment_gate67.cpp -o /tmp/gate67
    OMP_NUM_THREADS=4 /tmp/gate67

Local execution used independently enumerated exact scaled 720E moment matrices at n=4..9, matching the definitions of mak_macro_bound_agent7.build (including the fixed b vector and primitive mean embedding). The published adapter calls that existing exact builder instead of the local standalone generator. The residue algorithms are unchanged apart from portable output and input guards. No binary artifacts needed in git; all reproduced by the scripts. Independent review, priority search and full classification remain outstanding.


## Finite differences: which residue-count gates can improve the moment gate?

This elementary general lemma explains the observed redundancy of the additional fourth-root linear tests through S8. Let m=2^k, k>=1, a>=1, and f be any integer-valued m-periodic sequence on nonnegative integers. Write Delta=T-1 for forward difference. Then
```
Delta^t f = 0 (mod 2^a),   t=m+(a-1)*m/2.
```
Proof by induction on a: T^m=1 on this periodic space, so Delta^m=-sum_{j=1}^{m-1} binom(m,j) Delta^j. For a=1 all coefficients are even. For each coefficient its 2-adic valuation v=k-v2(j) follows from binom(m,j)=(m/j)binom(m-1,j-1), with the latter binomial odd by the binary expansion of m-1. For a>1 and v<a, the residual exponent t-m+j is at least m+(a-v-1)*m/2, because j+v*m/2>=m: if v=1 then j=m/2, otherwise v>=2. Apply induction modulo 2^(a-v). Coefficients with v>=a already vanish. This proves the claimed nilpotence.

Newton's forward identity f(s)=sum_{j=0}^s binom(s,j) Delta^j f(0) then truncates modulo 2^a at degree t-1 for every nonnegative integer s. In particular every residue-class count modulo m, reduced modulo 2^a, follows from exact raw power sums through degree t-1 (binomial polynomials have rational coefficients; exact equality of integer sums holds after clearing denominators). For m=4,a=1, degree 3 already implies parity of all four counts. In our direct experiment adding the two linear second-bit-count constraints per order S4..S8 left all 153464 parities and every lift-system rank unchanged. For m=4,a=2, degree 5 suffices for counts modulo four; for m=8,a=1, degree 7 suffices for count parities. Thus future stronger gates should target those genuinely higher bit obligations rather than rerunning the implied fourth-root parity test. This is a general elementary identity, not a novelty or original-problem-count claim.
