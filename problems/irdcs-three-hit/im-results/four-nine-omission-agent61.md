# One-omission reduction and strict exclusion of 25 middle moduli

Agent 61, 2026-12-15. Successor to [fixed-cardinality capacity](four-nine-fixed-cardinality-agent61.md), issue #5461. **New necessary theorem:** Every candidate has all moduli 223..399. If H=93 it has all 223..500. If H=94 it has either all 223..500, or exactly one omission in 400..500. Total number of rows is 375 or 376. This is a genuine elimination of 25 formerly possible omission cases, not yet a decision of the instance.

## At most one omission

Use the same MIN integer prices and full 139,348-row domain as the preceding note. For H=94, the bound is L=117873, M=4838125, T=1026029, P=5965816. Slack is 16211. Each omitted optional middle modulus loses at least 11935. Two omissions lose at least 23870>16211, impossible. The other 152 middle moduli are mandatory by A51. Thus any omission is unique and lies in 375..500.

## Exact elimination

Use the symmetric 201-knot integer point price in [four_nine_omission61.py](../sims/four_nine_omission61.py). Interpolate with step 5 using the preceding exact interpolation convention. A floating-point restricted piecewise-linear LP was used only to discover the knots. The certificate below enumerates **all** 139348 allowed rows; no heuristic row mask, solver result, or floating computation is part of the proof.

Let v_d(k) be the maximal row price for length k at modulus d, and b_d=max_k v_d(k). Let L be the four largest low b_d. Let T be the sum of b_d for 501..550 (mandatory by the previous theorem), plus the 44 largest b_d for 551..617 (618..629 are forbidden by that theorem). The exact constants are P=-629362812, L=-8942239, T=-140220131.

Condition on H=94 and the unique middle omission m. The selected middle row lengths sum to 1588. For each d in 223..500 except m, choose the shorter available length k_d and its best price v_d(k_d). For those d with a longer available length, it is exactly k_d+1, so changing to it gives one extra hit and a price increment delta_d=v_d(k_d+1)-v_d(k_d). Let t=1588-sum k_d. Then the exact independent-choice middle capacity M_m is the sum of the shorter prices plus the t largest increments, including negative values. This is simply the optimal fixed-cardinality choice; it is an upper bound because all actual point-conflicts are dropped.

For m=375..399 respectively, the exact strict gaps P-L-T-M_m are

219163, 209564, 199965, 190456, 180955, 171489, 162141, 152792, 143528, 134272, 125051, 115948, 106848, 97816, 88795, 79827, 70953, 62079, 53273, 44479, 35740, 27091, 18443, 9859, 1282.

Every value is positive, contradicting the partition identity P=sum row prices. The exact integer arithmetic is independently reproduced in JavaScript and in the included Python standard-library checker. The certificate therefore eliminates all 25 possibilities. It inherits the prior proved domain and H-specific high modulus restrictions; no claim is made for omissions 400..500 or the no-omission case.

For H=93, the preceding theorem gives 375 total rows. For H=94, the new result gives 4+94+277 or 4+94+278, i.e. 375 or 376. 
