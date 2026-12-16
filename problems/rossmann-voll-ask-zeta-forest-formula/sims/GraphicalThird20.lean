import Std

namespace GraphicalThird20

-- The three spanning trees are checked in the exact graph certificate.
-- Their deficit vectors sum to (0,0,1,0,0,0,0,0,0,3,0,0,0,0).
theorem three_tree_upper (l k c f : Rat)
    (hc : c ≤ k) (hf : f ≤ k) (h : 3*l ≤ c+3*f) : 3*l ≤ 4*k := by grind

-- Count the contribution of the 14 augmented tree edges by weight layer.
theorem weight_layer_upper (a b c : Nat) (hab : a+b ≤ 12)
    (ha : a ≤ 6) (ht : a+b+c = 14) : 5*a+4*b+3*c ≤ 60 := by omega

theorem witness_value : 2*32-60=4 := by decide
theorem third_not_half : ¬ ∃ x : Int, 3*x = 2*58 := by omega
theorem global_slope_bound (ell k d : Nat) (he : 2 ≤ ell) (hk : 0 < k)
    (hd : 3*d ≤ 4*k) : 3*(ell*d+1) ≤ (4*ell+1)*k := by
  by_cases h : k=1
  · subst k
    have hd' : d ≤ 1 := by omega
    have h' := Nat.mul_le_mul_left ell hd'
    grind
  · by_cases h2 : k=2
    · subst k
      have hd' : d ≤ 2 := by omega
      have h' := Nat.mul_le_mul_left ell hd'
      grind
    · have h3 : 3 ≤ k := by omega
      have h' := Nat.mul_le_mul_left ell hd
      grind

#print axioms three_tree_upper
#print axioms weight_layer_upper
#print axioms witness_value
#print axioms third_not_half
#print axioms global_slope_bound
end GraphicalThird20
