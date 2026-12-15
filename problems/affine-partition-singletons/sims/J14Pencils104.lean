import Std
namespace J14Pencils104

theorem nonunit_bound (S B e : Nat) (hS : 8*e+S<=107) (even : S%2=0)
    (hB : 2*B<=S) : 4*e+B<=53 := by omega

theorem no_small_nonunit (e w B : Nat) (he:e<=9) (hw:3<=w ∧ w<=6)
    (h: w+(18-e-w)*(12-w)<=B) (hcap:4*e+B<=53) : False := by
  have W : w=3 ∨ w=4 ∨ w=5 ∨ w=6 := by omega
  rcases W with rfl|rfl|rfl|rfl <;> omega

theorem no_two_large (a b : Nat) (ha : 7<=a) (hb : 7<=b) (h : a+b<=12) : False := by omega
theorem central_cone (a b c : Nat) (hc:c<=4) (h:8*(a+b)+c=12) : a+b=1 ∧ c=4 := by omega
theorem multiplicity_at_most_four (w C : Nat) (h : w*(w-1)<=2*C) (hc : C<=7) : w<=4 := by
  by_cases hw : w<=4
  · exact hw
  · have h5 : 5<=w := by omega
    have h4 : 4<=w-1 := by omega
    have hprod := Nat.mul_le_mul h5 h4
    omega
theorem curve_gap : 51-7>37 ∧ 32-7>19 ∧ 34-7>19 := by decide +kernel
theorem repeated_branch (m C : Nat) (hm:8<=m) (hc:m<=C) (hC:C<=7) : False := by omega

#print axioms nonunit_bound
#print axioms no_small_nonunit
#print axioms no_two_large
#print axioms central_cone
#print axioms multiplicity_at_most_four
#print axioms curve_gap
#print axioms repeated_branch
end J14Pencils104
