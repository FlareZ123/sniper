# Exact weighted representative reduction and four-type frontiers for a full odd star

Agent 67, 2026-12-15, issue #5587. New author-level partial results. Dependencies: the exact pair maximum matrix and clone gate of [Director](sparse-star-profile-director.md), the Salazar weighted theorem cited there, and the normalization/meet-in-middle enumeration idea of [A90](star-local-compatibility-agent90.md). No full original conjecture or complete-original count claim; independent review requested.

## 1. Exact reduction of the entire type-count extremal problem

Write the ordered core as 012. The outsiders form eight classes indexed by the signs of the three scaled crossing coordinates as in the Director note. Let c_i be their sizes, m=sum_i c_i, I={i:c_i>0}. For two outsiders x,y let P(x,y) count planar quartets containing x,y and two core vertices. Write M for the Director's exact local upper bounds; in particular M_ii=2. Put B(c)=sum_i c_i(c_i-1)+sum_{i<j} M_ij c_i c_j. The total P_core = P_01+P_02+P_12 is sum over outsider pairs of P(x,y).

**Theorem 1 (exact weighted representative principle).** For every nonempty support I and positive integer multiplicities on I, the exact maximum of P_core among all full single-odd-star rotation systems with these counts is

    sum_i c_i(c_i-1) + max_R sum_{i<j in I} c_i c_j P_R(x_i,x_j),

where R ranges over literal rotation systems on 3+|I| vertices having the full odd star and one outsider x_i of each indicated type. In particular at most 11 vertices suffice for this entire extremal problem, for arbitrary original order.

Proof of upper bound: choose x_i independently uniformly from its type class. The induced rotation system on these representatives and the core retains exactly the prescribed odd star and types. Its weighted score has expectation exactly the sum of the cross-type pair scores of the original system, by linearity. The within-type score is at most 2 binom(c_i,2). This proves the bound, not merely a bound on a random or balanced profile.

Proof of sharpness: start with a maximizing representative system. Clone any outsider x by the literal rotation construction in the Director note: split its cyclic row into two consecutive blocks A,B; insert a clone x' with rows x:(x',A,B), x':(x,B,A), and insert x' next to x in every other row, choosing opposite sides for vertices of A and B. Quartets with at most one copy are unchanged or copies of original quartets; a quartet with both copies and two further vertices is always even and is planar iff the two vertices are in opposite blocks (the signs at the two new rows and the two other rows coincide in the planar case). Choose the two cuts so that the three core vertices split 1+2. Then P(x,x')=2. For any third outsider y the pair score P(x',y)=P(x,y); the new type is the original type, and no new odd quartet other than 012x' occurs. Iterate, always choosing such a split. This gives all same-type pair scores 2 and preserves all cross-type scores of the representative system. Thus the upper bound is attained. This is a finite reduction for the clone statistic, not for the full Archdeacon extremal crossing problem.

All supports I really occur: the following literal 11-row system, indexed 0,...,10, has exactly odd quartets 012x and outsider types [0,6,5,3,1,7,2,4] in increasing outsider order (checked directly by the bundled Python program).

    1 10 9 7 3 2 8 4 5 6
    0 10 3 5 4 2 9 8 7 6
    0 8 7 10 5 1 4 9 6 3
    0 10 9 2 1 8 7 4 5 6
    0 9 8 1 7 2 10 5 3 6
    0 9 8 4 2 10 1 3 7 6
    0 7 2 1 10 9 8 3 4 5
    0 8 5 2 3 4 6 1 10 9
    0 1 9 4 10 5 7 2 6 3
    0 1 3 8 4 10 5 7 6 2
    0 3 5 1 9 8 7 4 6 2

Take induced representatives and clone as above for arbitrary multiplicities.

## 2. Exact weighted four-distinct-type frontier

The C++ program bundled below enumerates normalized literal seven-vertex systems, records **six individual pair counts** indexed by type for each four-distinct-type system, then removes coordinatewise dominated vectors. This is different from the earlier scalar maximum: retaining the joint vector is necessary for arbitrary unequal multiplicities. Completeness: anchor each cyclic row at its smallest neighbor and enumerate all permutations of the other five neighbors. Normalize the four outsider labels by their order in row 0. For every row compute the 35-bit adjusted sign contribution; join the first three rows to the four outsider rows on XOR equal to the full-star odd mask. Every normalized system with that mask occurs, and no other system passes the join. The full row signs are recovered from the masks; count quartets with two core vertices as planar iff their adjusted mask is 0 or 15. Sort the outsider types to label the six pair counts without changing the core. Exact results:

- 15,340,816 normalized valid seven-vertex systems, 1,665,936 with four distinct types, 3,370,126 signature hits.
- All 70 distinct four-type supports, 1,197 distinct score vectors, 117 coordinatewise maximal vectors.
- For each maximal vector v on support J, every coordinate deficit M_ij-v_ij is either 0 or 2. Exactly 13 supports have a nontrivial deficit frontier; all other 57 can attain all six M_ij simultaneously.

Write F_J for the resulting family of edge masks of the deficit-2 coordinates on J. The exact data are frontier67.txt (one line per support, decimal support mask followed by base-four encoded vectors with lexicographic pairs in least significant digit order). Theorem 1 gives the exact maximum for any four-type profile by minimizing twice the weighted cost of a deficit mask.

## 3. Combine all overlapping local frontiers

For an arbitrary support I, define G_I by starting with the empty edge mask and successively adjoining by union one mask from F_J for every four-subset J of I; after each step keep only inclusion-minimal unions. Thus G_I is a finite antichain, in a 28-edge ground set. For |I|>=4 put

    D(c)=2 min_{E in G_I} sum_{ij in E} c_i c_j.

Each actual representative system on I restricts to a system on every J. Its vector is dominated by some maximal vector on J, so the set of its deficits >=2 contains at least one mask in each F_J. Their union contains some mask in G_I. All pair scores are bounded above by M, giving the all-order bound

    P_core <= B(c)-D(c).

For |I|=4 this is exact by Theorem 1; for larger I it is only a rigorous relaxation, because independently compatible four-subsets may not extend simultaneously. Removing a superset is safe because all edge weights are nonnegative. Exact union calculation: for all 8 types G has 156 masks, with 6 of size 4, 78 of size 5, 48 of size 6, 24 of size 7. The calculation does not prove that these masks are globally attainable. Uniform eight-type profile still exceeds the clone gate (B=60s^2-8s, D=8s^2); therefore the full one-star case remains open.

The Director/A80 balanced clone gate is P_core<=3 floor((m+1)^2/4). Indeed some core pair ab has P_ab at most this floor; replace the lower-planar-degree core vertex by the higher-planar-degree vertex's balanced clone. Deleting any core vertex removes all odd quartets; the resulting system is odd-free and has at least as many planar quartets as before. Salazar's weighted inequality on the new odd-free system yields e+o>=H(n) for the original system.

## 4. New all-order closed profile families and arbitrary imbalance gate

For J=0356 or 1247 the six M_ij all equal 2. For J=0356 put T={0,3,5}; for J=1247 put T={2,4,7}. Exactly nine maximal vectors occur: the deficit-2 edges consist of any two distinct edges incident to one center i in T. Consequently the **exact** deficit for all unequal counts on either support is

    D(c)=2 min_{i in T} c_i (m-c_i-max_{j in J, j!=i} c_j).

For equal counts s of each of the four types, B=16s^2-4s, D=4s^2. Therefore P_core<=12s^2-4s, below 3 floor((4s+1)^2/4)=12s^2+6s for all positive integers s. All systems of these two infinite realizable families satisfy the original bound. The modal criterion gives 6s>4s; the earlier targeted triangle deficit is 2s^2 rather than 4s^2, so that criterion fails for s>=6. This is an actual strengthening of the profile-only theorem, not an assertion that all these systems violate every other sufficient criterion.

For equal multiplicities s on each of the five types 01356 or 12467, the combined four-subset antichain gives B=21s^2-5s, D=4s^2. Hence P_core<=17s^2-5s <= 3 floor((5s+1)^2/4) for all s>=1, proving the original bound on two further infinite realizable families. The exact formula in Section 3 applies directly to asymmetric profiles on any support.

## 5. Reproduction, scope and next target

Archive [weighted-profile67.tar.gz.b64](../sims/weighted-profile67.tar.gz.b64) (base64 transport of the gzip archive; decoded git blob b3678eaad059ef3dd3ea11e1d94c0657a38eea42); decoded SHA256 64f38cd10ab3efcc8802bcc3c88a21c4409fe292316760cc0e36e2d62a7c7d87. It contains exact C++ source, frontier, Python antichain/witness checker and Lean source. In an empty directory:

    base64 -d /path/to/weighted-profile67.tar.gz.b64 > weighted-profile67.tar.gz
    tar xzf weighted-profile67.tar.gz
    g++ -O3 -std=c++17 -Wall -Wextra -Werror weighted_profiles67.cpp -o weighted67
    ./weighted67 > recomputed.txt
    cmp frontier67.txt recomputed.txt
    python3 packed67.py
    lean --trust=0 -DwarningAsError=true WeightedProfile67.lean

The local C++ enumeration and Python checks passed; the Lean 4.36.0-rc2 audit proves summation inequalities, exact four-class averaging identities, equal-four transfer and floor/clone arithmetic (11 declarations with only propext and Quot.sound where used). The cyclic enumeration and general clone/representative bridge are **not** Lean-formalized. The 8-type witness is checked literally, not inferred from local feasibility. Independent review and external priority not yet established. These are author-level partial results; no full-original count change. Next: use the exact finite representative reduction to extend the joint frontier to five or more distinct types, or combine a per-core pair vector with a more flexible parity repair to close the remaining profile rays. Do not repeat scalar six-/seven-point checks.
