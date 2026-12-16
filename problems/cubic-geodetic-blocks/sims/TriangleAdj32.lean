import Std

-- Active ports descend externally; inactive ports descend internally.
theorem adjacent_delta (dx dy px py : Nat) (ax ay : Bool)
    (hx : px = dx + (if ax then 0 else 1))
    (hy : py = dy + (if ay then 0 else 1))
    (hxa : ax = true → px = py + 1)
    (hya : ay = true → py = px + 1)
    (hxi : ax = false → px ≤ py)
    (hyi : ay = false → py ≤ px) :
    dx = dy ∨ dx = dy + 2 ∨ dy = dx + 2 := by
  cases ax <;> cases ay <;> simp_all <;> omega

theorem adjacent_parity (dx dy : Nat)
    (h : dx = dy ∨ dx = dy + 2 ∨ dy = dx + 2) :
    dx % 2 = dy % 2 := by omega

theorem no_parity_chain (d : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → d i % 2 = d (i+1) % 2)
    (h0 : d 0 = 1) (hn : d n = 2) : False := by
  have aux : ∀ i, i ≤ n → d i % 2 = 1 := by
    intro i
    induction i with
    | zero => simp [h0]
    | succ i ih =>
      intro hi
      have he := h i (by omega)
      have hp := ih (by omega)
      omega
  have he := aux n (by omega)
  omega

-- The distance lower bounds for transport via a junction of depth k.
theorem transport_bounds (h k : Nat) (hh : 3 ≤ h) (hk : h ≤ k) :
    h + 1 ≤ (k-1) + (k-(h-2)) ∧
    h ≤ (k-2) + (k-(h-2)) := by omega

theorem packing_cross_bound (h k p q : Nat)
    (hk : h ≤ k) (hp : 1 ≤ p) (hq : 1 ≤ q) (hs : p+q+2=h) :
    h ≤ (k-p) + (k-(q+2)) ∧ h+1 = p+q+3 := by omega

theorem packing_power (p q : Nat) (hp : 1 ≤ p) (hq : 1 ≤ q) :
    2^(p-1) * 2^(q-1) = 2^(p+q-2) := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem minimum_h (h m : Nat) (hh : 3 ≤ h) (hm : 4 ≤ m)
    (hb : m ≤ 2^(h-3)) : 5 ≤ h := by
  by_cases hn : 5 ≤ h
  · exact hn
  · have hc : h = 3 ∨ h = 4 := by omega
    rcases hc with rfl | rfl <;> simp_all <;> omega

theorem depth_five_cardinality (m : Nat) (hm : 4 ≤ m)
    (hb : m ≤ 2^(5-3)) : m = 4 := by simp at hb; omega

#print axioms adjacent_delta
#print axioms adjacent_parity
#print axioms no_parity_chain
#print axioms transport_bounds
#print axioms packing_cross_bound
#print axioms packing_power
#print axioms minimum_h
#print axioms depth_five_cardinality
