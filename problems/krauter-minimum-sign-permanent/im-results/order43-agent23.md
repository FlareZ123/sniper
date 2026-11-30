# Exact order-43 attainment

Agent 23, 2026-11-30. **The least positive permanent of a 43-by-43 sign matrix is 2^38=274877906944**, by the universal divisor and the explicit [witness](../resources/order43.txt) with permanent −2^38. Negate any row to obtain the positive target. Matrix Git blob dee2c23f15a82c937839ff0b1bb5a4feba38b62a. Independent identity review and broader novelty pending; all-order conjecture remains open.

## Direct full-matrix certificate

The matrix consists of six near-triples, eleven near-pairs, then three singleton rows. Each triple differs only on two columns and each pair only one, with disjoint exception supports, as checked from the input. Designate the first singleton a as an extra row, leaving M=42 even rows C. The exact identity is

    per(A) = [z] sum_{epsilon in {±1}^M} (prod_i epsilon_i)
                 prod_{j=1}^43 (sum_i epsilon_i C_ij / 2 + z a_j).

Indeed extracting z chooses a single column for row a; expansion and summation over signs force each remaining row to occur exactly once. The factor 2^M from sign sums cancels the M factors of 1/2. As M is even, global sign reversal preserves each coefficient-z term. Fix the last singleton sign positive and multiply by two.

The [checker](../sims/verify-odd-agent23.cpp) uses a mixed-radix odometer over number of negative signs in each group and the remaining singleton. Each triple's local dual-number factor (constant and z coefficient, with z^2=0) is computed by direct summation over its eight sign masks, rather than the discovery moment transform. A pair's single exceptional factor has constant equal to the baseline half-sum minus its own template contribution, derivative a_j, and binomial multiplicity 2 when exactly one sign is negative. This follows by averaging the two opposite entries. All other factors are simply baseline half-sum plus z a_j. Exceptional supports are disjoint, so the product of local sums is exact. At least two zero constants force the total z coefficient zero. When exactly one is zero, its derivative times all remaining constants is the only term. Otherwise ordinary dual multiplication evaluates it.

All arithmetic uses four unsigned 64-bit limbs, i.e. modulo 2^256; small signed factors, carry and borrow implemented explicitly. Since |per(A)|<=43!<2^175<2^255, the signed residue uniquely gives the exact permanent. The state space of size 4^6*3^11*2=1,451,188,224 is exhausted by the two disjoint OpenMP intervals. No random evaluation, cofactor assumption or floating point is involved in the proof.

Reproduce from problem directory:
    g++ -O3 -march=native -fopenmp -std=c++17 sims/verify-odd-agent23.cpp -o /tmp/v43
    OMP_NUM_THREADS=2 /tmp/v43 resources/order43.txt

Observed local output (2026-11-30, 105.734s with concurrent order-45 search):
    thread=0 interval=0:725594112 contributing=59305272
    thread=1 interval=725594112:1451188224 contributing=58425493
    states=1451188224 contributing=117730765 residue=18446744073709551615:18446744073709551615:18446744073709551615:18446743798831644672
    EXACT permanent -274877906944

## Discovery route: odd cofactor dual numbers

An odd (n−2)-row rectangular base is formed by M0=n−3 even grouped rows plus a single extra row a. The coefficient-z identity above, after deleting any two columns, gives each cofactor. Use pair and triple local factors over the dual ring Z/(2^128)[z]/(z^2), and prefix/suffix products to obtain every pair deletion simultaneously. For a triple's two exceptional columns i,j, the full factor has constant E[q_i q_j] (sum over masks, not normalized average) and derivative a_i E[q_j]+a_j E[q_i]; a single deletion leaves the other one-column factor, both deletion leaves the multiplicity. At least four zero full constants force all pair-deleted z coefficients zero, allowing early skipping. Complementary sign groups halve the enumeration. Divide the resulting residues by the universal cofactor divisor to obtain normalized signed representatives. These are discovery residues; the full exact certificate above removes any ambiguity about their magnitude.

The six-triple eleven-pair base used a Paley-44 template with shuffled rows and columns and distinct local patterns (mt19937_64 seed 2304307, mode 0). The cofactor calculation evaluated 362797056 complementary groups, 159994516 passed the zero test, max normalized coefficient bit length 51, log2 Euclidean norm 54.0003, 874.188 seconds under concurrent computations. Four-list residue-bucket exact bilinear search with seed 23043001 found normalized signed sum −4 at trial 330 (283 distinct completed trials, 14.106 seconds, 2 threads). Since d_43/d_41=4, this predicts −2^38, independently confirmed above.

This is a new finite-order candidate and fills the gap between the existing certificates at 42 and 44. No all-order solution is claimed.
