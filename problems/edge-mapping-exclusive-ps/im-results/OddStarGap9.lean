import Lean

namespace OddStarGap9

-- The coefficient inequality in the heavy/light K5 counting argument.
-- q is the number of vertices outside K5s; z is cross+missed arcs;
-- h is the number of cross arcs into heavy K5s; k is the degree deficit.
theorem local_defect (q z h k : Int)
    (hq : 0 ≤ q) (hz : 0 ≤ z) (hh : 0 ≤ h)
    (hzq : z ≤ 2*q) (hqk : q ≤ 4*k)
    (hw : 5*(8*q-h)*(8*q-h) ≤ 64*(q+k)*(5*q-2*z)) :
    q+5*z-4*h ≤ 14*k := by
  apply Int.le_of_not_gt
  intro hn
  have hu : 0 ≤ 10*z-8*h-5*q := by omega
  have hposq : 0 < q := by omega
  have hp : 0 < 5*q-2*z := by omega
  let u := 10*z-8*h-5*q
  have hu' : 0 ≤ u := hu
  have i1 : 0 ≤ q*h := Int.mul_nonneg hq hh
  have i2 : 0 ≤ h*h := Int.mul_nonneg hh hh
  have i3 : 0 ≤ q*u := Int.mul_nonneg hq hu'
  have i4 : 0 ≤ h*u := Int.mul_nonneg hh hu'
  have i5 : 0 ≤ u*u := Int.mul_nonneg hu' hu'
  have hid : 5*(70*(8*q-h)*(8*q-h) - 64*(15*q+5*z-4*h)*(5*q-2*z)) =
      3360*(q*h)+350*(h*h)+480*(q*u)+256*(h*u)+32*(u*u) := by
    dsimp [u]
    grind
  have hlow : 64*(15*q+5*z-4*h)*(5*q-2*z) ≤ 70*(8*q-h)*(8*q-h) := by omega
  have hx : 14*(q+k) < 15*q+5*z-4*h := by omega
  have hmul := Int.mul_lt_mul_of_pos_right hx hp
  have hexpand : 14*(q+k)*(5*q-2*z) = 14*((q+k)*(5*q-2*z)) := by grind
  have hexpand2 : 64*(15*q+5*z-4*h)*(5*q-2*z) = 64*((15*q+5*z-4*h)*(5*q-2*z)) := by grind
  have hexpand3 : 70*(8*q-h)*(8*q-h) = 14*(5*(8*q-h)*(8*q-h)) := by grind
  have hexpand4 : 64*(q+k)*(5*q-2*z) = 64*((q+k)*(5*q-2*z)) := by grind
  rw [hexpand] at hmul
  rw [hexpand2, hexpand3] at hlow
  rw [hexpand4] at hw
  omega

-- Square-root lower bound is checked at the only three possible arc counts.
theorem weight_chord (a : Int) (ha : 0 ≤ a) (ha' : a ≤ 2) :
    5*(8-a)*(8-a) ≤ 64*(5-a) := by
  have h : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  rcases h with h | h | h <;> subst a <;> decide

#print axioms local_defect
#print axioms weight_chord
end OddStarGap9
