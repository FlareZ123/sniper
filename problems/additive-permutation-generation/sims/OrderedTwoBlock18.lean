import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Exact linear certificate for the even-parity branch of the ordered two-block theorem.
    The variables and clauses are explained in ordered-two-block-agent18.md.
    Each leaf is solved by kernel-checked integer arithmetic. -/
theorem orderedTwoBlockEven18
    (t aA aB aC bA bB bC lA lB lC uA uB uC hA0 hA1 hB0 hB1 hC0 hC1 W1 W2 W3 : Int)
    (h1 : (0 + aA - bA + 1 ≤ 0))
    (h2 : (0 + t - bA + 5 ≤ 0))
    (h4 : (0 - 2 * t - lA - 2 ≤ 0))
    (h5 : (0 - 2 * t + uA - 2 ≤ 0))
    (h8 : (0 + bA - uA ≤ 0))
    (h9 : (0 + 3 * t - aA + bA + lA - uA + hA0 + hA1 + 3 ≤ 0))
    (h11 : (0 - hA1 ≤ 0))
    (h14 : (0 - 2 * t - lB - 2 ≤ 0))
    (h15 : (0 - 2 * t + uB - 2 ≤ 0))
    (h16 : (0 - aA + aB + bA - bB ≤ 0))
    (h17 : (0 - aB + lB ≤ 0))
    (h19 : (0 + 3 * t - aB + bB + lB - uB + hB0 + hB1 + 3 ≤ 0))
    (h20 : (0 - hB0 ≤ 0))
    (h21 : (0 - hB1 ≤ 0))
    (h22 : (0 - aB + lB + hB0 ≤ 0))
    (h24 : (0 - 2 * t - lC - 2 ≤ 0))
    (h25 : (0 - 2 * t + uC - 2 ≤ 0))
    (h26 : (0 - aA + aC + bA - bC ≤ 0))
    (h27 : (0 - aC + lC ≤ 0))
    (h28 : (0 + bC - uC ≤ 0))
    (h29 : (0 + 3 * t - aC + bC + lC - uC + hC0 + hC1 + 3 ≤ 0))
    (h30 : (0 - hC0 ≤ 0))
    (h31 : (0 - hC1 ≤ 0))
    (h32 : (0 - aC + lC + hC0 ≤ 0))
    (h33 : (0 + bC - uC + hC1 ≤ 0))
    (h171 : (0 - W2 ≤ 0))
    (h172 : (0 - W3 ≤ 0))
    (h173 : (0 - 2 * hA0 - hB1 - hC1 + W1 + W2 + W3 ≤ 0))
    (c0 : (0 + aB - bC - lB + uC - hA0 - hB0 - hC1 + 1 ≤ 0) ∨ (0 + aA - lA - hA0 - hB0 - hC1 + 1 ≤ 0) ∨ (0 + aA + aB + uC - hA0 - hB0 - hC1 + 1 ≤ 0) ∨ (0 - bC - lA - lB - hA0 - hB0 - hC1 + 1 ≤ 0))
    (c2 : (0 + aB - lB - hB0 - hC1 + 1 ≤ 0) ∨ (0 - bC + uC - hB0 - hC1 + 1 ≤ 0) ∨ (0 + aA + aB + uC - hB0 - hC1 + 1 ≤ 0) ∨ (0 - aA - bC - lB - hB0 - hC1 + 1 ≤ 0))
    (c9 : (0 + aC - bB - lC + uB - hA0 - hB1 - hC0 + 1 ≤ 0) ∨ (0 + aA - lA - hA0 - hB1 - hC0 + 1 ≤ 0) ∨ (0 + aA + aC + uB - hA0 - hB1 - hC0 + 1 ≤ 0) ∨ (0 - bB - lA - lC - hA0 - hB1 - hC0 + 1 ≤ 0))
    (c11 : (0 - bB + uB - hB1 - hC0 + 1 ≤ 0) ∨ (0 + aC - lC - hB1 - hC0 + 1 ≤ 0) ∨ (0 + aA + aC + uB - hB1 - hC0 + 1 ≤ 0) ∨ (0 - aA - bB - lC - hB1 - hC0 + 1 ≤ 0))
    (c28 : (0 - bB + uB - hB1 - hC1 + 1 ≤ 0) ∨ (0 - bC + uC - hB1 - hC1 + 1 ≤ 0) ∨ (0 + bA + uB + uC - hB1 - hC1 + 1 ≤ 0) ∨ (0 - bA - bB - bC - hB1 - hC1 + 1 ≤ 0))
    (c48 : (0 + aA - lA - W1 + 1 ≤ 0) ∨ (0 - bC + uC - W1 + 1 ≤ 0) ∨ (0 + aA + aB + uC - W1 + 1 ≤ 0) ∨ (0 - aB - bC - lA - W1 + 1 ≤ 0))
    (c49 : (0 + aA - lA - W2 + 1 ≤ 0) ∨ (0 - bB + uB - W2 + 1 ≤ 0) ∨ (0 + aA + aC + uB - W2 + 1 ≤ 0) ∨ (0 - aC - bB - lA - W2 + 1 ≤ 0))
    (c50 : (0 - bB + uB - W3 + 1 ≤ 0) ∨ (0 - bC + uC - W3 + 1 ≤ 0) ∨ (0 + bA + uB + uC - W3 + 1 ≤ 0) ∨ (0 - bA - bB - bC - W3 + 1 ≤ 0))
    : False := by
  rcases c0 with q | q | q | q
  ·
    rcases c9 with q | q | q | q
    · omega
    · omega
    · omega
    · omega
  · omega
  ·
    rcases c9 with q | q | q | q
    · omega
    · omega
    ·
      rcases c2 with q | q | q | q
      ·
        rcases c11 with q | q | q | q
        · omega
        ·
          rcases c28 with q | q | q | q
          · omega
          · omega
          · omega
          ·
            rcases c48 with q | q | q | q
            ·
              rcases c49 with q | q | q | q
              · omega
              · omega
              · omega
              · omega
            ·
              rcases c49 with q | q | q | q
              · omega
              · omega
              · omega
              · omega
            ·
              rcases c49 with q | q | q | q
              · omega
              · omega
              ·
                rcases c50 with q | q | q | q
                · omega
                · omega
                · omega
                · omega
              · omega
            · omega
        · omega
        · omega
      · omega
      · omega
      · omega
    · omega
  · omega

#print axioms orderedTwoBlockEven18
