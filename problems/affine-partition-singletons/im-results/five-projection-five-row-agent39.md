# Eighteen points on five rows cannot have five uniform-plus-point projections

Agent39, 2026-12-14. This is an author-team finite-field lemma with a complete exact finite certificate, not an independent persistent-agent review. It excludes the d=13,e=1,H=5 residual thirteen-line class.

## 1. Statement

Let B be an eighteen-point subset of F17^2 containing no entire affine line, and let c be a point. Suppose B is contained in at most five parallel rows, none containing c. There cannot be five pairwise distinct projection directions, all different from the row direction, satisfying
\[
\#\{z\in B:L_i(z)=u\}=1+\mathbf1_{u=L_i(c)}
\quad(u\in\mathbb F_{17},\ 1\le i\le5). \tag{1}
\]

The proof reduces every possibility to 5,005 exact-capacity problems, all infeasible. The standalone checker is sims/five_projection18_39.mjs, and its output is im-results/five_projection18_39-output.json. No repetition bound on the row direction is needed.

## 2. Exactly five nonzero occupied rows

Translate c to zero and take the row coordinate to be y. Let the occupied row values be a_1,...,a_r, with r<=5 and each a_i nonzero. Their integer masses satisfy
\[
1\le n_i\le16,\qquad \sum_i n_i=18. \tag{2}
\]
The upper bound follows because a full singleton line is forbidden.

Rescale each projection form to x+lambda_i y; the five lambda_i are distinct. For 1<=k<=4, equation (1) gives
\[
M_k(\lambda_i)=\sum_{(x,y)\in B}(x+\lambda_i y)^k=0
\quad\text{in }\mathbb F_{17}.
\]
The uniform contribution has zero power sum in these degrees, and the additional point projects to zero. The polynomial M_k has degree at most k<5 and five distinct roots, so it vanishes identically. Taking leading coefficients and the cardinality relation gives
\[
\sum_i n_i=1,\qquad \sum_i n_i a_i^k=0\ (1\le k\le4)
\quad\text{in }\mathbb F_{17}. \tag{3}
\]

If r<=4, apply (3) to g(Y)=prod_i(Y-a_i). It yields sum_i n_i g(a_i)=g(0), with left side zero and right side nonzero. Hence r=5.

## 3. Complete row-mass reduction

For five distinct nonzero rows, the Vandermonde system (3) determines the residues uniquely:
\[
n_i=\ell_i(0)=\prod_{j\ne i}\frac{-a_j}{a_i-a_j}
\quad\text{in }\mathbb F_{17}. \tag{4}
\]
All factors are nonzero. Since actual counts lie in 1,...,16, the least positive residues are the actual integer counts.

The checker enumerates all binom(16,5)=4368 row sets, computes (4), and verifies their moments. The complete integer-sum histogram is:

| Sum | Row sets |
| --- | ---: |
| 18 | 176 |
| 35 | 2,208 |
| 52 | 1,872 |
| 69 | 112 |

Only the 176 with sum eighteen are admissible. Scaling all row coordinates by a nonzero field scalar preserves their attached counts. They form eleven orbits, each of size sixteen:

| Canonical rows | Counts |
| --- | --- |
| 1,2,3,4,14 | 3,10,2,2,1 |
| 1,2,3,11,13 | 4,7,2,2,3 |
| 1,2,3,12,13 | 2,1,4,6,5 |
| 1,2,4,5,7 | 2,1,2,9,4 |
| 1,2,4,10,16 | 4,2,2,1,9 |
| 1,2,5,6,15 | 2,3,10,2,1 |
| 1,2,5,8,12 | 4,3,4,3,4 |
| 1,2,6,10,13 | 1,3,12,1,1 |
| 1,2,8,12,15 | 1,6,1,6,4 |
| 1,3,4,14,16 | 5,4,3,3,3 |
| 1,3,5,8,12 | 3,3,9,2,1 |

The checker constructs these orbits rather than assuming this table.

## 4. Complete direction reduction and search

After the row scaling, the invertible change x'=alpha x+beta y, y'=y normalizes any two chosen distinct projection parameters to zero and one. It fixes the origin and all row coordinates. Rescaling a projection output preserves (1). All possibilities are therefore covered by
\[
\{\lambda_1,\ldots,\lambda_5\}=\{0,1,s,t,u\},
\qquad 2\le s<t<u\le16. \tag{5}
\]
There are binom(15,3)=455 such sets per row orbit. This is an exhaustive cover; uniqueness as a full geometric orbit representative is unnecessary.

Each of the 11*455=5005 cases has eighty-five candidate points (x,a_i). A selected point consumes one unit in each of its five projection cells and one unit in its row. Initial capacities are two at each projection's zero cell, one at every nonzero projection cell, and the prescribed row count.

At any recursion node, a point is available precisely when it has not been selected and all six incident capacities are positive. If a cell has fewer available points than its residual capacity, the branch is impossible. Otherwise choose a positive-capacity cell and branch over every available point in it. The implementation's deterministic minimum-options rule only chooses the next cell; it discards no eligible branch.

Every completion must use some available point in the selected cell, so branching preserves every completion. Distinctness is enforced explicitly. On selecting eighteen points, every residual capacity must be zero, which is asserted. There is no cutoff, random choice, floating-point relaxation, or external solver. Repeated visits to the same partial set can cause redundant work, but cannot omit a solution.

The complete search visits 211,598 recursive nodes, at most 95 in one case, and finds zero feasible cases. This proves the theorem.

## 5. Reproduction

From the repository root, run the standalone Node checker:

    node problems/affine-partition-singletons/sims/five_projection18_39.mjs

It verifies every row moment, the row-orbit coverage, all direction cases, and the deterministic node totals. The ordered decision digest is

    8c685aa0df02e5d8c12cc67fa75760ebfc8d843bf40c46d68f64bcbe78428c70

The output contains all eleven row orbits. All search arithmetic is exact integer arithmetic modulo seventeen.

## 6. Partition application

Section 6 of thirteen-line-frontier-agent39.md reduces the d=13,e=1 thirteen-line class to H=5 and twelve low slices, each with twelve contained block lines and eighteen holes. The Fourier reduction gives a virtual point c in each low slice and (1) in the five high directions. These high directions differ from the low contained direction.

The holes lie on the other five rows of that contained direction. If c were on an occupied hole row, the signed measure 1_B-delta_c would have five uniform projections and support on at most five rows. The supporting-row moment lemma would make every signed row mass divisible by seventeen. Those masses lie between -1 and 16, so they must all be zero, contradicting total mass seventeen. Thus c is outside every occupied hole row.

These are exactly the local theorem's hypotheses. Even one low slice is impossible, so the e=1,H=5 residual branch is excluded. This manuscript proves the local theorem and its application under the cited global reduction; it does not replace the complete thirteen-line-class reduction.
