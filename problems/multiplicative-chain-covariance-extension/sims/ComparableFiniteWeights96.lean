import Std

/-!
Exact finite arithmetic for the 96-index comparable-support separator.

This file proves the support count, the three integer quadratic statistics,
and the strictly negative trace numerator. The analytic PSD construction of
the Toeplitz separator is in the companion manuscript, outside this file's
scope. No `sorry`, axiom, or native-decide shortcut is used.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

namespace ComparableFiniteWeights96

def rows : List (List Int) :=
  [[0, 0, 7, 11, 14, 15, 15, 14, 11, 7, 0, 0],
   [0, 8, 16, 22, 27, 29, 29, 27, 22, 16, 8, 0],
   [7, 16, 25, 32, 37, 40, 40, 37, 32, 25, 16, 7],
   [10, 21, 30, 38, 44, 47, 47, 44, 38, 30, 21, 10],
   [11, 22, 32, 41, 47, 50, 50, 47, 41, 32, 22, 11],
   [10, 21, 30, 38, 44, 47, 47, 44, 38, 30, 21, 10],
   [7, 16, 25, 32, 37, 40, 40, 37, 32, 25, 16, 7],
   [0, 8, 16, 22, 27, 29, 29, 27, 22, 16, 8, 0],
   [0, 0, 7, 11, 14, 15, 15, 14, 11, 7, 0, 0]]

def sumInt (xs : List Int) : Int := xs.foldl (fun a b => a + b) 0
def dot (xs ys : List Int) : Int := sumInt (List.zipWith (fun a b => a * b) xs ys)
def countNonzero : List Int → Nat
  | [] => 0
  | (Int.ofNat 0) :: xs => countNonzero xs
  | _ :: xs => countNonzero xs + 1
def supportSize : Nat := rows.foldl (fun n r => n + countNonzero r) 0
def norm2 : Int := sumInt (rows.map (fun r => dot r r))
def horizontal : Int := sumInt (List.zipWith dot rows rows.tail)
def vertical : Int := sumInt (rows.map (fun r => dot r r.tail))

theorem exact_statistics :
    supportSize = 96 ∧ norm2 = 75710 ∧ horizontal = 71784 ∧ vertical = 73296 := by
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem exact_negative_numerator :
    24 * norm2 - 10 * horizontal - 15 * vertical = -240 := by
  decide

theorem negative_numerator :
    24 * norm2 - 10 * horizontal - 15 * vertical < 0 := by
  decide

theorem sheared_coordinates_injective (i j k l : Nat)
    (h : (i + j, j) = (k + l, l)) : (i, j) = (k, l) := by
  have hj : j = l := congrArg Prod.snd h
  have hs : i + j = k + l := congrArg Prod.fst h
  subst l
  have hi : i = k := Nat.add_right_cancel hs
  subst k
  rfl

end ComparableFiniteWeights96

#print axioms ComparableFiniteWeights96.exact_statistics
#print axioms ComparableFiniteWeights96.exact_negative_numerator
#print axioms ComparableFiniteWeights96.negative_numerator
#print axioms ComparableFiniteWeights96.sheared_coordinates_injective
