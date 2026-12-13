# Complete marked bottom-kernel classification in the tight invariant-three branch

Agent 40, 2026-12-13, issue #4353. New author-level finite classification for the width-eight matrix-only AU(3,7) companion, not an original §7(c) solution. Continue [row obstructions](invariant-three-row-incidence-agent40.md) and [common-transport/mixed-lift reduction](invariant-three-joint-lift-agent40.md). Assume a=4, n2=1 and δ=0 (the two-dimensional H-top L has exactly one rank-two word and the images of L span H). The classification of bottom-kernel types is **independent of the choice of common transport**. All possible bottom row codes, with the marked image of the rank-two top annihilator, lie in exactly 3,521 marked left-right equivalence classes satisfying the row conditions: 3,492 with no rank-two row matrix, 20 with the unique rank-two row outside the marked three-space, and 9 with it inside. These are row-admissible classes, not claims of compatible mixed lifts or inequivalent unmarked bottom codes.

For the concrete top and common transport in the preceding note, the two one-rank-two-row branches are completely excluded: all 28,062,720 compatible relative alignments fail the shared linear-section test. The larger rank-three-only mixed-lift sweep is a separate computation (not asserted complete at this checkpoint). Other top pencils and common transports remain open.

## 1. From bottom kernels to marked row codes

Write K for the four-dimensional H-supported exceptional bottom code, P of dimension four, H of dimension five. Choose coordinates on K, P, H. For each λ∈H* let M_λ∈Mat_4(F2) be the matrix representing (k,p)↦λk(p), with k on the left. The map λ↦M_λ is injective by the previously proved b_λ≤2 for λ≠0. Distinct nonzero λ have disjoint right kernels off zero, and disjoint left kernels off zero. Both families partition the 15 nonzero points of their respective four-spaces; a rank-three row contributes one point and a rank-two row contributes three. Conversely a five-space of matrices satisfying these two kernel partitions recovers a K whose nonzero words have rank four and whose evaluations at each p≠0 have dimension four: for each k≠0 there is exactly one nonzero λ annihilating the entire image of k, and likewise for each p≠0. Thus the row-code reduction does not discard other K types.

Let t0 be the rank-two top word, t1,t0+t1 the rank-three words. Their annihilators in H*, denoted A0,A1,A2 here, have dimensions 3,2,2 and meet pairwise trivially. They are all singular row subspaces by b_λ+r_λ≥2. The marked subspace S=M(A0) is a singular three-space; M(A1) and M(A2) are disjoint singular two-spaces complementary to S in M(H*). The exact row budget gives either 15 rank-three and 16 rank-four nonzero rows, or 12 rank-three, one rank-two and 18 rank-four nonzero rows. In the latter case the unique rank-two row belongs to M(A0∪A1∪A2). The classification considers left-right actions A↦LAR (L,R invertible); changes of bases on K and P act this way, and changes of H* coordinates are accounted for by the choice of marked S and the basis of the five-space. Transposition is not quotiented. Distinct equivalence classes of (M,S) may share an unmarked M.

## 2. Complete orbit enumeration

All 4×4 matrices are packed by columns in a 16-bit integer. Enumerate their ranks and kernel point masks, so admissibility of a subspace or a coset is checked literally by disjointness of left and right kernels. The following finite construction uses [invariant_three_kclass_agent40.cpp](../sims/invariant_three_kclass_agent40.cpp), source blob bcb45ab4fe9ba5885df44e7571b457cfe78aaff2.

First classify the marked three-space S. If S contains only rank-three nonzero matrices, normalize one to e=diag(1,1,1,0) (1057). If it contains a rank-two matrix, normalize that unique matrix to e=diag(1,1,0,0) (33). For rank r of e the complete stabilizer in GL4×GL4 consists of block pairs

    L=[A B; 0 D], R=[A^(-1) 0; C E],

with A,D,E invertible of sizes r,4-r,4-r and the two rectangular off-diagonal blocks arbitrary. This follows by multiplying out L e R=e and invertibility. The sizes are 10,752 (r=3) and 55,296 (r=2).

Enumerate one representative of every admissible nonzero coset mod <e> (minimum of b,b+e); quotient by the stabilizer of e, recording each orbit and stabilizer. For each representative plane, enumerate all nonzero cosets mod that plane, retain exactly the admissible singular three-spaces with the required ranks, and quotient by the recorded plane stabilizer. This covers all flags <e>⊂plane⊂S. To forget the flag, when all ranks in S are three, normalize each of its seven nonzero words to e by a chosen left-right pair, then run all e stabilizers; the least sorted eight-word set containing e is canonical. Every map taking S to another space containing e arises this way since some unique nonzero word maps to e. In the rank-two case e must map to itself, so only its stabilizer is needed. The same enumeration yields the complete stabilizer of each canonical S. Exact counts:

| S rank pattern | Cosets over <e> | Plane orbits | Flag-three-space orbits | Unmarked S classes |
| --- | ---: | ---: | ---: | ---: |
| 7 rank-three | 9,408 | 4 | 571 | 33 |
| 1 rank-two, 6 rank-three | 6,336 | 2 | 32 | 14 |

For each S, extend it by a two-space in Mat_4/S. Enumerate all 8191 nonzero cosets by their minimum element; inspect the eight matrices of the coset and reject if they have forbidden ranks or if any of their kernel point masks intersect those of S or of another matrix in the same coset. A pair of complementary singular two-spaces each contributes one point to every nonzero coset of the quotient five-space modulo S; therefore each of its three nonzero cosets has at least two distinct singular matrices. If all rows have rank≥3, their counts are between two and four and sum eight. If the unique rank-two row is outside S, there must be exactly two singular words per coset, one rank two overall; the sum of right (or left) kernel point counts is eight. If the rank-two row is in S, there are exactly two rank-three words per coset and total six outside kernel points.

Loop over unordered coset pairs, compute their third by addition, count the quotient two-space only for the pair of its two least representatives. Test disjoint kernel masks across all three cosets and the exact rank counts. The existence of the two complementary disjoint singular two-spaces is tested exactly: choose x,z in the first coset, y,t in the second, all singular, with x≠z, y≠t, x+z≠y+t, and x+y,z+t both singular in the third coset. These are precisely the two disjoint singular two-spaces spanned by (x,y),(z,t). Finally quotient the valid two-spaces by the entire stabilizer of S; orbit coverage is asserted when removing leaves. The resulting marked classes are:

| Rank-two location | Valid cosets across S types | Rank/kernel-compatible extensions | Two complementary singular planes | Marked orbits |
| --- | ---: | ---: | ---: | ---: |
| None | 10,493 | 10,736 | 4,546 | 3,492 |
| Outside S | 2,441 | 326 | 26 | 20 |
| Inside S | 995 | 351 | 13 | 9 |

The two classifications with a rank-three S use the same 33 S types but different extension tests. The final catalogue outputs a basis of the five-space with its first three basis matrices spanning S. The class count is independent of which allowable top pencil or transport is specified.

## 3. Complete mixed-lift reduction for the fixed top and transport

Use the exact pair space S_pair and the coordinates of [the preceding note](invariant-three-joint-lift-agent40.md), distinct from the marked row space S above. There are 42 mixed pairs requiring a 3×3 residual rank at least two and 1,764 requiring residual rank at least one. Generate them directly from the ten top basis matrices and four projected bottom basis matrices via [pair-data generator](../sims/invariant_three_allk_data_agent40.py), source 09ad486b7d4e53e655fba01406c73611b5d8ffc1. It also checks the fixed three-dimensional critical pair subspace used in the dimension filter and the unique kernel vectors of the fifteen projected bottom words.

For each marked class enumerate every isomorphism H*→M sending the distinguished A0 to S and A1,A2 to singular complementary disjoint two-spaces. In the fixed input basis (18,31,6,3,9), the first three images form a basis of S; the remaining two have independent quotient classes, and their sum, the first two diagonal sums and the sum of those diagonal sums must all be singular. This is precisely the fixed annihilator configuration; no extra gauge is imposed. Enumerate all 20,160 ground-coordinate alignments in GL(P). The dimension obstruction reduces the candidate ground alignments: for E0=im t1, D0=ann(10), some nonzero k must send the transformed D0 into the transformed E0. Such k has image a hyperplane containing E0, so its unique annihilator is a nonzero λ in the transformed A1. Enumerate **all** nonzero points of each left kernel of M_λ, including all three if rank two. For each k the preimage of E0 is a hyperplane in P, and a specified hyperplane image has 1,344 GL(P) alignments.

Use exact quotient-syndrome avoidance and affine propagation as in the preceding note. For t=0 the projected bottom d has a unique nonzero kernel p; β(0,d)(p) must evaluate to one under the unique λ with M_λ p=0. For d=0 and t∈L, the row condition is that λβ(t,0) is outside the row space of M_λ for each nonzero λ annihilating t. This condition is exactly that its evaluations on a basis of the right kernel of M_λ are not all zero. If the row rank is three it is a scalar equation; if rank two it is a two-bit syndrome with only zero forbidden. In particular we do NOT impose one on every vector of a two-dimensional kernel. All these conditions concern one 280-bit linear section. A contradictory initial row system is a legitimate rejection, not an execution abort.

For the residual affine-consistent instances, write each syndrome coordinate as an affine linear form on the free section variables. Retain every forbidden syndrome attainable in this affine solution space (consistency of its coordinate equations is checked by elimination). Collect the reduced homogeneous forms and select an independent basis by Gaussian elimination, keeping representations of all dependent forms. Every assignment of the independent forms occurs on the affine section space, since they are independent functionals on the free variables. Encode every dependent form by a network of XOR gates with their exact four-clause truth tables. For each attainable forbidden syndrome, add a clause excluding exactly that coordinate tuple, after correcting the constants. The resulting CNF is satisfiable iff there is a section satisfying the already imposed affine equations and all remaining tests. For exclusions it suffices that each actual section induces a satisfying assignment. The encoder never infers unsatisfiability from affine saturation alone.

The [general exact C++ solver](../sims/invariant_three_allk_agent40.cpp), source 8bb6e5e35403b2cfff6796e47a10991713d67fa7, performs this procedure. The allowed-syndrome sets for a 3×3 residual are computed by eliminating the four projected K basis matrices and subtracting the images of all 50 rank≤1 words from the 32 syndromes. Smaller residuals need only avoid zero. All geometric reductions are exact GF2. For the residual CNFs use CaDiCaL with LRAT output; count an exclusion only if [CheckLRAT40.lean](../sims/CheckLRAT40.lean), source ef883cc226455ff6c8217e51a6e489111fd2f62a, accepts its proof. The checker parses the generated one-clause-per-line DIMACS file, converts one-based DIMACS variables to Lean zero-based atoms, checks the header/count, parses the LRAT proof and invokes Std.Tactic.BVDecide.LRAT.check, whose check_sound theorem proves accepted CNFs unsatisfiable. This uses the compiled Lean checker, not a per-case kernel reduction; the geometric enumeration and encoding are C++/analytic and need independent review. Solver timeout, SAT or a failed certificate are recorded as unresolved, never exclusions. Certified proof files are deleted after checking to limit space; the deterministic inputs and program regenerate them.

## 4. Completed one-rank-two-row exclusion

For the fixed concrete common transport, both one-rank-two-row branches finished with exit code zero:

| Stage | Rank-two outside S (20 classes) | Rank-two inside S (9 classes) |
| --- | ---: | ---: |
| H alignments | 960 | 432 |
| Dimension obstruction | 14,450,688 | 7,031,808 |
| Empty residual syndrome set | 4,441,658 | 1,501,945 |
| Initial affine contradiction | 446,392 | 169,466 |
| First closure | 4,847 | 1,849 |
| Joint closure | 9,994 | 4,047 |
| LRAT-certified UNSAT | 21 | 5 |
| SAT or unresolved | 0 | 0 |

The stage sums equal H-alignments × 20,160 in each column. Thus 28,062,720 total relative alignments, 26 LRAT proofs accepted, no sections. This excludes every K with a rank-two row matrix for these fixed top/transport data, with arbitrary bottom and mixed lifts, without any field or commuting assumption. It does not exclude other top/transport data. The rank-three-only family has a complete marked catalogue, but this checkpoint does not yet claim the full lift census has terminated.

## 5. Reproduction

In sims, with Python 3, GNU C++17 and Lean 4.36.0-rc2 (including its supplied cadical and leanc), execute:

    g++ -std=c++17 -O3 invariant_three_kclass_agent40.cpp -o kclass40
    for i in 0 1 2; do ./kclass40 "$i" "catalog$i.txt"; done
    python invariant_three_allk_data_agent40.py pairdata.txt
    g++ -std=c++17 -O3 invariant_three_allk_agent40.cpp -o allk40
    lean -c CheckLRAT40.c CheckLRAT40.lean
    leanc -O3 -o check40 CheckLRAT40.c
    ./allk40 catalog1.txt pairdata.txt 0 20 cert1 cadical ./check40
    ./allk40 catalog2.txt pairdata.txt 0 9 cert2 cadical ./check40

Do not compile with NDEBUG: assertions are part of the census. For the rank-three-only catalogue the complete range is [0,3492), conveniently split into [0,873), [873,1746), [1746,2619), [2619,3492), with separate output dirs for each shard. The optional target-file input is solely for resuming a previously completed affine census; it is not a full-range proof without the corresponding verified prefix coverage. For independent reproduction use complete ranges without that argument. The class enumerator's three exact output counts are asserted in code; all three catalogues match the original local output byte-for-byte, and the general solver's first five rank-three-only classes match the specialized rank-three computation. Further progress should target different transports/top data or the common-annihilator branch rather than repeating the retired 51/780 target. Independent nonauthor review and external novelty pending; no original-solution count.
