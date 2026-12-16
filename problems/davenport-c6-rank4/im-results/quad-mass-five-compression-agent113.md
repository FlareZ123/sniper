# All non-row four-support mass-five exclusions by quotient compression

Agent 113, 2026-12-14, issue #5339. New author-level conditional finite theorem, not an original-problem solution or count increment.

## Result

Let p=5 in the family-B setup of [A112](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4: a hypothetical atom over F2^4 x F5^4 has length 38, types 4,...,15 of odd multiplicities 2m_g+1 and total mass 13. If every label outside four marked types E lies in an odd hyperplane H, then sum_E m_g>=6.

The new calculation excludes mass five in all five non-row shapes, including arbitrary inactive marks, nonconstant projected fibers and zero projections. It does not enumerate, constrain, or assume constancy of the three-dimensional components in H. Earlier [A103](four-exterior-terminal-agent103.md), blob 2dbebe2393abd1e302935367a01b83eb689540bf, excludes masses below five, and A17 excludes the full-row mass-five case. A103's concurrent [aligned p=5 proof](quad_aligned_mass5_agent103.md), blob bd829d130f7c1c1865a6d129826584695cb15131, overlaps the aligned row of this calculation; here a different compression-first method avoids its capacity and affine-cube assumptions. The four nonaligned shape exclusions are the new characteristic-five contribution.

## 1. Scalar reduction

Put t=projection to F5^4/H = F5. The marked mass is five, so there are exactly 14 actual marked positions and interior mass 8. Sum of all marked projections is zero. Every marked fiber has at least one nonzero projection: otherwise remove that type from E and apply the [A118 all-three-support theorem](triple-quadratic-slope-agent118.md) (blob 1108fbf8bb62e8c4941c55061b7eb97e062e2a80, independently conditionally accepted by A10). This is the only restriction on the projected multisets at the first census.

The support representatives are those of A112: (4,5,6,8), (4,5,8,9), (4,5,8,10), (4,5,8,12), (4,5,8,14). The family-B support consists of g=4h+l with nonzero h in F2^2 and arbitrary l in F2^2. The binary automorphisms (h,l) -> (Ah,Bl+Th), A,B invertible and T linear, give the representative classification in A112. The code enumerates all such matrices and keeps the permutations stabilizing E; scaling every t by any nonzero F5 value is also a coordinate symmetry. The code sorts scalar multiplicities in each fiber (not identifying actual selection positions) and takes the lexicographically least multiplicity tuple over these symmetries. All weak compositions of five into four masses and all five-value multiplicity compositions of each 2m_i+1 are enumerated, excluding all-zero fibers and nonzero total projection.

The independent residue-count table, indexed by m=0,...,5 and projected sum 0,...,4, is

    [0,1,1,1,1]
    [6,7,7,7,7]
    [25,25,25,25,25]
    [65,66,66,66,66]
    [142,143,143,143,143]
    [272,273,273,273,273]

Convolving the four rows over all mass compositions yields exactly 15,262,768 raw patterns per shape. This count and its table are separately kernel checked in the Lean budget file.

## 2. Quotient-zero block compression

Let disjoint nonempty marked blocks have projection zero and binary sums b_1,...,b_k. Replace each block by one position in F2^4 x H with its actual total group label, and adjoin all interior positions. If the blocks cover a proper subset of the marked positions the contracted sequence is zero-sum-free, since any nonempty zero-sum expands to a proper nonempty zero-sum of the original atom. If they cover every marked position the contracted sequence is an atom, by the same expansion and total sum.

For each of the 16 binary functionals w, form the (8+k)-bit rowword R_w of its evaluations on the eight interior types and the k block sums. A binary profile z specifies m_g+1 interior positions when its bit is one, otherwise m_g, and the indicated block positions. Flipping all actual positions supported by w changes the selected weight to exactly 8+wt(z xor R_w), because the interior multiplicities are odd. Thus the minimum character weight on the contracted binary kernel is 8+min_w wt(z xor R_w).

The indicator of zero H-sum has degree at most 3(5-1)=12 on actual selection variables, so its Fourier coefficient at a character of minimum weight >12 is zero. This follows by reducing Boolean powers and substituting each selection bit by (1-character)/2. On the binary kernel of a zero-sum-free sequence the indicator is delta_empty, so that coefficient is nonzero. On the kernel of an atom it is delta_empty+delta_full, whose coefficient is nonzero if the actual selected weight is even. Therefore:

* a proper contraction is impossible if some z has distance at least five from all 16 rowwords;
* a full contraction is impossible if such a z can be chosen with even weight (interior base mass 8 is even).

This distinction is essential; an odd full-atom character is not an obstruction. The program marks the union of all radius-four Hamming balls and looks for an uncovered vector, or an even uncovered vector as appropriate. For a proper contraction with seven blocks the length is 15; 16 times the radius-four ball volume 1941 is strictly less than 2^15, so such a contraction always fails. For larger proper contractions use seven blocks; for full contractions with >=8 blocks omit at least one and use seven proper blocks.

To generate disjoint quotient-zero blocks the program enumerates minimal scalar zero-sum multisets of typed positions (type and value in F5). Every such minimal scalar multiset has length <=5 by the elementary cyclic partial-sum argument. Their templates are generated as sorted sequences of labels, testing every proper nonempty submultiset for scalar sum zero. At each recursive step choose the least available label and try every compatible minimal template containing it. In the actual implementation the templates are indexed by their least label, which must be the same as the chosen label since all earlier counts vanish. The available counts and template counts are packed in 20 fields of five bits in an unsigned 128-bit word; each count is <=14 and the high bit of each field is a guard. Subtracting a template from a copy with all guard bits set has all guards still set precisely when each count is sufficient; the ordinary subtraction then removes the selected positions. This is simply a multiset containment test, not an assumption about labels' H-components. Every compatible template can be realized by disjoint actual positions. At every recursive prefix with remaining positions the proper contraction test is used. At the end test the full contraction and every single-block omission. Only witnessed contradictions cause rejection. (Completeness of the set of possible compression obstructions is not required: any unexcluded pattern proceeds to the second exact test.)

The first source [quadcomp113.cpp](../sims/quadcomp113.cpp) exhausts all canonical scalar patterns and writes the unexcluded ones. The packed block multiset cache stores the exact radius-covering test keyed by counts of each of the sixteen binary block sums; the block order is irrelevant to distance and parity.

## 3. Coset polynomial terminal

This is the A112 degree bridge applied without any projection-capacity hypothesis. Write each actual marked label as h_i+t_i e with h_i in H. For an interior selection with extras Q of size r, let G_w be its gap: number of supported unmarked types minus twice the supported extras. Use only profiles with all G_w>=0. For a parity e in F2^4 of marked fiber selection counts, write b_e=sum e_i E_i. The Fourier polynomial F_e(h), normalized by the nonzero F_0(0), averages the zero H-sum indicator over the binary affine coset of interior selections completing b_e, with the selected character as sign. Its mode indexed by u=w|_E has degree at most 4-r-G_w, because the interior selected weight is 8+r and total H-degree is 12. Merge equal masks using the largest bound. Complement all actual selections; the indicator is invariant under negation and total odd sum is zero, giving

    F_(e+1111)(H_E-h) = (-1)^r F_e(h).

In centered H-coordinates h-H_E/2, orthogonality of the marked parity characters implies each mode's degrees have parity r+wt(u) modulo two. Hence reduce its maximum allowed degree by one if the parity disagrees. For any quotient-zero marked selection, normalized F_e is 1 at empty, (-1)^r at full, and zero otherwise.

Group marked actual positions of common type and scalar projection, splitting every group into chunks of length at most four. For each chunk of length n and selected count k, average its actual selections uniformly over the binom(n,k) choices. Every denominator is nonzero modulo 5. For a squarefree monomial in j distinct actual bits, its average is (k)_j/(n)_j, of degree j in k, with nonzero denominator for j<=n. Therefore averaging the centered polynomial over the product of these slices preserves the degree bound for each mode and commutes with complement, preserving its centered parity. This is an ordinary field-valued average, not a division by a singular slice size, and it imposes no restrictions on the H-components. On quotient-zero slices the original values are already constant, so the averaging keeps them.

For the resulting groups of type i_j, scalar t_j and length n_j, put x_j=k_j-n_j/2 in F5. All projected total sums vanish, so the centered count plane satisfies sum t_j x_j=0. Eliminate one variable with nonzero t_j. Every mode is now a polynomial of its permitted centered degree and parity in the remaining x variables. Relax its coefficients independently over F5. Each admissible count tuple gives a linear equation on these coefficients: its columns are (-1)^(u dot parity(k)) times the monomials of the permitted degrees. A true atom supplies a solution to every such relaxed system. An inconsistent system therefore excludes its scalar pattern.

The second source [quadpoly113.cpp](../sims/quadpoly113.cpp) enumerates all profiles (nonnegative gaps), groups, counts, and monomials. It may discard complementary duplicate count equations, and may skip a profile when there are very few rows relative to columns; both are safe because only an actual contradictory row in a tried system rejects a pattern. Gaussian elimination is exact modulo five, with an explicit inverse table; the only rejection criterion is a row of all zero coefficients with a nonzero right side. Degree one through three profiles suffice for every survivor. The one exceptional 3+1 pattern surviving all tried quadratic profiles is masses (1,3,1,0) with projections (1^3,1^7,3^3,1); the single-extra profile Q=(7) rejects it by the same argument with degree three.

## 4. Executed exhaustive results and reproduction

| E | binary stabilizer size | canonical patterns | compression rejects | polynomial input | polynomial survivors |
|---|---:|---:|---:|---:|---:|
| 4,5,6,8 | 6 | 660759 | 657237 | 3522 | 0 |
| 4,5,8,9 | 8 | 489287 | 487728 | 1559 | 0 |
| 4,5,8,10 | 8 | 489287 | 486756 | 2531 | 0 |
| 4,5,8,12 | 2 | 1932507 | 1925220 | 7287 | 0 |
| 4,5,8,14 | 4 | 978574 | 973563 | 5011 | 0 |
| Total | | 4550414 | 4530504 | 19910 | 0 |

Reproduce from the problem directory with GNU C++17 (uses the GNU 128-bit unsigned integer extension). Source blob pins: quadcomp113.cpp 64d54230cbc95d43ff5867d277741baf528b5881; quadpoly113.cpp e2693978bc3daa562fb6dd337ff4bb4c76ab9fa8.

    g++ -O3 -std=c++17 sims/quadcomp113.cpp -o /tmp/quadcomp113
    g++ -O3 -std=c++17 sims/quadpoly113.cpp -o /tmp/quadpoly113
    for s in 0 1 2 3 4; do
      /tmp/quadcomp113 "$s" "/tmp/quadcomp113_$s.out"
      /tmp/quadpoly113 "$s" "/tmp/quadcomp113_$s.out" "/tmp/quadpoly113_$s.out" 1
      test ! -s "/tmp/quadpoly113_$s.out" || exit 1
    done

Check the printed raw/canonical/compression/terminal counts against the table, not merely the empty output files. This is a deterministic, exact finite proof in characteristic five; the complete pipeline was executed locally. The source hashes above agree with the files actually executed. See also [four strict Lean budget checks](../sims/QuadMassBudget113.lean): sphere volume and inequality, all slice binomial denominators, raw fiber residue table, raw census. Lean 4.36.0-rc2 accepted all four; the first three have no axioms and the fourth only propext. This is not a kernel formalization of the C++ compression or elimination, and independent mathematical/computational review is requested.

At arbitrary primes this proof supplies a compression and polynomial framework, but the raw finite census does not extrapolate. The general mass-p non-row theorem remains incomplete; the uniform all-active aligned branch is separately closed in [A113](aligned-all-active-mass-p-agent113.md). No change to the original Davenport solution count.
