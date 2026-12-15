import Std

namespace DavenportNonzeroSingleton4

structure Profile where
  shape : List Nat
  common : List Nat
  singleton : Nat
  five : Nat
  plus : List Nat
  deriving DecidableEq, Repr

def profiles : List Profile := [
  ⟨[4,5,6,8], [4,8], 5, 6, [7,11,12,13,14]⟩,
  ⟨[4,5,6,8], [4,8], 6, 5, [7,11,12,13,14]⟩,
  ⟨[4,5,6,8], [5,8], 4, 6, [7,10,12,13,14]⟩,
  ⟨[4,5,6,8], [5,8], 6, 4, [7,10,12,13,14]⟩,
  ⟨[4,5,6,8], [6,8], 4, 5, [7,9,12,13,14]⟩,
  ⟨[4,5,6,8], [6,8], 5, 4, [7,9,12,13,14]⟩,
  ⟨[4,5,8,10], [4,8], 10, 5, [7,11,12,13,14]⟩,
  ⟨[4,5,8,10], [4,8], 5, 10, [7,11,12,13,14]⟩,
  ⟨[4,5,8,10], [4,10], 8, 5, [7,9,12,14,15]⟩,
  ⟨[4,5,8,10], [4,10], 5, 8, [7,9,12,14,15]⟩,
  ⟨[4,5,8,10], [5,8], 10, 4, [6,11,12,13,15]⟩,
  ⟨[4,5,8,10], [5,8], 4, 10, [6,11,12,13,15]⟩,
  ⟨[4,5,8,10], [5,10], 8, 4, [6,9,13,14,15]⟩,
  ⟨[4,5,8,10], [5,10], 4, 8, [6,9,13,14,15]⟩,
  ⟨[4,5,8,12], [4,8], 12, 5, [5,9,12,14,15]⟩,
  ⟨[4,5,8,12], [4,8], 5, 12, [5,9,12,14,15]⟩,
  ⟨[4,5,8,12], [4,12], 8, 5, [5,8,10,11,13]⟩,
  ⟨[4,5,8,12], [4,12], 5, 8, [5,8,10,11,13]⟩,
  ⟨[4,5,8,12], [8,12], 4, 5, [4,5,6,11,15]⟩,
  ⟨[4,5,8,12], [8,12], 5, 4, [4,5,6,11,15]⟩,
  ⟨[4,5,8,14], [4,8], 5, 14, [7,11,12,13,14]⟩,
  ⟨[4,5,8,14], [4,8], 14, 5, [7,11,12,13,14]⟩,
  ⟨[4,5,8,14], [4,14], 8, 5, [7,8,10,11,13]⟩,
  ⟨[4,5,8,14], [4,14], 5, 8, [7,8,10,11,13]⟩,
  ⟨[4,5,8,14], [5,8], 4, 14, [7,10,12,13,14]⟩,
  ⟨[4,5,8,14], [5,8], 14, 4, [7,10,12,13,14]⟩,
  ⟨[4,5,8,14], [5,14], 8, 4, [7,8,10,11,12]⟩,
  ⟨[4,5,8,14], [5,14], 4, 8, [7,8,10,11,12]⟩,
  ⟨[4,5,8,14], [8,14], 4, 5, [4,5,6,9,15]⟩,
  ⟨[4,5,8,14], [8,14], 5, 4, [4,5,6,9,15]⟩
]

def hit (w g : Nat) : Bool :=
  ((List.range 4).filter (fun i => Nat.testBit w i && Nat.testBit g i)).length % 2 == 1

def delta (p : Profile) (g : Nat) : Int :=
  if p.common.contains g then -1 else if p.plus.contains g then 1 else 0

def gap (p : Profile) (w : Nat) : Int :=
  (List.range 12).foldl
    (fun acc j => if hit w (j + 4) then acc + (1 - 2 * delta p (j + 4)) else acc)
    0

def shapeValid (p : Profile) : Bool :=
  p.shape == [4,5,6,8] || p.shape == [4,5,8,10] ||
  p.shape == [4,5,8,12] || p.shape == [4,5,8,14]

def partitionValid (p : Profile) : Bool :=
  p.shape.length == 4 && p.common.length == 2 &&
  p.common.all (fun g => p.shape.contains g) &&
  p.shape.contains p.singleton && p.shape.contains p.five &&
  p.singleton != p.five && !(p.common.contains p.singleton) &&
  !(p.common.contains p.five)

def profileSum (p : Profile) : Int :=
  (List.range 12).foldl (fun acc j => acc + delta p (j + 4)) 0

def zeroWords (p : Profile) : List Nat :=
  (List.range 16).filter (fun w => gap p w == 0)

def allGapsNonnegative (p : Profile) : Bool :=
  (List.range 16).all (fun w => decide (0 ≤ gap p w))

def zeroGapSafe (p : Profile) : Bool :=
  (List.range 16).all (fun w =>
    if gap p w == 0 then
      p.common.all (fun g => !(hit w g)) && !(hit w p.singleton && hit w p.five)
    else true)

def wellFormed (p : Profile) : Bool :=
  shapeValid p && partitionValid p && p.plus.length == 5 &&
  p.plus.all (fun g => 4 ≤ g && g < 16) &&
  p.common.all (fun g => !(p.plus.contains g)) &&
  profileSum p == 3 && allGapsNonnegative p && zeroGapSafe p &&
  (zeroWords p).length == 3

theorem exactly_thirty_profiles : profiles.length = 30 := by decide

theorem all_thirty_profiles_verified : profiles.all wellFormed = true := by decide

/-- A repeated projection in a triple prevents the normalized complementary
    weights used for the distinct-triple argument, unless the two values have
    equal squares. -/
theorem repeated_triple_weight_impossible {K : Type} [Field K] {a b L M : K}
    (ha : a ≠ 0) (hab : a ^ 2 ≠ b ^ 2)
    (h0 : L + M = 1) (h1 : a * L + b * M = 0)
    (h2 : a * b * L + a ^ 2 * M = 0) : False := by
  have hAlgebra : (a ^ 2 - b ^ 2) * M =
      a * b * L + a ^ 2 * M - b * (a * L + b * M) := by
    simp [sub_mul, mul_add, pow_two, mul_assoc, mul_comm, mul_left_comm]
  have hsub : (a ^ 2 - b ^ 2) * M = 0 := by
    rw [hAlgebra, h2, h1]
    simp
  have hcoef : a ^ 2 - b ^ 2 ≠ 0 := sub_ne_zero.mpr hab
  have hM : M = 0 := (mul_eq_zero.mp hsub).resolve_left hcoef
  have hL : L = 0 := by
    have h : a * L = 0 := by simpa [hM] using h1
    exact (mul_eq_zero.mp h).resolve_left ha
  rw [hL, hM] at h0
  norm_num at h0

end DavenportNonzeroSingleton4
