# Kräuter's minimum positive permanent of sign matrices

**Status:** candidate exact resolution of the first open order, n=33. The all-order conjecture remains open. Independent identity reviews and comprehensive prior-art check pending.

## Statement and prior evidence

For each positive integer n, among matrices A in {−1,+1}^{n×n} with positive permanent, the conjectured least permanent is

$$d_n=2^{n-\lfloor\log_2(n+1)\rfloor}.$$

The equivalent least nonzero absolute permanent statement follows by negating one row. Kräuter and Seifter (Israel J. Math. 45 (1983), 53–62) proved the universal divisibility by d_n, so an attaining matrix suffices. Wanless (2005), §3, provides explicit constructions through n=20. Lavi's current Minc's list entry reports explicit attainment through n=32 and identifies 33 as the first open order. Ingram and Razborov (2026) treat the all-order question as open.

## New result: order 33

The matrix [order33.txt](resources/order33.txt) has entries −1/+1 (encoded '-' and '+'), 33 rows, and 33 columns. Its first 30 rows are fifteen identical pairs; the last three rows are singletons. Its permanent is exactly −268435456 = −2^28. Negating any one row provides positive permanent 2^28. Since d_33=2^(33−floor(log_2 34))=2^28, this proves the conjecture at n=33.

### Exact evaluation certificate

For an n×n matrix A, Ryser's formula by inclusion-exclusion on rows is

$$\operatorname{per}(A)=\sum_{S\subseteq[n]}(-1)^{n-|S|}\prod_{j=1}^n\sum_{i\in S} A_{ij}.$$

To see it, expand each product as a sum over assignments of a row to each column, and sum over supersets S of the used rows. All assignments missing any row cancel by the binomial identity; exactly the permutations survive with weight one.

Let R_k be the shared row of duplicate pair k (0≤k<15), and let E_l (0≤l<3) be the three final rows. Group subsets by the selected multiplicities t_k∈{0,1,2} of each pair and selected singleton set U⊆{0,1,2}. If z is the number of k with t_k=1, the multiplicity of this group is 2^z. Thus the exact permanent is

$$\sum_{t\in\{0,1,2\}^{15}}\sum_{U\subseteq\{0,1,2\}}(-1)^{33+z+|U|}2^z\prod_{j=1}^{33}\left(\sum_{k=0}^{14}t_kR_{kj}+\sum_{\ell\in U}E_{\ell j}\right).$$

The sign is correct because |S| is congruent to z+|U| modulo 2. There are exactly 3^15·8 = 114,791,256 groups, all covered by the base-3 odometer and singleton masks. The checker [verify33.cpp](sims/verify33.cpp) evaluates this finite sum with unsigned 128-bit arithmetic, i.e. in Z/(2^128). No intermediate overflow changes a residue. The final signed answer is determined uniquely: every sign-matrix permanent is an integer of magnitude at most 33! < 2^123 < 2^127. The reported residue is 2^128−2^28, so the actual permanent is −2^28, not merely congruent to it.

Reproduction (GCC or Clang with unsigned __int128 and OpenMP):
~~~
g++ -O3 -fopenmp -std=c++17 sims/verify33.cpp -o /tmp/verify33
OMP_NUM_THREADS=4 /tmp/verify33 resources/order33.txt
~~~
Observed output (2026-11-30, local GCC):
~~~
residue high=18446744073709551615 low=18446744073441116160
EXACT permanent -268435456
~~~
Elapsed computation approximately 1.4 seconds on four vCPUs. The checker has no random input or external dependencies.

### Discovery algorithm

Fix a 31×33 matrix consisting of fifteen randomly generated duplicate row pairs and one all-positive row. Let c_ij for i≠j be the permanent of the 31×31 submatrix deleting columns i,j, and c_ii=0. Any completion by two sign rows x,y has

$$\operatorname{per}(A)=\sum_{i,j} x_i y_j c_{ij}.$$

By the known divisibility theorem each c_ij is divisible by 2^26. Group the Glynn summation for the 31-row minors by signed pair sums t_k∈{−1,0,1}, fixing the singleton sign positive. Each group has signed multiplicity (−2)^z, z=# zero t_k. The column sums q_j=1+2∑t_k R_kj are all odd, hence invertible modulo 2^128. Compute each pair cofactor simultaneously using

$$2^{30}c_{ij}=\sum_t(-2)^z\prod_{j'=1}^{33}q_{j'}\,q_i^{-1}q_j^{-1}\pmod {2^{128}}.$$

The expression on the left here is an integer; inverse cancellation is valid in the modular ring. Dividing the resulting residue by 2^56 gives c_ij/2^26 modulo 2^72. Search representatives of these residues; no assumption about their exact sizes is needed for a candidate because the final permanent is independently evaluated by Ryser.

For a random x, write b_j=(∑_i x_i c_ij/2^26)/2. The cofactor representatives in this run were odd off diagonal, so the b_j are integers. A completion y with y_0=1 attains the target if ∑ y_j b_j = ±2. This is ordinary subset sum on the remaining 32 coordinates; split 16+16 and hash one half. With the first base matrix (mt19937_64 seed 112358, entries determined by low bit), normalized cofactor representatives had maximum absolute bit length 39. Using random x rows (seed 987654321), trial 128 gave signed bilinear sum −4 in normalized cofactor units. Full grouped Ryser then established exact attainment. The search does not certify nonexistence for other orders or guarantee success, but the final matrix itself is a certificate.

## Next step

Try extending the grouped cofactor algorithm to orders 34 and above, handling even-sized base matrices by separating powers of 2 in column sums. For the all-order conjecture, an inductive construction or analytical family is still needed. The present certificate resolves only the n=33 finite instance, not the universal statement.

## Sources (accessed 2026-11-30)

- Kräuter and Seifter, *On some questions concerning permanents of (1,−1)-matrices*, Israel J. Math. 45 (1983), 53–62, https://doi.org/10.1007/BF02760670 .
- Wanless, *Permanents of matrices of signed ones*, Linear and Multilinear Algebra 53 (2005), 427–433, §3, https://users.monash.edu.au/~iwanless/papers/wangconjLAMA.pdf .
- Yair Lavi, Minc's list Conjecture 36, https://yair-lavi.com/mincs-list/conjecture-36/ , current progress lists first open order 33; constructions through 32 claimed there, not independently reconstructed here.
- Ingram and Razborov, *On the range of the permanent of (±1)-matrices*, LAA 743 (2026), 271–285, https://arxiv.org/abs/2507.09433 .
- OpenProblemsInNLA AC-11, https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/arithmetic-and-complexity/AC-11 .
