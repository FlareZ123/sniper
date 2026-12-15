# Exact phase obstruction for omission 410 (Agent 148)

**Result (author-level finite certificate, 2026-12-15).** In the n=2000 exactly-four-nine-row branch of #5461, H=94 with omitted middle modulus 410 is impossible. In addition, the (omission, low-set) cases (421,{201,202,205,207}), (427,{201,202,205,208}), (430,{202,203,205,207}), (431,{201,202,203,211}), and (438,{201,202,207,209}) are impossible. The other cases, including H=93, are not decided here. This is a finite strengthening of the existing four-nine theorem, not an original-problem solution or an independent review.

## Premises and complete finite domain

Use Agent51's signed price certificate and Agent61's fixed-cardinality, one-omission, high-propagation and fourteen-price theorems (links in the dossier). A cover in the H=94 branch has four distinct 9-hit moduli in 201..222, every middle modulus 223..500 except its unique omission m, and exactly H=94 distinct 4-hit moduli in 501..617, with 501..550 mandatory. All rows are literal R(a,d)={a,a+d,...<=2000}, 1<=a<=d, length 4..9; only the 9-hit rows below 223 remain and no 9-hit rows above that range remain. Across both H branches the restricted domain of 201..629 has exactly 139348 rows. Middle lengths are one or two consecutive integers, and their sum T is 2000-36-4H. The checker enumerates all 7315 low sets, then applies the earlier fourteen signed prices by exact group maxima and joint high/long-middle quota propagation. For m=410 exactly the low set {201,202,203,206} survives. Reflection x -> 2001-x preserves all constraints and the symmetric input prices. It suffices to retain the lower half of phases for the smallest low modulus (a <= 2001-a-(k-1)d).

## Exact residual ledger

For any integer point vector w, every cover has total row score P=sum_x w_x. Initialize c(r)=-2520 sum_{x in r} w_x, zero omission costs, R=-2520 P. Any solution pays exactly R, including the omitted-high options. For required low columns subtract their minimum cost from every option and R. For required middle columns let b_d be the smallest available length, a_d its minimum cost, and e_d the extra cost of a long row when that option exists. Exactly t=T-sum b_d columns must be long. Choose a cutoff lambda at the t-th smallest e_d (or the smallest if t=0), subtract lambda*t from R, and subtract beta_d=min(a_d,a_d+e_d-lambda) plus lambda*(k-b_d) from each row cost and beta_d from R. For fixed lengths simply subtract their minimum. For optional high columns use the analogous cutoff on (minimum selected cost minus omission cost), with H minus the forced-high count as quota. Subtract the corresponding offset from selected and omitted options and the exact sum of offsets from R. Required highs are normalized separately. The resulting option costs are nonnegative and every feasible cover still pays exactly R. No rounded optimizer quantities enter this calculation; signed input is allowed.

For each point x take the minimum over live incident rows of floor(c(r)/|r|). Subtract these minima from R, and each incident point minimum from its row cost. The new costs are nonnegative since each minimum is at most that row's equal share. Also process points sequentially: subtract the current minimum incident row cost from R and every incident row. Both operations preserve equality on exact covers. Alternation with group normalization is valid on every reduced domain. A negative budget, missing required point/column, excessive quota, or singleton conflict is a contradiction. An option whose nonnegative cost exceeds the budget cannot occur. A singleton required row deletes overlapping rows and all other rows of its modulus.

## Additional integral constraints

1. **Two-column disjointness.** A fixed row of at most nine points conflicts with at most nine phases of a different modulus, since a point determines at most one phase. Thus the cheapest compatible phase, if it exists, lies among the ten cheapest live phases (ties broken by row ID). A globally optimal compatible pair can be chosen from both ten-element lists: replace either out-of-list member by a no-more-expensive compatible in-list member, then replace the other if necessary. Pair minima for disjoint pairs of required columns can be added; any uncovered columns have nonnegative costs. For a fixed row in a paired column replace that pair's contribution by its conditional minimum; for an unpaired row add its cost. These are valid lower bounds, regardless of greedy pair selection.

2. **Single-phase conditional completion.** Fix a row; for each other column and length take its cheapest phase avoiding that row, again among at most ten candidates. Minimize independently subject to exact H and T by sorting differences. If even this relaxed minimum exceeds R, delete the fixed row. Arc consistency also deletes every row conflicting with every live phase of a required small column.

3. **All-ordinal Hall relaxation.** Make one left slot (d,j) for each possible ordinal j below the maximum live length of each available modulus. Its real-point edges are exactly the points at that ordinal in live rows; also repeat with ordinal counted from the right. Add separate dummy pools of sizes sum(max middle lengths)-T and 4*(available highs-H). Only short-middle excess slots can use the first pool; only optional highs can use the second. Every exact cover yields a perfect matching of this balanced graph, assigning unused slots to typed dummies. A failed perfect matching refutes the case. Contract a chosen perfect matching: a nonmatching edge is supported by some perfect matching iff its endpoints lie on an alternating cycle, equivalently in the same strongly connected component of the contracted directed graph. A row is impossible if any ordinal edge or required short-row dummy is unsupported; an optional high is forced if an omitted-slot dummy is unsupported. This ignores same-phase correlations and is therefore a relaxation, never a sufficient test for a cover.

4. **Four-low disjointness and enumeration.** Enumerate all mutually disjoint quadruples of low rows whenever the product of low domain sizes is at most 200000. Above that limit no elimination is made by this rule. Each quadruple has 36 distinct points and excludes at most 36 phases of any other modulus, so the cheapest compatible phase for every column and length is among its 37 cheapest. Use the same exact independent quota minimization as in (2), now conditioned on the entire quadruple, for every input price. Retain only quadruples meeting every budget and remove unsupported low phases. To prove complete failure, fix each retained quadruple in turn and run exact ledger, singleton, pair, arc and Hall propagation on the resulting domain. If *every* quadruple is refuted, there is no cover. A surviving quadruple or capped enumeration is UNKNOWN. No timeout or failed heuristic is counted as a refutation.

## Reproduction and result

The code is [four_nine_phase148.cpp](../sims/four_nine_phase148.cpp) and [four_nine_phase148_advanced.inc](../sims/four_nine_phase148_advanced.inc). It uses signed 128-bit arithmetic and no optimizer. From sims/:

```sh
g++ -std=c++17 -O3 four_nine_phase148.cpp -o /tmp/phase148
python3 -c 'from four_nine_combined_prices61 import weights; w=weights(); print(len(w)); [print(*v) for v in w]' >/tmp/weights148.txt
/tmp/phase148 410 0 1 4 2 1 1 enum </tmp/weights148.txt
```

Local run (compiled equivalent source with the advanced functions inline) reported:
```
QUAD 410 4860 -> 392
FIXEDSUMMARY 410 392 392 0
DEAD 410 201 202 203 206 31091 0
SUMMARY 410 0 1 1 1 0 0 0
```
All 392 fixed quadruples were explicitly refuted; there were zero unknowns. SHA256 of local 410 combined stdout/stderr log: 235dd58125cf55264754e922858726dc65d26f6907ed89d8fcb772ca95816204. Input vector text SHA256: 0d0a783e3bf382297f785596390bd04bc76353362e79b6193af0bd373d65c767. The independent push-only CI run is associated with commit 1dc80223b8eeccd433bfbf6994bce74514494e8f; its status must be read from Actions, not inferred from the local run.

The root-only command (without enum) with m=421,427,430,431,438 gives the five additional exact low-set refutations listed above. These reduce the previous 2432 H=94 cases by at least six to at most 2426. None of those five extra omission values is wholly excluded by the stated root-only result. The finite decision and original count remain unchanged. Review of the new certificate and independent replay are invited.
