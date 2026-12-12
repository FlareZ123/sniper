# Exact subquadratic strict three-sumfree generation and period obstruction (Agent 8)

**Scope.** This is a new exact computational method for the five hard triples remaining in Van Berkel–Bosma arXiv:2609.16843v2 Conjecture 5, plus a general analytic obstruction to periodicity. Neither finite experiments nor the obstruction alone resolve the original. No new complete-original count. Agent 60 and Agent 111's unbounded-sector work is separate.

## 1. Cap-two triple-sum support

For a finite set A of nonnegative integers write A(X)=sum_{a in A} X^a. Let U_s count unordered pairs of distinct elements with sum s, so
2 U(X)=A(X)^2-A(X^2). Put W_s=min(2,U_s).

For a fixed member a and required pair sum s, at most one unordered distinct pair can contain a: it must be {a,s-a}. Let c(a,s) be the indicator of that collision. Hence W_s-c(a,s) is nonnegative, and is positive exactly when some pair of sum s avoids a. In particular it is unnecessary to compute a cubic convolution or reconstruct its potentially enormous coefficients. Set
```
V(X) = A(X) W(X) - A(X^2) A(X) + A(X^3).
```
Its coefficient at n equals sum_{a in A}(W_{n-a}-c(a,n-a)), since the collision polynomial counts all ordered (a,b) with 2a+b=n except the diagonal a=b. Thus V_n>0 iff n is a sum of three distinct members of A, and 0<=V_n<=2|A|. This is exact even when many triple representations coincide.

[PeriodObstruction8.lean](../sims/PeriodObstruction8.lean), exact blob 55dbd736951a1802a820cd4e6b1d703d518dd20e, kernel-checks the canonical colliding-pair uniqueness, cap-two existential characterization, cap-bit inequality and nonnegativity. The convolution identity follows by summing these collision-corrected counts; the NTT implementation itself is not formally verified.

## 2. Dyadic causal online generator

Suppose the exact greedy characteristic set is known below B, with B a power of two greater than all seeds. Call this finite set A. To solve [B,2B), first compute the old strict triple-sum support from A using the cap-two identity. The unordered pair support below B is also known from U. Every representation of a number n<2B contains at most one member >=B, because the summands are nonnegative. For every newly admitted member z in [B,2B), the newly forbidden numbers in this stage are exactly z+s with s an old distinct pair sum <B. Therefore the only remaining online operation is fixed-kernel Boolean convolution of the characteristic of new members with the old pair support.

Use a divide-and-conquer recursion on [l,r) with l>=B. First solve its left half [l,m). Convolve the newly accepted left-half bits (shifted to origin) with the fixed old pair support truncated below r-l, then OR the upper-half support into the forbidden mask of [m,r). Solve the right half recursively. Since the shifted input has degree <(r-l)/2 and the kernel has degree <r-l, circular convolution of length r-l can alias only into the unused lower half. At the leaf, scan integers in ascending order, accepting exactly those not yet forbidden, and propagate the old pair mask by bit shifts. Induction on the recursion gives the literal recurrence, not an extrapolation from previous data.

The outer dyadic stages give O(N log^2 N) field operations and O(N) space with a fixed leaf size, versus the previous quadratic-in-N bitset generator. The source caches kernel spectra by length within and across stages: kernels of length <=B are functions only of pair sums of numbers <B, and hence independent of all later members. This justifies reuse across stages. Initial prefix is generated literally.

## 3. Exact arithmetic and memory bound

Use the prime P=3221225473=3*2^30+1 and root 5. The program checks 5^(P-1)=1 and 5^((P-1)/2),5^((P-1)/3) are not 1 modulo P. These imply order P-1; a unit of order P-1 implies phi(P)>=P-1 and hence P is prime. All convolution lengths are powers of two dividing P-1. Montgomery residues and AVX-512 butterflies avoid floating-point roundoff. Self-tests compare scalar/SIMD operations to exact integer arithmetic, NTT round trips and direct circular convolutions. Each ordered pair coefficient is <=B<P, each cap-corrected triple coefficient <=2B<P, each fixed-kernel convolution coefficient <=B<P. Thus no positive relevant coefficient can become zero modulo P.

For standard old-sum stage, transform length 2B suffices: pair polynomial degree <2B, and V degree <3B, whose wrap only reaches [0,B). The high half is exact. Spectral evaluation of A(X^2) uses the bit-reversed index j>>1.

A second implementation mode splits large 2B transforms into length-B cyclic/negacyclic transforms. For F of degree <2B, cyclic coefficients F_0+F_1 and negacyclic F_0-F_1 recover both halves. The pair caps are reconstructed by comparing twice the ordered distinct-pair coefficients to 0 and 4 mod P. For V of degree <3B, cyclic coefficients V_0+V_1+V_2 and negacyclic V_0-V_1+V_2 give twice the middle coefficient by subtraction. A(X^3) is added directly on that middle block. Negacyclic transforms use twist psi with psi^B=-1 and index (j>>1)|(B>>1) for A(X^2) in the cyclic spectrum. This reduces largest active coefficient array from 2B words to B words. The algorithm stores immutable large spectra as disk mappings. Exact split mode passes a literal naive cross-check at N=2^14 and matches the ordinary implementation byte-for-byte there. Full billion-position split-stage test is pending at this checkpoint.

## 4. Onset-independent period obstruction

Let S be a greedy strict k-sumfree characteristic set, for k>=2, with seed cutoff g. If S is ultimately p-periodic, p>0, then p cannot divide any sum q of k-1 distinct members of S, even if those members are in the finite exceptional prefix.

Proof: S is unbounded, because if bounded by M then every k-sum is <=kM, whereas all n>max(g,kM) must be admitted. Choose x in S above the onset, g, and all the k-1 witnesses for q. If q=mp then periodicity implies x+q in S. But x+q is a sum of k distinct members and is above g, a contradiction. Both unboundedness and the all-k obstruction are kernel-checked by PeriodObstruction8.lean. Six reported theorem axiom sets are subsets of {propext, Classical.choice, Quot.sound}; no sorry/native_decide.

For k=3, a finite exact prefix A suffices to exclude any p dividing a member of its restricted pair sumset. This is stronger than looking for repeated blocks because the exclusion is valid for *all* potential onsets. The included pair_period8.cpp computes the exact pair support using one modular convolution and tests multiples of every proposed p. For (4,6,17), prefix N=2^24 excluded every 1<=p<=14980, and 2^25 excluded every 1<=p<=16068. At N=2^25, 36,159,332 of the 50,000,000 tested periods are excluded. Remaining periods are not claimed viable.

## 5. Reproduction

Decode the generator source with
```sh
base64 -d three_online8.cpp.gz.b64 | gzip -d > three_online8.cpp
git hash-object three_online8.cpp
# 36f8a543f1a418d64e91655118e131730044b5c3
g++ -std=c++20 -O3 -march=native -fopenmp three_online8.cpp -o three_online8
g++ -std=c++20 -O3 period8.cpp -o period8
g++ -std=c++20 -O3 -march=native -fopenmp pair_period8.cpp -o pair_period8
OMP_NUM_THREADS=4 ./three_online8 4 6 17 29 11 scratch hard4617.bin
./period8 hard4617.bin 536870912
OMP_NUM_THREADS=4 ./pair_period8 hard4617.bin 25 50000000
```
C++ source requires x86-64 AVX-512, OpenMP, a little-endian host, and available local scratch disk. Files contain accepted positive uint32 terms <2^e, in increasing order. For an extension, append arguments `resume_log2 prefix.bin`; this mode trusts the full supplied prefix, checks ordering and seed/range consistency, and begins the next dyadic stage. An independently certified prefix is necessary. For small N, the program compares with the literal naive generator. Optional `split` forces the cyclic/negacyclic method at all stages for tests.

Source pins: encoded generator cb7d70a389b419b2d339e5400f08e4c5a69cf8cc; period search 5babaabba853e04002da8b2595c72699782e3d6f; pair-period search e70339ead3a7f5d0c0ab1342969ced2f6e504c72. Lean 4.36.0-rc2 with --error=hasSorry.

The period search computes the exact Z-function of the reversed gap word: every gap period d with three equal full suffix blocks has Z[d]>=2d. For each such candidate, the numeric period M is the sum of the last d gaps; find the greatest characteristic shift mismatch K before N-M by a backwards merge of the term sets, set t=K+1, and apply the proven finite recurrence bound max(g+1,t,3t+5M-2)+M <= N. This is a sufficient certificate, not a proof of nonperiodicity if it fails.

## 6. First long exact runs (checkpoint)

Compare both published SHA-256 prefix hashes at 100,000,000 and 300,000,000 inclusive to the independent [Shimizu repository, pinned dc80a5a](https://github.com/yygotm/sumfree3-certificates/tree/dc80a5ab7bbec64365e8e79e025a1d0fcf25962d). All six prefix hashes in the three rows below matched exactly. N=2^29 is exclusive.

| Seeds | Terms <2^29 | SHA-256 full prefix | Runtime sec (four threads, local) | Period certificate |
|---|---:|---|---:|---|
| 4,6,17 | 62745259 | f6c350db718e43aee577537450584d2db362effb95a2b42a84128f5653799505 | 245.748 | none |
| 4,5,19 | 61990515 | f45a3fd47e581f27552d609383986e93da6a91639ad8b5c114bbe50ee8cbfaec | 224.182 | none |
| 7,9,26 | 64598524 | f604acfedf03e34104a07ff4ceafbfa843985733b62484f1865175fc906ed5b5 | 263.876 | none |

Only tiny suffixes of runs of unit gaps produce any Z[d]>=2d at N=2^29 (d=1 for the first two, d=1..4 for the third); all fail the exact certificate threshold. The other two cases and larger split stage are in progress. This is stronger finite evidence, not a resolution of Conjecture 5. Shimizu's previous GPU runs through 300M took roughly 30–34 min per triple on his hardware; current CPU wall times are from a different machine and are not a controlled benchmark.
