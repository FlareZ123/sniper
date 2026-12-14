import Std.Tactic

namespace TerminalJoint32

def markerCost (d h : Nat) : Nat := max (2^d) (2^(d+1)-h)

theorem marker_one_lipschitz (d h t : Nat) :
    markerCost d h ≤ markerCost d (h+t) + t := by
  unfold markerCost
  have h1 : 2^d ≤ max (2^d) (2^(d+1)-(h+t)) := Nat.le_max_left ..
  have h2 : 2^(d+1)-(h+t) ≤ max (2^d) (2^(d+1)-(h+t)) := Nat.le_max_right ..
  exact Nat.max_le.mpr ⟨by omega, by omega⟩

theorem sum_le_length_mul (l : List Nat) (m : Nat) (h : ∀ x ∈ l, x ≤ m) :
    l.sum ≤ l.length*m := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ m := h x (by simp)
    have ht : xs.sum ≤ xs.length*m := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem lower_exchange_count (l : List Nat) (m t : Nat) (hm : 0 < m)
    (h : ∀ x ∈ l, x ≤ m) (hs : l.sum = 2*t*m) : 2*t ≤ l.length := by
  have hh := sum_le_length_mul l m h
  rw [hs] at hh
  exact Nat.le_of_mul_le_mul_right hh hm

theorem short_exchange (gTop xTop gLow xLow t n : Nat)
    (ht : gTop = xTop + t) (hn : 2*t ≤ n)
    (hl : gLow + n ≤ xLow) : gTop+gLow+t ≤ xTop+xLow := by omega

theorem joint_exchange (g s d h t : Nat) (hs : g+t ≤ s) :
    g + markerCost d h ≤ s + markerCost d (h+t) := by
  have h1 := marker_one_lipschitz d h t
  omega

theorem protected_rank_optimal (gTop xTop gLow xLow t n d h : Nat)
    (ht : gTop = xTop+t) (hn : 2*t ≤ n) (hl : gLow+n ≤ xLow) :
    gTop+gLow+markerCost d h ≤ xTop+xLow+markerCost d (h+t) := by
  apply joint_exchange
  exact short_exchange gTop xTop gLow xLow t n ht hn hl

#print axioms marker_one_lipschitz
#print axioms sum_le_length_mul
#print axioms lower_exchange_count
#print axioms short_exchange
#print axioms joint_exchange
#print axioms protected_rank_optimal
end TerminalJoint32
