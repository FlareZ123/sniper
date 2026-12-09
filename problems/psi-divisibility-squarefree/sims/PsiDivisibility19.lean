import Std

namespace PsiDivisibility19

-- A positive, nontrivial coprime interpolation cannot satisfy both divisibilities.
-- In the group application a = |P|, a+d = ψ(P), x = ψ(H), y = ψ(C_H(P)).
theorem interpolation_obstruction (a d x y : Nat)
    (ha : 0 < a) (hd : 0 < d) (hy : 0 < y) (hyx : y < x)
    (hc : Nat.Coprime (a+d) d) :
    ¬ (x ∣ a*x+d*y ∧ (a+d)*y ∣ a*x+d*y) := by
  rintro ⟨⟨u, hu⟩, ⟨v, hv⟩⟩
  have hx : 0 < x := by omega
  have hdy : 0 < d*y := Nat.mul_pos hd hy
  have hl : a*x < x*u := by omega
  have hu0 : a < u := by
    apply Nat.lt_of_not_ge
    intro h
    have h' := Nat.mul_le_mul_right x h
    rw [Nat.mul_comm u x] at h'
    omega
  have hdu : d*y < d*x := Nat.mul_lt_mul_of_pos_left hyx hd
  have hr : x*u < (a+d)*x := by
    rw [Nat.add_mul, ← hu]
    omega
  have hu1 : u < a+d := by
    apply Nat.lt_of_not_ge
    intro h
    have h' := Nat.mul_le_mul_right x h
    rw [Nat.mul_comm u x] at h'
    omega
  have hdiff : d*y = (u-a)*x := by
    rw [Nat.sub_mul]
    rw [Nat.mul_comm u x, ← hu]
    omega
  have heq : x*u = (a+d)*y*v := hu.symm.trans hv
  have hcancel : x*(u*d) = x*((a+d)*v*(u-a)) := calc
    x*(u*d) = (x*u)*d := by simp [Nat.mul_assoc]
    _ = ((a+d)*y*v)*d := by rw [heq]
    _ = (a+d)*v*(d*y) := by ac_rfl
    _ = (a+d)*v*((u-a)*x) := by rw [hdiff]
    _ = x*((a+d)*v*(u-a)) := by ac_rfl
  have hh : u*d = (a+d)*v*(u-a) := Nat.eq_of_mul_eq_mul_left hx hcancel
  have hdiv : a+d ∣ u*d := ⟨v*(u-a), by rw [hh, Nat.mul_assoc]⟩
  have hdivu : a+d ∣ u := hc.dvd_of_dvd_mul_right hdiv
  have hu_pos : 0 < u := by omega
  have hle : a+d ≤ u := Nat.le_of_dvd hu_pos hdivu
  omega

#print axioms interpolation_obstruction
end PsiDivisibility19
