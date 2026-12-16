import Std
namespace BlockAveraging43
theorem pair_local (l a b s t ap bp overlap : Nat)
    (ha : ap ≤ a) (hu : ap + bp ≤ t + overlap)
    (ho : overlap ≤ a + b - l)
    (hs : a ≤ s) (he : 2*a + b ≤ l+s) :
    2*ap + bp ≤ t+s := by omega
theorem pair_necessary_entrance (a bp s : Nat)
    (h : 2*a+bp ≤ a+s) : a ≤ s := by omega
theorem triple_local (l a b c s t ap bp cp extra : Nat)
    (hu : ap+bp+cp ≤ t+extra)
    (hx : extra ≤ a+b+c-l) (he : a+b+c ≤ l+s) :
    ap+bp+cp ≤ t+s := by omega
theorem conditional_local (t ap bp cp q s : Nat)
    (hdisj : bp+cp ≤ t) (hcount : bp+cp ≤ q)
    (h : ap+min t q ≤ s+t) : ap+bp+cp ≤ s+t := by omega
theorem nested_earlier (p q a b ap bp : Nat)
    (h0 : q ≤ p) (h1 : q+b ≤ p+a)
    (h : (b ≤ a ∧ bp ≤ ap) ∨ (a ≤ b ∧ bp ≤ ap+(b-a))) :
    q+bp ≤ p+ap := by omega
theorem two_slot_conditional (early k slack : Nat)
    (_he : early ≤ 1) (hk : k ≤ 2)
    (hs : early ≤ slack) :
    (if k = 0 then 0 else if k = 1 then early else 1) + min k 1 ≤ slack+k := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  rcases h with h | h | h <;> subst k <;> simp <;> omega
theorem omit_early (early k slack : Nat)
    (_he : early ≤ 1) (hk : k ≤ 2) :
    (if k = 0 then 0 else if k = 1 then early else 1) + min k 0 ≤ slack+k := by
  have h : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  rcases h with h | h | h <;> subst k <;> simp <;> omega
theorem integer_gap (obj target scale cost : Nat)
    (_hs : 0 < scale) (h : obj * scale ≤ cost)
    (hc : cost < (target+1)*scale) : obj ≤ target := by
  by_cases hn : obj ≤ target
  · exact hn
  · have ht : target+1 ≤ obj := by omega
    have hm := Nat.mul_le_mul_right scale ht
    omega
theorem star_coordinate (x w c : Int) (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (hc : c ≤ w) : w*x ≤ c*x + (w-c) := by
  have h := Int.mul_nonneg (show 0 ≤ w-c by omega) (show 0 ≤ 1-x by omega)
  calc
    w*x = c*x+(w-c)*x := by rw [Int.sub_mul]; omega
    _ ≤ c*x+(w-c) := by rw [Int.mul_sub, Int.mul_one] at h; omega
theorem outside_coordinate (x w c : Int) (hx : 0 ≤ x) (hc : w ≤ c) :
    w*x ≤ c*x := Int.mul_le_mul_of_nonneg_right hc hx
#print axioms pair_local
#print axioms pair_necessary_entrance
#print axioms triple_local
#print axioms conditional_local
#print axioms nested_earlier
#print axioms two_slot_conditional
#print axioms omit_early
#print axioms integer_gap
#print axioms star_coordinate
#print axioms outside_coordinate
end BlockAveraging43
