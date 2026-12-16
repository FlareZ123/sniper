import Std

namespace PalettePowerLiftAgent47

theorem residue_quotient_parity (d q : Nat) (hq : 0 < q) :
    (d / q) % 2 = if q ≤ d % (2*q) then 1 else 0 := by
  have hd := Nat.mod_add_div d (2*q)
  have hr := Nat.mod_lt d (by omega : 0 < 2*q)
  have hdiv : d / q = 2*(d/(2*q)) + (d%(2*q))/q := by
    have heq : d = (d%(2*q)) + q*(2*(d/(2*q))) := by
      rw [← Nat.mul_assoc, Nat.mul_comm q 2]
      exact hd.symm
    calc
      d / q = ((d%(2*q)) + q*(2*(d/(2*q)))) / q := congrArg (· / q) heq
      _ = _ := by rw [Nat.add_mul_div_left _ _ hq]; omega
  rw [hdiv]
  split <;> rename_i hh
  · have h1 : d%(2*q)/q = 1 := by
      apply Nat.div_eq_of_lt_le <;> omega
    omega
  · have h0 := Nat.div_eq_of_lt (by omega : d%(2*q) < q)
    omega

theorem complement_preserves_even_sum (n a : Nat) (ha : a ≤ n) (hn : n % 2 = 0) :
    (n-a)%2 = a%2 := by omega

theorem odd_sum_has_odd_term (xs : List Nat) (h : xs.sum % 2 = 1) :
    ∃ x ∈ xs, x%2=1 := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    rw [List.sum_cons] at h
    by_cases ha : a%2=1
    · exact ⟨a, by simp, ha⟩
    · have hxs : xs.sum%2=1 := by omega
      obtain ⟨x,hx,hodd⟩ := ih hxs
      exact ⟨x, by simp [hx], hodd⟩

theorem even_list_sum (xs : List Nat) (h : ∀ x ∈ xs, x%2=0) :
    xs.sum%2=0 := by
  by_cases hc : xs.sum%2=0
  · exact hc
  · obtain ⟨x,hx,hodd⟩ := odd_sum_has_odd_term xs (by omega)
    have := h x hx
    omega

theorem lift_failure_forces_odd_upper_count (colorSum upperCount : Nat)
    (hc : colorSum%2=0) (hf : (colorSum+upperCount)%2=1) : upperCount%2=1 := by omega

theorem cyclic_weight_split (d r q : Nat) (hq : 0 < q) :
    (d + q*r) % (2*q) = d%q + q*((d/q+r)%2) := by
  have hd := Nat.mod_add_div d q
  have hr := Nat.mod_lt d hq
  have h : d+q*r = d%q+q*(d/q+r) := by rw [Nat.mul_add]; omega
  rw [h]
  have h2 := Nat.mod_add_div (d/q+r) 2
  have h3 : d%q + q*(d/q+r) = (d%q + q*((d/q+r)%2)) + (2*q)*((d/q+r)/2) := by
    rw [Nat.mul_comm 2 q, Nat.mul_assoc]
    rw [Nat.add_assoc, ← Nat.mul_add, h2]
  rw [h3, Nat.add_mul_mod_self_left]
  apply Nat.mod_eq_of_lt
  have hp : (d/q+r)%2 < 2 := Nat.mod_lt _ (by decide)
  have he : (d/q+r)%2 = 0 ∨ (d/q+r)%2 = 1 := by omega
  rcases he with he | he <;> simp [he] <;> omega

#print axioms residue_quotient_parity
#print axioms complement_preserves_even_sum
#print axioms odd_sum_has_odd_term
#print axioms even_list_sum
#print axioms lift_failure_forces_odd_upper_count
#print axioms cyclic_weight_split
end PalettePowerLiftAgent47
