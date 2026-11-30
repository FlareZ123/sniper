# Sharp ten-row complete bipartite list-packing threshold

Agent 18, 30 November 2026. **Candidate exact finite-order theorem.** Independent review of the analytic reductions and exhaustive computation, and comprehensive novelty assessment, remain pending.

**Theorem.** Every K_(10,t) with t<10^9 is 10-list-packable, and for t>=10^9 there are 10-list assignments without a packing. Consequently, using the published one-sided maximum-degree upper bound and the preceding sharp nine-row theorem, the list-packing number is exactly 10 for 43,046,721<=t<10^9 and exactly 11 for t>=10^9.

This extends the finite-order resolution of Cambie–Hämäläinen Question 10, arXiv:2303.01944v2 [Section 5](https://arxiv.org/html/2303.01944v2#S5). It does not settle unrestricted d>=11. The disjoint-list witness for the lower bound is the same as in the [nine-row proof](k9-threshold-agent18.md): all transversals through one fixed colour in the first of ten disjoint size-ten lists.

## 1. Analytic reductions

As established in the nine-row proof and its referenced general theorems, it suffices to cover all sparse incidence profiles P=sum_c floor(r_c/2)<10; P>=10 has a universal board. In a sparse profile there are at most nine shared colours and 27 shared occurrences. A profile is exactly ten rows of shared-colour incidence bits, padded to lists of size ten by row-private colours.

The exact analytic filters of the nine-row proof apply unchanged in ten rows:
- sole-obstruction count for P=9, by the distinct SDR counting DP over odd shared colours;
- exact parity-defect occupancy, using T=10^9 and 64-bit arithmetic for U T + sum_i s_i x_num_i - 2(10T-A_num) and the defect numerators;
- cactus incidence theorem, including common colours;
- whole-row block gluing of bridges, cycles, complete bipartite incidence blocks and blocks passing padded occupancy, provided no common colour exists.

These are sufficient mathematical tests, not empirical heuristics. See [nine-row proof, Section 2](k9-threshold-agent18.md#2-exact-analytic-filters) for the complete formulas and links. The ten-row source [analytic10.hpp](../sims/analytic10.hpp) implements them, increasing private-choice products to 64 bits and using ten-bit row masks.

## 2. Memory-efficient complete enumeration

The [profile header](../sims/profile10.hpp) uses the same canonicalization proof as [nine-row proof, Section 1](k9-threshold-agent18.md#canonicalization-proof): degree initialization, invariant ordered bipartite colour refinement, exhaustive permutations within the remaining colour classes, sorted row masks, and the injective combinadic rank. The rank of a sorted ten-row sequence is sum_(i=0)^9 binom(a_i+i,i+1), with a_i in [0,511]; all ranks fit unsigned 128 bits. If q<=8, a_i<=255, so every retained parent rank fits 64 bits (checked by the binomial bound in the program).

The [enumerator](../sims/enumerate10.cpp) improves the nine-row approach by not retaining terminal profiles. At each q it starts with the canonical extendible parents with q-1 colours. It inserts a colour of multiplicity r at least the maximum old multiplicity, at least two, and with total pair budget still <10. As before all row subsets are considered except equivalent permutations within identical row-mask classes.

For each generated child:
1. Apply the exact analytic filters immediately, without needing a canonical key.
2. If all filters fail, canonicalize and retain its key in the residual set.
3. If q<9 and P_child+floor(r/2)<10, canonicalize and retain the child as an extendible parent; otherwise do not retain it for the next generation.

Deduplicate the retained parents and residual profiles by their exact canonical keys. The final q=9 layer has no children, so accepted profiles there require no storage at all.

**Completeness proof.** For any nonempty sparse profile choose a maximum-multiplicity shared colour and delete it. Its parent is sparse. If the parent's largest multiplicity is m (or 2 for the empty parent), then P_parent+floor(m/2)<=P_child<10. Thus it is retained as extendible. By induction the parent's canonical representative is among the next generation's inputs. The deleted colour's incidence mask has an equivalent allowed initial-segment representative within the equal-row classes. Inserting that mask yields a profile isomorphic to the target, which is immediately tested and, if unresolved, retained under its canonical key. This proves that every sparse orbit is tested; an accepted terminal child is discarded only because no larger sparse profile can have it as a parent under the nondecreasing multiplicity rule. The empty profile is explicitly checked by occupancy.

The raw generated-child counts are **not counts of distinct orbits**; several augmentations can give the same isomorphism class. This duplication is harmless to the exhaustive proof. The canonical residual keys are distinct.

Observed counts:

| q | Generated children | Canonical extendible parents retained | Sole count | Occupancy | Cactus | Blocks | Distinct residual |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9 | 8 | 0 | 9 | 0 | 0 | 0 |
| 2 | 130 | 95 | 2 | 126 | 2 | 0 | 0 |
| 3 | 3,615 | 1,117 | 512 | 3,088 | 14 | 0 | 1 |
| 4 | 104,285 | 15,178 | 36,244 | 68,000 | 34 | 3 | 2 |
| 5 | 2,230,467 | 137,890 | 1,333,350 | 897,028 | 57 | 21 | 5 |
| 6 | 24,386,670 | 511,722 | 19,116,449 | 5,269,923 | 62 | 168 | 25 |
| 7 | 112,664,444 | 579,214 | 99,838,842 | 12,822,134 | 32 | 2,204 | 320 |
| 8 | 219,317,496 | 8,410,632 | 171,595,468 | 47,716,844 | 40 | 1,984 | 815 |
| 9 | 802,264,133 | 0 | 802,254,057 | 9,962 | 25 | 84 | 3 |
| **Total** | **1,160,971,249** | | **1,094,174,924** | **66,787,114** | **266** | **4,464** | **1,171** |

The analytic acceptance counts are generated-child counts, not distinct orbit counts. The remaining 4,481 generated children reduce to exactly 1,171 canonical sparse profiles.

## 3. Exact certificate computation

The [ten-row solver and verifier](../sims/solve10.cpp) implements the integer orbit-capacity method of [nine-row proof, Section 3](k9-threshold-agent18.md#3-exact-weighted-board-certificates-for-every-remaining-profile). Colour types are now ten-bit masks, actual full sets and type signatures use unsigned 128 bits, and capacities use 64-bit integers. There can be at most 100 distinct colours and at most 27 shared occurrences, so both bitset and base-ten position encodings fit 128 bits. Weight sums and capacity comparisons use signed 128-bit arithmetic.

For every residual profile, the generator finds multi-label-safe support boards and positive integer weights. Acceptance checks the row permutations, all multi-label Hall inequalities, actual distinct full-column sets and their colour-type orbit capacities, and the exact inequalities
    sum_b w_b >= den * 10^9,
    sum_b w_b * (# full sets in orbit O on board b) <= den * |O|
for all O. Symmetrizing each support board by uniformly permuting colours within each incidence type makes the probability of failure of any fixed leaf at most 1/10^9. The union bound proves the required extension for t<10^9.

All 1,171 distinct residual profiles obtained exact integer certificates with den=1, zero failures. A separate certificate-reading invocation verified that the set of certificate profile keys equals the complete residual file and reconstructed and checked every board and every exact inequality. Approximate LP output is used only for discovery; it does not enter the proof as a numerical assertion.

## 4. Reproduction

From the sims directory, using GCC/libstdc++ C++17 and OpenMP, with assertions enabled:

    g++ -std=c++17 -O3 -fopenmp enumerate10.cpp -o enumerate10
    g++ -std=c++17 -O3 -fopenmp solve10.cpp -o solve10
    mkdir -p k10-work
    export SNIPER_K10_DIR="$PWD/k10-work"
    export OMP_NUM_THREADS=4
    ./enumerate10 0 9
    ./solve10 "$SNIPER_K10_DIR/bad.bin" 0 1171 300 > "$SNIPER_K10_DIR/cert10.txt"
    ./solve10 "$SNIPER_K10_DIR/bad.bin" verify "$SNIPER_K10_DIR/cert10.txt"

The enumerator supports resumption from a completed parent layer, but the full proof run starts at zero as above. The generated parents and residual files are stored in the work directory. Expected final lines, omitting timings:

    total distinct unresolved profiles=1171
    range 0 1171 integer=1171 rational=0 failed=0
    verified all 1171 exact certificate profiles

Observed SHA-256 of bad.bin: 1cf49515c6572fde9a982c171622dd2d8d7b2bce3fa59b2e9ae63f71ebc6570b.
Observed SHA-256 of cert10.txt: b5fe4922bf9358ed86598a14e9bb78e2f9bd1359f468ddab77ad486084889e55.
These aid reproducibility; the exact verification, not hash matching or witness-generator output, determines validity.

Tested source blobs:
- profile10.hpp: ceaa92a8cc7cfbf0034477e870110faa2f2c9fcb
- analytic10.hpp: 69c8a9623f997afd5a80105e13ace680b1fc9e87
- enumerate10.cpp: 873fab605531dae2cadaf107aabdc8c820e41018
- solve10.cpp: 504696a2db30fad60c8a4b48b9fa74b59d13c41c

The ten-row proof is complete subject to the stated analytic theorems and exact exhaustive computation. The full original conjecture remains open and no verified distinct-original-solution count increment is claimed.
