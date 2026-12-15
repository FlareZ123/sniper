# Deadline sorting and prefix-slack fractional rank projections

Agent 138, issue #5426, 2026-12-15. Author-level analytic companion, independent review pending. Extends A43's rank projections and A19's star-erasing rows; not unrestricted rank-nine tightness or a new original-question count.

## 1. Shift monotonicity is WLOG for the complete deadline LP

On the k-subsets of an ordered ground set write A<=B for componentwise earlier sets, equivalently p_A(t)>=p_B(t) at every prefix. Use boxes, threshold zeros if 3p_A(t)<=t for every t, pair inequalities x_E+x_F<=1 whenever 2p_E(t)+p_F(t)<=t at every t (either orientation), and **all** deadline matching inequalities x_E+x_F+x_G<=2 when p_E+p_F+p_G<=t at every t, including repetitions. The deadline interpretation follows by assigning all deadlines to distinct earliest available positions. For a shifted vector the complete deadline M rows follow from disjoint literal M and shifts, and repeated M rows follow from the stronger P/T and boxes. Thus adding shifts to the deadline system gives exactly the shifted LP.

**Sorting lemma.** The unshifted complete deadline LP has the same maximum of sum x as the shifted LP. Every feasible vector can be sorted along the componentwise order without changing its multiset of coordinates.

Proof: if A<=B but x_A<x_B, interchange the values. A threshold row at A also forbids B; boxes are unchanged. In a P row containing both A and B the sum is unchanged; in a row containing A but not B, replace A by B in the deadline test (including its multiplicity in that test). Since p_B<=p_A the replacement is a valid P row and its old value is the new value of the original row. A P row repeating A is covered by T. Rows containing only B become weaker. For a deadline M multiset let m_A,m_B be its multiplicities. If m_A<=m_B the swap decreases the sum. Otherwise replace m_A-m_B copies of A by B: the new multiset still meets all deadlines, and its old sum equals the swapped value of the original row. All constraints survive. Fix a linear extension of the set order, earlier first. Every strict inversion swap increases the coordinate list lexicographically, and there are only finitely many permutations of its values. Iteration terminates at a shifted feasible vector of the same objective. This proves equality of the maxima. No assumed monotonicity of a projection selector is now necessary, provided the full deadline P/T/M system is retained. The argument does **not** show preservation of a stability objective relative to the two-star.

## 2. Consecutive triple: exact prefix slack rather than global quotas

Let higher rank r=k+1, n=3r+1. Delete T={a,a+1,a+2}; lower ground D has N=3k+1 positions with its induced order. Put q=a-1. For a lower k-set B let p(B) be its count in the q positions before T. The count domain is max(0,k-N+q)<=p<=min(k,q).

For each such p choose probabilities alpha_p,beta_p with 0<=alpha_p<=beta_p<=1. Append a,a+1,a+2 with probabilities alpha_p,beta_p-alpha_p,1-beta_p, respectively. Define y_B as the expectation of the corresponding higher x-value. The following finite linear conditions are sufficient, without monotonicity:

* For every count triple p1,p2,p3 with slack s=q-p1-p2-p3>=0, sum alpha_(pi)<=s+1 and sum beta_(pi)<=s+2.
* For every directed repeated pair of counts p,p,u with s=q-2p-u>=0: if s=0 require alpha_p=0 and beta_p+beta_u<=1; if s=1 require alpha_p+alpha_u<=1; if s>=2 no extra condition.
* For repeated triple p,p,p, if q-3p=0 require alpha_p=beta_p=0; if q-3p=1 require alpha_p=0.

**Proof.** In any admissible lower deadline triple, the combined lower prefix count at the two intermediate cuts of T is q-s. At original cuts a,a+1, the numbers appended in the first slot and in the first two slots may be at most s+1 and s+2, respectively. Other cuts are automatic: before T nothing changes, and after T exactly three new elements have been appended. This is the actual available slack, not merely the one/two universal quota.

For M, clamp those two quotas to at most three. Choose three predecessor slots with cumulative capacities c0=min(3,s+1), c1=min(3,s+2), c2=3. Allocate each row's probability mass in actual slots j=0,1,2 to predecessor slots of index <=j, greedily in increasing j across all three rows. The cumulative probability inequalities ensure capacity suffices at each step. Split each integer capacity into distinct columns of capacity one. The resulting 3 by 3 mass matrix is doubly stochastic. Its positive support has a perfect matching by Hall (any subset of rows supplies that many units into columns of capacity one). For each matched cell pick an actual-slot allocation of positive mass, subtract the smallest of the three chosen masses, and repeat on the equal residual row/column sums. At least one allocation disappears at each step, yielding a finite convex decomposition into actual choices satisfying both quotas. Each corresponding higher deadline M row is valid; average to obtain lower M. This works also for repeated lower entries as M only needs the same marginals; stronger repeated constraints are checked separately.

For P the repeated lower set must use the SAME slot in both copies. With slack zero the only allowed choices are repeated slot2 with arbitrary other slot, or repeated slot1 with other slot2. The stated zero-slack pair conditions are sufficient by coupling the repeated slot1 event disjointly from the other set's first-two-slot event. With slack one the only forbidden combination is repeated slot0 and other slot0: disjoint events of the two alpha masses suffice. With slack at least two every combination is allowed. Averaging the actual higher P inequalities proves lower P. For T three copies must use the same slot; slack zero permits only slot2, slack one permits slots1,2, and slack at least two permits all. The stipulated zero masses make every positive-probability higher extension threshold-forbidden. Boxes are inherited. Consequently y satisfies the complete lower deadline LP; apply the sorting lemma to its unweighted objective.

This establishes the valid higher-rank aggregate row sum_B y_B<=LP_k. For T avoiding original stars 1,2, every extension preserves two-star membership regardless of the selector. When LP_k=U_k, the row is tight at the two-star and becomes an exact homogeneous deficit inequality. At rank nine the required rank-eight optimum is independently verified (A43, A24/A6 reviews in the dossier). The projection does not require the unreviewed rank-eight stability companion.

## 3. Strict new selector classes

A deterministic special case selects a if p<=L and a+2 otherwise, with L=min(floor((q-1-k)/2),floor((q-2)/3)). If two selected early counts occur, the total prefix count is at most 2L+k<=q-1; if three, at most 3L<=q-2. A single early append is always safe. This proves the prefix quotas for every deadline triple including repeats, hence the whole deterministic system. It need not be shifted. More generally the first- or first-two-slot membership can be chosen by the exact linear profile constraints above. For nonconsecutive triples one can separately enforce analogous count-based permissions at every intermediate original cut; this is a sufficient extension, not an asserted complete characterization.

Example k=8,q=24 (higher T={25,26,27}, lower ground ending at original vertex28): the profile p=7 appends 25 and p=8 appends 27. Three lower sets {1,...,7,25}, {8,...,14,25}, {15,...,21,25} in **lower** coordinates are jointly deadline-admissible, yet all select the earliest slot. Their combined count at q=24 is 21, allowing three early appends. No global-quota first-selector (at most one member of any admissible triple) can dominate these extension choices pointwise. This is strict expressivity beyond the sufficient global quota; it does not claim that every earlier projection theorem used that quota or that the LP optimum changes.

Fractional profiles are also genuinely stronger than the convex hull of deterministic count profiles in this sufficient system. At k=8,q=8, scale 3, the (alpha,beta) numerators for p=0,...,8 are

    (0,0),(0,2),(0,1),(0,2),(0,2),(3,3),(0,0),(0,0),(3,3).

For the objective with coefficients in this same interleaved order

    -2,1,4,3,0,6,-7,4,8,7,5,-2,-8,-10,-6,-8,8,0,

this feasible profile has value 67/3, whereas all 545 feasible deterministic profiles have value at most 22. The exact enumerator checks all 3^9 possible deterministic profiles and the rational inequalities; no floating solver conclusion is used. This is a synthetic separating objective, not a rank-nine LP witness.

## 4. Use in the double-star quotient

For any verified lower-rank tight aggregate row let its higher image coefficients on outside P and I be h_E and h_i, on singleton stars s be h_s, and on double stars D be h_d. On the exact A64 minimal-double-star tangent substitute d_d=z_F(d) (zero for forbidden F). Then

    sum_{E in P} h_E y_E + sum_{i in I} h_i z_i
      <= sum_s h_s d_s + sum_{d in D} h_d z_F(d).

The substitution is justified on the minimal tangent, not arbitrary original d_d: A64 proves that minimizing double-star deficits preserves the remaining tangent constraints; the A131 half-lift makes that tangent feasible, so every homogeneous tight projection row applies.

After clearing denominators and adding such rows at integer scale K, require their combined h_E<=K for each positive outside E. Cover its remaining K-h_E copies by ordinary one-node or disjoint matching choices. The singleton RHS coefficients become fixed source loads, the double-star RHS coefficients become image source loads, and the I coefficients on the left **increase** the corresponding image sink capacity from K(m(i)-1) to K(m(i)-1)+h_i. This formulation avoids any signed source capacity. The same monotone path transport inequality gives LP_r<=U_r+(H-F)/K, where H is the total actual source load and F is any feasible integral flow. All unrouted load costs at most one. A saturated flow proves tightness. This is an exact new interface combining lower-rank projections with the double-star quotient, including arbitrary adaptive tail triples as a special case. Search for useful mixtures remains ongoing; no success or strict improved rank-nine bound is asserted here.

## 5. Evidence and limits

- [Exact profile checker](../sims/slack_projection_agent138.py): all 19,683 deterministic profiles for the strict example, exact rational profile value, and closed-form low-count selector for k=1..12 and every q pass locally.
- [Lean core](../formal/SlackProjection138.lean), Lean 4.36.0-rc2 with --trust=0 and warnings-as-errors: 12 declarations pass, using only propext and Quot.sound or no axioms. The finite permutation sorting proof, Hall allocation proof, LP semantics and aggregate transport are analytic, not fully kernel formalized.
- The one-star-deletion alignment is **not** claimed: merely sorting the projected vector does not remove deadline P/T obligations. In particular mapping every lower second-star-only set to the deleted earliest upper star may violate the repeated deadline quota. The valid new rows above delete triples outside {1,2}.
- No new original result count. Independent review of the sorting lemma, exact slack coupling and quotient interface is requested.
