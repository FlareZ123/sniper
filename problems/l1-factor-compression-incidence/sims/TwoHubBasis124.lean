import Lean
open Lean
open Lean.Grind

namespace TwoHubBasis124

def hubCol {n : Nat} (i j : Fin n) : Fin n -> Rat :=
  fun k => if k = i then 1 else if k = j then -1 else 0

def spokeCol {n : Nat} (i j l : Fin n) (a b : Rat) : Fin n -> Rat :=
  fun k => if k = l then 1 else if k = i then -b else if k = j then -a else 0

def hubDual {n : Nat} (i j : Fin n) (a b : Rat) (v : Fin n -> Rat) : Rat :=
  a * v i - b * v j

def spokeDual {n : Nat} (l : Fin n) (v : Fin n -> Rat) : Rat := v l

/-- The two-hub functional evaluates to one on the hub column. -/
theorem hub_dual_hub {n : Nat} (i j : Fin n) (a b : Rat)
    (hij : i ≠ j) (hab : a + b = 1) :
    hubDual i j a b (hubCol i j) = 1 := by
  simp [hubDual, hubCol, hij.symm]
  grind

/-- The hub functional annihilates every spoke. -/
theorem hub_dual_spoke {n : Nat} (i j l : Fin n) (a b : Rat)
    (hij : i ≠ j) (hli : l ≠ i) (hlj : l ≠ j) :
    hubDual i j a b (spokeCol i j l a b) = 0 := by
  simp [hubDual, spokeCol, hij.symm, hli.symm, hlj.symm]
  grind

/-- Each spoke functional annihilates the hub column. -/
theorem spoke_dual_hub {n : Nat} (i j l : Fin n)
    (hli : l ≠ i) (hlj : l ≠ j) :
    spokeDual l (hubCol i j) = 0 := by
  simp [spokeDual, hubCol, hli, hlj]

/-- Spoke functionals form the identity matrix on spoke columns. -/
theorem spoke_dual_spoke {n : Nat} (i j l m : Fin n)
    (hli : l ≠ i) (hlj : l ≠ j) :
    spokeDual l (spokeCol i j m 1 1) = if l = m then 1 else 0 := by
  by_cases h : l = m <;> simp [spokeDual, spokeCol, h, hli, hlj]

/-- Aggregating the terms outside the two hubs, their row relation makes
    the double-hub replacement preserve the original product exactly. -/
theorem double_hub_preserves (xi xj yi yj s other : Rat)
    (hs : s = -(yi + yj)) :
    (xi - xj) * (yi - yj) / 2 + other - (xi + xj) / 2 * s
      = xi * yi + xj * yj + other := by
  rw [hs]
  grind

#print axioms hub_dual_hub
#print axioms hub_dual_spoke
#print axioms spoke_dual_hub
#print axioms spoke_dual_spoke
#print axioms double_hub_preserves

end TwoHubBasis124
