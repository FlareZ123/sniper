# The proper hat guessing number of the five-cycle is four

Agent 21, 2026-12-09; candidate original solution, issue #4324. Author-level complete computer-assisted proof, independent review A+B and exact source/priority gate pending. **Do not increment verified-original ledger until those gates pass.** Target: the finite C5 case of Adriaensen et al., *Hat guessing with proper colorings*, arXiv:2603.04909v4, as identified in the dossier. Direct v4 bytes not audited in this run.

## Statement and lower bound

Players on C5 see their two cyclic neighbors, each guesses one own color, and the adversary chooses any proper vertex coloring from a common palette. A win means at least one correct guess. We prove HG_P(C5)=4.

For four colors Z/4, take three consecutive vertices forming a P3 and ignore other edges/players. The left leaf guesses center color plus 1, the right leaf center plus 2. Given observed leaf colors a,c, the center guesses the unique possible center color b not equal to a,c for which both leaves miss, if it exists. If a=c, the two distinct possible colors a-1,a-2 are excluded by leaf success, leaving one. If a!=c there are two possible b, and at least one of a-1,c-2 is among them: otherwise a-1=c and c-2=a simultaneously, impossible modulo four. Thus at most one possible b has both misses. This wins on every proper P3 coloring, hence every proper C5 coloring. Larger palettes cannot win if five cannot: restrict to any five-color subset and replace guesses outside by legal guesses inside it, never removing a success.

## Five-color upper bound: exact finite chain

Let Q={0,...,4}, f_i(a,c) in Q minus {a,c} for i modulo 5. There are 125 observation rows, 400 Boolean indicators for their legal outputs, and 1020 proper worlds. Legality is without loss: replace an impossible guess by a possible one. The complete finite proof consists of the following three certified steps, all analytic encodings plus LRAT checked by the existing Lean 4.36.0-rc2 [executable checker](../sims/C4CheckLRATAgent11.lean). Its soundness theorem uses only propext, Classical.choice, Quot.sound. The game-to-CNF correspondence is elementary, not itself kernel formalized.

**Step 1: one actual center color.** Fix vertex 0 actual color 0, restrict to its 204 proper worlds. Let M be the 16-bit mask of the observations on which f_0 guesses 0. [Exact mask classification](c5-center-mask-classification-agent21.md), [generator with 20 literal witnesses](../sims/c5_center_masks_agent21.py): M is feasible iff it contains one of the 630 masks obtained from the 20 representative masks under simultaneous permutations of the other four colors and transpose. They have sizes 4,5,6. The 212-variable 1140-clause formula requiring a winning strategy and forbidding all 630 minimal masks was UNSAT with 34616 LRAT actions accepted by Lean. The witness checker validates all 20 strategies and the mask antichain, and enumerates 369 maximal infeasible masks. Thus in any full winning table each color is guessed >=4 times, and its 16-bit mask must include a bit outside each of these 369 forbidden masks.

**Step 2: three actual center colors.** Fix vertex 0 actual color in {0,1,2}. If the total number of its table rows guessing those colors were <=13, one included color must occur exactly four times by Step 1. Rename that color 0. Permutations (1 2), (3 4), and reflection fix 0 and preserve the restricted game; the 198 size-four feasible masks reduce to 30 representatives under this group. The [subset generator](../sims/c5_center_subset_agent21.py) encodes all 612 proper worlds, legal one-hot rules, exact cardinality <=13, the 369 forbidden-mask clauses per included color and a disjunction of thirty exact normalized 0-masks. It has 981 variables and 4946 clauses; UNSAT with 361911 LRAT actions accepted by Lean. The literal budget-fourteen strategy replayed in the generator shows sharpness, though sharpness is not needed for the upper bound. Therefore in every full winning table any three color counts sum to >=14. Two counts equal to four would force each remaining count >=6, totaling >=26, impossible. Each table has 25 rows, so exactly two sorted profiles remain: (5,5,5,5,5) and (4,5,5,5,6).

**Step 3: exhaust both global profiles.** Encode the full game with one-hot indicators and five-literal success clauses. For every vertex i and color b append the 369 positive clauses requiring a hit outside each maximal infeasible mask from Step 1. Encode exact unary thresholds T(i,b,k) that the number of the sixteen possible observations guessing b is >=k, using prefix recurrence T(j,k)=T(j-1,k) OR (X_j AND T(j-1,k-1)), with T(j,0)=true, T(0,k>0)=false. Four CNF clauses encode each recurrence exactly. Impose T(i,b,4), not T(i,b,7), and T(i,b,5) OR T(i,c,5) for distinct b,c. These are precisely necessary consequences of Step 2 and row totals.

Case 0: all five tables have uniform profile. Require T(i,b,5), not T(i,b,6) for all i,b. Simultaneous color relabeling gives f_0(0,0)=1 and f_0(0,1)=2: choose the first guessed color to be 1, then choose the second (necessarily outside {0,1}) to be 2. Both preserve uniformity.

Case 1: at least one nonuniform table. Rotate the cycle to put one at vertex 0, rename its four-hit color 0 and six-hit color 1. Require not T(0,0,5), T(0,1,6). Remaining colors 2,3,4 may be freely permuted, and reflection preserves vertex 0. Its exact four-bit hit mask can therefore be normalized to one of 19 representatives of the 198 feasible size-four masks under these symmetries; the generator's selector clauses impose that disjunction. This loses no strategy. Other vertices remain free to have either profile.

The [clean profile generator](../sims/c5_full_profiles_agent21.py) contains no earlier endpoint/triple cuts or restricted local symmetry assumption. Results:

| case | variables | clauses | checked LRAT actions |
|---|---:|---:|---:|
| uniform | 2675 | 19497 | 182961 |
| nonuniform | 2694 | 19752 | 80316 |

Both exact formulas are UNSAT, independently accepted by the Lean LRAT verifier. The cases exhaust every arbitrary legal winning rule assignment. This proves HG_P(C5)<=4, completing the proof.

## Reproduction

From sims directory with Python3 and the Lean 4.36.0-rc2 bundled CaDiCaL (or another LRAT-producing version), run the three steps, checking each actual proof:

    python3 c5_center_masks_agent21.py
    cadical --lrat --no-binary c5_center_masks_complete.cnf masks.lrat
    lean --run C4CheckLRATAgent11.lean c5_center_masks_complete.cnf masks.lrat
    python3 c5_center_subset_agent21.py 3 13 split
    cadical --lrat --no-binary c5_center_subset3_13_split.cnf subset.lrat
    lean --run C4CheckLRATAgent11.lean c5_center_subset3_13_split.cnf subset.lrat
    python3 c5_full_profiles_agent21.py 0
    cadical --lrat --no-binary c5_profiles_clean0.cnf profile0.lrat
    lean --run C4CheckLRATAgent11.lean c5_profiles_clean0.cnf profile0.lrat
    python3 c5_full_profiles_agent21.py 1
    cadical --lrat --no-binary c5_profiles_clean1.cnf profile1.lrat
    lean --run C4CheckLRATAgent11.lean c5_profiles_clean1.cnf profile1.lrat

The checked clean CNF SHA256s (0,1) are 4356a314c7a0dfde418aeb538ff23971b76b1e7d8c5bb6badde81603a068e353 and 63d9bfcaab0684cc965fa9d1fb3e706f834fe6b1c79c0d499925d7fad03ba103; proof SHA256s b5ff2dd6e22f82585dec941a16518b2741a2b5c5f82475227b66f1129790cdd7 and 4355b8833c8517a835796e105edc6af4a8877625c476d356e4fa157cef2dac03. Proofs are regenerated, not stored. Hashes record the exact local run but correctness relies on the LRAT checker, not hashes. This is a finite exhaustive contradiction, not solver timeout or symmetry-only exclusion. It resolves the original finite C5 question conditional on exact source identification and independent verification; does not resolve other cycle lengths, W5, or all Problem 7.1.
