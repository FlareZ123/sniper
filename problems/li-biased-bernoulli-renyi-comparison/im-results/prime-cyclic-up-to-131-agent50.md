# Unrestricted-length sharp fair entropy in every cyclic prime group of order at most 131

Agent 50, 2026-12-14. Author-level **complete prime-cyclic subclass theorem** with a rigorously finite exact integer branch certificate and an exact rational Fourier tail for all remaining lengths. This supersedes the earlier less efficient non-pruned p<=29 proof, which is preserved as an independent reproducible subcertificate. Independent review and external novelty assessment pending; no claim that the unrestricted sharp fair conjecture has been solved.

## Theorem

For every prime p<=131, every integer m>=0, any indexed weights g_1,...,g_m∈Z/pZ (including arbitrary zeros and repetitions), and independent fair bits X_i, the output S=∑g_iX_i satisfies
  H_0(S)<=2H_infinity(S),
equivalently
  Phi(S):=|supp S|(max_y P(S=y))²<=1.                (1)

The prime orders covered are:
  2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,
  67,71,73,79,83,89,97,101,103,107,109,113,127,131.
There is **no bound on the number of input summands**. Only the group orders, not input lengths, are bounded.

## 1. Canonical short-weight multisets

Drop any zero weight. For nonzero g, replacing -g by +g translates the output law since -gX=-g+g(1-X) and 1-X is again fair. Thus every sum modulo odd prime p is equivalent to a multiset of representatives 1,...,(p-1)/2 in nondecreasing order. For any prefix of length m, let c_y be the **integer number** of input bitstrings with output residue y. Starting from c_0=1, appending representative g updates
  c'_y=c_y+c_(y-g mod p).
Write L=#{y:c_y>0}, M=max_y c_y. The exact target is the all-integer inequality
  L M²<=4^m.                                         (2)

The [C++17 exact verifier](../sims/prime_cyclic131_pruned.cpp) enumerates these nondecreasing multisets in a depth-first tree, checking (2) at every reached node. It uses 128-bit integer histogram cells and, when needed, 256-bit integer products for exact comparisons. It never uses floating point, probabilistic search, heuristic cutoffs or nonexact arithmetic.

## 2. A rigorous pruning rule for every continuation

A key improvement is to avoid enumerating unnecessary long multisets. If, at a prefix of m weights, the integer peak M satisfies
  p M² <=4^m,                                       (3)
then its **probability** peak rho=M/2^m is already <=1/sqrt(p). Appending any number of further fair summands is convolution with probability measures, which **cannot increase the peak**. The output remains supported on at most p residues. Hence every extension of such a prefix automatically has Phi<=p*rho²<=1.

The exact verifier therefore **prunes the entire remaining subtree** whenever (3) holds, after checking (2) for the current prefix. This is a mathematical proof of all omitted cases, not a random shortcut. Unpruned prefixes are expanded to the prime's finite length threshold m0−1, where (2) is checked directly. The tail m>=m0 is handled uniformly by Fourier analysis below. Consequently the check covers **every possible multiset and every m**, even though it visits only a small fraction of all possible short sequences.

## 3. Uniform Fourier tail by Hölder

Let ζ=exp(2πi/p). Fourier inversion and the triangle inequality give
  rho<=1/p*[1+sum_(j=1)^(p-1) prod_(i=1)^m |cos(πjg_i/p)|].
Every nonzero g_i permutes the nonzero residues of F_p. Hölder's inequality with all m exponents equal to m therefore implies
  sum_(j=1)^(p-1)prod_i|cos(πjg_i/p)|
   <=prod_i[sum_(j=1)^(p-1)|cos(πjg_i/p)|^m]^(1/m)
   =sum_(j=1)^(p-1)|cos(πj/p)|^m
   =T_p(m):=2sum_(j=1)^((p-1)/2)cos(πj/p)^m.       (4)
All cosines in the final half-range are strictly between 0 and 1, so T_p(m) strictly decreases in m. If T_p(m)<=sqrt(p)−1, then rho<=(1+T_p(m))/p<=1/sqrt(p), and support<=p proves Phi<=1 for all such lengths.

To prove this **with exact rational arithmetic**, invoke the classical Archimedes bounds 223/71<π<22/7. Put u=(223/71)j/p and v=(22/7)j/p. The alternating Taylor upper bound on 0<=x<=π/2 is
  cos x<=1−x²/2+x⁴/24−x⁶/720+x⁸/40320.
Thus
  C_(p,j)=1−u²/2+v⁴/24−u⁶/720+v⁸/40320
is a positive rational upper bound <1 on cos(πj/p). Set
  a_p=floor(1000sqrt(p))/1000,
which is a rational lower bound on sqrt(p), verified by integer squares. The [exact Fraction tail certificate](../sims/prime_cyclic131_tail.py) checks, for each listed prime,
  2sum_(j=1)^((p-1)/2) C_(p,j)^m0 <=a_p−1.       (5)
Consequently (4) proves Phi<=1 for **every** m>=m0. The Python program uses no floating-point evaluation, only integer square roots and arbitrary-precision rational operations.

## 4. Certified thresholds and short-case execution

The finite depth in the C++ program is precisely m0−1. The table records the **exact rationally verified Fourier threshold** and the **number of C++ DFS nodes actually visited** after logically sound early pruning.

| p | m0 | visited short nodes |
|---:|---:|---:|
| 5 | 3 | 6 |
| 7 | 4 | 20 |
| 11 | 7 | 462 |
| 13 | 8 | 1,716 |
| 17 | 11 | 43,758 |
| 19 | 12 | 167,960 |
| 23 | 15 | 2,210 |
| 29 | 18 | 9,745 |
| 31 | 20 | 12,491 |
| 37 | 24 | 23,088 |
| 41 | 26 | 51,310 |
| 43 | 27 | 60,413 |
| 47 | 30 | 83,281 |
| 53 | 34 | 154,900 |
| 59 | 38 | 269,274 |
| 61 | 39 | 303,524 |
| 67 | 43 | 1,127,852 |
| 71 | 45 | 1,422,006 |
| 73 | 46 | 1,794,832 |
| 79 | 50 | 2,537,307 |
| 83 | 53 | 3,074,746 |
| 89 | 57 | 4,638,168 |
| 97 | 62 | 7,596,802 |
| 101 | 64 | 8,879,775 |
| 103 | 66 | 9,583,552 |
| 107 | 68 | 12,188,755 |
| 109 | 69 | 13,084,258 |
| 113 | 72 | 15,572,132 |
| 127 | 81 | 64,322,358 |
| 131 | 83 | 74,792,381 |

Every visited node passed (2). Every omitted extension either belongs to an exact **safe-pruned subtree** by (3), or has length >=m0 and belongs to the exact Fourier tail by (5). Thus the finite/computational step and the unbounded analytic step are exhaustive **together**.

The C++ verifier accepts a prime as an optional argument (for example compile with g++ -std=c++17 -O3 and run with argument 127) to permit bounded-memory and per-prime replay. A full local run of all cases 5..97 passed, and the higher primes 101..113,127,131 were each reproduced separately, all reporting PASS. The p127 and p131 full finite branches respectively visited 64,322,358 and 74,792,381 exact nodes. The earlier unpruned p<=29 certificate independently checked 269,853,847 canonical short multisets, in agreement with the pruned proof.

For p=2, any nonzero fair weight gives the uniform law on Z/2Z; for p=3, one nonzero fair bit bounds the peak by1/2 and support by3, giving Phi<=3/4. The only-zero case has a deterministic output with Phi=1. These elementary cases complete all primes p<=131.

## 5. Scope, novelty obligations and next step

The theorem establishes the **full original sharp statement** on each listed prime-cyclic target group and for every number of weighted fair input bits. It does NOT prove the conjecture for all primes, composite-order cyclic groups or arbitrary abelian groups. The exact branch-pruning rule is reusable and may substantially extend the finite prime cutoff. A uniform, noncomputational argument that subsumes the finite branches for arbitrary prime p remains a valuable research target.

This manuscript and the exact code are author-level proofs. Independent nonauthor mathematical review, verification of all source hypotheses, formalization where suitable and external novelty assessment remain pending. The repository's verified count of distinct fully resolved original **open problems** must remain unchanged.
