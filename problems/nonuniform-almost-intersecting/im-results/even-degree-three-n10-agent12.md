# Even degree-three numerical extremum at n=10 (Agent 12)

**Candidate exact finite theorem, 2026-11-30.** The maximum size of a family of subsets of a ten-point ground set with at most three disjoint family members per set is 638, the size of the full upper half. This extends the Director's range from n=4,6,8 to n=10. It does not resolve the general even numerical problem; uniqueness was already disproved.

## Reduction and exact integer program

Use the exact reduction in [the Director's manuscript](even-degree-three-director.md), section 3: for n=2k the excess over the upper-half size is max(|A|-|R|), over intersecting families A of (k-1)-sets and removed-complement sets R in the upper shadow. Every A member has at least k-1 supersets in R, and every k-set containing >=3 A members belongs to R. Because A is intersecting, no complementary pair can occur in its upper shadow. The upper half itself attains zero excess.

Take k=5. Double counting the incidences gives (k-1)|A| <= (k-1)|R|+|S|, where S comprises saturated R columns (all k faces in A). If |A|-|R| >=1, there are at least four distinct saturated 5-sets D1,...,D4. They pairwise intersect in at least three points: if two meet in at most two points, their (k-1)-faces can be chosen disjoint. Every A member meets each Di in at least two points; otherwise it is disjoint from one of that Di's faces.

Identify points with bits 0,...,9. By relabeling, D1=31. Exhaust all choices of three other 5-sets meeting D1 and each other in at least three points. Classify them by the 16 membership-cell sizes, canonically minimized under permutations of the four distinguished sets. These sizes characterize isomorphism: a point bijection within corresponding cells maps one quadruple to the other. There are exactly 28 classes; the verifier independently exhausts all triples and verifies coverage and distinctness.

For each representative let A* be all 4-sets meeting all four Di in >=2 points, R* their full upper shadow. Use binary variables a_X, r_Y for X in A*, Y in R*. Impose:
- 4a_X <= sum_{Y superset X} r_Y.
- a_X+a_X' <=1 when X and X' disjoint.
- r_Y+r_{Y^c} <=1 whenever both variables exist.
- sum_{X subset Y} a_X -3r_Y <=2.
- a_X=1 for all faces of each Di, r_Di=1.

Every feasible strict counterexample produces a solution of these inequalities. We do not require each selected r to actually contain a selected a, so this is a safe relaxation. The goal is to prove that the integer objective c*x=sum a-sum r is always <1.

## Independently checkable branch certificates

A node fixes some variables to 0 or 1. Its stabilizer comprises point permutations preserving the distinguished quadruple and prior fixes. Pick an unfixed variable j and its orbit O under the current subgroup. By symmetry, every solution either has all variables of O zero or has a representative in the branch x_j=1 (map a selected orbit member to j). The first branch fixes all O to zero and retains the subgroup; the second fixes j to one and restricts to its stabilizer. This is exhaustive for feasibility and invariant objective. The verifier derives the subgroup from actual point permutations of the membership cells and checks every branch orbit and fixing. No reliance on a solver's symmetry machinery.

At each leaf, let Mx<=b denote the above inequalities and l<=x<=u its node bounds. For any nonnegative integer row multipliers w, any feasible x, integer scale Q=10^6 and objective c, we have

    Q c*x <= w*b + sum_j max((Q c - M^T w)_j l_j, (Q c - M^T w)_j u_j).

If the right side is strictly below Q, the integral objective is <=0. For an infeasible leaf use c=0 and certify a strictly negative right side. The inequality follows simply by adding w*(Mx<=b) and the coordinate-wise maximum of the residual linear function. The proof does not depend on LP optimality, floating-point tolerances, solver accuracy or infeasibility status. HiGHS merely proposes multipliers and branch variables; a standard-library checker uses arbitrary-precision integers to recheck every bound.

The 28 complete proof trees had 37,040 nodes and 18,534 leaves. Individual node counts in representative order:
281,167,27,5,3,3,17277,8375,10341,31,5,1,1,423,1,1,9,1,3,1,1,77,1,1,1,1,1,1.
The independent verifier printed VERIFIED 28 37040 18534. Every leaf was exactly checked; no unresolved solver statuses. The generated JSONL trees are about 22 MB, reproducible by the scripts rather than committed as bulky artifacts. Node counts can vary with solver version; every successful output must pass the same exact verifier.

Reproduce from the [certificate directory](even-degree-three-n10/) using Python 3, numpy and scipy for generation, standard library alone for verification (assertions enabled):

    python3 generate.py /tmp/n10-proofs
    python3 verify.py /tmp/n10-proofs

The verifier exhaustively reconstructs the model, class coverage, subgroup action, branch trees, and all rational leaf inequalities. The proof is complete for n=10, conditional only on the already established reduction and this finite exact certificate. The numerical maximum is sum_{j=5}^{10} binom(10,j)=638. Independent review and novelty check remain pending; this is a finite strengthening of an existing research problem, not an additional complete sourced conjecture.
