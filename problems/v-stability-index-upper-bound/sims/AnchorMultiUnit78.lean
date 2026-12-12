import Std
theorem deficit_prefix (f0 fs L0 Ls B j : Int)
    (hstart : L0 <= f0) (hstep : fs = f0+j-B)
    (hL : Ls-L0 <= j-j/2) : Ls-fs <= B-j/2 := by omega
theorem negative_interval_length (B j delta : Int)
    (hd : 0 < delta) (h : delta <= B-j/2) : j <= 2*B-1 := by omega
def tri : Nat -> Nat
  | 0 => 0
  | n+1 => tri n + (n+1)
theorem double_tri (n : Nat) : 2*tri n = n*(n+1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [tri, Nat.mul_add, ih]
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega
theorem triangular_loss (B : Nat) (hB : 0 < B) : B+2*tri (B-1)=B*B := by
  have ht := double_tri (B-1)
  have he : B-1+1=B := by omega
  rw [he] at ht
  have hh : (B-1)*B+B=B*B := by
    rw [← Nat.succ_mul]
    congr 1 <;> omega
  omega
theorem strict_gap_boundary (a x y z : Int) (ha : 1 < a)
    (hm : x+z=2*y+2) (hn : x%a ≠ 0 ∨ z%a ≠ 0) :
    1 <= 2*(y/a)-x/a-z/a+2 := by
  have hx := Int.ediv_mul_add_emod x a
  have hy := Int.ediv_mul_add_emod y a
  have hz := Int.ediv_mul_add_emod z a
  have hxn := Int.emod_nonneg x (by omega : a ≠ 0)
  have hzn := Int.emod_nonneg z (by omega : a ≠ 0)
  have hyt := Int.emod_lt_of_pos y (by omega : 0 < a)
  by_cases h : 1 <= 2*(y/a)-x/a-z/a+2
  · exact h
  · exfalso
    have hs : (2*(y/a)+2)*a <= (x/a+z/a)*a :=
      Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    simp only [Int.add_mul, Int.mul_assoc] at hs
    omega
theorem boundary_not_both (a m k x z : Int) (ha : 1 < a)
    (hx : x=2*m*k+1) (hz : z=x+2*m) :
    x%a ≠ 0 ∨ z%a ≠ 0 := by
  by_cases h1 : x%a=0
  · by_cases h2 : z%a=0
    · exfalso
      have hm : (2*m)%a=0 := by
        have hh : (z-x)%a=0 := by simp [Int.sub_emod,h1,h2]
        rwa [show z-x=2*m by omega] at hh
      have hh : (2*m*k)%a=0 := by rw [Int.mul_emod, hm]; simp
      rw [hx,Int.add_emod,hh] at h1
      have ho : (1:Int)%a=1 := Int.emod_eq_of_lt (by omega) (by omega)
      simp [ho] at h1
    · exact Or.inr h2
  · exact Or.inl h1
theorem suffix_bound (e r : Int) (_he : 0 <= e) (hr : 0 <= r)
    (h : 3*r < 8*e+8) : r <= 3*e+2 := by omega
theorem pay_square_losses (U V ka kb xa yb X Y ea eb : Int)
    (hx : X <= U*xa) (hy : Y <= V*yb)
    (h1 : U*(2*ka-xa-2*ea) >= U)
    (h2 : V*(2*kb-yb-2*eb) >= V) :
    0 < 2*U*(ka-ea)+2*V*(kb-eb)-X-Y-U-V+2 := by
  simp only [Int.mul_sub, ← Int.mul_assoc] at h1 h2 ⊢
  rw [Int.mul_comm U 2] at h1
  rw [Int.mul_comm V 2] at h2
  simp only [Int.mul_assoc] at h1 h2 ⊢
  omega
#print axioms deficit_prefix
#print axioms negative_interval_length
#print axioms double_tri
#print axioms triangular_loss
#print axioms strict_gap_boundary
#print axioms boundary_not_both
#print axioms suffix_bound
#print axioms pay_square_losses
