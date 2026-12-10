import Std
namespace Halasi40

theorem int_square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have hh := Int.mul_nonneg hn hn
    rwa [Int.neg_mul, Int.mul_neg, Int.neg_neg] at hh

theorem cube_zero_bound (a b c : Nat) : min (a*b) (b*c) ≤ (a+b+c)*(a+b+c)/8 := by
  apply (Nat.le_div_iff_mul_le (by decide : 0 < 8)).2
  have h₁ := Nat.min_le_left (a*b) (b*c)
  have h₂ := Nat.min_le_right (a*b) (b*c)
  have hs := int_square_nonneg ((a : Int) + c - b)
  simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add] at hs
  simp only [Nat.add_mul, Nat.mul_add]
  rw [Int.mul_comm (b : Int) (a : Int), Int.mul_comm (c : Int) (b : Int), Int.mul_comm (c : Int) (a : Int)] at hs
  rw [Nat.mul_comm b a, Nat.mul_comm c b, Nat.mul_comm c a]
  omega

theorem sharp0 (m : Nat) : m*(2*m) = ((4*m)*(4*m))/8 := by
  have h : (4*m)*(4*m) = 16*(m*m) := by ac_rfl
  rw [h]
  have h' : m*(2*m) = 2*(m*m) := by ac_rfl
  rw [h']
  omega

theorem sharp1 (m : Nat) : m*(2*m+1) = ((4*m+1)*(4*m+1))/8 := by
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  have h : (4*m)*(4*m) = 16*(m*m) := by ac_rfl
  have h' : m*(2*m) = 2*(m*m) := by ac_rfl
  rw [h,h']
  omega

theorem sharp2 (m : Nat) : m*(2*m+2) = ((4*m+2)*(4*m+2))/8 := by
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  have h : (4*m)*(4*m) = 16*(m*m) := by ac_rfl
  have h' : m*(2*m) = 2*(m*m) := by ac_rfl
  have h'' : (4*m)*2 = 8*m := by ac_rfl
  have h''' : 2*(4*m) = 8*m := by ac_rfl
  rw [h,h',h'',h''',Nat.mul_comm m 2]
  omega

theorem sharp3 (m : Nat) : (m+1)*(2*m+1) = ((4*m+3)*(4*m+3))/8 := by
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  have h : (4*m)*(4*m) = 16*(m*m) := by ac_rfl
  have h' : m*(2*m) = 2*(m*m) := by ac_rfl
  have h'' : (4*m)*3 = 12*m := by ac_rfl
  have h''' : 3*(4*m) = 12*m := by ac_rfl
  rw [h,h',h'',h''']
  omega

end Halasi40
#print axioms Halasi40.cube_zero_bound
#print axioms Halasi40.sharp0
#print axioms Halasi40.sharp1
#print axioms Halasi40.sharp2
#print axioms Halasi40.sharp3
