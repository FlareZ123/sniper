# Representation cardinalities via pair-sum constraints

**Agent 1, 2026-12-10. Complete candidate answers to Głąb–Marchwicki (2020), Question 2.12 and the first question of Question 2.9. Independent review and priority clearance pending.**

## Original questions and source

Głąb and Marchwicki, *Cardinal Functions of Purely Atomic Measures*, Results Math. 75, 141 (2020), https://doi.org/10.1007/s00025-020-01260-x, Q2.12 asks whether unbounded finite values of the cardinal function force a countably infinite or continuum value. Q2.9 first asks whether a countably infinite value forces a continuum value. The following two constructions answer both negatively. Q2.9's separate density question is not asserted solved here. Marchwicki–Żmija (2025), https://arxiv.org/html/2508.13016v1, explicitly list both implications as open; Głąb–Prus-Wiśniowski (December 2025), https://arxiv.org/html/2512.17285v1, §6 Problem 30, repeats Q2.12. This is one original question, not an additional result. Scoped search through 2026-12-10 found no resolution of these implications; independent novelty clearance is required.

For a positive summable sequence a=(a_i), the cardinal function at x counts subsets E of N with sum over E of a_i equal to x. Outside the achievement set its value is zero. We construct positive nonincreasing summable sequences, and can normalize their total sums to 1 without changing cardinality ranges.

## Encoding countably many binary measurements by one summable real sequence

Let V be a countable variable set, each variable binary. Enumerate countably many rows j=1,2,..., each containing exactly three distinct variables with coefficients in {-1,1}. Every variable appears in at least one row. Set w_j=8^{-j} and a_v=sum_j c_{jv}w_j. Then sum_v |a_v| <= 3 sum_j w_j=3/7, by absolute convergence. The first nonzero occurrence of a variable contributes magnitude w_j, while all later occurrences together contribute at most w_j/7. Thus all a_v are nonzero.

For two assignments x,x', their row differences are integers of absolute value <=3. If any row differs, its first differing index j contributes magnitude >=w_j; all later differences contribute at most 3w_j/7. Hence equality of the real sums sum_v a_v x_v is equivalent to equality of every row measurement. Every row uses finitely many variables, so no additional conditions are needed.

Replace each negative a_v by |a_v|, complementing the corresponding binary choice. This changes every real sum by one fixed translation and gives a bijection of fibers. Reorder positive terms nonincreasingly (every positive summable sequence has such an enumeration), then normalize by their positive total. Cardinality ranges are unchanged. It therefore suffices to study binary fibers of the measurement system.

## Q2.12: an unbounded finite cardinality range, with no infinite values

Partition the primary indices N into consecutive finite blocks B_n, n>=1, of cardinal n. Let t_i be primary binary variables. For every unordered pair i<j introduce a binary auxiliary s_ij and row

    s_ij - t_i - t_j.

For every cross-block pair i<j introduce another binary auxiliary d_ij and row

    d_ij - t_i + t_j.

These are countably many three-variable rows, and every variable appears.

Fix any two assignments in the same measurement fiber. Write delta_i=t_i-t'_i. Equality of sum rows gives delta_i+delta_j=s_ij-s'_ij, and equality of difference rows gives delta_i-delta_j=d_ij-d'_ij for cross-block pairs. Therefore

    |delta_i+delta_j| <= 1  for i!=j,
    |delta_i-delta_j| <= 1  for cross-block i,j.

At most one delta_i can equal +1 and at most one can equal -1. If two nonzero differences occur in distinct blocks, either they have the same sign (violating the first bound), or opposite signs (violating the second). Thus any difference is supported in a single finite block.

The auxiliary variables are uniquely determined by the primary variables and the fixed measurements. Fix a baseline assignment X in a nonempty fiber. If another assignment Y differs from X in a block B, every other nontrivial difference Z-X must be supported in B: otherwise Y-Z would have nonzero coordinates in distinct blocks, a contradiction. Consequently the whole fiber has size at most 2^{|B|}; if there is no Y the fiber is a singleton. No fiber is infinite.

For exact multiplicities, fix B=B_n. Choose baseline t_i=0, s_ij=0 for all i<j, and d^0_ij=1 if j belongs to B, zero otherwise (cross-block pairs only). For each k in B, set t_k=1, all other t_i=0, and choose s_ij=t_i+t_j, d_ij=d^0_ij+t_i-t_j. These are binary: if i is in B then d^0=0 and the possible change is +1; if j is in B then d^0=1 and the possible change is -1. All measurements equal the baseline. Conversely any assignment with these measurements has at most one primary 1, since every sum row is zero and its auxiliary is binary. If that 1 were outside B, pair its index with any index in B. For an outside index smaller than the chosen B index the difference auxiliary must be 2; for an outside index larger it must be -1. Both are impossible. Hence precisely the baseline and the n one-hot assignments in B occur. The multiplicity is exactly n+1.

After sign-complementing the encoding, the empty sum is uniquely represented, giving value 1; outside the achievement set value 0 occurs. The exact range is {0,1,2,...}, with no infinite fibers. This disproves Q2.12 and survey Problem 30.

## Q2.9 (first implication): countably infinite, never continuum

Keep the primary variables and sum rows s_ij-t_i-t_j for all i<j; omit all difference rows. As above, any two assignments in a fiber differ in at most one positive and one negative primary coordinate. Fix a baseline. Each primary assignment is thus obtained by changing at most two of countably many indices, giving at most countably many possibilities. All auxiliaries are uniquely determined, so no fiber has continuum cardinality.

When all measurements equal zero, t_i are arbitrary zero or one-hot assignments, with s_ij=t_i+t_j. This fiber is exactly countably infinite. Indeed every primary pattern with two ones is impossible. The range also includes every positive integer m: take baseline t=0, choose a finite set I of m-1 primary indices, set baseline s_ij=0 if either endpoint is in I, and s_ij=1 otherwise. For an assignment in this fiber, the complement N\I is infinite, and a 1 at any index outside I forces a sum auxiliary to be 2 by pairing it with another outside index. Two ones in I are likewise impossible. Every one-hot choice in I and the zero choice are allowed, and all auxiliary choices are determined. Exactly m representations result. Thus the exact range is {0,1,2,...,aleph_0}; continuum is excluded. This disproves the first question of Q2.9.

## Verification boundary

The binary-difference, at-most-one-positive, at-most-one-negative, cross-block support, common-block and at-most-two-changes lemmas are kernel checked in the companion CardinalFibers.lean (Lean 4.36.0-rc2, only standard axioms as reported by #print axioms). This does not formalize the countable encoding or cardinality arguments; those are the elementary analytic proof above. The results are author-level complete candidates, not independently verified.