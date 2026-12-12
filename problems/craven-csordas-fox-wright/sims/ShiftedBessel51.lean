import Std

/-! Core ordered-rational inequalities for the interlacing-Bessel theorem.
    The same elementary ordered-field argument applies to real lobe masses.
    The analytic Bessel ODE, gamma products and complex contour step are not
    formalized in this core Lean file. -/
namespace ShiftedBessel51

private theorem ltOfLeLt {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by
  apply Rat.not_le.mp
  intro h
  exact Rat.not_le.mpr h2 (Rat.le_trans h h1)

/-- The nonnegative floor carry is always zero or one. -/
theorem floorCarry (x y : Rat) :
    0 ≤ (x+y).floor - x.floor - y.floor ∧
    (x+y).floor - x.floor - y.floor ≤ 1 := by
  have hx := Rat.floor_le x
  have hy := Rat.floor_le y
  have hx' := Rat.lt_floor_add_one x
  have hy' := Rat.lt_floor_add_one y
  have hlow : ((x.floor+y.floor : Int) : Rat) ≤ x+y := by
    rw [Rat.intCast_add]
    exact Rat.le_trans ((Rat.add_le_add_right (c := (y.floor : Rat))).mpr hx)
      ((Rat.add_le_add_left (c := x)).mpr hy)
  have hhigh : x+y < ((x.floor+y.floor+2 : Int) : Rat) := by
    have h := ltOfLeLt (Rat.le_of_lt ((Rat.add_lt_add_right (c := y)).mpr hx'))
      ((Rat.add_lt_add_left (c := ((x.floor+1 : Int) : Rat))).mpr hy')
    have heq : x.floor + y.floor + 2 = (x.floor+1)+(y.floor+1) := by omega
    rw [heq, Rat.intCast_add]
    exact h
  have a := Rat.le_floor_iff.mpr hlow
  have b := Rat.floor_lt_iff.mpr hhigh
  omega

/-- On the region with both shifted arguments nonnegative, truncation does
    not change the carry. -/
theorem truncatedCarry (x y : Rat) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ max 0 (x+y).floor - max 0 x.floor - max 0 y.floor ∧
    max 0 (x+y).floor - max 0 x.floor - max 0 y.floor ≤ 1 := by
  have a : 0 ≤ x.floor := Rat.le_floor_iff.mpr (by simpa using hx)
  have b : 0 ≤ y.floor := Rat.le_floor_iff.mpr (by simpa using hy)
  have c := floorCarry x y
  have h : 0 ≤ (x+y).floor := by omega
  omega

/-- Before the shifted reference has a pole, the count difference is zero if
    the two floor arguments are less than one and the first is nonnegative. -/
theorem initialZero (x y : Rat) (hx : 0 ≤ x) (hx1 : x < 1)
    (hy : y ≤ 0) :
    max 0 (x+y).floor - x.floor - max 0 y.floor = 0 := by
  have a : 0 ≤ x.floor := Rat.le_floor_iff.mpr (by simpa using hx)
  have a' : x.floor < 1 := Rat.floor_lt_iff.mpr (by simpa using hx1)
  have b : y.floor ≤ 0 := by
    have b' : y < 1 := ltOfLeLt hy (by exact Rat.intCast_lt_intCast.mpr (by decide))
    have := Rat.floor_lt_iff.mpr (show y < ((1 : Int) : Rat) from by simpa using b')
    omega
  have c' : x+y < 1 := by
    have := (Rat.add_le_add_left (c := x)).mpr hy
    rw [Rat.add_zero] at this
    exact ltOfLeLt this hx1
  have c : (x+y).floor ≤ 0 := by
    have := Rat.floor_lt_iff.mpr (show x+y < ((1 : Int) : Rat) from by simpa using c')
    omega
  omega

/-- Relative-to-last-sign accumulation of alternating lobe integrals. -/
def altMass (a : Nat → Rat) : Nat → Rat
  | 0 => a 0
  | n+1 => a (n+1) - altMass a n

/-- Every alternating partial sum has the sign of its last lobe, and
    magnitude at most that lobe, when positive lobe masses increase strictly. -/
theorem alternatingMass (a : Nat → Rat) (h0 : 0 < a 0)
    (hmono : ∀ n, a n < a (n+1)) (n : Nat) :
    0 < altMass a n ∧ altMass a n ≤ a n := by
  induction n with
  | zero => exact ⟨h0, Rat.le_refl⟩
  | succ n ih =>
    have hlt : altMass a n < a (n+1) := ltOfLeLt ih.2 (hmono n)
    have hp : 0 < a (n+1)-altMass a n := (Rat.lt_iff_sub_pos _ _).mp hlt
    have hn : 0 ≤ altMass a n := Rat.le_of_lt ih.1
    have hle : a (n+1)-altMass a n ≤ a (n+1) := by
      apply Rat.sub_right_le_iff_le_add.mpr
      simpa [Rat.add_zero] using (Rat.add_le_add_left (c := a (n+1))).mpr hn
    exact ⟨hp, hle⟩

/-- An abstract energy-order consequence: adjacent lobe masses |u_j|+|u_(j-1)|
    strictly increase if positive endpoint magnitudes strictly increase. -/
theorem adjacentLobes (u v w : Rat) (h : u < w) : u+v < v+w := by
  simpa [Rat.add_comm] using (Rat.add_lt_add_left (c := v)).mpr h

#print axioms floorCarry
#print axioms truncatedCarry
#print axioms initialZero
#print axioms alternatingMass
#print axioms adjacentLobes
end ShiftedBessel51
