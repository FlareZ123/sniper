import Init
import Std.Tactic

namespace NoDirectPrimary83

theorem torsion_support (p : Nat) (hp : 5 <= p) : 6*p-6 < p*p := by
  have h : 5*p <= p*p := Nat.mul_le_mul_right _ hp
  cases p with
  | zero => omega
  | succ p =>
    by_cases h6 : 6 <= p+1
    · have h' : 6*(p+1) <= (p+1)*(p+1) := Nat.mul_le_mul_right _ h6
      omega
    · have h5 : p=4 := by omega
      subst p
      decide

theorem torsion_target_margin (p g : Nat) (hp : 5 <= p) (hg : (p*p)*p <= g) :
    384*(p*p) < (g-1)*(g-2) := by
  have h25 : 25 <= p*p := Nat.mul_le_mul hp hp
  have hpp : 25*p <= (p*p)*p := Nat.mul_le_mul_right _ h25
  have h24 : 24*p <= g-2 := by omega
  have h : (24*p)*(24*p) <= (g-1)*(g-2) := Nat.mul_le_mul (by omega) h24
  have hh : (24*p)*(24*p)=576*(p*p) := by
    simp only [Nat.mul_assoc]
    rw [← Nat.mul_assoc p 24 p, Nat.mul_comm p 24, Nat.mul_assoc]
    omega
  rw [hh] at h
  omega

theorem sixth_index_base : 8*27^3*720 < 27*26*25*24*23*22 := by decide

theorem third_target_base : 2*160*159*158 > 129*81^2*6 := by decide

theorem third_zero_tail (g : Nat) (hg : 81 <= g) : 48*(g*g)+192*g < 51*(g*g) := by
  have h : 81*g <= g*g := Nat.mul_le_mul_right _ hg
  omega

theorem third_zero_margin (g : Nat) (hg : 81 <= g) :
    4*(60*(g*g)+2*g) < 3*(g*(g*g)) := by
  have h : 81*(g*g) <= g*(g*g) := Nat.mul_le_mul_right _ hg
  have h2 : 81*g <= g*g := Nat.mul_le_mul_right _ hg
  omega

#print axioms torsion_support
#print axioms torsion_target_margin
#print axioms sixth_index_base
#print axioms third_target_base
#print axioms third_zero_tail
#print axioms third_zero_margin
end NoDirectPrimary83
