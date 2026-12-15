import Std
namespace RadiusTwoDegreeFour23
theorem outgoing_count_rigidity (h l direct support ih il : Nat)
    (hlo : 3*h + 2*l ≤ support)
    (hhi : support + 2*direct ≤ 3*(ih+il))
    (hh : ih ≤ h) (hl : il ≤ 2*l) (hd : 2*l ≤ direct) :
    support = 3*h+2*l ∧ direct = 2*l ∧ ih = h ∧ il = 2*l := by omega
theorem unbalanced_fill_bound (a b : Nat) (hab : a+b ≤ 4)
    (hne : ¬ (a=2 ∧ b=2)) : 4*(a*b) ≤ 3*(a+b) := by
  have ha : a ≤ 4 := by omega
  have hb : b ≤ 4 := by omega
  have hcases : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by omega
  rcases hcases with h | h | h | h | h <;> subst a <;> simp_all <;> omega
theorem unbalanced_fill_equality (a b : Nat) (hab : a+b ≤ 4)
    (hpos : 0 < a+b) (heq : 4*(a*b) = 3*(a+b)) :
    (a=1 ∧ b=3) ∨ (a=3 ∧ b=1) := by
  have ha : a ≤ 4 := by omega
  have hb : b ≤ 4 := by omega
  have hcases : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 := by omega
  rcases hcases with h | h | h | h | h <;> subst a <;> simp_all <;> omega
theorem two_sided_stall (n m cross fill : Nat)
    (hcross : cross + 2*m ≤ 4*n)
    (hfill : 4*fill ≤ 3*cross)
    (hmin : 6*n ≤ 2*(m+fill)) :
    m=0 ∧ cross=4*n ∧ fill=3*n := by omega
theorem adjacent_eligible (a b m supportDegreeSum : Nat)
    (ha : 0 < a) (hlo : 4*a+6*b ≤ supportDegreeSum)
    (hhi : supportDegreeSum + m ≤ 6*(a+b)) : ¬ (4*a ≤ m) := by omega
theorem matching_target_count (d direct replaced : Nat)
    (h : direct + replaced + 1 = d) : direct+replaced=d-1 := by omega
#print axioms outgoing_count_rigidity
#print axioms unbalanced_fill_bound
#print axioms unbalanced_fill_equality
#print axioms two_sided_stall
#print axioms adjacent_eligible
#print axioms matching_target_count
end RadiusTwoDegreeFour23
