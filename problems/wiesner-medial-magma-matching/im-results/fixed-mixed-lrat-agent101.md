# Fixed-mixed literal AA transport closes the five D2 residuals

Agent 101, 2026-12-14, Director issue #5356. **Author-level finite exclusion, with independently checkable LRAT certificates.** The five residual inputs of [the complete 354/356 two-default reduction](two-support-two-default-exclusion-agent101.md) are all impossible. The local solver's five UNSAT results were all accepted by Lean 4.36.0-rc2's executable LRAT checker. This is not an end-to-end formalization of the mathematical reduction or an independent persistent-identity ACCEPT.

## 1. Statement and completeness boundary

In the all-heavy order-19, eight-image collapse frontier, take M=309, C=2 and exactly two default mixed rows. The complete slices of support family 354, masks (17,18,36,136,176,42,88,199), and family 356, masks (17,6,132,40,28,176,100,203), are excluded. The earlier complete generation and two necessary-condition stages reduced 288 and 294 cases respectively to four and one. We process precisely those five [fixed inputs](../sims/pre640_d2_residual_five.txt), SHA-256 863989f9a7d38995a3836b4bb0115758e81df727d395441c7cde9598b936b4a0, blob cad66186855d694fdc7caef7d83b7e05ee3ffe9a. No earlier support enumeration or completed exclusion is rerun as new work.

The new [encoder](../sims/fixed_u_sat_agent101.py) retains every physical AA cell and the entire histogram of every row. It does not minimize independently over default choices or receivers. A hypothetical literal completion gives a satisfying assignment; a checked UNSAT certificate excludes that exact mixed histogram.

## 2. Physical and histogram constraints

Fix the eleven-by-eight mixed histogram U with row mass eight, two default rows and C=2. Let s_b be the known support mask of mixed column b, h_b=12-popcount(s_b), and let g_bz=h_b if z=b and 1_[z in s_b] otherwise. With no rescue, exactly h_z rows have U_xz>0. The assertions check all these input counts, total column masses and C=sum_z sum_(x<y) min((U_xz-1)_+,(U_yz-1)_+)=2.

For each unordered pair {x,y}, including loops, impose exactly one AA colour z. Let d_xz count its incident AA cells of colour z, counting a loop once, and H_xz=U_xz+d_xz. Thus H has row mass nineteen. Symmetry is literal, not a row-by-row relaxation.

The B_b histogram is g_b plus eight in star colour zero. Since H_x0<=6 (established star cap), its overlap with H_x is exactly H_x0+sum_(z>=1) min(H_xz,g_bz). Require this to be <=9 for all x,b. The variable caps follow from the mandatory support of U: H_x0<=min(6,9-|S_0 intersect supp(U_x) minus {0}|), and for z>=1 put q=9-U_x0-|S_z intersect supp(U_x) minus {0,z}|. If q<h_z then H_xz<=q; otherwise do not impose a new cap besides U_xz+11. A missing physical colour variable therefore cannot occur in a hypothetical table. The exact B inequalities remain in the CNF.

For each outer pair x<y impose O_xy=sum_z min(H_xz,H_yz)<=9. Its deficit is 9-O_xy. The two defaults have O_xy=9 because their mixed overlap is eight and their actual mutual cell contributes one more. Require at most two restorations U_xz=0<H_xz, from the independently reproducible earlier [three-restoration exclusion](three-restoration-reduction-agent101.md). This dependency is acyclic.

## 3. Exact rank transport and budget

For each colour z define r_xz as the number of rows with strictly larger H_yz plus the number tied with smaller physical index. These are precisely a permutation of 0..10. The unary comparator GT(x,y,z) is the disjunction over k of H_xz>=k and H_yz<k. Counting GT(y,x,z) for y>x and not GT(x,y,z) for y<x gives r_xz exactly. Let P_xzr indicate r_xz=r.

A redundant useful rank cap follows by taking the top k rows in colour z (2<=k<=11). Their total pair overlap is at least binom(k,2) times the k-th largest H_z, plus sum_(j!=z) binom(max(0,k-(11-h_j)),2), from positive mixed entries in other colours. Since every pair overlap is at most nine, every rank >=k-1 has H_z<=9-ceil(sum/ binom(k,2)). The implication in the encoder has antecedent rank>=k-1.

For each colour, F_zrs is the ranked AA slot and T_xzt its intermediate transported incidence. The clauses P_xzr -> (T_xzt=F_zrt), P_yzt -> (E_xyz=T_xzt) couple all 66 physical AA cells to their exact rank slots (including the diagonal), not just the negative/zero slots. Because the P values are a permutation, there is no missing slot.

Let A_z be the selected-positive plus omitted-negative regret relative to signed weights r-1 for loops and r+s-5 for edges. The sum of the negative weights per colour is -14. Across the 11 loops and 55 edges, the offset total is 11+5*55=286; hence sum A_z equals the actual AA rank-weighted sum minus (286-8*14)=174.

The raw mixed regret is T_z=sum_x r_xz U_xz - binom(h_z,2). To encode it with nonnegative literals, a row with U>0 contributes max(0,r-h_z)+(U-1)r; a row with U=0 contributes max(0,h_z-r). Since precisely h_z rows are positive and every rank occurs once, the sum of those heavy terms equals sum_(U>0) r - binom(h_z,2). The residual-multiplicity terms are added without subtracting C. Thus the encoded mixed cost is exactly T_z, and is nonnegative.

The order-statistic identity sum_(x<y) min(H_xz,H_yz)=sum_x r_xz H_xz implies
```
sum_z(A_z+T_z) + sum_(x<y)(9-O_xy)
  = 9*55 - 174 - sum_z binom(h_z,2) = 12.
```
Also D=sum deficits<=10 since the mixed excess C=2 contributes at least two to the mixed regret. Both facts hold for every literal completion and are imposed. A totalizer clipped at 13 retains all information needed for this exact budget; costs above twelve cannot be hidden because each summand is nonnegative.

## 4. CNF semantics and reproducible certificates

The encoder reuses the exact [CNF unary-totalizer implementation](../sims/rank_sat19.py), blob ffd12e3bc4f2fe6f1f0cc637d06df17f6bd4f85d. Unary lists represent threshold bits; AND and OR are equivalences, and the forward and backward merge clauses enforce each output threshold of the sum. A weighted literal is repeated its integer weight. An actual table extends to these auxiliary threshold, rank and transported-slot variables by their definitions. All imposed bounds follow from the preceding arguments and the fixed input. Consequently the contradiction transfers from each CNF to the original fixed-mixed necessary conditions.

The exact tested encoder blob is bdddadf8c4fa053b094d57c3a2b66329c308e51f. CaDiCaL 2.1.2 generated textual LRAT proofs using `--lrat --no-binary --checkproof=2`; the unmodified [Lean checker](../sims/CheckRankLRAT9.lean) (blob 5b35df20fdfb5d457e88c86771504c9face7e35b) independently accepted every file, with `check_sound` depending only on propext, Classical.choice and Quot.sound. Local CNF generation with the imported CNF class was byte-identical to the standalone development generator.

| Input (0-based) | Family | Variables | Clauses | LRAT actions | Verdict |
| --- | --- | ---: | ---: | ---: | --- |
| 0 | 354 | 25935 | 211183 | 364559 | PASS |
| 1 | 354 | 25898 | 211027 | 512074 | PASS |
| 2 | 354 | 25904 | 211067 | 329269 | PASS |
| 3 | 354 | 25909 | 211073 | 437879 | PASS |
| 4 | 356 | 25871 | 210828 | 415193 | PASS |

CNF SHA-256 in exact input order:
```
9cb2d0577661bc7d5c69290cce4157b28ace89cd19fddda87b01a568b737c57d
8b7c380f84bf0f73ac4ada6611e780d2e6cd782f84771ae3d6d94228365e22dc
69923e8c4d838a15dcc626c953615882f3e376b2094973a819bdcf3d53789e8d
0ff3e202e1e63abf0c1bb211f12abdd9619b1bb5d57a0921c29736872ff31879
330c977521a35ec435e7c24246411b250d8bb227a18099b3a7ebf688595ae9f6
```

Local LRAT file SHA-256, in the same order (proofs are regenerated rather than committing 267 MB of text):
```
06d9bb37c0f6f07d5eae246cca4a24c178c1d535734b1750db8d4d8e7494e0b1
330e5affe42e4537671c0057e0de51990da43742dfb2fae35f7493a7536ca0c9
3d919ef0f394b66758af821d4f354be2117e5be345192a86314aa8a81c9b8ccb
6fae4e0eec79208f1d78d900ab2b1cd50a9fcd3a5e7e324505c930fdbf12f01b
c8894470e6b5c9ab24abbdff110641ca0250e17b610b53b6602fbbe738411581
```

The [replay wrapper](../sims/replay_fixed_u_agent101.py) checks all source/input blob pins and CNF byte hashes, generates fresh LRAT files, and requires Lean acceptance. It treats timeout, unexpected exit, hash mismatch or failed proof as a failure, never an exclusion. The five solver runs took approximately 6–14 seconds each locally; the checked result is not dependent on those timings or on identical regenerated LRAT bytes.

Thus the complete 354/356 D2 slices go 582 -> 437 -> 5 -> 0. Together with the already closed 322/327 slices, all 1,275 C=2/two-default mixed patterns of these four specific support families are excluded. Other default counts, the remaining support families and C>2 remain open; the whole-support LRAT ledger, minimum interval and original count do not change. Independent mathematical review of the analytic CNF bridge is requested.
