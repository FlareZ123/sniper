import Std
import Std.Tactic

-- Arithmetic kernels for the zero-complementary-direction one-layer theorem.

theorem adjacent_progression_gap (p k e : Nat) (hp : 3 <= p) (hk : k <= 2*p) (he : 3 <= e) :
    (k+e-1)/e < p := by
  apply (Nat.div_lt_iff_lt_mul (by omega : 0 < e)).2
  have hm := Nat.mul_le_mul_right (p-1) he
  have hprod : p*e = (p-1)*e+e := by
    have h := Nat.sub_add_cancel (show 1 <= p by omega)
    calc
      p*e = ((p-1)+1)*e := by rw [h]
      _ = (p-1)*e+e := by simp [Nat.add_mul]
  have hcomm : e*(p-1)=(p-1)*e := Nat.mul_comm _ _
  omega

theorem three_negative_residue_no_alignment (p r s : Int) (hp : p%2=1) (hs : 0<=s ∧ s<=2) :
    4*r ≠ 2*p-3-3*(if s=0 then 0 else 1)+s := by
  intro h
  have hd : s=0 ∨ s=1 ∨ s=2 := by omega
  rcases hd with h0|h1|h2 <;> subst s <;> simp at h <;> omega

theorem three_positive_residue_alignment (p r s : Int) (hp : p%2=1) (hs : 0<=s ∧ s<=2)
    (h : p=2*r+3-3*(if s=0 then 0 else 1)+s) :
    (s=0 ∧ p=2*r+3) ∨ (s=1 ∧ p=2*r+1) := by
  have hd : s=0 ∨ s=1 ∨ s=2 := by omega
  rcases hd with h0|h1|h2 <;> subst s <;> simp at h ⊢ <;> omega

theorem three_case_zero_mass (p h : Int) (hp : p=2*h+1) :
    4*h*(3*h+1) = p*(3*p-4)+1 := by
  calc
    4*h*(3*h+1) = 12*h*h+4*h := by rw [Int.mul_add]; simp [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
    _ = p*(3*p-4)+1 := by
      rw [hp,Int.mul_add,Int.mul_sub]
      simp [Int.mul_add,Int.add_mul,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
      omega

theorem three_case_one_mass (p h : Int) (hp : p=2*h+1) :
    12*h*(h+1) = 3*p*p-3 := by
  rw [hp]
  simp [Int.mul_add,Int.add_mul,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  omega

theorem high_rank_raw_bound (p r q : Nat) (hp : 3 <= p) (hr : r<=p) (hq : 3<=q)
    (hcop : q=3 → p%3≠0) : (p+r)/q+r/q<p := by
  by_cases he : q=3
  · subst q
    have hn := hcop rfl
    omega
  · have hq4 : 4<=q := by omega
    have h1 := (Nat.div_le_div_left hq4 (by omega : 0<4) : (p+r)/q <= (p+r)/4)
    have h2 := (Nat.div_le_div_left hq4 (by omega : 0<4) : r/q <= r/4)
    omega

theorem small_lower_mass (p r : Nat) (hp : 5<=p) (hr : r<=p) (hm : r*(r+1)/2<p) : r<=p-3 := by
  by_cases hn : r<=p-3
  · exact hn
  · have h1 : p-2<=r := by omega
    have h2 : p-1<=r+1 := by omega
    have hm1 := Nat.mul_le_mul h1 h2
    have h3 : 3<=p-2 := by omega
    have hm2 := Nat.mul_le_mul_right (p-1) h3
    omega

#print axioms adjacent_progression_gap
#print axioms three_negative_residue_no_alignment
#print axioms three_positive_residue_alignment
#print axioms three_case_zero_mass
#print axioms three_case_one_mass
#print axioms high_rank_raw_bound
#print axioms small_lower_mass
