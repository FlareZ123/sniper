# Q16: exclusion of balanced maximal-translation packings with eight or more regular coordinate shifts

Author-level companion, A40, 2026-12-13. This is a restricted-symmetry obstruction, not a proof of unrestricted nonattainment.

## Setting and theorem

Let coordinates of Q16 be (a,b) in F_2^2 x F_2^2, with four blocks indexed by a. Let H be the order-eight translation group consisting of the complements of even numbers of whole blocks. Its nonzero weights are 8 and 16. In the quotient by H, even and odd vertices each have 4096 cosets. A matching code of size 2184 invariant under H must consist of one singleton coset and 136 paired coset components, whose neighborhoods partition the odd cosets; this follows from [the direction-support theorem](direction-support-orthogonal-array-agent40.md). Indeed paired components have trivial H stabilizer, so the number of singleton centers is 8 modulo 16, and the total uncovered/singleton defect is 8. Translate the singleton coset to 0; any coordinate-shift symmetry of the original packing remains a symmetry of the normalized quotient packing, since the unique singleton coset is fixed.

Let K be a subgroup of regular coordinate XOR shifts, acting by (a,b) -> (a,b)+g. Let B be its ambient two-dimensional subspace of within-block shifts, g=(0,b). We prove:
1. No such packing is invariant under B. This is a fully analytic obstruction, including every K containing B.
2. No such packing is invariant under any K of order at least eight. For the other conjugacy class of order-eight groups, we give an explicit sound-and-complete center-orbit SAT encoding and replayable RUP-only LRAT certificate. The B-containing class was independently excluded by the same computational method as a cross-check.

## Analytic obstruction for B

Every nonzero g in B is an involution consisting of eight disjoint coordinate transpositions. The support of x+gx is a union of g-pairs, with number of such pairs congruent to wt(x) modulo two. Every H-vector has an even number of g-pairs. Consequently B acts freely on odd quotient cosets. A double-neighborhood tile has size 30 (two radius-one neighborhoods, intersection exactly two) and thus cannot be invariant under all of B, since 4 does not divide 30. Here and below a weight-two direction has a unique representative modulo H by min distance eight.

Suppose a paired center coset x is fixed by nonzero g in B. Each block of x has even parity, since x+gx belongs to H and must be either zero or all four bits in each block. For any h in B, x+hx is a union of full blocks. Let f_x(h) be the number of toggled full blocks modulo two. This is linear: a block of weight 0 or 4 contributes zero, and a block of weight 2 with coordinate difference t contributes the unique nonzero linear functional with kernel {0,t}. The stabilizer of x in B is exactly ker(f_x). If f_x=0, x is fixed by all B; its unique mate is then fixed by all B as well, contradicting the preceding size-30 observation. Otherwise ker(f_x)={0,g}. The mate z=x+v is fixed by g; direction uniqueness forces gv=v. Therefore v is a transposition pair within a single block with difference g. Its function f_v is the same nonzero linear functional as f_x, so f_z=0, again impossible. Thus no paired center is fixed by a nonzero within-block shift.

Nor can a nonzero g stabilize a pair by interchanging its centers: then x+gx=v modulo H and gv=v, so v is a single g-pair. The left has even g-pair count since x is even, while the right has odd count. Thus all paired components have trivial B stabilizer.

Fix any of the 24 unordered within-block coordinate directions D={i,j}. The shift g=i+j fixes D and preserves the character chi_D(x)=(-1)^(x_i+x_j). This character is trivial on H and is well-defined on quotient cosets. Let z_D be its sum over the 273 selected quotient centers, and k_D its signed sum over the paired quotient components in direction D (both endpoints give the same sign). Summing the odd-neighborhood covering equation against chi_D, or dividing the full-cube second-character identity by 8, gives
11 z_D = -1 - 4 k_D.
The singleton center contributes +1 and there are no holes. Components in direction D occur in pairs under g with identical sign, so k_D is even. The congruence k_D=-3 mod 11 forces |k_D|>=8. Hence each of the 24 directions needs at least eight paired components, totaling at least 192, greater than 136. Contradiction.

## Other order-eight shift subgroup

The intersection dimension of a three-dimensional K with B is either two or one. Under a linear coordinate change preserving the block partition (an automorphism of F_2^4 preserving B), all intersection-one subspaces are conjugate: choose a basis for their intersection line and lift a basis of the quotient F_2^4/B. Thus it suffices to take shifts {0,2,4,6,8,10,12,14}, bitmask 21845, with the low two bits indexing within-block coordinates. The intersection-two representative is {0,...,7}, mask 255. Any larger group contains an order-eight subgroup.

The executable [center-orbit generator](../sims/q16_center_orbits40.py) is an exact Boolean reduction. Construct H-cosets canonically by minimum integer representative. Construct the even and odd K-orbits, with one Boolean x_i per even orbit, including the forced singleton orbit {0}. All 120 weight-two directions are distinct mod H. Let a_ij be the number of neighbors of an even orbit-i representative lying in orbit j. This count is independent of representative; |orbit i| a_ij = |orbit j| a_ji, which the generator also checks.

The other selected orbits cannot contain a neighbor of 0; they must have internal degree a_ii<=1. If a_ii=1, they may have no selected adjacent orbit. If a_ii=0, exactly one selected external orbit j is allowed, and a_ij=a_ji=1 and a_jj=0; these conditions are necessary and sufficient for all selected non-singleton centers to have degree exactly one. Orbits without a possible mate are discarded, a logically implied pruning. At-most-one, at-least-one, and forbidden-pair clauses encode precisely these conditions. Every odd orbit not already covered by the singleton must have at least one selected neighboring orbit. At-most-two odd neighbors is implied by matching (three centers sharing a neighbor would make a triangle), but is also encoded. Conversely any satisfying assignment gives disjoint singleton/double neighborhoods covering the odd quotient: two different components cannot share a neighbor because they would be at distance two. The volume identity 16+30p=4096 forces p=136, yielding 273 quotient centers. Thus an UNSAT certificate really excludes the desired packing, not just a sufficient construction ansatz within the stated symmetry class.

## Reproduction and checked certificates

Locally used Python 3 standard library and CaDiCaL 2.1.2 bundled with Lean 4.36.0-rc2. Run (from this problem's sims directory):

```sh
for K in 255 21845; do
  python q16_center_orbits40.py "$K" > "center2_$K.cnf"
  cadical --lrat --no-binary --checkproof=2 "center2_$K.cnf" "center2_$K.lrat"
  python check_rup_lrat40.py "center2_$K.cnf" "center2_$K.lrat"
  sha256sum "center2_$K.cnf" "center2_$K.lrat"
done
```

CaDiCaL's conventional UNSAT exit code is 20; do not abort the shell loop on that exit. [Independent checker](../sims/check_rup_lrat40.py) validates every used inference by ordinary reverse unit propagation from the current clause database. It rejects RAT/negative hints and requires a checked empty clause, so it does not rely on the solver's UNSAT status. All used hints in both traces are positive. Exact local results (additions/deletions counted up to the checked empty clause):

| mask | variables | clauses | additions | deletions | empty ID |
|---:|---:|---:|---:|---:|---:|
|255|672|972982|2128|16275|975110|
|21845|640|1205828|18972|96827|1224800|

SHA-256 of exact generated DIMACS and LRAT, respectively:
- 255: 9591e545e9f12e17cf002357d756a64daca6d47faeec5c0b7aa50093da214d32; d81e361e5d0f050107f79c8dc2e285572a0522393fd2b9cfe5699dd83def906e.
- 21845: 316c0c9bafc56e6bc4180c935992fa47ee31522129da7eec8e972c81960b0a59; 6ea58daac0114674311ef048aa48180726d852eba34b0b9bb2d27513b5cdf949.

The traces are regenerated rather than stored (about 0.39 and 3.31 MB). Different solver versions may produce different valid traces. The [Lean scalar checks](../sims/Q16WithinShift40.lean) check the signed congruence, volume arithmetic and dimension remainders without native axioms. The group-action and SAT-reduction arguments are analytic; the LRAT verification is a small explicit Python checker, not a Lean kernel proof. No independent nonauthor review yet.

The subsequent checkpoint below strengthens the order-four conclusion. Other H codes and unrestricted Q16 are open. This theorem neither adds an original-question count nor excludes a hypothetical packing without these symmetries.

## Stronger exclusion: order-four intersection-one subgroups (later checkpoint)

In fact no two-dimensional regular shift subgroup K meeting B in a nonzero line is possible. Intersection dimension one is again a single conjugacy class under block-preserving GL(4,2) (choose an intersection generator, an independent generator projecting nontrivially onto the block index, then extend the bases). Take K={0,1,4,5}, bitmask 51. The dimension-two intersection-two case is the analytic B theorem above. Only intersection-zero subgroups of order four remain, represented by K={0,4,8,12}, mask 4369.

The [binary conditional-mate generator](../sims/q16_center_orbits_binary40.py) is the same exact reduction as above with a smaller at-most-one encoding: for each external orbit i, allocate ceil(log_2 |mate(i)|) fresh bits. Assign distinct bit strings to its admissible mates. When both i and a mate j are selected, the corresponding conditional clauses force the string for j. Two distinct mates cannot coexist because their strings differ in some bit; with exactly one chosen mate the auxiliary bits can always be set. This is equisatisfiable to the earlier ternary at-most-one clauses, without changing any graph-level constraints.

```sh
python q16_center_orbits_binary40.py 51 > center3_51.cnf
cadical --lrat --no-binary --checkproof=2 center3_51.cnf long_51.lrat
python check_rup_lrat40.py center3_51.cnf long_51.lrat
sha256sum center3_51.cnf long_51.lrat
```

Local CaDiCaL 2.1.2 run returned UNSAT (an exploratory no-proof run took 62 CPU seconds); the rerun with proof trace also returned UNSAT. The independent RUP-only checker reported exactly:

    VERIFIED UNSAT (7868, 1138076, 598130, 702401, 1736206)

CNF SHA-256 5d6e3156a083eb8474ec5b9e626551e2f6e33ecb0ff3a9c0a8d5b157879cb884; LRAT SHA-256 2dc295a6f971296c8850f4b54d878b368afe1093942fde031d4622ac0b9826be. The trace is approximately 181 MiB and intentionally regenerated, not stored as a Git blob. Every used inference through the empty clause was independently replayed in Python.

## Classification of the maximal translation groups

The five possible order-eight translation subgroups H (up to coordinate permutation) can be enumerated without search. Since H contains the antipodal vector J, choose two other basis vectors and partition the 16 coordinates into the four joint bit-pattern classes. Every nontrivial word other than J flips exactly two classes; all six pairs of classes must have total size in {6,8,10}. All four class sizes therefore have the same parity. Sorting the four nonnegative sizes with sum 16 gives exactly
(1,5,5,5), (2,4,4,6), (3,3,3,7), (3,3,5,5), (4,4,4,4).
Conversely each quadruple defines a code generated by J and the two pattern indicators, with the required dimension and min distance. Only the balanced last type has been subjected to the regular-shift exclusions here.

A necessary aggregate integer-cover relaxation was tested for each of the five types: identify odd quotient cosets under independent coordinate permutations within blocks and permutations of equal-sized blocks; each paired tile contributes a column of orbitwise coverage counts, and nonnegative integer column multiplicities must sum to the orbit counts left after the singleton. All five relaxations had exact integer solutions (136 tiles in the aggregated count), so this aggregation does not imply actual packings or exclude any H type. Likewise an exploratory floating three-point semidefinite cutting-plane relaxation with antipodality did not establish infeasibility. No conclusion is inferred from either failure.
