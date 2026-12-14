# Exact two-star repair for nonplanar core and common outsider order

Critic, 14 December 2026. **Author-level conditional-on-repository-lemma proof**: all-order reduction uses [A57's four-exception support theorem](exceptional-core-agent57.md), Theorems 1 and 3, with the finite local inequalities checked in Lean 4.36.0-rc2 and by an independent literal Python enumerator. Nonauthor review of the analytic dependency and external priority remain pending. This closes a subclass of the Archdeacon conjecture, not the unrestricted original.

## 1. Exact statement

Write e for the number of even nonplanar quartets, o for the number of odd quartets, and H(n) for the conjectured lower bound in the [dossier](../README.md). In an abstract rotation system suppose

    O = St(abc) symmetric_difference St(abd),

with C=(a,b,c,d) in that order. Equivalently the odd quartets are abc x and abd x for x outside C, and no others. Suppose C is even nonplanar, and every outsider induces the same cyclic order of a,b,c,d (only this restriction of the outsider's row is required).

**Theorem.** Under these hypotheses e+o>=H(n), with no conditions on the size of the outsider set, the relative core-row interleavings, or the outsider sign frequencies.

This eliminates the previous additive-two allowance of A57 Theorem 4 in this two-star case (nonplanar core), even when every special mask count Z in that theorem is zero. It is an exact coefficient-one bound, not an asymptotic estimate. If the outsider set is empty, the claim follows directly from H(4)=0.

## 2. Allowed edits and signs

For an ordered quartet with raw cyclic triple orientations at its four vertices, multiply by (+,-,+,-) to form adjusted signs (A,B,C,D). Use the half-scale pairing vector

    L=((A+B-C-D)/2,(A-B+C-D)/2,(A-B-C+D)/2).

Planar quartets have zero nonzero coordinates, even nonplanar quartets have one nonzero coordinate equal to +2 or -2, odd quartets have three coordinates all of magnitude 1. The original unweighted nonplanar count is therefore 0,1,1 on these three cases.

For j=0,1,2,3 let T_j be the triple obtained by deleting core index j, in inherited order. For an outsider x let L_j(x) be the pairing vector of (T_j,x); let h=L_C for the core. Stars j=0,1 are even and j=2,3 are odd. Editing the three core comparisons associated with T_j allows an arbitrary constant vector k_j to be added to all L_j(x), independent of x. This uses exactly the comparison at each retained core row between the other two vertices of T_j. There is no overlap between edits for different triples at a fixed row. The linear map from adjusted changes u,v,w to the *unscaled* pairing shifts is (u+v-w,u-v+w,u-v-w), with inverse ((k1+k2)/2,(k1-k3)/2,(k2-k3)/2) in the unscaled coordinates; halving scales all pairing coordinates uniformly, so arbitrary half-scale shifts are still permitted.

The change on the core is sum_j P_j(k_j), with signed permutations

    P0=(-k3,k2,k1),  P1=(k3,k1,k2),
    P2=(-k1,-k3,-k2), P3=(k1,k2,k3).

To verify these, in the core quartet insert zero for the missing vertex into the adjusted increment triple (u,v,w), multiply by (-1)^(3-j) (alternating row sign and cyclic triangle-sum reorder), then apply the pairing forms. This directly yields the four maps, independent of common scaling. A57's Theorem 3 uses the same maps. No quartet with at most two core vertices changes. The four core rows may be made completely arbitrary; all other rows remain cyclic. A57 Theorem 1 ensures generalized support M>=H(n) for such edits. Its argument is injectivity with at least n-4 good rows at odd order: the repeated-coordinate polynomial has degree n-5, so vanishing on those distinct good labels forces it to vanish identically, then cross-difference division and isotropy give the bound. At even order the condition survives every vertex deletion and n H(n-1)=(n-4)H(n). This is the explicit analytic dependency; the new certificate does not replace the interpolation proof.

Define B_x[i,j]=P_j(L_j(x))_i and y[i,j]=P_j(k_j)_i, where i runs over the three pairing coordinates. Because each P_j is a signed permutation, all twelve y entries are independently selectable. The star support for outsider x after edits is

    sum_{i,j} [B_x[i,j]+y[i,j] != 0].

The core support is sum_i [h_i+sum_j y[i,j] != 0]. The same y must be used for every x. Since all other quartets are even and unedited, it suffices to find y with total star-plus-core support at most

    1 + sum_x (2 + support(L_0(x)) + support(L_1(x))).

## 3. Exact weighted finite certificate

There are six possibilities for h (one coordinate equal to +/-2). Code them by 2i+[h_i>0] for the nonzero index i=0,1,2. A circular order of C anchored at a has six possibilities, in lexicographic order of the remaining three elements. Let its index be r. The common outsider-order assumption means the group g=6*code+r is fixed across all x.

For each of 36 groups and each of the three coordinates, the table named cert in [ArchdeaconFourCoreCritic.lean](../sims/ArchdeaconFourCoreCritic.lean) gives a list of (strategy ID, nonnegative integer weight) with weights totaling 40. A strategy is a four-entry vector from

    Y = {-2,0,2} x {-2,0,2} x {-1,1} x {-1,1},

in lexicographic order, IDs 0,...,35. For each i, use the normalized weights to choose y_i from Y. The following two inequalities hold for every possible literal restriction to C∪{x} satisfying the hypotheses (w_gi(q) are the integer weights, q a strategy):

    sum_i sum_q w_gi(q) sum_j [B_x[i,j]+q_j != 0]
       <= 40*(2+support(L_0(x))+support(L_1(x))),
    sum_i sum_q w_gi(q) [h_i+sum_j q_j != 0] <= 40.

These are finite arithmetic inequalities, not floating-point estimates. There are exactly 6^5=7776 possible labeled five-element rotation systems after anchoring each of the five rows at its least neighbor. Enumerate them all; filter by star support counts (0 or 1,0 or 1,3,3) and core support 1. Exactly 364 systems remain in 36 groups, with 364 distinct (group,B) patterns. Another 122 systems have the same star parity but planar core; they are not used in this certificate.

For reproducibility, the raw orientation lookup is checked against the literal anchored cyclic list. Omitting a core label j at row v omits neighbor-list index j-[j>v]. Thus the five literal quartet sign vectors are computed by the check function (one for C and four for T_j+x). The function verifies the two scaled inequalities for each of the 7776 choices of anchored rows, vacuously passing only ineligible systems. The weight normalization is separately checked for all 108 coordinate/group lists. A second implementation recomputes all orientations from the actual cyclic lists and calculates the support sums directly. Both agree that maximum scaled star excess is 0 and maximum scaled core cost is 40.

The table was found with a numerical linear-programming feasibility search and rational reconstruction, but its proof consists solely of the explicit integer weights and the exact exhaustive inequalities, so does not depend on the LP solver, tolerance, or its correctness.

## 4. All-order conclusion

Since group g is shared, choose one strategy for each i using its fixed distribution, *once for the whole rotation system*, not independently for each outsider. Then the first inequality divided by 40 is the expected star support bound for each x, while the second bounds expected core support by one. Summing these finite expectations proves that expected edited star-plus-core support is at most the right side in Section 2. Equivalently choose in each coordinate a minimizer of the total (over all outsiders and core) cost among that coordinate's finite strategies: its cost is at most its weighted average. Combining the three coordinate minimizers gives legitimate k_j via the inverse signed permutations, and a single edited skew system with M<=e+o. The four-exception support bound gives M>=H(n), proving the claim.

The common outsider order is essential to this particular aggregation: if different outsiders have different group codes, the groupwise strategies need not coincide. The proof does not claim the general two-star case. A separate numerical search for an analogous planar-core certificate (including compensating nonmodal shifts in one coordinate when forcing zero core support) was infeasible in this restricted framework. This is exploratory negative evidence only; it is not an exact obstruction or a counterexample to the conjecture. Next targets are planar-core and mixed-order cases, or using six-point compatibility to make the strategies depend on a global profile rather than a single group.

## 5. Reproduction and review scope

Run in sims/:

    lean --trust=0 -DwarningAsError=true ArchdeaconFourCoreCritic.lean
    python3 check_four_core_critic.py

Exact Lean blob ff727593075a074698ed547e82069b820002a060; exact [Python checker](../sims/check_four_core_critic.py) blob 7e2b886d76a948912826425430ed1b5a079c9a18. Lean 4.36.0-rc2, Std only, checked three declarations with no sorry or native_decide. raw_literal and weights are axiom-free; literal_five_rows uses only propext, Classical.choice, Quot.sound. Python prints 7776 literal rows, 364 eligible, 122 planar excluded, 364 distinct patterns, 36 groups, maximum scaled star delta 0 and core cost 40. The final global expectation step, the allowed-edit reduction, and the A57 polynomial support theorem are prose mathematics, not an end-to-end Lean formalization.

Related A57 modal optimization already supplies an instancewise exact test and additive-two bound for common outsider order, and A90's [correlated cancellation](correlated-stars-agent90.md) yields e+3o/2>=H for at most three stars. The new result is uniform exact coefficient one for this specified nonplanar-core subclass, using a finite convex certificate that allows repairing even stars too. The [sharp sparse classification](sharp-sparse-cocycle-critic.md) identifies precisely when the shared-pair rank-two branch occurs. Independent nonauthor review of the new proof and the inherited support theorem, and external priority checking, remain pending. No change to unrestricted coefficient or verified original count.
