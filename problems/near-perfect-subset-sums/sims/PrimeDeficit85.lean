import Std
namespace Agent85Deficit
theorem residue_central (p c j b s : Int) (hp : 0 < p) (hc : 1 < c)
    (hj : 0 < j) (hjs : j < s) (hsp : s < p)
    (hbez : ∃ u v : Int, u*(c-1)+v*p=1)
    (h : (2*s-j)*(c-1)=2*p*b) :
    2*s-j=p ∧ 2*b=c-1 ∧ 2*(b*p+s)=c*p+j := by
  obtain ⟨u,v,huv⟩ := hbez
  have hdiv : p ∣ (2*s-j) := by
    refine ⟨u*(2*b)+v*(2*s-j), ?_⟩
    calc
      2*s-j = (u*(c-1)+v*p)*(2*s-j) := by rw [huv,Int.one_mul]
      _ = u*((2*s-j)*(c-1)) + p*(v*(2*s-j)) := by rw [Int.add_mul]; ac_rfl
      _ = p*(u*(2*b)+v*(2*s-j)) := by rw [h,Int.mul_add]; ac_rfl
  have hmod := Int.emod_eq_zero_of_dvd hdiv
  have h0 : 0 < 2*s-j := by omega
  have h1 : 2*s-j < 2*p := by omega
  have he : 2*s-j=p := by
    by_cases hlt : 2*s-j < p
    · rw [Int.emod_eq_of_lt (by omega) hlt] at hmod
      omega
    · have hsmall : 0 ≤ (2*s-j)-p := by omega
      have hsmall2 : (2*s-j)-p < p := by omega
      have hd : p ∣ (2*s-j)-p := Int.dvd_sub hdiv (Int.dvd_refl p)
      have hm := Int.emod_eq_zero_of_dvd hd
      rw [Int.emod_eq_of_lt hsmall hsmall2] at hm
      omega
  have hmul : p*(c-1)=p*(2*b) := by
    calc
      p*(c-1) = (2*s-j)*(c-1) := by rw [he]
      _ = 2*p*b := h
      _ = p*(2*b) := by ac_rfl
  have hb : c-1=2*b := Int.eq_of_mul_eq_mul_left (by omega) hmul
  refine ⟨he,hb.symm,?_⟩
  calc
    2*(b*p+s) = (2*b)*p + 2*s := by rw [Int.mul_add,Int.mul_assoc]
    _ = (c-1)*p + (p+j) := by rw [hb]; omega
    _ = c*p+j := by rw [Int.sub_mul]; omega
theorem trace_strict (p j : Nat) (hp : 3 ≤ p) (hj : j < p) :
    (j+3)*p+j < 3*p*p := by
  have h1 : (j+3)*p ≤ (p+2)*p := Nat.mul_le_mul_right p (by omega)
  have h2 : 3*p ≤ p*p := Nat.mul_le_mul_right p hp
  simp only [Nat.add_mul, Nat.mul_assoc] at h1 ⊢
  omega
theorem exceptional_modular (p a d X Y : Int) (hp : 5 ≤ p)
    (hd : d = -1 ∨ d = 0 ∨ d = 1)
    (hbez : ∃ u v : Int, u*a+v*p=1)
    (h : p*p*X+p*Y+a*(3*d*d-1)=0) : False := by
  have hdiv : p ∣ a*(3*d*d-1) := by
    refine ⟨-(p*X+Y), ?_⟩
    rw [Int.mul_neg,Int.mul_add,← Int.mul_assoc]
    omega
  obtain ⟨u,v,huv⟩ := hbez
  obtain ⟨z,hz⟩ := hdiv
  have hsmall : p ∣ 3*d*d-1 := by
    refine ⟨u*z+v*(3*d*d-1), ?_⟩
    calc
      3*d*d-1 = (u*a+v*p)*(3*d*d-1) := by rw [huv,Int.one_mul]
      _ = u*(a*(3*d*d-1))+p*(v*(3*d*d-1)) := by rw [Int.add_mul]; ac_rfl
      _ = p*(u*z+v*(3*d*d-1)) := by rw [hz,Int.mul_add]; ac_rfl
  rcases hd with hd | hd | hd
  · have hh : p ∣ (2:Int) := by simpa [hd] using hsmall
    have hl := Int.le_of_dvd (by decide : (0:Int)<2) hh
    omega
  · have hh : p ∣ (-1:Int) := by simpa [hd] using hsmall
    have hh' : p ∣ (1:Int) := Int.dvd_neg.mp hh
    have hl := Int.le_of_dvd (by decide : (0:Int)<1) hh'
    omega
  · have hh : p ∣ (2:Int) := by simpa [hd] using hsmall
    have hl := Int.le_of_dvd (by decide : (0:Int)<2) hh
    omega
#print axioms residue_central
#print axioms trace_strict
#print axioms exceptional_modular
end Agent85Deficit
