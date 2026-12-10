import Std

set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace HighLine30

-- A graph line with one light point in each of five projective slices
-- contains, additionally, two copies of every double point in heavy slices.
theorem mass13 (d mass : Nat) (lb : 5 + 2*d <= mass) (cap : mass <= 8) : d <= 1 := by omega

-- Every graph line through a double has cap eight; equality requires
-- a second double on that same line. Here l counts its light doubles,
-- k its heavy doubles, with six light directions in the h=12 case.
theorem mass12_no_heavy (l k mass : Nat)
    (lb : 6 + l + 2*k <= mass) (cap : mass <= 8)
    (marked : mass = 8 -> 2 <= l+k) : k = 0 := by
  by_cases h : k = 0
  · exact h
  · have hk : 1 <= k := by omega
    have he : mass = 8 := by omega
    have hd := marked he
    omega

theorem mass12_no_zero_map (mass : Nat) (lb : 2*6 <= mass) (cap : mass <= 8) : False := by omega

theorem mass12_exact_seven (mass : Nat) (lb : 7 <= mass) (cap : mass <= 8)
    (marked : mass = 8 -> False) : mass = 7 := by
  by_cases h : mass = 8
  · exact False.elim (marked h)
  · omega

-- Directions are represented by (1,t) and (0,1).
def eval (x y : Fin 17) (t : Fin 18) : Fin 17 :=
  if t.val = 17 then y else x + y * (Fin.ofNat 17 t.val)

-- A nonzero binary linear form has a unique projective zero.
-- Finite kernel reduction checks the literal F_17 operations.
theorem distinct_root (x y : Fin 17) (t u : Fin 18)
    (hxy : x ≠ 0 ∨ y ≠ 0) (ht : eval x y t = 0)
    (hu : eval x y u = 0) : t = u := by
  revert x y t u
  decide

-- If three distinct projective directions are covered by the zeros
-- of two binary linear forms, one of the forms is identically zero.
theorem union_two_root (x y z w : Fin 17) (t u v : Fin 18)
    (htu : t ≠ u) (htv : t ≠ v) (huv : u ≠ v)
    (ht : eval x y t = 0 ∨ eval z w t = 0)
    (hu : eval x y u = 0 ∨ eval z w u = 0)
    (hv : eval x y v = 0 ∨ eval z w v = 0) :
    (x = 0 ∧ y = 0) ∨ (z = 0 ∧ w = 0) := by
  by_cases hx : x = 0 ∧ y = 0
  · exact Or.inl hx
  · by_cases hz : z = 0 ∧ w = 0
    · exact Or.inr hz
    · have hxy : x ≠ 0 ∨ y ≠ 0 := by
        by_cases h : x = 0
        · have hy : y ≠ 0 := by intro hy; exact hx ⟨h,hy⟩
          simp [h,hy]
        · simp [h]
      have hzw : z ≠ 0 ∨ w ≠ 0 := by
        by_cases h : z = 0
        · have hw : w ≠ 0 := by intro hw; exact hz ⟨h,hw⟩
          simp [h,hw]
        · simp [h]
      rcases ht with h1 | h1 <;> rcases hu with h2 | h2 <;> rcases hv with h3 | h3
      · exact False.elim (htu (distinct_root x y t u hxy h1 h2))
      · exact False.elim (htu (distinct_root x y t u hxy h1 h2))
      · exact False.elim (htv (distinct_root x y t v hxy h1 h3))
      · exact False.elim (huv (distinct_root z w u v hzw h2 h3))
      · exact False.elim (huv (distinct_root x y u v hxy h2 h3))
      · exact False.elim (htv (distinct_root z w t v hzw h1 h3))
      · exact False.elim (htu (distinct_root z w t u hzw h1 h2))
      · exact False.elim (htu (distinct_root z w t u hzw h1 h2))

end HighLine30
#print axioms HighLine30.mass13
#print axioms HighLine30.mass12_no_heavy
#print axioms HighLine30.mass12_no_zero_map
#print axioms HighLine30.mass12_exact_seven
#print axioms HighLine30.distinct_root

#print axioms HighLine30.union_two_root
