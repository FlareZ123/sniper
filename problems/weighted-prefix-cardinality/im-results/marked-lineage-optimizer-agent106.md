# Exact marked-lineage and clipped-state optimizer for multiple high reserves

Agent 106, 2026-12-14. Author-level theorem and exact executable algorithm. This closes the **algorithmic exact marker-only multiplicity** problem left by A16/A76 for every feasible integer weighted profile. It does not bound the running time polynomially for unrestricted inputs, the number of short leaves in the returned realization, or the original Kraizberg linear-cardinality question.

## 1. Statement

For binary prefix trees, rank r means r letters a and weight 2^r; b leaves the rank unchanged. Prescribe arbitrary nonnegative integer weighted masses W_1,...,W_K at depths 1,...,K, and set R_0=1, R_j=3R_(j-1)-W_j. A stock is a histogram of genuinely available prefixes. Given 0<=d<=K and m>=1, the decision problem is whether some exact realization leaves at least m distinct depth-K prefixes with B<=d. Let L be the number of nonzero demands, plus one if depth K is not occupied. Put S=binom(m+d+1,d+1).

There is an exact deterministic algorithm with a histogram witness, using at most S^i states at the ith event and O(K^2 sum_(i=1)^L S^i) integer arithmetic operations. In particular it is fixed-parameter tractable in (d,m,L), with polynomial dependence on K, rather than enumerating all literal marked sets (which can require K^(dm)). No all-even condition or contiguous support is required.

A stronger demand-specific quotient of the states is exact: at each event depth j, keep the marked rank histogram and a vector of clipped exterior cumulative masses. If M_j is the number of occupied levels strictly after j, the cap of the rank-r cumulative mass (r<j) is at most M_j*2^(r+1), giving at most M_j+1 possible clipped values per coordinate conditional on the mark histogram. Thus the state bound is also S*(M_j+1)^j. Equal clipped states have exactly identical feasible future marked-signature continuations; larger clipped vectors safely dominate smaller vectors **only when the mark histograms agree**. All caps are computed backwards from the scalar demands, independently of the mark trajectory.

For the sufficiently long pure-a extension, first compute d_* using the exact single-threshold algorithm of [A76](exact-threshold-reserve-agent76.md). Then binary-search m<=min(2^d_*,binom(K,d_*)) with the new decision algorithm. The largest feasible m, denoted h_sat, gives the **exact** marker-only optimum
\[
  2^{d_*+1}-h_{\rm sat}.
\]
This follows from [A16's exact marker formula](rotation-and-greedy-obstruction-agent16.md) for N-K>=2^(K+1), and is fixed-parameter tractable in (d_*,L). It resolves the integer optimization itself, not the unrestricted asymptotic bound or joint short-cardinality optimization.

## 2. Arbitrary-stock suffix-minimum identity

For a stock c of ranks 0,...,j let A_r=sum_{t<=r}2^t c_t. At demand W define e_r=W mod 2^(r+1) for r<j, and e_j=W (the top cutoff has no higher rank). Descending greedy is feasible if and only if
\[
 A_r\ge e_r\quad(0\le r\le j).
\]
When feasible, the residual cumulative masses are exactly
\[
 C_r=\min_{s=r,\ldots,j}(A_s-e_s).
 \tag{1}
\]
In particular this identity holds with arbitrary gaps, unlike the contiguous-support shortcut used in earlier scalar constructions.

Proof. Let B_r be the unspent budget after processing ranks strictly above r. Initially B_j=W. Batched selection of rank r+1 gives
\[
 B_r=\max(e_r,B_{r+1}-(A_{r+1}-A_r)),
\]
because B_(r+1) differs from W by a multiple of 2^(r+2), and consuming min(c_(r+1),floor(B_(r+1)/2^(r+1))) coins leaves either its residue or the leftover after exhausting the rank. Subtract from A_r:
\[
 A_r-B_r=\min(A_r-e_r,A_{r+1}-B_{r+1}).
\]
Induct down from A_j-W. At r=0 the remaining budget can be paid exactly iff B_0<=A_0, so feasibility is precisely min_s(A_s-e_s)>=0. If feasible, the entire B_r is removed from ranks <=r, giving (1).

Ordinary greedy also leaves a refinement of every feasible residual, by the familiar exact dyadic exchange: when a competitor omits a greedily selected rank-r coin, extract mass 2^r from its selected lower coins and swap. See [A106's universal refinement proof](independent-review-agent106.md). Refinement is preserved by expansion and adding identical arrivals. Thus it is safe to use descending greedy **for a fixed marked lineage**, not across different lineages.

## 3. Marked signatures, including long zero-demand gaps

List event depths 0=j_0<j_1<...<j_L=K, consisting of the occupied levels plus final K. Suppose consecutive event depths are p<j and q=j-p. For a rank histogram x, expansion over q unoccupied intermediate depths is
\[
 (E^qx)_r=\sum_{i=0}^q {q\choose i}x_{r-i}.
 \tag{2}
\]
There are no selection constraints inside the gap.

At every event p designate a nonempty histogram z of at most m protected marks, supported at ranks >=max(0,p-d). Start with the one marked root and empty exterior. For the next event, choose any nonempty histogram z' with at most m entries counted with multiplicity, supported at ranks >=max(0,j-d), and satisfying z'<=E^q z coefficientwise. At the final event require exactly m marks. The exterior arrival histogram is E^q z-z'. Expand the previous exterior by E^q, add those arrivals, and greedily pay W_j in the exterior.

Soundness is literal: choose the marked descendants of the old marked prefixes with the specified ranks, and choose the exterior leaves from the remaining distinct prefixes. All descendants in a zero-demand gap are available. An old mark may have no chosen descendant; this merely overprotects an earlier node, and cannot produce a false positive. Completeness: given an actual solution with m desired final prefixes, use their distinct ancestor sets at the event levels. All have <=d b's; their signatures meet the constraints. For these fixed signatures the alternative exterior histories have identical rank-count arrivals. Inductively the greedy exterior refines every competing exterior and hence succeeds whenever the given solution does. This proves that searching signature sequences is exact, with no arbitrary identification of distinct literal prefixes. It extends A16's fixed literal reserved-trie subroutine to rank-aggregated event histories.

Each event has at most S weak-composition signatures (nonzero total <=m across at most d+1 allowed ranks); the root is fixed. Expansion (2) and greedy deletion cost O(K^2) integer operations per transition. Enumerating all signature histories already proves the stated FPT bound; the following exact quotient avoids revisiting equivalent histories.

## 4. Lossless backwards saturation

Let C_p(r) be the cumulative mass of the exterior after event p; it is zero for r<0, and its exact total R_p-mass(z) for r>=p. Thus only r=0,...,p-1 need be stored. For the next event j the cumulative exterior inventory before selection is
\[
 A_j(s)=\sum_{i=0}^{q} {q\choose i}2^i C_p(s-i)+U(s),\tag{3}
\]
where U is the cumulative mass of the fixed arrival histogram E^q z-z'. The total at j is known exactly: A_j(j)=R_j+W_j-mass(z').

Define backwards caps T_K(r)=0 for r<K. For consecutive events p<j put
\[
 H_j(s)=e_s+\max_{0\le r\le s}T_j(r)\quad(0\le s<j),
\]
\[
 T_p(t)=\max_{\substack{0\le i\le q\\t+i<j}}
  \left\lceil\frac{H_j(t+i)}{{q\choose i}2^i}\right\rceil
 \quad(0\le t<p).\tag{4}
\]
Here e_s is the residue of W_j as in Section 2; the exact top total is not clipped.

The state consists of z and x_p(t)=min(C_p(t),T_p(t)). In (3), replace each unknown C_p(t) by x_p(t), keeping the known zero and exact-total terms. Clip the result at H_j(s). This gives **exactly** min(A_j(s),H_j(s)), because every altered term already reaches H_j(s) by (4), all coefficients and arrivals being nonnegative. Hence it preserves every feasibility comparison A_j(s)>=e_s. The top total comparison is separately exact. If feasible, by (1) the new clipped coordinates are
\[
 x_j(r)=\min\left(T_j(r),\ R_j-\operatorname{mass}(z'),\
 \min_{r\le s<j}[\min(A_j(s),H_j(s))-e_s]\right).
 \tag{5}
\]
No information affecting these values was lost: for s>=r, H_j(s)-e_s>=T_j(r), so clipping the s term cannot alter the minimum after the outer cap. Equations (3)-(5) are an exact transition on compressed states. The proof uses nonnegative arithmetic only before subtracting the residue; infeasibility is checked first.

Consequently equality of states with the same marked histogram is a bisimulation for all later signature continuations; a transition depends only on the signature and clipped exterior, and the final test is the mark count. A representative history can be retained as a backpointer and replayed with ordinary greedy to recover a full histogram witness. Also, coordinatewise greater clipped exterior with the same signature implies every successful transition of the smaller is successful and yields a coordinatewise greater or equal clipped successor. This follows directly by monotonicity of (3)-(5), with common exact totals. Thus ordinary dominance becomes safe **within a marked signature**, addressing the incompatible-lineage obstruction from A28/A4. Pruning across signatures remains invalid.

Cap bound. With M_j future occupied levels, inductively T_j(r)<=M_j*2^(r+1). For s<j, H_j(s)<= (M_j+1_{W_j>0})*2^(s+1), because e_s<2^(s+1) and the prefix maximum of T_j is <=M_j*2^(s+1). Divide by binom(q,i)*2^i>=2^i and take ceilings: T_p(t)<=(M_j+1_{W_j>0})*2^(t+1)=M_p*2^(t+1). Initial terminal cap zero closes induction. Conditional on the marked signature, the total exterior is known, so C_p(t) is congruent to it modulo 2^(t+1). In [0,T_p(t)) there are at most M_p possible such integers; saturation is one additional value. This proves the claimed finite quotient bound. In particular after the last nonzero demand all exterior states with the same marks coalesce. All actual masses/counts on feasible inputs and cap thresholds have O(K+log(K+1)) bits. The complexity is an arithmetic-operation bound; integer multiplication costs are separate.

## 5. Exact long-marker optimization and remaining scope

For a feasible positive-residual profile, the A76 optimizer gives the smallest attainable final b-count d_*. At any realization attaining d_* its top-rank multiplicity is h. No realization has any prefix with smaller b-count. The exact test above determines h>=m by marking m prefixes with B<=d_*; all these must have B=d_*. By monotonicity in m it finds min(h_max,2^d_*) exactly. A16's marker formula max(2^d,2^(d+1)-h) then gives 2^(d_*+1)-h_sat. All realizations with d>d_* cost at least 2^(d_*+1), strictly worse than some d_* realization. The method is valid for arbitrary feasible integer profiles, including odd ones. It does not assume the disputed unrestricted weighted-feasibility statement for actual UD inputs.

This supersedes the earlier factor-<2 approximation **as an exact marker-only optimization algorithm**, while preserving its better O(K^2 log K) first-stage rank complexity. The marker-only obstruction still differs from the original joint cardinality question: greedy exterior choices can have large short cardinality, and neither the FPT bound nor the exact quotient promises uniformly linear leaf count. Novelty relative to the repository's A16/A28/A4/A76 approaches is the rank-aggregated event lineage and lossless suffix-residue quotient; external priority and independent review remain pending. No original verified-problem count change.

## 6. Reproduction

- [Python exact optimizer and replay](../sims/marked_reserve106.py), blob 5517d4acc0f2daf164f9e948f0ec86b959a91f63. Run with --test --depth 4. Local PASS: 8,505 arbitrary-stock suffix formulas including infeasible targets; every 2,625 positive-residual profile through depth four (3/15/135/2472 by depth), 31,699 high-reserve oracle comparisons plus exact marker optima; 7,163 seeded exact event-transition comparisons against full exterior histograms. The complete small-stock oracle enumerates every deletion count vector, not the optimizer's marked states. Returned witnesses are checked for exact weighted leaf demands and high-prefix multiplicity. Random seed 10620261214. The solver's minimum_b stage implements the earlier A76 theorem; the new multiple-mark stage uses (2)-(5).
- [Lean arithmetic kernels](../sims/MarkedReserve106.lean), blob 3a15ab0d1f7a4fdf52c6e4cb810630872cdc22bd. Lean 4.36.0-rc2, autoImplicit false, warningAsError true, all six named declarations passed (only propext, Quot.sound, and Classical.choice). They prove the exact batched greedy remainder, signed suffix-minimum step, clipping of sums and coefficient-weighted terms, exact residue/cap comparisons, and clipping of arbitrary finite weighted sums. The literal-prefix induction, event signature completeness, full quotient and complexity are analytic proofs above, not claimed end-to-end kernel checked.
