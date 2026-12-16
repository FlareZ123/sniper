import Std

namespace MongeSignObstruction

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def a (i j : Nat) : Int :=
  (([[0, 1, 0, 0, 1, 0], [0, 1, 0, 1, 1, 1], [1, 1, 1, 0, 1, 1], [0, 0, 0, 0, 1, 0], [0, 1, 1, 0, 0, 0], [0, 1, 1, 0, 1, 1]] : List (List Int)).getD i []).getD j 0

def w (i j : Nat) : Int :=
  (([[0, 1, 0, 0, 0, -1], [0, 0, -1, 1, 0, 0], [1, 0, 0, -1, 0, 0], [0, -1, 0, 0, 1, 0], [0, 0, 1, 0, -1, 0], [-1, 0, 0, 0, 0, 1]] : List (List Int)).getD i []).getD j 0

def p (i j : Nat) : Int :=
  (([[0, 1, 1, 1, 1, 0], [0, 1, 0, 1, 1, 0], [1, 2, 1, 1, 1, 0], [1, 1, 0, 0, 1, 0], [1, 1, 1, 1, 1, 0], [0, 0, 0, 0, 0, 0]] : List (List Int)).getD i []).getD j 0

-- Ordered forbidden diagonal, with increasing row and column indices.
theorem diagonalFree : ∀ i k j l : Fin 6, i < k → j < l →
    ¬ (a i.val j.val = 1 ∧ a i.val l.val = 0 ∧
       a k.val j.val = 0 ∧ a k.val l.val = 1) := by decide

def NW (i j : Nat) : Int :=
  (List.range (i+1)).foldl (fun s r =>
    (List.range (j+1)).foldl (fun t c => t + w r c) s) 0

theorem prefixChecked : ∀ i j : Fin 6, NW i.val j.val = p i.val j.val := by decide

theorem prefixNonnegative : ∀ i j : Fin 6, 0 ≤ p i.val j.val := by decide

theorem zeroMargins : (∀ i : Fin 6, (List.range 6).foldl (fun s j => s + w i.val j) 0 = 0) ∧
    (∀ j : Fin 6, (List.range 6).foldl (fun s i => s + w i j.val) 0 = 0) := by decide

theorem compatibleSupport : ∀ i j : Fin 6,
    (0 < w i.val j.val → a i.val j.val = 1) ∧
    (w i.val j.val < 0 → a i.val j.val = 0) := by decide

-- Weak positivity on ones, strict negativity on zeros, as for closed halfplanes.
theorem noIntegerMonge (X : Nat → Nat → Int)
    (hm : ∀ i j : Nat, i < 5 → j < 5 →
      X i j + X (i+1) (j+1) ≤ X i (j+1) + X (i+1) j)
    (hs : ∀ i j : Nat, i < 6 → j < 6 →
      if a i j = 1 then 0 ≤ X i j else X i j < 0) : False := by
  have m01 := hm 0 1 (by decide) (by decide)
  have m02 := hm 0 2 (by decide) (by decide)
  have m03 := hm 0 3 (by decide) (by decide)
  have m04 := hm 0 4 (by decide) (by decide)
  have m11 := hm 1 1 (by decide) (by decide)
  have m13 := hm 1 3 (by decide) (by decide)
  have m14 := hm 1 4 (by decide) (by decide)
  have m20 := hm 2 0 (by decide) (by decide)
  have m21 := hm 2 1 (by decide) (by decide)
  have m22 := hm 2 2 (by decide) (by decide)
  have m23 := hm 2 3 (by decide) (by decide)
  have m24 := hm 2 4 (by decide) (by decide)
  have m30 := hm 3 0 (by decide) (by decide)
  have m31 := hm 3 1 (by decide) (by decide)
  have m34 := hm 3 4 (by decide) (by decide)
  have m40 := hm 4 0 (by decide) (by decide)
  have m41 := hm 4 1 (by decide) (by decide)
  have m42 := hm 4 2 (by decide) (by decide)
  have m43 := hm 4 3 (by decide) (by decide)
  have m44 := hm 4 4 (by decide) (by decide)
  have s01 : 0 ≤ X 0 1 := by simpa [a] using hs 0 1 (by decide) (by decide)
  have s05 : X 0 5 < 0 := by simpa [a] using hs 0 5 (by decide) (by decide)
  have s12 : X 1 2 < 0 := by simpa [a] using hs 1 2 (by decide) (by decide)
  have s13 : 0 ≤ X 1 3 := by simpa [a] using hs 1 3 (by decide) (by decide)
  have s20 : 0 ≤ X 2 0 := by simpa [a] using hs 2 0 (by decide) (by decide)
  have s23 : X 2 3 < 0 := by simpa [a] using hs 2 3 (by decide) (by decide)
  have s31 : X 3 1 < 0 := by simpa [a] using hs 3 1 (by decide) (by decide)
  have s34 : 0 ≤ X 3 4 := by simpa [a] using hs 3 4 (by decide) (by decide)
  have s42 : 0 ≤ X 4 2 := by simpa [a] using hs 4 2 (by decide) (by decide)
  have s44 : X 4 4 < 0 := by simpa [a] using hs 4 4 (by decide) (by decide)
  have s50 : X 5 0 < 0 := by simpa [a] using hs 5 0 (by decide) (by decide)
  have s55 : 0 ≤ X 5 5 := by simpa [a] using hs 5 5 (by decide) (by decide)
  simp only [Nat.reduceAdd] at *
  omega

-- Weak positivity on ones, strict negativity on zeros, as for closed halfplanes.
theorem noRationalMonge (X : Nat → Nat → Rat)
    (hm : ∀ i j : Nat, i < 5 → j < 5 →
      X i j + X (i+1) (j+1) ≤ X i (j+1) + X (i+1) j)
    (hs : ∀ i j : Nat, i < 6 → j < 6 →
      if a i j = 1 then 0 ≤ X i j else X i j < 0) : False := by
  have m01 := hm 0 1 (by decide) (by decide)
  have m02 := hm 0 2 (by decide) (by decide)
  have m03 := hm 0 3 (by decide) (by decide)
  have m04 := hm 0 4 (by decide) (by decide)
  have m11 := hm 1 1 (by decide) (by decide)
  have m13 := hm 1 3 (by decide) (by decide)
  have m14 := hm 1 4 (by decide) (by decide)
  have m20 := hm 2 0 (by decide) (by decide)
  have m21 := hm 2 1 (by decide) (by decide)
  have m22 := hm 2 2 (by decide) (by decide)
  have m23 := hm 2 3 (by decide) (by decide)
  have m24 := hm 2 4 (by decide) (by decide)
  have m30 := hm 3 0 (by decide) (by decide)
  have m31 := hm 3 1 (by decide) (by decide)
  have m34 := hm 3 4 (by decide) (by decide)
  have m40 := hm 4 0 (by decide) (by decide)
  have m41 := hm 4 1 (by decide) (by decide)
  have m42 := hm 4 2 (by decide) (by decide)
  have m43 := hm 4 3 (by decide) (by decide)
  have m44 := hm 4 4 (by decide) (by decide)
  have s01 : 0 ≤ X 0 1 := by simpa [a] using hs 0 1 (by decide) (by decide)
  have s05 : X 0 5 < 0 := by simpa [a] using hs 0 5 (by decide) (by decide)
  have s12 : X 1 2 < 0 := by simpa [a] using hs 1 2 (by decide) (by decide)
  have s13 : 0 ≤ X 1 3 := by simpa [a] using hs 1 3 (by decide) (by decide)
  have s20 : 0 ≤ X 2 0 := by simpa [a] using hs 2 0 (by decide) (by decide)
  have s23 : X 2 3 < 0 := by simpa [a] using hs 2 3 (by decide) (by decide)
  have s31 : X 3 1 < 0 := by simpa [a] using hs 3 1 (by decide) (by decide)
  have s34 : 0 ≤ X 3 4 := by simpa [a] using hs 3 4 (by decide) (by decide)
  have s42 : 0 ≤ X 4 2 := by simpa [a] using hs 4 2 (by decide) (by decide)
  have s44 : X 4 4 < 0 := by simpa [a] using hs 4 4 (by decide) (by decide)
  have s50 : X 5 0 < 0 := by simpa [a] using hs 5 0 (by decide) (by decide)
  have s55 : 0 ≤ X 5 5 := by simpa [a] using hs 5 5 (by decide) (by decide)
  simp only [Nat.reduceAdd] at *
  grind

#print axioms diagonalFree
#print axioms prefixChecked
#print axioms prefixNonnegative
#print axioms zeroMargins
#print axioms compatibleSupport
#print axioms noIntegerMonge
#print axioms noRationalMonge
end MongeSignObstruction
