import Std.Tactic

namespace OddStarUniformPort7

theorem high_tail (k q h s : Int) (hk : k >= 5) (hq : q <= 4*k)
    (hh : q+7*h <= 5*k) (hs : s = 27*k-12-3*(2*q+h)) : 6*k <= 35*s := by omega

theorem dangerous_count (b lam q c a : Nat) (hq : q <= 16*b+24*lam)
    (hc : c <= 4*b+171*lam) (ha : a <= q+2*c) : a <= 24*b+366*lam := by omega

theorem exposure (b lam a f ell : Nat) (ha : a <= 24*b+366*lam)
    (hf : f <= b+ell*a) : f <= (1+24*ell)*b+366*ell*lam := by
  calc
    f <= b+ell*a := hf
    _ <= b+ell*(24*b+366*lam) := Nat.add_le_add_left (Nat.mul_le_mul_left ell ha) b
    _ = (1+24*ell)*b+366*ell*lam := by rw [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.add_assoc]; congr 2 <;> ac_rfl

theorem first_exposure (b lam f m j : Nat) (hb : b <= 320*lam)
    (hf : f <= m*b+j*lam) : f <= (320*m+j)*lam := by
  calc
    f <= m*b+j*lam := hf
    _ <= m*(320*lam)+j*lam := Nat.add_le_add_right (Nat.mul_le_mul_left m hb) (j*lam)
    _ = (320*m+j)*lam := by rw [Nat.add_mul]; congr 1; ac_rfl

theorem enlarged_exception (b f a k14 heavy b1 lam : Nat)
    (hb : b <= 320*lam) (hf : f <= a*lam) (hk : k14 <= f)
    (hh : heavy <= k14) (hb1 : b1 <= b+k14+heavy) : b1 <= (320+2*a)*lam := by
  rw [Nat.add_mul, Nat.mul_assoc]
  omega

theorem second_exposure (b1 lam f m j b : Nat) (hb : b1 <= b*lam)
    (hf : f <= m*b1+j*lam) : f <= (m*b+j)*lam := by
  calc
    f <= m*b1+j*lam := hf
    _ <= m*(b*lam)+j*lam := Nat.add_le_add_right (Nat.mul_le_mul_left m hb) (j*lam)
    _ = (m*b+j)*lam := by simp [Nat.add_mul, Nat.mul_assoc]

theorem global_bound (k g f lam : Nat) (hg : g <= 4*f+170*lam)
    (hk : k <= 2*g+4*f+6*lam) : k <= 346*lam+12*f := by omega

theorem finish (k f lam a : Nat) (hf : f <= a*lam)
    (hk : k <= 346*lam+12*f) : k <= (346+12*a)*lam := by
  calc
    k <= 346*lam+12*f := hk
    _ <= 346*lam+12*(a*lam) := Nat.add_le_add_left (Nat.mul_le_mul_left 12 hf) (346*lam)
    _ = (346+12*a)*lam := by simp [Nat.add_mul, Nat.mul_assoc]

#print axioms high_tail
#print axioms dangerous_count
#print axioms exposure
#print axioms first_exposure
#print axioms enlarged_exception
#print axioms second_exposure
#print axioms global_bound
#print axioms finish
end OddStarUniformPort7
