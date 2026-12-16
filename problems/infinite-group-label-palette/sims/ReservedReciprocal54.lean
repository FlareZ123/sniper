import Std

namespace ReservedReciprocal54

-- New resource obligations of the six-path extension.  The four original
-- profile compatibility tables and their all-degree lift are unchanged;
-- see AdaptiveReciprocal54.lean, exact blob adc3c13a610d5143926f2c4563f35849df349e08.

def repairA (d : Nat) : Nat :=
  if d % 3 != 2 then 3 else if d % 5 != 1 && d % 5 != 2 then 5 else 13

def triangleB (d : Nat) : Nat := if d % 3 != 2 then 3 else 5

def baseB (d : Nat) : Nat :=
  if d % 2 == 0 then 11 else if d % 3 == 2 then 4 else 6

theorem repair_quota_min12 (d : Nat) (hd : d % 2 = 0) (hmin : 12 ≤ d) :
    (1 ≤ repairA d ∧ repairA d ≤ 5) ∨ (repairA d = 13 ∧ 26 ≤ d) := by
  unfold repairA
  split <;> rename_i h
  · omega
  · split <;> rename_i h'
    · omega
    · simp_all
      omega

theorem triangle_valid_12_30 (d : Nat) (hlo : 12 ≤ d) (hhi : d ≤ 30)
    (he : d % 2 = 0) : (d % 30) % 2 = 0 ∧ d % 30 ≠ 2 := by omega

theorem triangle_quota_valid (d : Nat) (hd : 12 ≤ d) :
    1 ≤ triangleB d ∧ triangleB d ≤ 5 ∧ 1 + triangleB d ≤ d := by
  unfold triangleB
  split <;> omega

theorem A_reservation (lf fixed reserve : Nat) (hl : 6 ≤ lf) (hf : fixed ≤ 1)
    (hr : reserve ≤ 1) (hres : lf + fixed < 7 → reserve = 1) :
    7 - fixed ≤ lf + reserve := by omega

theorem base_B_odd (d lg fixed : Nat) (hd : d % 2 = 1) (hl : 6 ≤ lg) :
    baseB d - fixed ≤ lg := by
  unfold baseB
  split <;> rename_i h
  · simp_all
  · split <;> omega

theorem base_profile_odd_valid (d : Nat) (hd : d % 2 = 1) (hmin : 12 ≤ d) :
    7 + baseB d ≤ d := by
  unfold baseB
  split <;> rename_i h
  · simp_all
  · split <;> omega

theorem base_profile_even_valid (d capA capB fixedA fixedB : Nat)
    (hA : 7 - fixedA ≤ capA) (hB : 11 - fixedB ≤ capB)
    (hdisj : capA + capB + fixedA + fixedB ≤ d) : 18 ≤ d := by omega

-- A deficient vertex has only one backward neighbor under the six-per-edge
-- lower bound: two distinct backward bundles already give at least twelve.
theorem deficient_unique_backward (lg ng tf free blocked own : Nat)
    (hl : 6 * ng ≤ lg) (hn : 1 ≤ ng)
    (hd : lg + (tf - blocked) + (free - own) < 11) : ng = 1 := by omega

-- At a degree-two repair leaf, only its unique forward neighbor can
-- pre-reserve one path in the leaf's backward-marker list.
-- A private flexible reservation was chosen ONLY if no backward-directed
-- length-three port existed and the forward L2 count was six.
theorem repair_capacity (d lf lg tf tg free delta blocked own : Nat)
    (hdegree : d = lf + lg + tf + tg + free + delta)
    (hblocked : blocked ≤ 1) (htf : blocked ≤ tf)
    (hown : own ≤ 1) (hfree : own ≤ free)
    (hdef : lg + (tf - blocked) + (free - own) < 11)
    (hdelta : delta ≤ 2) (hownCase : own = 1 → lf = 6 ∧ tg = 0)
    (hmin : 26 ≤ d) : own = 0 ∧ 13 ≤ lf + tg := by
  by_cases h : own = 1
  · obtain ⟨hl, ht⟩ := hownCase h
    omega
  · omega

-- For the all-deficient triangle, a neighboring backward-list size is at
-- most eleven, and its length-three forward-list size at most five.
theorem triangle_neighbor_bounds (lg tf free blocked own : Nat)
    (hlg : 6 ≤ lg) (hblocked : blocked ≤ 1) (htf : blocked ≤ tf)
    (hfree : own ≤ free) (hdef : lg + (tf - blocked) + (free - own) < 11) :
    lg ≤ 11 ∧ tf ≤ 5 := by omega

theorem triangle_degree_bound (d lf lg tf tg free delta blocked own : Nat)
    (hdegree : d = lf + lg + tf + tg + free + delta)
    (hlf : 6 ≤ lf) (hlg : 6 ≤ lg) (hlfu : lf ≤ 11) (htgu : tg ≤ 5)
    (hblocked : blocked ≤ 1) (htf : blocked ≤ tf)
    (hown : own ≤ 1) (hfree : own ≤ free)
    (hdelta : delta ≤ 2) (hdef : lg + (tf - blocked) + (free - own) < 11) :
    12 ≤ d ∧ d ≤ 30 := by omega

-- On each distinct-bulk path exactly one endpoint sees the other as g,
-- and the other sees the first as f: only one A reservation is possible.
theorem unique_A_endpoint : ∀ b c : Fin 3, b ≠ c →
    ((c.val = (b.val + 2) % 3 ∧ b.val = (c.val + 1) % 3) ∨
     (b.val = (c.val + 2) % 3 ∧ c.val = (b.val + 1) % 3)) := by decide

theorem no_double_A_reservation : ∀ b c : Fin 3,
    ¬ (c.val = (b.val + 2) % 3 ∧ b.val = (c.val + 2) % 3) := by decide

#print axioms repair_quota_min12
#print axioms triangle_valid_12_30
#print axioms triangle_quota_valid
#print axioms A_reservation
#print axioms base_B_odd
#print axioms base_profile_odd_valid
#print axioms base_profile_even_valid
#print axioms deficient_unique_backward
#print axioms repair_capacity
#print axioms triangle_neighbor_bounds
#print axioms triangle_degree_bound
#print axioms unique_A_endpoint
#print axioms no_double_A_reservation
end ReservedReciprocal54
