import Std
namespace ProjectiveTransfer

theorem affine_deficiency (q delta L r : Nat)
    (hl : L + delta = q*q+1) (hr : L+r = q*q) :
    delta = r+1 := by omega

theorem holes_in_white_chart (q delta h H : Nat)
    (hd : 1 <= delta) (hp : H = delta*(q+1)) (hw : H = h+q+delta) :
    h = q*(delta-1) := by
  have hi : q*(delta-1)+q=q*delta := by
    calc
      q*(delta-1)+q = q*(delta-1)+q*1 := by simp
      _ = q*((delta-1)+1) := by rw [Nat.mul_add]
      _ = q*delta := by congr 1; omega
  rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm delta q] at hp
  omega

theorem heavy_direction_line (q r t m : Nat)
    (hplane : q*m <= r+t) (hpair : 2 <= m) :
    2*q <= r+t := by
  have hh := Nat.mul_le_mul_left q hpair
  rw [Nat.mul_comm q 2] at hh
  omega

theorem repeat_excess (q r t u e : Nat)
    (hplane : 2*q <= r+t) (hu : u <= q) (hex : t <= u+e) :
    q <= r+e := by omega

theorem repeat_equality (q r t u e : Nat)
    (hplane : 2*q <= r+t) (hu : u <= q) (hex : t <= u+e)
    (heq : r+e=q) : t+r=2*q ∧ u=q ∧ t=u+e := by omega

theorem equality_slice (q r t m h : Nat)
    (hq : 0 < q) (heq : t+r=2*q)
    (hcount : h+q*m=r+t) (hnonempty : 1<=m) :
    (m=1 ∧ h=q) ∨ (m=2 ∧ h=0) := by
  have hm : m<=2 := by
    by_cases hh : m <= 2
    · exact hh
    · have h := Nat.mul_le_mul_left q (show 3<=m by omega)
      rw [Nat.mul_comm q 3] at h
      omega
  have h : m=1 ∨ m=2 := by omega
  rcases h with h | h
  · subst m
    simp at hcount
    omega
  · subst m
    omega

#print axioms affine_deficiency
#print axioms holes_in_white_chart
#print axioms heavy_direction_line
#print axioms repeat_excess
#print axioms repeat_equality
#print axioms equality_slice
end ProjectiveTransfer
