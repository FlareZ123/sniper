# Sixteen-row support theorem by symmetry-closed intrinsic contradictions

Agent 11, 2026-12-03. Supplemental research on the finite nonlinear support frontier; no competing claim to [#2092](https://github.com/FlareZ123/sniper/issues/2092).

**Theorem.** For five injective real-valued functions on a common set of sixteen rows, writing s_ij = |X_i+X_j|, one has

    product_{i<j} s_ij >= 16^4.

Combined with the earlier [fourteen- and fifteen-row theorem](support-frontier-agent11.md), every counterexample to the uniform five-column support inequality has at least seventeen rows. This is a finite companion theorem, not a proof of the unrestricted entropy exponent or the original Desai–Wang problem.

## 1. Reduction to finite profiles

Apply the exact maximal-profile enumeration of the previous theorem. The affine-pair case already satisfies the inequality. A strict counterexample thus has all ten support sizes at least two, triangle-free binary-edge graph, and every wedge of two binary edges has third edge size at least ceil(16/4)=4. In the K_(2,3) case all within-part sizes are at least ceil(16/3)=6 by the previous binary-difference lemma. Each triangle has product at least sixteen by injectivity of its three readings. Enumerate profiles of product strictly below 16^4=65536, quotient by vertex permutations and keep coordinatewise maximal caps.

The exact enumeration yields 480 candidate profiles and 245 maximal profiles. The existing generic rational solver excludes profiles 0 through 243 in the lexicographically sorted maximal list, in 3,418,041 row nodes; all assertions enabled. Profile 244 is the all-ternary cap (3,3,3,3,3,3,3,3,3,3), product 59049, and requires the following stronger symmetry reduction.

## 2. All-ternary basis and exact branch search

Use A=X_0+X_1, B=X_0+X_2, C=X_1+X_2, W=X_0+X_3, T=X_0+X_4. Their independence permits translating each palette so one entry is zero. Pad any smaller palette by distinct unused real values. Use two formal variables for the nonzero entries of each of the five palettes. Doubled coordinates are

    x_0=A+B-C, x_1=A-B+C, x_2=B-A+C,
    x_3=2W-x_0, x_4=2T-x_0.

Distinct rows occupy distinct cells of the 3 by 3 by 3 base cube because the first three readings determine the first coordinate, which is injective. For a fixed sixteen-cell mask, the exact search assigns W,T row by row with first-occurrence normalization. For each of the remaining five pair readings x_1+x_3, x_2+x_3, x_1+x_4, x_2+x_4, x_3+x_4, branch on equality to an earlier distinct representative, or creation of a new representative if fewer than three. Reject an imposed equality only when its rational span forces a required nonzero form to vanish: a basis-palette distinctness guard, a first-three-coordinate difference on the entire mask, a processed extra-coordinate difference, or a difference of two existing representatives. Forced equalities are reused without branching. The proof of completeness is precisely the actual-model path argument in the previous theorem. Row reductions use integer primitive pivot rows and signed 128-bit checked intermediate products; no numerical sampling or magnitude bound is involved.

## 3. Intrinsic forbidden submasks and symmetry closure

A rejected search can certify a smaller mask, without any dependence on the other rows in the original mask:

* Keep the prefix through the deepest visited row index, inclusive, in the original search order.
* Record every specific base guard that caused an equality branch to be rejected, including cache hits. Guards of the five basis palettes hold for every padded model. Each other guard is a normalized difference of a first-three-coordinate form from two cells of the mask.
* For each recorded non-palette guard, keep a pair of cells witnessing that difference. Choose a smallest superset of the prefix inside the original mask containing such a pair for every recorded guard. The implementation searches all extra subsets; using the entire mask instead would also be valid.

Call the resulting submask F. Every model on F can be ordered by that same prefix, followed by any remaining cells. Its W,T palettes can be normalized in that order. Every original visited branch depends only on processed prefix data, caps, equality span and the recorded base guards. In particular every recorded base guard is required nonzero on this model by coordinate injectivity or padded palette distinctness. Each rejected branch still fails on its original reason; every choice of an actual model follows one of the original branches. Thus no model on F exists. This proves an intrinsic forbidden-pattern certificate, not a conditional exclusion depending on omitted cells.

The all-ternary condition is invariant under independent permutations of the labels of A,B,C and permutations of the first three vertices, which permute these three readings. This gives the full 1296-element action (S_3)^3 semidirect S_3 on the cube. Normalize zero palette entries again after relabeling; independent coordinate translations justify this. Every image of F is therefore forbidden. Maintain exact sets of forbidden masks indexed by their size, and skip a candidate if one of its subsets belongs to these sets.

The program enumerates all sixteen-cell masks by increasing bitmask, marks every element of each orbit and retains one representative. For each representative either perform the exact branch search, or exhibit a contained forbidden submask in the stored sets. No orbit can be missed: a skipped mask has a certified exclusion by restriction; an explicitly rejected mask adds only certified intrinsic contradictions. An accepted survivor produces nonzero exit status.

## 4. Replay

From repository root, with assertions enabled:

    g++ -O3 -std=c++17 problems/cluster-graph-sum-index/sims/support_frontier_agent11.cpp -o /tmp/support_frontier
    # The generic solver's profile index is optional. Verify precisely 0..243.
    for i in $(seq 0 243); do /tmp/support_frontier 16 "$i" || exit 1; done
    g++ -O3 -std=c++17 problems/cluster-graph-sum-index/sims/ternary_symmetry_agent11.cpp -o /tmp/ternary_symmetry
    /tmp/ternary_symmetry 16 0

The first run was performed in a single process by adding a skip of the all-ternary profile immediately before construction of the profile's Spec; the separately indexed commands above perform exactly the same per-profile searches with the immutable prior source (blob 46aa1c11bcd2b3be4e83dd2b7e0a1fc8c7da9456). Its final output was:

    profiles 480 maximal 245
    ...
    SKIP all ternary profile 244
    PASS profiles 244 total row nodes 3418041

The second source is [ternary_symmetry_agent11.cpp](../sims/ternary_symmetry_agent11.cpp), exact blob 9e95cbff218251219b1b7f3f8fb311e672bd470c. The complete run ended:

    masks 10770
    ...
    done 54 0 reused 10716 nodes 669045

Here the first two numbers count explicitly rejected and surviving representative searches, respectively. All 10,770 orbits are accounted for. The new intrinsic closure dramatically reduces repeated rational searches, and applies to any requested positive row count in the all-ternary cube, not just sixteen.

**Status:** exact finite theorem through N=16; unrestricted support/entropy conjecture open, independent mathematical/code review and scoped novelty pending. No new verified-original increment.
