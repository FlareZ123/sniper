import Std

namespace CumulativeSurplus22

def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem abelIdentity (e w : Nat → Int) (n : Nat) :
    sumN (fun i => (e (i+1) - e i) * w i) n =
      e n * w n - e 0 * w 0 +
      sumN (fun i => e (i+1) * (w i - w (i+1))) n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN]
    rw [ih]
    simp only [Int.sub_mul, Int.mul_sub]
    omega

theorem abelTailBound (e w : Nat → Int) (n : Nat)
    (hfirst : e 1 ≤ 0) (he : ∀ i, e (i+1) ≤ 2)
    (hw : ∀ i, w (i+1) ≤ w i) :
    sumN (fun i => e (i+1) * (w i - w (i+1))) (n+1) ≤
      2 * (w 1 - w (n+1)) := by
  induction n with
  | zero =>
    have hp : 0 ≤ w 0 - w 1 := Int.sub_nonneg.mpr (hw 0)
    have hh := Int.mul_nonpos_of_nonpos_of_nonneg hfirst hp
    simp [sumN, hh]
  | succ n ih =>
    have hp : 0 ≤ w (n+1) - w (n+1+1) := by have := hw (n+1); omega
    have hh := Int.mul_le_mul_of_nonneg_right (he (n+1)) hp
    simp only [sumN] at *
    omega

theorem abelPrefixBound (e w : Nat → Int) (n : Nat)
    (h0 : e 0 = 0) (hfirst : e 1 ≤ 0) (he : ∀ i, e (i+1) ≤ 2)
    (hw : ∀ i, w (i+1) ≤ w i) (hend : w (n+1) = 0) :
    sumN (fun i => (e (i+1) - e i) * w i) (n+1) ≤ 2 * w 1 := by
  rw [abelIdentity]
  have hh := abelTailBound e w n hfirst he hw
  rw [hend] at hh ⊢
  simp [h0] at *
  exact hh

#print axioms abelIdentity
#print axioms abelTailBound
#print axioms abelPrefixBound

end CumulativeSurplus22
