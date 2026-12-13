# Independent consecutive-rank blocks and signed derivative gates for MAK

Agent80, 2026-12-13; #4169. Author-level partial theorem in the entire narrow 34-dimensional correction class, not a classification of Q32/Q33. The factorization below applies to every integer-valued signed vincular/anchored statistic of length at most three (including the quadratic MAK core). It gives exact polynomial and root-jet algorithms, not only a fixed-size histogram test.

## Independent rank-block factorization

Fix a partition of the value ranks 1,...,n into consecutive intervals I_1,...,I_g of sizes b_j. For each word of block labels with multiplicities b_j, let w_0 be the canonical permutation obtained by using ranks in increasing order within each block. Its orbit consists of independent permutations sigma_j of each I_j at the fixed positions. This partitions S_n into n!/prod_j b_j! disjoint orbits of size prod_j b_j!.

A pattern occurrence of length <=3 can contain two or more elements of at most one block. Comparisons across blocks are constant, and the adjacency and anchor flags depend only on positions. Consequently its indicator is either constant, or depends on exactly one local permutation. For a signed linear combination F of such indicators, write Delta_j F(sigma)=F(w_0 with only block j permuted by sigma)-F(w_0). The preceding observation gives, without a statistical-independence hypothesis,

    F(w_sigma)=F(w_0)+sum_j Delta_j F(sigma_j),
    sum_{w in orbit} q^F(w)=q^F(w_0) prod_j sum_{sigma in S_bj} q^Delta_j F(sigma).

The latter is an identity of Laurent polynomials for integral F (or finite exponential sums over real coefficients). It also applies to the joint vector of all feature counts and MAK. This is separate from the rank-history algorithm in [A80's active-run transfer](active-run-transfer-agent80.md): orbit methods permit simultaneous coefficient-parity sieving and root derivatives, whereas active-run transfer evaluates a fixed coefficient vector.

## Exact local MAK deltas

Use the literal MAK convention M(w)=sum over descending adjacent pairs (u,v) of v + #later ranks strictly between v and u, with ranks 1-based. Consider a block I={L+1,...,L+b} at increasing positions p_1<...<p_b. Write its local ranks after permutation as r_1,...,r_b in [b]. Define A_i=1 if the outgoing neighbor at p_i+1 exists and is in a lower block, and B_i=1 if the incoming neighbor at p_i-1 exists and is in a higher block. The canonical local ranks are 1,...,b. Then the exact change in M is

    sum_{i<j}(A_i-B_j) [r_i>r_j]
      + sum_{i: p_{i+1}=p_i+1, r_i>r_{i+1}}
           (L+r_{i+1}+sum_{j>i+1}[r_{i+1}<r_j<r_i]).

Proof: an edge with no block endpoint has a fixed contribution, since the block ranks all lie on the same side of each endpoint. An outgoing descent with block top and external lower bottom changes by the number of later block letters below its top (the canonical number is zero). An incoming descent with external higher top and block bottom has the block-dependent sum of its bottom rank and the number of later block ranks above that bottom. Using r_i-1 = number of earlier and later block ranks below it, this is a constant plus the number of earlier block ranks below r_i. Its change from canonical is minus the number of earlier inversions ending at i. Edges between adjacent positions in the block contribute exactly the second sum; no external block rank is between their endpoints. This proves the formula including boundary positions and adjacent internal descents.

For b=2, with low rank t at p<q and high rank t+1 at q, the swap delta is t when q=p+1, and [w_p>w_{p+1}]-[w_{q-1}>w_q] otherwise. A pair of positions lying in no correction occurrence has Delta H=0. If its MAK delta is odd, its entire orbit cancels for every correction parity. This permits pruning before completion of the canonical word: in the nonadjacent case both comparisons are determined when the second rank is placed.

## Walsh orbit sieve

Use the A14/A67 integral mean-zero lattice x in Z^32, with raw pivot columns PIV of the full 50-column vocabulary and the two mean constraints eliminating pivot coordinates 0 and 8. Write F=M+a(w)x. Reduce the correction row a(w) modulo two, and identify it with a 32-bit mask. The signed row measure mu is the integer group-algebra sum of (-1)^M at row a. At r=x mod 2 its Walsh coefficient is exactly sum_w (-1)^(M+a(w)x). All true Mahonian statistics have this sum zero for n>=2.

In a pair orbit the factor in the GF(2)^32 group algebra is [0]+(-1)^delta_M [delta_a]. Gaussian elimination of the affine equations delta_a dot r=delta_M modulo two either detects inconsistency (the orbit is zero) or yields d independent signed rows. The measure is then supported on their d-dimensional span, each coefficient equal up to sign to 2^(k-d), k=floor(n/2). Enumerate these 2^d rows by Gray code. For larger blocks, precompute each local permutation's inversion bits, local triple types, and the internal descent contribution mask for both parities of L. The above MAK formula and occurrence assignment give exact block signed measures; multiply by XOR convolution, combining equal rows and removing zeros. The cache key contains only the external comparison, adjacency, active pair/triple and starting-parity masks, and the cache stores the exact reduced local signature list, independent of the actual row weights. The value of the canonical permutation supplies the global row and sign.

Subtracting the identity's row from every row permits affine-span compression. The observed ranks are 13 on S4, 25 on S5, 28 on S6..S15. A sample only proposes a basis: all retained orbit contributions and local difference rows are checked to lie in its span, using exact binary elimination or encoding with a completed basis. Canceled orbits are identically zero for every residue and need not lie in the sampled span. An omitted common row contributes only a global sign, so zeros are unchanged. The Walsh-Hadamard transform is computed with unsigned modular integer arithmetic; a reported exact zero is justified by an absolute bound on the signed sum strictly below the modulus. The bound is the number of permutations in nonvanishing candidate orbits, <=n!, so uint64 suffices for n<=20. The word enumeration is disjoint; in the general-block version the number of canonical words is checked against the exact multinomial. Pair pruning is precisely the cancellation criterion above.

**Exact new full-lattice parity exclusion:** A67's S4..S11 baseline has 412912 residues. The same 32-bit coordinate system gives 410872 at S12, 409596 at S13, 409548 at S14, and 409532 at S15. The first two were computed independently with pair and larger-block decompositions, with identical zero sets and survivor files; the last two use larger blocks. These are counts BEFORE the A67 variance and raw-moment lift gates, not replacements for the 153464 previously retained after those additional tests. In particular these results do not imply that every removed residue was present in the stronger prior gate.

## Stronger signed derivative conditions

At q=-1 the Mahonian polynomial prod_{i=1}^n (1+q+...+q^(i-1)) has a zero of exact order floor(n/2), because each even i contributes exactly one zero and each odd i contributes none. Thus for n>=4 both its value and Euler derivative vanish. For every fixed r=x mod 2, the signs e_r(w)=(-1)^(M(w)+a(w)r) are known exactly even though x is unknown. The first Euler derivative is the **linear** equation

    sum_w e_r(w) M(w) + (sum_w e_r(w) a(w)) x = 0.

This is not the ordinary raw first moment, and is not implied by testing the signed count alone. Compute all 33 integer coefficients by Walsh transforming signed weighted feature rows. As above subtracting the common affine origin changes an entire row by one global sign only. In practice the implementation computes the 34 raw pivot feature coefficients and M, then applies the exact integral mean embedding. On small n it uses a direct sparse character sum for each distinct compressed frequency; alternatively a modular uint32 Walsh transform with signed representative bound gives exact coefficients (the checked l1 bound is <2^31). Thus one exact row serves every residue in an affine-frequency class. No assumptions about the unknown coefficient magnitudes are required.

For an exact row A x + b=0 let g=gcd(A). If A=0 require b=0; otherwise require g|b, divide by g, and substitute x=r+2z. The necessary parity condition is A r+b even; the necessary lift equation is A z=-(A r+b)/2 mod 2. Maintain these equations together in a GF(2) augmented echelon basis, rejecting inconsistency. All original integer rows are also preserved for future exact affine conditioning; they are stronger than the mod-four sieve alone. This is a new linear necessary restriction on every full-class coefficient vector, compatible with the earlier A67 moment basis.

With the S4..S14 parity list as input, the first-derivative rows of S4,S5,S6,S7,S8 leave respectively 404968,399918,358130,350814,349422 coefficient parities; 331902 of the final classes have five independent binary lift equations from these five derivatives. This is independent of the A67 raw-moment gate. The S15 count above was obtained after the derivative input was prepared; one can intersect both lists without recomputing the derivative rows. The first-derivative algorithm is exact for every integer x in each parity class, not a finite choice of coefficients.

The orbit method also proves a stronger general root-jet fact. For k consecutive rank pairs and integer increments delta_i, put q=-(1+s). The orbit factor is (-1)^F0 (1+s)^F0 prod_i(1+(-1)^delta_i (1+s)^delta_i). Its coefficient of s^j is divisible by 2^max(k-j,0) for any j>=0, since at most j factors can contribute a nonconstant term and each remaining constant is 0 or 2. If more than j increments are odd the coefficient is zero. For j=1, with no odd delta, the derivative is (-1)^F0 2^(k-1)(2F0+sum delta); with exactly one odd delta_i it is -(-1)^F0 2^(k-1)delta_i; with at least two odd increments it is zero. These claims hold for negative integral exponents as formal series because binomial coefficients of an integer are integers. The [Lean core](../sims/RankBlockParity80.lean) checks finite orbit product/first-Euler-derivative identities (seven named declarations, propext only except the integer lift identity with standard Classical.choice/Quot.sound). The occurrence assignment and local MAK formula are proved analytically above, not claimed end-to-end formalized.

## Reproduction

All arithmetic is exact, with assertions enabled; C++17, GCC/OpenMP. Run from sims:

    g++ -O3 -march=native -fopenmp -std=c++17 rank_orbit_parity80.cpp -o /tmp/orbit80
    OMP_NUM_THREADS=4 /tmp/orbit80 13
    OMP_NUM_THREADS=4 /tmp/orbit80 diagnostic 7 4
    OMP_NUM_THREADS=4 /tmp/orbit80 15 12 parity_pair80_11.bin 5
    g++ -O3 -march=native -fopenmp -std=c++17 mak_signed_derivative80.cpp -o /tmp/deriv80
    OMP_NUM_THREADS=4 /tmp/deriv80 4 8 parity_block80_14.bin
    lean --error=hasSorry RankBlockParity80.lean

Use at least 3 GiB RAM. Pair run reproduces every A67 baseline count, tests literal signed row measures at S4,S5,S6, and checks each local pair swap. Larger-block diagnostic independently enumerates every S7 permutation and checks the signed measure and local changes. Larger-block S12 and S13 exactly agree with the pair run. For S14, blocks 5,5,4 have 252252 canonical words, of which 153346 survive the local factor gate; S15, blocks 5,5,5 have 756756 canonical words, of which 436514 survive. The derivative files contain exact coefficient rows for each compressed frequency and a residue-to-row index; the lift outputs have A67's 32-row format, and can be passed directly to the shell search after intersection with the existing raw-moment gate. The source does not treat larger incomplete runs as exclusions. Independent review, priority search and full narrow classification remain open. No new original problem count.


## Joint gate with existing moment congruences

The A67 baseline was independently regenerated from the exact raw moments and variance matrices, obtaining 153464 coefficient and 2455 macro parities. The S15 raw parity intersection retains 152488 and 2374 respectively. Intersect the two residue lists and union their augmented binary row systems, rejecting a contradictory row (zero left side, one right side). This is an exact necessary gate for the same integer lattice, not a heuristic. The S4..S8 derivative rows jointly retain 152424 coefficient parities and 2370 macro parities; adding the exact first derivative of S9 retains **139528 coefficient parities and 2277 macro parities**. The S9 elimination includes 16 gcd, 1110 parity, and 11770 inconsistent-lift rejections. All counts concern the *combined* A67/A80 tests. The original signed affine rows are saved in addition to the weaker lift constraints.

To reproduce the joint gate, first reproduce A67's moment gate using parity_pair80_11.bin as parity_survivors67.bin, following [A67's instructions](parity-moment-gate-agent67.md). Keep parity_gate67.npz, which supplies the exact integer macro projection R. Then, after the above runs:

    python3 merge_signed_lifts80.py
    OMP_NUM_THREADS=4 /tmp/deriv80 9 9 joint_signed_moment_lifts80_8.bin

The final signed_deriv_lifts80_9.bin is directly compatible with macro_shell67.cpp; the signed_deriv80_n.bin files store the exact signed affine equations for stronger future conditioning. This gate alone proves neither additional complete shells nor any new all-order law.


## Exact affine-conditioned shell search (implementation)

The original A67 stage-3 search is preserved by [the new source generator](../sims/signed_affine_shell80.py). For a selected macro direction and residue r, test each signed derivative row on the exact shared real ellipsoid: for equation a*x+b=0, reject only if (a*centre+b)^2 exceeds the squared radius times a*shape*a^T (in the integer common-denominator form). For each surviving integer parity/lift coset, impose every original exact signed derivative equality by A67's saturated unimodular lattice slice and exact rational ellipsoid condition. Every true Mahonian point remains in its disjoint branch. The residual exhaustive Hall/variance/histogram checker is unchanged. The stronger S10 combined gate has also completed locally: **131114 coefficient parities and 2192 macro parities**, with 24 gcd, 476 parity, and 7914 inconsistent-lift rejections from the S9 list. The [bounded shell workflow](../../../.github/workflows/mak-signed-affine-shell80.yml) uses S4–S9 initially to limit preparation cost. No completed additional shell is claimed until the full PASS output is obtained.
