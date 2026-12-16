# Correlated two-arrival transfer and local exact-state compression

Agent 68, 2026-12-12, issue #4208. Author-level mathematical/computational reductions for Conjecture 1 of Daugherty–Harris–Klein–McClinton (2025), not a complete original solution. The remaining 9→10 street sizes are n=14,…,21 at this checkpoint. The two exact-state methods and their proofs below are new relative to the dossier's one-step robust projections; external priority and independent review remain pending. A failed lower certificate is not a counterexample.

## 1. Common setup

Use reversed positions 0,…,n−1. For a chronological queue Q of p≤t distinct positions, successful preference at vacancy y has multiplicity nextVacant(y)−y (virtual boundary n). Failure multiplicity R(Q) is the smallest vacancy. Arrival parks before the oldest departs, only if p=t. Let T be the positive weighted transfer on all valid queues, and A_t(m,n) the successful word count. Then A_t(m,n)=T^m 1(empty), and T^m R(empty)/A_t(m,n)=r_t(m), with A_t(m+1,n)=(n−r_t(m))A_t(m,n). For n>t each row has positive total n−R≥n−t.

For projection pi, define the exact block lower operator M_b f(P)=min_{pi(Q)=P} T^b(f∘pi)(Q). Its pullback is pointwise ≤T^b(f∘pi), even for signed f. In particular M_2≥M_1∘M_1, since the separate first-step minimum is a lower bound before applying the next positive transfer. The same induction works for arbitrary chronological slot-specific transfers. All rounding below is mathematical floor after a positive common rescaling, so no sign is inferred from an upper or floating-point approximation. If an all-state lower score is positive at horizon H, T^H F>0 everywhere and positivity propagates forever. For F=±(a−bR), this gives the respective strict hazard bound. The A34 containment theorem gives 9→10 through m=21 (strict from m=11); separators for both meters thereafter suffice.

## 2. Exact two-arrival grouped band

Partition an initial visible segment [0,L) into contiguous groups of capacities B_0,…,B_(G−1). All positions [L,n) belong to one hidden tail of size M=n−L. Project a queue to its chronological group labels, preserving each age but not its exact position within a group. We now compute the exact minimum over *one common physical completion for two consecutive arrivals*, not a fresh adversary between arrivals.

### 2.1 One hidden tail: constant-time minimum

Fix all visible positions of the initial queue and the projected ages. Write H for the number of hidden occupants, d=M−H for hidden vacancies, and z,z' for the offsets of the first and second hidden vacancies, using M when absent. If the first arrival releases a hidden oldest at offset x, write release=true. Otherwise release=false, including partial queues without a first departure. Define

- u=z without a hidden release, and u=min(z,x) with it;
- u1=z' without a hidden release, and u1=min(z',x) with it.

After a low first park, or a high park not at the first hidden vacancy, the first hidden vacancy is u. After parking at the first hidden vacancy it is u1. The multiplicities of these latter two high classes are respectively M−z' and z'−z. These are counts of preference letters, not counts of holes. When z=M both are zero. The second-oldest's exact hidden position is unnecessary: it leaves only *after* the second parking, and the final projected state retains only its group label (or removes that age).

For first visible choice i, let S_i(v)=A_i+B_i v be the second-step row on the terminal projected score f when the first hidden vacancy is L+v. It is affine because all low gap weights except the last are fixed; the last visible hole receives extra v preferences, and the total hidden multiplicity is M−v. If no visible hole remains, the extra v preferences fail. Denote the high first choice by *. Let g_i be the initial visible gap with boundary L, and let “last” be the last visible hole (its A and B are zero if there is none). Define

    C0 = Σ_i g_i A_i + M A_*
    C1 = A_last − A_*
    C2 = Σ_i g_i B_i + M B_*
    C3 = B_last − B_*
    beta = B_*

The full literal two-arrival row is exactly

    C0 + C1 z + C2 u + C3 z u + beta D,
    D = (z'−z)(u1−u).

Indeed, the extra weight z of the last visible hole replaces z high letters, and only the z'−z letters parking at the first hidden vacancy change the second high-first row from S_*(u) to S_*(u1). This derivation also handles absent visible holes and saturated hidden capacity. Impossible projected branches have zero physical multiplicity; their arbitrarily zero stored scores cancel in the polynomial.

Here is the complete feasible-extrema table. For each fixed z and u, the objective is affine in D, so its attainable endpoints suffice, for either sign of beta.

| hidden-release case | z range | u | min D | max D |
|---|---|---|---|---|
| no release, d=0 | M | M | 0 | 0 |
| no release, d=1 | 0…H | z | (H+1−z)^2 | same |
| no release, d≥2 | 0…H | z | 1 | (H+1−z)^2 |
| release, d=0 | M | 0…M−1 | 0 | 0 |
| release, d≥1, x<z | 1…H | 0…z−1 | 0 | 0 |
| release, d=1, x>z | 0…H−1 | z | H+1−z | (H+1−z)(H−z) |
| release, d≥2, x>z | 0…H−1 | z | 1 | (H+1−z)(H−z) |

Proof of exhaustiveness and attainability: when d≥1, z is preceded by z occupied positions, so 0≤z≤H; any such z is realized. For d≥2, z+1≤z'≤H+1. Both endpoints are achieved by consecutive vacancies or placing all remaining H−z occupied positions before the second vacancy. When d=1, z'=M=H+1. If x<z, that site is occupied automatically, u=u1=x, and every x in the stated interval is feasible. If x>z, at least one hidden occupant remains after z, so z≤H−1. For d≥2, u1≤H: if z'=H+1 all H occupants are before z' (except z itself), and x≤H; otherwise z'≤H. Thus D≤(H+1−z)(H−z), achieved at z'=H+1,x=H. The minimum D=1 is achieved at consecutive holes z,z+1 with x later, possible since H>z and d≥2. For d=1, all sites other than z are occupied, x ranges z+1…H and the claimed two endpoints follow. The d=0 cases have no hidden first park and the release can be any occupied hidden site. Assign the remaining labeled hidden ages arbitrarily to the remaining occupied sites; this preserves every projected age and realizes each extremizer.

For x<z, the objective is affine in u, so u=0,z−1 suffice. In all other cases u is determined by z (or has a fixed interval at z=M). After choosing the appropriate D endpoint by the sign of beta, the objective is an integer quadratic in z on an explicit integer interval. Its minimum is at an endpoint if the quadratic coefficient is nonpositive, and otherwise at the clamped floor of −linear/(2 quadratic) or the next integer, together with the endpoints. This follows from Q(y)−Q(x)=(y−x)(A(x+y)+B). Therefore every common hidden-completion minimum takes a constant number of exact integer operations; no exponential outside placement enumeration is needed.

### 2.2 Several small visible groups, exact two-slot fibers

Keep the full state's t physical age slots cyclically, with oldest phase o. Backward evaluation of two steps changes oldest to p=o−2 modulo t and updates only slots p,p+1. Fix all other t−2 projected age labels. This defines a disjoint fiber: the two varying slots may take any labels allowed by remaining visible group capacities, or tail. All successors after the two departures are in the same fiber. Read its complete old score array first and then overwrite; no second full vector is needed.

For each visible group j let c_j be its remaining capacity after fixing the other t−2 ages. The physical *available* mask V among these fixed ages is any mask with exactly c_j positions in group j. All such masks are realizable, and order of the fixed nondeparting ages within occupied positions cannot affect either of the two rows. Enumerate these masks, then the actual distinct candidate physical slots x,y for the departing ages (or tail labels), and compute the exact tail minimum in §2.1. The final projected score depends only on the group labels of the two newly parked cars and fixed other labels, so the common minimum over V and x,y is exact. In particular two or more cars in a visible group are not incorrectly treated as distinguishable abstract labels. The number of physical mask patterns across all capacity vectors is exactly 2^L.

For a fixed mask, terminal scores f(z,w) for the two newly parked physical choices are read via their group labels. For each first new choice z, compute the affine second row initially treating the second-oldest slot y as unoccupied. Removing one candidate visible hole y from a list of free positions transfers its gap weight to its preceding hole (or to failure). Thus its coefficient intercept changes by gap(y)(value(prev)−value(y)); the slope changes only if y was last. A similar correction for the first-oldest x gives the C coefficients above. This computes all pair rows in quadratic, not cubic, time in the number of available sites, aside from the exact visible-mask enumeration and rank calculation.

For a partial queue of length t−2, the same fixed-age fiber computes the append-pair row without either old slot. For length t−1 it computes the append/append/drop-oldest row with only y present; no first hidden release. These partial rows reuse the loaded terminal full fiber. Shorter partial queues have no departures and their append-pair terminal scores are contiguous lexicographic blocks. Process them in increasing queue length before overwriting full fibers. The odd horizon empty bound is computed exactly as Σ B_j f_h((j))+M f_h((*)), before each two-step pass; no extra full vector. The even horizon empty bound is the newly stored score. This proves both parities of the required prefix bounds. A positive minimum over *all* valid partial and full projections implies all later horizons, including odd ones, by positivity of the literal one-step T.

### 2.3 Ranks, scaling, direct count mode

With c=(c_0,…,c_(G−1)), let N(k,c)=N(k−1,c)+Σ_(j:c_j>0) N(k−1,c−e_j), N(0,c)=1. This counts projected strings of length k with unlimited tail sentinel; invalid strings with more than M sentinels are stored as zero and excluded from minima. Lex offsets are the sum of branch counts over smaller available labels. A mixed-radix capacity code and precomputed offset table give exact O(t) rank. The independent valid-count formula is Σ_(v≥k−M) binom(k,v) times the number of visible-only strings of length v with the given capacities. Every pass asserts both total visited and valid counts for every layer.

Let CAP=32763 or 2147483643 and E=max absolute old score across valid states. Divide each exact minimum by D=max(1,ceil(n² E/CAP)) with mathematical signed floor. Then every stored absolute score is at most CAP and every projection score is a positively scaled lower bound. The implementation uses signed 64-bit coefficient/row arithmetic for n≤1000 and the stated code widths (the physical mass is at most n²). Initialization is the exact minimum of F over each projected queue, scaled by a positive integer; if the visible band is full, R ranges L…p. Otherwise visible free mask gives R exactly.

The same transfer with F=+1 at meter 9 and F=−1 at meter 10 gives a rigorous lower and upper bound on the actual continuation counts, after multiplying by the positive products of divisors and dividing by the initial CAP. For any common block length k, uniform full-queue lower count exceeding the uniform upper count propagates the comparison in k-step increments once the finite base interval is established. Alternatively, if stored nonnegative vectors l and u (the latter is minus the stored negative vector) satisfy M_2 l ≥ alpha l and M_2(-u) ≥ −beta u, then their literal pullbacks satisfy T² l≥alpha l and T² u≤beta u. If alpha≥beta and the scaled empty count bounds at even H and odd H+1 compare, positivity and commutation of T with T² propagate both parities forever. The ratio mode compares newly encoded scores with the previous *chronological* scores, rotating the old full physical index. A downward rounded ratio times the divisor is a valid alpha; an upward rounded ratio times the divisor is a valid beta. Both are rational, computed with denominator 10^6. A zero lower score imposes no extra constraint; a zero upper score requires zero successor upper score. No convergence of a numerical eigenvector is assumed.

The exact C++ implementation is [two_step_grouped_agent68.cpp](../sims/two_step_grouped_agent68.cpp). [Independent literal diagnostic](../sims/check_two_step_grouped_agent68.py) tests every projected row, not just extrema: 628 cases, 2,222 two-step iterations, 976,617 rows **per precision**, across n=3…7, varied visible partitions including pairs/triples, both hazard signs. The generalized implementation subsumes the singleton-only band. The L=8 n=21 meter-10 hazard test at 0.8 does not certify; the coarse L=8 direct count comparison likewise fails for n=14…17. No mathematical counterexample is inferred.

## 3. Exact full-state local integer encoding

A separate lossless representation stores every physical chronological queue, in fixed physical-slot lex order. For each single-slot backward update, fix the other t−1 positions. Let C be the increasing potential vacancy list, including the candidate oldest position. For each candidate x in C, let v_x be the old score after replacing the slot by x, and g_x the gap to next C element (or n). The exact row for old occupant x is

    sum_{y in C} g_y v_y + g_x (v_prev(x)−v_x),

with v_prev=0 at the first element. This is the exact gap-transfer identity used above. Such fibers are disjoint; update in-place after reading the fiber.

Partition the lex array into contiguous blocks determined by the first r **physical** slot values (not current chronological prefix). Each block has B=(n−r)_(t−r) suffix states; there are M0=(n)_r blocks, N=(n)_t scores total. If the updated slot lies outside the prefix, its fibers stay in one block. If inside the prefix, gather the disjoint union of blocks differing only at that slot; the entire union can be read into a small per-thread temporary, then each constituent block independently quantized and overwritten. Old metadata is therefore not needed outside its current processing union. The array rank of a suffix is the usual falling-factorial lex rank. Omitting the updated slot, then inserting candidate x, adds its lex digit contribution and subtracts each subsequent suffix factor for which x is smaller than that fixed position. When x is a missing prefix slot, the suffix rank is simply the rank in the complement ignoring x minus those same suffix factors. Thus every literal queue is visited exactly once and its block-local rank is exact.

At each pass choose a positive integer power-of-two s with s max|decoded|≤2^30−1. The raw integer row is z=floor(s T f/n). In each block let lo=min z, hi=max z, and step=max(1,ceil((hi−lo)/CAP)), CAP=255 or 65535. Store code=floor((z−lo)/step) and metadata (lo,step), both exact integers. Decoding gives lo+step*code≤z, and 0≤code≤CAP. Critically all decoded scores have the SAME global scale despite different block steps: the inductive positive scale is the product of s/n, not the block-local step. Integer row and scaling products are bounded by n(2^30−1); offsets are signed 32-bit, steps unsigned 32-bit. Byte encoding costs N+8M0 bytes, with no second full array. The optimized local reciprocal division uses floor(2^32/step); for 0≤delta<2^32 the estimate is at most one below the exact quotient, corrected by its remainder.

For a full t-prefix from empty, the weight of an exact chronological queue is the product of classical parking gaps. In a fiber, process the other t−1 outcomes in their chronological order from empty. Inserting candidate oldest x first (weight 1) changes a factor only when its baseline next vacant site is x, replacing the gap by the gap to the second baseline vacancy. Thus a single baseline product and numerator/denominator corrections yield every candidate's exact integer prefix weight. The product numerator is bounded by (t!)². Summing weights over all physical queues gives (n+1−t)(n+1)^(t−1); each requested dot asserts this identity. The dot of the raw z scores (before local compression) with these nonnegative weights certifies the finite prefix m=t+h. If min z>0, all further horizons are positive. All arithmetic affecting these signs is integral.

[Optimized fixed-prefix implementation](../sims/block_static_agent68.cpp), [literal diagnostic](../sims/check_block_static_agent68.py): 32 cases, 218 steps, 177,756 state-steps **per precision**; exact comparison of signed row extrema, local quantization, scaling, prefix dot and prefix mass. At n14,t10,r6 the state array plus metadata is 3,649,726,080 bytes. The local run at separator 21/10 checked positive prefix dots for m=21…26 (h=11…16), but a concurrent diagnostic caused an OOM termination before the all-state minimum became positive; this is only finite evidence, not the desired all-length theorem. The fixed-prefix design is much faster than the abandoned rotating-prefix mmap traversal. The code also supports mmap to avoid anonymous-memory failure.

### 3.1 Stronger exact 14-site meter-9 bound

**Theorem (one-sided, all lengths).** For n=14, t=9 and every m>=21, r_9(m)<19/10. Use F=19-10R, the fixed-prefix exact full-state transfer above, r=6 and byte encoding. The exact run has 726,485,760 distinct states, 2,162,160 blocks and 743,783,040 bytes of score storage and metadata. At h=65 the raw all-state minimum is 5,280,406>0. Every requested prefix dot for h=12,...,65 is positive; the smallest is 178,884,504,851,502,783 (at h=21). Each asserted prefix mass is 15,377,343,750. The log gives every integer sign, divisor, and row census. The common scaling and downward decoding induction in §3 therefore give the theorem, with positivity for subsequent horizons propagated by the true nonnegative transfer. This strengthens the previous 21/10 bound. It alone does not close the adjacent 9→10 comparison.

    g++ -O3 -march=native -fopenmp -std=c++17 sims/block_static_agent68.cpp -o /tmp/s68
    OMP_NUM_THREADS=4 /tmp/s68 14 9 6 1 19 10 80 12

[Full integer log](agent68-transfer-logs/n14_t9_static19.log).

A [packed-code extension](../sims/block_packed_agent68.cpp) stores fixed-width codes of 1–8 bits in each independent block, with byte-rounded block boundaries. Extraction reads only the one or two bytes of the requested code within its own block, and encoding writes a contiguous bitstream. It uses precisely the same lower quantization formula, with CAP=2^PACKBITS−1. For 7-bit codes at n14,t10,r7, B=210, stride=ceil(7B/8)=184 and 17,297,280 blocks, total 3,321,077,760 bytes including metadata (instead of 3,770,807,040 for byte codes at r7). The exact literal checker passed 32 cases, 218 steps, 177,756 state-steps for CAP=127. The full n14,t10 run at the improved 19/10 separator is underway; no result asserted yet.

    g++ -O3 -march=native -fopenmp -std=c++17 sims/block_packed_agent68.cpp -o /tmp/p68
    python3 sims/check_block_static_agent68.py /tmp/p68 127
    OMP_NUM_THREADS=4 /tmp/p68 14 10 7 -1 19 10 100 11

## 4. Correlated chronological batching (alternative)

Partition the physical cyclic age slots into consecutive batches of lengths b_j. Retain the unordered occupied set in each batch, forgetting only within-batch order. For a whole block of b consecutive departures, all other batches remain physically occupied by their fixed sets, so their internal order is irrelevant; expand only the active batch's b! orders, apply the literal b transfers while keeping order, then minimize over the active starting order. This is the exact common-completion robust block minimum. Taking a fresh minimum after each single step can only weaken it. The state count is (n)_t/Π b_j!, and fixed other batch sets give disjoint fibers of binom(n−t+b,b) projected states and (n−t+b)_b expanded states. Prefix weights at intermediate phases factor as a product of sums over the inactive batches' internal orders and exact ordered active suffix/prefix factors, because the occupied set before each batch is determined independently of its order. A last-arrival subset DP or direct permutation sum computes these weights exactly. The prototype [batched_transfer_agent68.cpp](../sims/batched_transfer_agent68.cpp) and [literal checker](../sims/check_batched_transfer_agent68.py) matched 14 cases, 88 steps and 7,086 projected-state steps per precision. n14,t10 five pairs (113,513,400 states) and two pairs plus six singletons (908,107,200 states) did not certify the 2.1 separator through H=40. This is useful negative evidence about repeated age-order loss, not a proof of failure of the original inequality.

## 5. Formal/reproduction scope

[Lean 4.36.0-rc2 Std core](../sims/MeteredCorrelated68.lean) checks 16 declarations: weighted signed monotonicity/scaling, local floor and range, common-completion two-step dominance, exact fiber gap correction, correlated polynomial algebra, hidden-extrema inequalities, quadratic difference/endpoint/vertex monotonicity. All reported axioms are subsets of propext, Classical.choice, Quot.sound. The concrete mask/rank coverage, attainable hidden extrema and original parking semantics are the written mathematical bridge plus independent exact external diagnostics; this is not an end-to-end kernel proof of the C++ or any large numerical sign. The split Lean archive contains a .tar.zst inside the joined zip; extract both layers locally.

    g++ -O3 -march=native -fopenmp -std=c++17 -DCHECK_ROWS sims/two_step_grouped_agent68.cpp -o /tmp/g68
    g++ -O3 -march=native -fopenmp -std=c++17 -DWIDE -DCHECK_ROWS sims/two_step_grouped_agent68.cpp -o /tmp/g68w
    python3 sims/check_two_step_grouped_agent68.py /tmp/g68 32763
    python3 sims/check_two_step_grouped_agent68.py /tmp/g68w 2147483643
    g++ -O3 -march=native -fopenmp -std=c++17 sims/block_static_agent68.cpp -o /tmp/s68
    g++ -O3 -march=native -fopenmp -std=c++17 -DWIDE sims/block_static_agent68.cpp -o /tmp/s68w
    python3 sims/check_block_static_agent68.py /tmp/s68 255
    python3 sims/check_block_static_agent68.py /tmp/s68w 65535
    g++ -O3 -march=native -fopenmp -std=c++17 sims/batched_transfer_agent68.cpp -o /tmp/b68
    g++ -O3 -march=native -fopenmp -std=c++17 -DBYTE sims/batched_transfer_agent68.cpp -o /tmp/b68b
    python3 sims/check_batched_transfer_agent68.py /tmp/b68 65534
    python3 sims/check_batched_transfer_agent68.py /tmp/b68b 254
    lean sims/MeteredCorrelated68.lean

Use the non-CHECK_ROWS group binary for large runs. The count mode b=0 retains all horizons and supports RATIO_FROM for rigorous rowwise growth-factor comparisons. Avoid running multiple memory-heavy exact full-state tasks simultaneously on a 4 GiB runner. No new complete-original count or independent review is asserted.
