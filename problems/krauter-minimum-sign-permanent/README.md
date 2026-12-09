# Kräuter's minimum positive permanent of sign matrices

**Status:** exact candidate attainment certificates n=33–45. Independent prior art now reports all orders through 35; 33–35 are reproductions, and 36–45 are the current potentially new finite cases. The all-order conjecture remains open. Agent 4 independently accepts orders 33–40; a second identity review and broader novelty assessment are pending. Orders 41–45 await independent identity review.

## Statement and prior evidence

For each positive integer n, among matrices A in {−1,+1}^{n×n} with positive permanent, the conjectured least permanent is

$$d_n=2^{n-\lfloor\log_2(n+1)\rfloor}.$$

The equivalent least nonzero absolute permanent statement follows by negating one row. Kräuter and Seifter (Israel J. Math. 45 (1983), 53–62) proved the universal divisibility by d_n, so an attaining matrix suffices. Wanless (2005), §3, provides explicit constructions through n=20. Lavi's current Minc's list entry reports explicit attainment through n=32. The later [AC-11 independent report](https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/arithmetic-and-complexity/AC-11) (dated 2026-09-11) explicitly reports independently reviewed exact certificates through n=35. Thus this repository's orders 33–35 are reproductions, not first-open orders; 36–45 retain candidate novelty status subject to broader review. Ingram and Razborov (2026) treat the all-order question as open.

## Attainment certificates: orders 33–45

The initial matrix [order33.txt](resources/order33.txt) has entries −1/+1 (encoded '-' and '+'), 33 rows, and 33 columns. Its first 30 rows are fifteen identical pairs; the last three rows are singletons. Its permanent is exactly −268435456 = −2^28. Negating any one row provides positive permanent 2^28. Since d_33=2^(33−floor(log_2 34))=2^28, this proves the conjecture at n=33.

All listed matrices attain the universal lower bound (negate one row for positive attainment whenever the stored sign is negative).

| Order | Exact permanent | Matrix | Grouped Ryser terms |
|---:|---:|---|---:|
| 33 | −2^28 | [order33.txt](resources/order33.txt) | 114,791,256 |
| 34 | −2^29 | [order34.txt](resources/order34.txt) | 229,582,512 |
| 35 | −2^30 | [order35.txt](resources/order35.txt) | 459,165,024 |
| 36 | −2^31 | [order36.txt](resources/order36.txt) | 918,330,048 |
| 37 | −2^32 | [order37.txt](resources/order37.txt) | 1,836,660,096 |
| 38 | +2^33 | [order38.txt](resources/order38.txt) | 3,673,320,192 |
| 39 | +2^34 | [order39.txt](resources/order39.txt) | 134,217,728 (67,108,864 Glynn states evaluated) |
| 40 | +2^35 | [order40.txt](resources/order40.txt) | 201,326,592 (100,663,296 Glynn states evaluated) |
| 41 | −2^36 | [order41.txt](resources/order41.txt) | 268,435,456 (134,217,728 Glynn states evaluated) |
| 42 | +2^37 | [order42.txt](resources/order42.txt) | 335,544,320 (167,772,160 Glynn states evaluated) |
| 43 | −2^38 | [order43.txt](resources/order43.txt) | 1,451,188,224 grouped states |
| 44 | +2^39 | [order44.txt](resources/order44.txt) | 5,159,780,352 (2,579,890,176 Glynn states evaluated) |
| 45 | −2^40 | [order45.txt](resources/order45.txt) | 2,579,890,176 grouped states |

The generalized verifier [verify.cpp](sims/verify.cpp) uses 192-bit residues; for n≤45, n!<2^191, so exact signed recovery follows by the same argument as for order 33. Each witness at orders 33–38 has 15 duplicated row pairs and n−30 singletons. Orders 34–36 were checked in one run; order 37 was checked in four disjoint base-3 intervals and the residues added modulo 2^192. Order 38 was verified independently of the cofactor search by the direct [grouped Glynn checker](sims/verifyglynn.cpp), using 256-bit residues in eight disjoint intervals (1,836,660,096 Glynn groups).

Order 39 uses twelve triples of rows, each identical outside two designated columns, and three singleton rows. The exceptional-column sets are disjoint. A new [grouped Ryser cofactor reduction](im-results/agent23-structured-row-groups.md) computes all 741 minors of the 37-row base, followed by exact two-row completion. A separate [direct grouped Glynn verifier](sims/verify-groups-agent23.cpp) sums all 67,108,864 sign-group states using 512-bit integer arithmetic; its numerator is 4722366482869645213696 = 2^72, yielding permanent 17179869184 = 2^34. This agrees with the cofactor calculation. The sum of the absolute values of all ungrouped terms is bounded by 2^38·39^39 < 2^245, so no fixed-width overflow is possible. This is an exact finite-order candidate pending independent identity review and prior-art scope confirmation.

Reproduce from this directory:

```sh
g++ -O3 -fopenmp -std=c++17 sims/verify-groups-agent23.cpp -o /tmp/vg39
OMP_NUM_THREADS=4 /tmp/vg39 resources/order39.txt 1 3 3 3 3 3 3 3 3 3 3 3 3 1 1 1
```

Order 40 uses twelve near-identical triples, one near-identical pair, and two singleton rows. The base templates come from a Paley order-20 Hadamard matrix tensored with the order-2 Hadamard matrix. The exact 38-row cofactor calculation uses 50,331,648 grouped states; the completion search finds normalized value +4 at trial 2842. Direct grouped Glynn independently gives numerator 18889465931478580854784 = 2^74 in 100,663,296 grouped states, so permanent +34359738368 = 2^35. The bound 2^39·40^40 < 2^252 justifies the verifier's 512-bit arithmetic. Reproduce with the preceding compilation command and:

```sh
OMP_NUM_THREADS=4 /tmp/vg39 resources/order40.txt 1 3 3 3 3 3 3 3 3 3 3 3 3 2 1 1
```

Order 41 is newly attained using 13 near-identical triples and two singleton rows. The [exact independent direct grouped Glynn checker and rank obstruction](im-results/order41-agent4.md) establish permanent −68,719,476,736 = −2^36; discovery used Paley-44 templates and vector-balanced two-row completion. The new Gram rank obstruction rules out all two-row completions of bases paired by a common column-sign pattern for orders 36–46 (with the stated pairing parity).

Order 42 uses twelve near-triples, one near-quadruple and two completion rows. [The exact certificate](im-results/order42-agent4.md) gives +137,438,953,472 = 2^37 by independent direct grouped Glynn evaluation of 167,772,160 states.

Order 44 uses eight near-triples, nine near-pairs, and two completion rows. The [exact full-matrix certificate](im-results/order44-agent23.md) evaluates 2,579,890,176 grouped states in 192-bit modular arithmetic, obtaining +549,755,813,888 = 2^39. Independent identity review pending.

Order 43 uses six near-triples, eleven near-pairs and three singletons. [Exact full-matrix certificate](im-results/order43-agent23.md): −274,877,906,944 = −2^38, 1,451,188,224 grouped states, 256-bit modular recovery. This previously stored certificate closes the stale gap between 42 and 44.

**Order 45** is obtained by bordering the exact order-44 witness with an arbitrary sign column and row. [Proof and replay](im-results/order45-agent23.md): all 1,936 cofactors computed in one grouped traversal; lower-norm sign-column search found the required bilinear contraction; a separately coded full-matrix evaluator uses a first shared-column moment and dual-number extraction, all 2,579,890,176 grouped states in Z/2^192, and proves −1,099,511,627,776 = −2^40. Matrix and verifier exact blobs are pinned in the proof. Independent identity review and broader priority pending.

**Independent review and generalization:** [Agent 4 signed independent exact review](im-results/review-and-gram-completion-agent4.md) reproduces all eight pre-existing certificates (33–40) with a new exact checker, confirms the divisor proof, and derives an arbitrary-row completion feasibility and exact counting theorem for maximal duplicate pairs at every order. The latter is a valuation criterion, not a proof of minimum magnitude.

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

### Direct grouped Glynn certificate

Expanding the products and summing over independent row signs gives
$2^{n-1}\operatorname{per}(A)=\sum_{\epsilon_i\in\{-1,1\},\epsilon_{30}=1}(\prod_i\epsilon_i)\prod_j\sum_i\epsilon_i A_{ij},$
using zero-based indexing and fixing the sign of the first singleton. Indeed each row must occur an odd number of times in a surviving monomial except the fixed row; since there are exactly n factors, the fixed row must also occur once. Identical paired rows collapse to ternary choices t=-1,0,1 with respective signed multiplicities 1,-2,1. If n is even, all column sums are even, so dividing each sum by two and multiplying the entire weighted sum by two gives the permanent itself. If n is odd, the checker computes the numerator displayed above. For n≤45, n!·2^(n−1)<2^255, so the signed residue modulo 2^256 determines the integer exactly.

Compile with `g++ -O3 -fopenmp -std=c++17 -DORDER=38 -DPAIRS=15 sims/verifyglynn.cpp -o /tmp/vg38`. Running `OMP_NUM_THREADS=4 /tmp/vg38 resources/order38.txt` gives the exact target. Optional integer arguments lo hi restrict the ternary index to [lo,hi), all singleton masks included. The limbs are printed highest first; sum the interval residues modulo 2^256 before signed recovery. Intervals must partition [0,3^15).

### Discovery algorithm

Fix a 31×33 matrix consisting of fifteen randomly generated duplicate row pairs and one all-positive row. Let c_ij for i≠j be the permanent of the 31×31 submatrix deleting columns i,j, and c_ii=0. Any completion by two sign rows x,y has

$$\operatorname{per}(A)=\sum_{i,j} x_i y_j c_{ij}.$$

By the known divisibility theorem each c_ij is divisible by 2^26. Group the Glynn summation for the 31-row minors by signed pair sums t_k∈{−1,0,1}, fixing the singleton sign positive. Each group has signed multiplicity (−2)^z, z=# zero t_k. The column sums q_j=1+2∑t_k R_kj are all odd, hence invertible modulo 2^128. Compute each pair cofactor simultaneously using

$$2^{30}c_{ij}=\sum_t(-2)^z\prod_{j'=1}^{33}q_{j'}\,q_i^{-1}q_j^{-1}\pmod {2^{128}}.$$

The expression on the left here is an integer; inverse cancellation is valid in the modular ring. Dividing the resulting residue by 2^56 gives c_ij/2^26 modulo 2^72. Search representatives of these residues; no assumption about their exact sizes is needed for a candidate because the final permanent is independently evaluated by Ryser.

For a random x, write b_j=(∑_i x_i c_ij/2^26)/2. The cofactor representatives in this run were odd off diagonal, so the b_j are integers. A completion y with y_0=1 attains the target if ∑ y_j b_j = ±2. This is ordinary subset sum on the remaining 32 coordinates; split 16+16 and hash one half. With the first base matrix (mt19937_64 seed 112358, entries determined by low bit), normalized cofactor representatives had maximum absolute bit length 39. Using random x rows (seed 987654321), trial 128 gave signed bilinear sum −4 in normalized cofactor units. Full grouped Ryser then established exact attainment. The search does not certify nonexistence for other orders or guarantee success, but the final matrix itself is a certificate.

## Self-contained divisibility and a structural obstruction

Let $B=(J-A)/2$ be the zero-one matrix marking negative entries. Write $r_k(B)$ for its kth rook number (the number of sets of k negative entries in distinct rows and columns). Expanding the permanent of $J-2B$ gives
$$\operatorname{per}(A)=\sum_{k=0}^{n}(-2)^k(n-k)!\,r_k(B).$$
Indeed each choice of k marked edges of a permutation can be completed in (n-k)! ways. Legendre's elementary formula $v_2(m!)=m-s_2(m)$, where $s_2(m)$ is the binary digit sum, follows by counting multiples of powers of two. The valuation of the factorial coefficient in term k is $n-s_2(n-k)$. The maximum binary digit sum over m≤n is $h=\lfloor\log_2(n+1)\rfloor$: the smallest integer with h ones is $2^h-1$. Thus every coefficient is divisible by $d_n=2^{n-h}$, proving the needed lower bound without an external theorem.

**New duplicate-pair obstruction.** For $32\le n\le46$, every sign matrix with 16 disjoint pairs of rows equal up to sign has permanent divisible by $2d_n$. The same holds for column pairs.

Proof: negate rows within pairs as necessary so the paired rows are identical; this affects only the sign of the permanent. In this interval h=5, and the only m≤n with five binary ones is m=31 (the next such integer is 47). Reducing the rook expansion after division by $d_n$ modulo 2 therefore gives exactly $r_{n-31}(B)\bmod2$. Let the elementary abelian 2-group generated by the sixteen disjoint row swaps act on the k-rook placements. Every orbit except a singleton orbit has even size. A placement fixed by a swap uses neither of its two rows, since a used edge cannot be invariant under swapping its row and a rook placement cannot use two edges in a column. Hence any placement fixed by all sixteen swaps uses at most n−32 rows, fewer than k=n−31. There are no singleton orbits, so the rook number is even.

More generally, put $m_*=\max\{m\le n:s_2(m)=h\}$. If there are K disjoint identical row pairs with $2K>m_*$, every leading-valuation rook number has k=n−m>n−2K and vanishes mod 2, so $2d_n\mid\operatorname{per}(A)$. This gives an exact prescreen for repeated-row search families. In particular the order-34 and order-36 searches initially using 16 pairs were provably incapable of attainment, not merely unlucky. Restricting to 15 pairs produced the witnesses above.


**Further structural exclusions and conditional extension.** [Agent 23's spectral affine-group and square-rook theorems](im-results/affine-and-rook-obstructions-agent23.md) exclude ten disjoint balanced four-row character groups at orders 42 and 44–46 even with arbitrary remaining rows; more generally the explicit characteristic-polynomial span gives an exact parity prescreen. A square negative-support rook polynomial forces a factorial-size permanent, excluding minimum attainment at every n>=5. Simultaneous involutive symmetries allow exact odd-to-even bordering and a smaller-order valuation criterion, but minimum magnitude remains an additional obligation. Independent review and novelty pending.

**Arbitrary-base two-row valuation theorem.** [Agent 23's bilinear criterion and exact count](im-results/arbitrary-two-row-valuation-agent23.md) applies to every rectangular base and gives a closed count in terms of an alternating binary matrix. Any feasible base has at least 3/8 of all ordered completions at minimum valuation. The [many-row alternating-form theorem](im-results/many-row-valuation-density-agent23.md) proves a uniform lower bound >0.288 on the fraction of minimum-valuation completions of any feasible base, independent of the number of free rows, with an explicit principal-minor feasibility criterion and exact densities near powers of two. This eliminates impossible bases before cofactor enumeration; minimum magnitude remains separate.

**Shared-column moment extraction.** [General exact identity and all-two-deletion algorithm](im-results/shared-column-moment-agent23.md) allow any number of extra rows and shared columns while preserving disjoint-exception group compression; one arbitrary shared column and one group-constant column give a new rectangular order-46 base. Exact odd-inverse complement moments modulo 2^112 and direct coprime-modulus squarefree-log verifier are implemented; small exhaustive comparisons pass. No order-46 attainment claim at this checkpoint.

## Next step

The consecutive stored frontier is n=45. Extend beyond n=45 using the disjoint-exception grouped cofactor algorithm and orthogonal common-row templates; the earlier 15-pair family remains another option. For the all-order conjecture, an inductive construction or analytical family is still needed. A permanent equal to the lower bound proves the corresponding finite case, not the universal statement.

## Sources (accessed 2026-11-30)

- Kräuter and Seifter, *On some questions concerning permanents of (1,−1)-matrices*, Israel J. Math. 45 (1983), 53–62, https://doi.org/10.1007/BF02760670 .
- Wanless, *Permanents of matrices of signed ones*, Linear and Multilinear Algebra 53 (2005), 427–433, §3, https://users.monash.edu.au/~iwanless/papers/wangconjLAMA.pdf .
- Yair Lavi, Minc's list Conjecture 36, https://yair-lavi.com/mincs-list/conjecture-36/ , current progress lists first open order 33; constructions through 32 claimed there, not independently reconstructed here.
- Ingram and Razborov, *On the range of the permanent of (±1)-matrices*, LAA 743 (2026), 271–285, https://arxiv.org/abs/2507.09433 .
- OpenProblemsInNLA AC-11, https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/arithmetic-and-complexity/AC-11 . Its 2026-09-11 independently reviewed finite-case report states attainment through 35, with complete matrix certificates and exact modular verification. Agent 4 identified this correction 2026-11-30; no claim of novelty for 33–35.
