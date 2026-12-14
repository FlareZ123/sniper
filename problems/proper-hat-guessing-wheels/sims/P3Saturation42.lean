import Std

namespace P3Saturation42

/-- Arithmetic obstruction at total waste six. x is the smaller
endpoint waste, n the number of columns of weight three in Q,
and m the number of positive-waste columns in P. A positive-waste
row of Q needs three entries in weight-three columns; weight-four
columns can use only clean P columns and cannot contain their own index. -/
theorem noMixedSaturation (x y n m : Nat)
    (total : x + y = 6) (ord : x ≤ y) (positive : 0 < x)
    (threeCount : n = x) (needThree : 3 ≤ n)
    (fourClean : m ≤ 2) (diagonal : 6 - n ≤ m) : False := by
  omega

/-- Aggregate bound from all 36 views and six centre fibres. -/
theorem wasteBound (x y overlap : Nat)
    (capacity : 54 + 3 * (x+y) + overlap ≤ 72) :
    x+y ≤ 6 := by omega

theorem wasteSixNoOverlap (x y overlap : Nat)
    (capacity : 54 + 3 * (x+y) + overlap ≤ 72)
    (eq : x+y = 6) : overlap = 0 := by omega

/-- A tight endpoint column has four uncovered centres. The other
endpoint must provide both effective guesses on every one. -/
theorem tightColumnClean (w : Nat) (capacity : 3*4+w ≤ 12) : w = 0 := by omega

#print axioms noMixedSaturation
#print axioms wasteBound
#print axioms wasteSixNoOverlap
#print axioms tightColumnClean
end P3Saturation42


namespace P3Saturation42

theorem mixedFiveSmallWasteNotOne (x y n deficit overlap : Nat)
    (total : x+y=5) (ord : x≤y) (pos : 0<x)
    (weight : n=1+x) (dEq : deficit+overlap=3)
    (localBound : n*(3-x)≤deficit) : x=2 := by
  have hx : x≤2 := by omega
  by_cases hx1 : x=1
  · subst x
    have hn : n=2 := by omega
    subst n
    simp at localBound
    omega
  · omega

theorem mixedFiveSupportOne (m : Nat) (positive : 0<m)
    (clean : m≤2) (fourColIfTwo : m=2 → 3≤m) : m=1 := by omega

-- The three partners are positions k1,k2,k3; the other observations
-- are a,d,u,v. true denotes output u, false denotes v.
def bit (b : Bool) : Nat := if b then 1 else 0

theorem singletonMajority : ∀ k1 k2 k3 a d u v : Bool,
    u = false → v = true →
    bit k2 + bit k3 + bit a + bit d + bit u + bit v = 3 →
    bit k1 + bit k3 + bit a + bit d + bit u + bit v = 3 →
    bit k1 + bit k2 + bit a + bit d + bit u + bit v = 3 →
    k1=k2 ∧ k2=k3 ∧ a=(!k1) ∧ d=(!k1) := by
  intro k1 k2 k3 a d u v
  cases k1 <;> cases k2 <;> cases k3 <;> cases a <;> cases d <;> cases u <;> cases v <;> decide

-- Explicit near-saturation pair of Boolean matrices, columns encoded as masks.
def pcols : Array Nat := #[62,13,19,50,44,13]
def qcols : Array Nat := #[30,60,11,37,37,30]
def entry (cols : Array Nat) (i j : Fin 6) : Nat := (cols[j.val]! / 2^i.val) % 2
def colWeight (cols : Array Nat) (j : Fin 6) : Nat :=
  (List.finRange 6).foldl (fun s i => s+entry cols i j) 0
def rowWeight (cols : Array Nat) (i : Fin 6) : Nat :=
  (List.finRange 6).foldl (fun s j => s+entry cols i j) 0
def prodEntry (i j : Fin 6) : Nat :=
  (List.finRange 6).foldl (fun s k => s+entry pcols i k * entry qcols k j) 0
theorem nearSaturatedWitness :
  (∀ i : Fin 6, entry pcols i i = 0 ∧ entry qcols i i = 0) ∧
  (∀ i j : Fin 6, prodEntry i j ≤ 2) ∧
  (∀ b : Fin 6, colWeight pcols b ≥ 3 ∧ colWeight pcols b ≤ 5 ∧
    rowWeight qcols b ≥ 3 ∧ rowWeight qcols b ≤ 5) ∧
  (List.finRange 6).foldl (fun s i => s+colWeight pcols i) 0 = 20 ∧
  (List.finRange 6).foldl (fun s i => s+rowWeight qcols i) 0 = 21 := by decide
#print axioms mixedFiveSmallWasteNotOne
#print axioms mixedFiveSupportOne
#print axioms singletonMajority
#print axioms nearSaturatedWitness
end P3Saturation42
