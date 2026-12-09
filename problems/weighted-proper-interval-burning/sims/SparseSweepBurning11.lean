import Std

namespace SparseSweepBurning11

/-- Rounding an excess charge upward can only enlarge the departure cost. -/
theorem ceil_charge (a e q : Nat) (h : e ≤ a*q) (l k s : Nat)
    (hr : a*k+s < a*l+e) : k+1 ≤ l+q := by
  by_cases hk : l+q ≤ k
  · have hm := Nat.mul_le_mul_left a hk
    rw [Nat.mul_add] at hm
    omega
  · omega

/-- Two strict arm tests give a full unit-capacity tile minus the two charges. -/
theorem greedy_deficit (a k s l r e f u v : Nat)
    (he : e ≤ a*u) (hf : f ≤ a*v)
    (hl : a*k+s < a*l+e) (hr : a*k+s < a*r+f) :
    2*k+2 ≤ l+r+u+v := by
  have h1 := ceil_charge a e u he l k s hl
  have h2 := ceil_charge a f v hf r k s hr
  omega

/-- Sum of the departure costs of both arms equals tile mass minus its
    endpoints plus its center. -/
theorem mass_bound (a b r S L R wl wr wc : Nat)
    (hL : L ≤ r) (hR : R ≤ r)
    (hwl : wl ≤ b) (hwr : wr ≤ b) (hwc : a ≤ wc)
    (hidentity : L+R+wl+wr = S+wc) :
    S+a ≤ 2*r+2*b := by omega

/-- The extra square capacity required by a bound linear in the optimum. -/
theorem square_capacity (B k c S : Nat)
    (hc : c ≤ 2*k) (h : S ≤ B*B+c*B) : S ≤ (B+k)*(B+k) := by
  have h1 := Nat.mul_le_mul_right B hc
  calc
    S ≤ B*B+c*B := h
    _ ≤ B*B+(2*k)*B := by omega
    _ ≤ (B+k)*(B+k) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
      have hh : (2*k)*B = B*k+k*B := by
        rw [show 2*k = k+k by omega, Nat.add_mul, Nat.mul_comm B k]
      omega

/-- The binary upper bound needs exactly one extra virtual radius slot. -/
theorem binary_square (B S : Nat) (h : S ≤ B*B+2*B) :
    S < (B+1)*(B+1) := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
  omega

/-- If every charged location contributes at most twice, its total charge
    does not exceed twice the sum of per-location charge bounds. -/
theorem double_charge (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ 2*p.2) :
    (xs.map Prod.fst).sum ≤ 2*(xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    simp only [List.map_cons, List.sum_cons]
    have hp := h p (by simp)
    have hh := ih (fun q hq => h q (by simp [hq]))
    omega

#print axioms ceil_charge
#print axioms greedy_deficit
#print axioms mass_bound
#print axioms square_capacity
#print axioms binary_square
#print axioms double_charge

end SparseSweepBurning11
