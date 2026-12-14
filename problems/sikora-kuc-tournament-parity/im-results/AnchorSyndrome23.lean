import Std

/-! Finite algebra for hidden count switches. No analytic claims. -/
namespace AnchorSyndrome23

theorem weight_cancel (k h : Nat) (hh : h <= k) :
    2^h * 2^(k-h) = 2^k := by
  rw [← Nat.pow_add, Nat.add_sub_of_le hh]

-- If both new vertices have the same target parity, their internal arc
-- forces odd aggregate cross-edge parity into them.
theorem odd_toggle (a b e c : Bool)
    (ha : (a ^^ e) = c) (hb : (b ^^ !e) = c) : (a ^^ b) = true := by
  cases a <;> cases b <;> cases e <;> cases c <;> simp_all

-- Equal profile columns contribute a function only of the switch XOR.
theorem paired_profile (v x y : Bool) :
    ((v && x) ^^ (v && y)) = (v && (x ^^ y)) := by
  cases v <;> cases x <;> cases y <;> decide

def countPair (x y : Bool) : Nat := (if x then 2 else 0) + (if y then 2 else 0)

theorem equal_switch_count (x y : Bool) (h : (x ^^ y) = false) :
    countPair x y = 0 ∨ countPair x y = 4 := by
  cases x <;> cases y <;> simp_all [countPair]

theorem opposite_switch_count (x y : Bool) (h : (x ^^ y) = true) :
    countPair x y = 2 := by
  cases x <;> cases y <;> simp_all [countPair]

-- A half-trade inserted at two consecutive local ranks: with even cross
-- contribution, the required unary targets are exactly zero, one.
theorem transitive_half_trade (a b : Bool) :
    (a = false ∧ (b ^^ true) = false) ↔ (a = false ∧ b = true) := by
  cases a <;> cases b <;> decide

#print axioms weight_cancel
#print axioms odd_toggle
#print axioms paired_profile
#print axioms equal_switch_count
#print axioms opposite_switch_count
#print axioms transitive_half_trade
end AnchorSyndrome23
