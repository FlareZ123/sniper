import Lean

-- Only the integer consequences of the geometric argument are certified here.
 theorem saturated_fibers_bound (n : Nat) (h : 7*n <= 255) : n <= 36 := by omega
 theorem saturated_rank_lift (a b : Nat) (h : 4+a <= 7+b) (ha : a = 4) : 1 <= b := by omega
 theorem mark_capacity (a e u : Nat) (h : a+e <= 4+u) (ha : a = 4) : e <= u := by omega
 theorem mark_rank_two_top (u bx : Nat) (h : bx <= 3) (hu : 1 <= u)
   (hm : 7 * 2^u <= 2^bx + 6) : bx = 3 := by
   have h1 : 2^u >= 2 := by
     cases u with
     | zero => omega
     | succ u => simp [Nat.pow_succ]; have := Nat.two_pow_pos u; omega
   have hh : bx = 0 ∨ bx = 1 ∨ bx = 2 ∨ bx = 3 := by omega
   rcases hh with h0 | h0 | h0 | h0 <;> subst bx <;> simp at hm <;> omega
 theorem large_kernel_blocks_second (bx byy : Nat) (hx : bx = 3)
   (h : (2+bx) + (2+byy) <= 8) : byy <= 1 := by omega
 theorem rank_two_block (bx e : Nat) (h : bx = 3) (he : e = 1) : 2+bx-e = 4 := by omega
 theorem double_top_rank_three (a b : Nat) (h : a = 4) (hb : b = 2) : 3+b-a = 1 := by omega
 theorem normalized_product_counts : 11790 + 20 + 1 = 11811 := by decide
 theorem subfield_normalized_u : 7 * 255 / 7 = 255 := by decide
 theorem scalar_generic_profile : 255 + 3060 + 93840 = 97155 := by decide
#print axioms saturated_fibers_bound
#print axioms saturated_rank_lift
#print axioms mark_capacity
#print axioms mark_rank_two_top
#print axioms large_kernel_blocks_second
#print axioms rank_two_block
#print axioms double_top_rank_three
#print axioms normalized_product_counts
#print axioms subfield_normalized_u
#print axioms scalar_generic_profile
