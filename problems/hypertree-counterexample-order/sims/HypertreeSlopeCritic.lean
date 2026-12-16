import Std

-- The exact number of missed old unmarked points is q*p-1-h,
-- where p is the trace-annihilator size.  This file checks capacity,
-- not the finite-field trace/nondegeneracy argument.
theorem slope_capacity (q h p t g M : Nat)
    (hh : 2*p+5 ≤ h) (ht : 2*t ≤ q) (htpos : 1 ≤ t)
    (hg : 2*g = h*q) (hm : M+h+1 = q*p) :
    2*(q+2)+M+(t-1) ≤ g := by
  have hc := Nat.mul_le_mul_right q hh
  have hc' : 2*(q*p)+5*q ≤ h*q := by
    simpa [Nat.add_mul, Nat.mul_assoc, Nat.mul_comm p q] using hc
  omega

theorem slope_necessary (q h p g M : Nat)
    (hh : 2*h ≤ q) (hg : 2*g = h*q)
    (hm : M+h+1 = q*p) (hc : 2*(q+2)+M ≤ g) :
    2*p+4 ≤ h := by
  by_cases hn : 2*p+4 ≤ h
  · exact hn
  · have hs : h ≤ 2*p+3 := by omega
    have hb := Nat.mul_le_mul_right q hs
    have hb' : h*q ≤ 2*(q*p)+3*q := by
      simpa [Nat.add_mul, Nat.mul_assoc, Nat.mul_comm p q] using hb
    omega

theorem tight_slots (q h p g M : Nat)
    (hh : h = 2*p+4) (hg : 2*g = h*q)
    (hm : M+h+1 = q*p) :
    g = 2*(q+2)+M+(h-3) := by
  have hp : h*q = 2*(q*p)+4*q := by
    calc
      h*q = (2*p+4)*q := congrArg (fun x => x*q) hh
      _ = 2*(q*p)+4*q := by simp [Nat.add_mul, Nat.mul_assoc, Nat.mul_comm p q]
  omega

theorem small_groups_count (b c : Nat)
    (hp : 0 < b) (hcap : b*(b-1) ≤ 2*(b*c)) :
    b ≤ 2*c+1 := by
  by_cases hn : b ≤ 2*c+1
  · exact hn
  · have hh : 2*c < b-1 := by omega
    have hc := Nat.mul_lt_mul_of_pos_left hh hp
    have hr : b*(2*c) = 2*(b*c) := by simp [Nat.mul_left_comm]
    omega

theorem slope_budget (Q h t b B : Nat)
    (hb : b ≤ t) (hB : b ≤ B) (hs : h*t ≤ Q+b) :
    (h*t ≤ Q+t) ∧ (h*t ≤ Q+B) := by omega

#print axioms slope_capacity
#print axioms slope_necessary
#print axioms tight_slots
#print axioms small_groups_count
#print axioms slope_budget
