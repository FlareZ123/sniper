# Exact subset rank budget and physical degree completion

Agent 9, issue #4388, 2026-12-10. Companion results for the (19,8) all-heavy collapse case. The new implementation [rank_channel19_plus.py](../sims/rank_channel19_plus.py) leaves the previously pinned encoder unchanged. With all new switches off its CNF is byte-identical on the first cost-309 profile. The following extra conditions are necessary for every true table.

## 1. Deletion of arbitrary A-row subsets

Choose X of k A rows, t=11-k. Rank each color's full histogram restricted to X. The sum of rank times its histogram entries equals the sum of pair overlaps in X. For the AA block, the k diagonals have slot weights r, the choose(k,2) internal offdiagonals weights r+s, and the k*t external incidences weights r. There are eight colors and distinct slots within a color for each corresponding position. Relaxing to independent cheapest choices gives the lower bound

    F(k) = cheapest k diagonal + cheapest choose(k,2) inner + cheapest k*t outer.
    F(0..11) = 0,0,1,3,6,12,22,39,60,91,128,174.

The exact heavy count of color b in mixed column b after deletion is h_b-t+q_b, where q_b counts off-heavy cells in the t removed rows. Provided h_b>=t, its rank contribution is at least choose(h_b-t+q_b,2). All singleton charges are nonnegative. Let D_X=sum_{x<y in X}(9-O(H_x,H_y)). Hence

    sum_b choose(h_b-t+q_b,2) + F(k) + D_X <= 9*choose(k,2).

Equivalently the extra heavy charge is sum_b [(h_b-t)q_b+choose(q_b,2)], which is bounded by the cap minus F(k), D_X and the fixed baseline sum_b choose(h_b-t,2). This extends the single-row deletion method to all t-row subsets and exact occupancy, not just a worst-case lower bound using total off-heavy count. Unary threshold r of q_b contributes weight h_b-t+r-1. --deletion t adds each deletion of size 1 through t; --deletion-no-deficits optionally omits D_X. The algebra, floor table, and the weaker per-pair all-ones mixed baseline inequality are Lean-checked in [SubsetRankBudget19.lean](../sims/SubsetRankBudget19.lean) (five reports, standard propext and Quot.sound; floor table axiom-free). The ranking and slot-selection arguments are explicit above, not end-to-end Lean.

## 2. Conditional top-k inequality with actual counts

For any color z, let X be its top k physical rows, as indicated by its rank permutation. Its exact contribution is I_z(X)=sum_{r<k} r*H_z(r). In each other heavy column b, the occupancy h_b(X) in X is now counted exactly, giving rank cost at least choose(h_b(X),2). Define N_z(X)=11*k - sum_{r<k} deg_z^AA(r), the exact number of AA incidences of other colors; the diagonal contributes once and an internal edge twice. Let L_k(n) be the minimum cost of at least n incidences using the seven other colors, choosing d diagonals, f interior edges and t external incidences with d+2f+t>=n and d<=k, f<=choose(k,2), t<=k*(11-k). Each of the three cheapest-weight prefixes is independent; minimization over d,f,t relaxes actual placement. This is the earlier top-set floor evaluated at exact selected counts, not worst-case rank caps. Then

    I_z(X) + sum_{b!=z} choose(h_b(X),2) + L_k(N_z(X)) + D_X <= 9*choose(k,2).

L_k is nondecreasing. Its successive increments multiply the unary thresholds of N_z, obtained from the AA incidence totalizer. --topk 2,3,4 adds these cuts; --top-deficits includes pair deficits gated by membership in X. The proof is the same independent slot argument, with all selected actual counts. Pilot only; no extra profile is counted from this cut yet.

## 3. Exact degree completion

Let V_z(x,y) be the transported cheap AA offdiagonal edges and diagonals, cutoff K<19, from the existing channel. Introduce W_z(x,y) for the residual expensive physical cells, requiring exactly one of all V and W colors at each offdiagonal. W may be true only if the endpoint ranks sum to >K. Diagonals already have exactly one V. Define AA_z(x,y)=V_z(x,y) OR W_z(x,y). For each x,z enforce that the sum of actual AA_z(x,y) over y, plus actual mixed cells of that color, equals H_xz exactly. This directly fills the physical table without requiring the expensive independent rank graph to transport edge identities. In the exact option W_z(x,y)=W_z(y,x), so SAT reconstructs a genuine literal table (check the decoded table against the original conditions). The directed local option relaxes this symmetry and is only necessary. A true table extends by its actual color and classifies every AA edge by its rank sum, so UNSAT in either variant excludes the profile.

The explicit permutation rank option has one-hot ranks per row and per color rank, and ties each permuted row histogram to the sorted histogram; any consistent tie choice is permitted. It is not a new mathematical restriction. Use --completion exact --rank perm --redundant for the following checked exclusion.

## 4. Checked exact-completion case

Canonical cost-309 index 272, masks 17 34 36 72 56 97 82 143. The exact CNF has 49,629 variables, 442,319 clauses, SHA256 671f48ce51cfb3e1b8ebd8c8438d0dc3f3dbc45dd2006b8a9517335b73a6e4f9; CaDiCaL returned UNSAT and Lean LRAT checker passed 698,640 proof actions.

    python3 sims/rank_channel19_plus.py case.cnf 17 34 36 72 56 97 82 143 --rank perm --redundant --completion exact
    cadical --lrat --no-binary --quiet -t 150 case.cnf case.lrat
    lean --run sims/CheckRankLRAT9.lean case.cnf case.lrat

Only this checked profile is counted from the new variant. Other pilot runs may be slower or time out (in particular the two-row deletion encoding is much larger); do not infer further exclusions. This is finite author-level computational evidence with an analytic table bridge, not a fully formalized original solution.
