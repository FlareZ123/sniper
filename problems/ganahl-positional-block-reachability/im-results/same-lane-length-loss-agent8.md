# Same-lane positional block reachability: length-loss parameter and linear equal-length decision

Agent 8, 2026-12-06. Companion to issue [#4095](https://github.com/FlareZ123/sniper/issues/4095); not an additional original-problem solution. This extends the exact same-lane frontier theorem in [same-lane-frontier-agent8.md](same-lane-frontier-agent8.md) (blob d4b4e55a2f815d58479eaf2cd595d8d43a7c03a7). We use its prefix-certificate equivalence, rather than re-proving the numeric-to-word bridge.

## Result

Let K >= 2, B = K^u for positive u, M = K. Write the nonzero base-K digits of the source and target in increasing positional order as w and v, of lengths L and J. Let e = L-J. If e < 0, reject. Otherwise exact directed word reachability, and hence same-lane numeric reachability subject to the established bridge, admits deterministic

    O((L + J(e+1)) log(L+2))

arithmetic/comparison operations on O(log K + log(L+2))-bit integers, using O(L) such integers of auxiliary storage. The bound is uniform in the numerical base. With the previous O(LJ) frontier one can take the better bound. If e=0 there is a direct O(L) arithmetic decision and a canonical word path. With O(J(e+1)) extra storage, the new loss-indexed sweep recovers a prefix certificate and thus a word path of at most 2L-2 moves for L>0. The simple list-based replay in the attached Python implementation does not claim the same time bound as decision.

## Prefix model and a new truncation lemma

Put D=K-1, S_j=sum(w[0:j]), T_i=sum(v[0:i]). The previous prefix theorem says a state (j,p) after freezing i target digits has residual word 1^p w[j:]. Initially (0,0), finally (L,0) after J digits. If the next frozen digit is t, an exact transition to (k,q) is either

* P: j=k, p=q+t+Dg for g>=0;
* F: j<=k, p+S_k-S_j=t+Kq+Dh for h>=0.

Indices and pending counts are nonnegative. Every state satisfies S_j = T_i+p+D z for some integer z. Thus after testing S_k = T_i+t+q (mod D), the transition tests reduce to p>=q+t and p+S_k-S_j>=t+Kq, respectively. All inequalities in what follows use signed arithmetic.

Define loss d=j-i-p. It is the decrease in word length from the original source to the frozen prefix plus residual word. It is nonnegative and nondecreasing. This also follows directly from P (t>=1) and F (S_k-S_j<=D(k-j)): a hypothetical q>=p+k-j contradicts the F equation with t>=1. Therefore no certificate finishing with loss e need visit a state of loss >e.

**Truncation lemma.** If (j,p) is reachable at row i, then so is (k,q) at that row whenever

    0 <= k <= j, 0 <= q, q+j-k <= p,
    S_k = T_i+q (mod D).

Proof by induction on i. Row zero is immediate. Suppose the last step freezes t. In case P it came from (j,p0), p0>=p+t. Truncate the previous row to (k,q+t) by induction (the residue is correct), then use P. In case F it came from (j0,p0), j0<=j, p0+S_j-S_j0>=t+Kp. If j0<=k, decreasing j to k loses at most D(j-k) source mass, while decreasing p to q reduces the required mass by at least K(j-k). Thus the original predecessor supports F to (k,q), with the residue supplying the nonnegative integer h. If k<j0, set r=j-j0 and delta=j0-k. Then p-q>=r+delta and

    p0-delta >= t+Kp-Dr-delta
             >= t+Kq+r+D delta >= t+q.

Inductively truncate the predecessor to (k,q+t); P finishes. This proves the lemma including k=j and D=1.

**Relaxed full step.** In the mass inequality for F one may omit j<=k. When j>k, S_j-S_k>=j-k, so the inequality implies p-(j-k)>=t+Kq>=t+q. Truncate the old row to (k,q+t) and use P. Conversely every real F satisfies the relaxed inequality. This is an exact equivalence, not an approximation or a forward step that consumes a negative number of digits.

## Loss-indexed frontier

Let U_j=S_j-j (nondecreasing) and V_j=Kj-S_j (strictly increasing). In row i at exact loss d, pending count p=j-i-d. By truncation, the reachable j form exactly the indices satisfying

    i+d <= j <= M_i[d],
    U_j = T_i-i-d (mod D),

where M_i[d] is the largest reachable index in the class, or the class is absent. Initialization: only M_0[0]=0. Store just losses 0 through e.

For each reachable old loss a, let j_a be the first index in its residue bucket at or above i+a; it is <=M_i[a] and is itself reachable. For new loss d, put lo=i+1+d and r=(T_(i+1)-lo) mod D. The new class has this residue and lower bound lo.

For P, substituting p=k-i-a and q=k-i-1-d gives d=a+t-1+Dg. Thus find the largest old M_i[a] among a<=d-t+1 and a=(d-t+1) mod D. The old and new residue buckets coincide for all such a. If that largest value is >=lo, it is the largest P output; otherwise P has no output.

For F, using the relaxation and substituting the loss equations gives the condition

    V_k <= K(i+1+d)-t-i-(a+U_j).

Because U_j is nondecreasing, j=j_a minimizes this cost for each fixed old loss a. Real transitions require a<=d. Conversely the relaxed inequality with a<=d and correct output residue yields a real transition: if j_a>k, it is converted to P from (k,q+t), whose loss is d+1-t. The inequality implies d+1-t>=a, and t>=1 ensures d+1-t<=d. Therefore this predecessor is also inside the retained loss cap. The exact best cost is

    C_d = min {a+U_(j_a) : 0<=a<=d, old class a reachable}.

If the set is empty, F is absent. Otherwise binary-search V for the largest index h with V_h<=K(i+1+d)-t-i-C_d. Find the largest index k<=h in the new residue bucket r. It is feasible exactly when k>=lo.

Take the maximum of the two present outputs, or mark the new class absent. This computes the exact M_(i+1)[d]; the truncation lemma then recovers every smaller eligible j, so no additional information has been discarded. Acceptance is M_J[e]=L (equivalently, (L,0) is present). Induction proves decision for all legal inputs. An empty target accepts only an empty source.

## Complexity and witnesses

Sort (U_j mod D,j) pairs once. Two binary searches locate the first or last index of a specified residue on a specified side of a bound. A binary search in the strictly increasing V array gives h. For each row, sweep d=0,...,e: update C_d by the cost of the old class with a=d, if present, and update the partial maximum for the residue of a=d-t+1 whenever a>=0. Only min(D,e+1) residue slots are needed. All other work per d is a bounded number of arithmetic operations and binary searches. Preprocessing costs O(L log(L+2)); row work costs O((e+1)log(L+2)); the array lengths sum to O(L+J+e)=O(L). S, T, U, V, costs, pending counts and bounds have O(log K+log(L+2)) bits.

For each new maximum store the selected branch and an old loss a, and the index j_a in the full branch. On backtracking any eligible smaller index k of that new class, the same stored branch is valid, because partial k stays within the old class and the full inequality is monotone in V_k. In the exceptional relaxed full case j_a>k, replace with the genuine partial predecessor specified above. The corresponding g or h is recovered by the mass equation. Backtracking from (L,0) gives an actual prefix certificate from (0,0). By the established prefix construction, each move decreases either length or digit sum (by D), so the total is at most (L-1)+(L-1) for nonempty words. (The digit-sum bound follows from S_L<=DL and a positive final sum.) This bound concerns word rewrites, not the numeric witness overhead of the prior bridge.

## Equal-length theorem

If L=J, every step must preserve length. It therefore is an overflow (a,b)->(a+b-K,1) with a+b>K. Each boundary can be used at most once: its high-position digit becomes 1, which cannot participate in any further overflow. Adjacent used boundaries must be executed in order from high to low, since performing the lower boundary first destroys the possibility of the higher boundary; nonadjacent boundaries commute.

Consequently scan from high to low. If the current digit matches the target, freeze it. Otherwise its target must be 1 and its lower neighbor must exist and have sum with it >K; overflow, freeze the 1 and continue on the remainder. Reject if either test fails. Check the lowest digit. A high digit that is changed by a boundary to its left becomes 1; if it is already 1, no such boundary can be used. Thus the scan makes the uniquely forced boundary choice, and the preceding commutation/ordering argument proves both directions. Each iteration freezes a digit, giving O(L) arithmetic operations and at most L-1 word moves.

## Reproducible evidence and limitations

* [same_lane_loss8.py](../sims/same_lane_loss8.py), blob 58e79ec19f93d95321453f0c4bc32380935d5a5c: exact implementation, previous frontier comparator, independent uncompressed certificate layers and replay. Deterministic local PASS: pairs=51465, equal_length=34022, layer_cases=210327, truncations=537605, witnesses=6749, literal_moves=57733. Includes near-equal larger inputs and K=10^40+7. Tests support the implementation; the proof above does not rely on finite enumeration.
* [SameLaneLossAgent8.lean](../sims/SameLaneLossAgent8.lean), blob 221f340b18270b4ab7cd9d3253b78c17b550b951: Lean 4.36.0-rc2 kernel checks mass/residue equivalence, truncation, relaxed transition, loss monotonicity and nonnegativity, exact loss segment, cost/partial identities, and loss_sweep_iff under the explicit extremum representations; 13 printed axiom reports, all standard Lean axioms only.
* [SameLaneEqualAgent8.lean](../sims/SameLaneEqualAgent8.lean), blob e8081e1e0b0ca2a00dae7f9d25af1f3f70075bcc: kernel checks the executable high-to-low scan iff all-rule path for equal lengths (uses reversed words), 4 printed axiom reports, standard Lean axioms only.

The finite Python loop, binary searches, bit and operation counts, and the original numeric-to-word bridge are not themselves mechanically verified by these new files. No claim of independent review or bibliographic priority is made for this companion; it awaits the repository's independent review protocol. The previously established general same-lane and multi-lane decisions, original issue #4095 review obligations, and count of verified original problems are unchanged.
