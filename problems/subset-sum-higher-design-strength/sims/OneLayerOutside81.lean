import Std
import Std.Tactic

-- Arithmetic kernels for the complete one-layer outside-subgroup obstruction.

theorem lower_full_triangle_alignment (p r t : Int)
    (ht : 0 < t) (hends : r-t=t) (hmass : 2*p*t=r*(r+1)) :
    r=2*t ∧ p=r+1 := by
  have hr : r=2*t := by omega
  have h1 : r*(r+1)=2*(t*(r+1)) := by rw [hr]; ac_rfl
  have h2 : 2*p*t=2*(t*p) := by ac_rfl
  have heq : t*p=t*(r+1) := by omega
  have hz : t*(p-(r+1))=0 := by rw [Int.mul_sub,heq]; simp
  have hp : p=r+1 := by
    rcases Int.mul_eq_zero.mp hz with h | h <;> omega
  exact ⟨hr,hp⟩

theorem lower_boundary_triangle_mass (p : Int) (hp : 3 <= p)
    (ho : p%2=1) (c : Int) : p*c ≠ (p*(p+1))/2-1 := by
  intro h
  have h1 : (p+1)%2=0 := by omega
  let a := (p+1)/2
  have ha : p+1=2*a := by dsimp [a]; omega
  have hm : p*(p+1)=2*(p*a) := by rw [ha]; ac_rfl
  have h2 : (p*(p+1))/2=p*a := by rw [hm]; omega
  have heq : p*(a-c)=1 := by rw [Int.mul_sub]; omega
  have hd : p ∣ 1 := ⟨a-c,heq.symm⟩
  have := Int.le_of_dvd (by decide : 0 < (1:Int)) hd
  omega

theorem large_quotient_two_rows (p : Nat) (hp : 5 <= p) :
    (2*p)/3 + (p-2)/3 < p := by omega

theorem same_coset_row_count (p e : Nat) (hp : 5 <= p) (he : 3 <= e) :
    (2*p+e-2)/e < p := by
  apply (Nat.div_lt_iff_lt_mul (by omega : 0 < e)).2
  have hm := Nat.mul_le_mul_right (p-1) he
  have hprod : p*e = (p-1)*e+e := by
    have h := Nat.sub_add_cancel (show 1 <= p by omega)
    calc
      p*e = ((p-1)+1)*e := by rw [h]
      _ = (p-1)*e+e := by simp [Nat.add_mul]
  have hcomm : e*(p-1)=(p-1)*e := Nat.mul_comm _ _
  omega

theorem two_row_factor_rank (p x y : Nat) (hp : 0 < p) (hx : x < p) (hy : y < p) : x*y < p*p := by
  have h1 := Nat.mul_le_mul_left x (show y<=p by omega)
  have h2 := Nat.mul_lt_mul_of_pos_right hx hp
  omega

theorem odd_residue_gap (p e h : Int) (he : 3 <= e) (heo : e%2=1)
    (hh : 0 < h) (hp : p=e*h+1) : 2*h*(e-2)+1 ≠ p := by
  intro hz
  have h1 : 2*h*(e-2)=2*(e*h)-4*h := by rw [Int.mul_sub]; simp [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  have h2 : (e-4)*h=0 := by rw [Int.sub_mul]; omega
  rcases Int.mul_eq_zero.mp h2 with h | h <;> omega

theorem proper_odd_divisor_half (p e h : Nat) (he : 3 <= e) (ho : e%2=1)
    (hp : p%2=1) (hh : 0 < h) (hprod : e*h=p-1) : e <= (p-1)/2 := by
  have hh2 : 2 <= h := by
    by_cases h1 : h=1
    · subst h
      simp at hprod
      omega
    · omega
  have h := Nat.mul_le_mul_left e hh2
  have h2 : e*2=2*e := Nat.mul_comm _ _
  omega

theorem shift_residue_in_middle (p e : Nat) (hp : p%2=1)
    (he : 0 < e) (hsmall : e <= (p-1)/2) :
    (p-1)/2 < p-e ∧ p-e <= 2*p-1-(p-1)/2 ∧ p-e ≠ p := by omega

#print axioms lower_full_triangle_alignment
#print axioms lower_boundary_triangle_mass
#print axioms large_quotient_two_rows
#print axioms same_coset_row_count
#print axioms two_row_factor_rank
#print axioms odd_residue_gap
#print axioms proper_odd_divisor_half
#print axioms shift_residue_in_middle
