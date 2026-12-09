import Std

/- Arithmetic/finite-field core for the F13 weighted empty-plane theorem.
   No axioms beyond Lean's standard foundations; no native_decide. -/

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

-- At a point covered by a collection of at most six distinct lines,
-- a weight <= 3 costs at most its collision budget beyond the pair bound.
theorem weightedOverlap : ∀ (a : Fin 7) (b : Fin 4),
    (a.val - 1) * b.val ≤ choose2 a.val + choose2 b.val := by decide

theorem threeB : 3 * 7 - choose2 3 - 3 > 13 := by decide
theorem threeHeavy : 3 * 13 - choose2 3 - 3 > 26 := by decide
theorem sixCenters : 2 * 7 + 4 * 8 - choose2 6 - 3 > 26 := by decide
theorem dirtyLine : 3 < 6 := by decide
theorem highDegreePairs : 9 * 14 > choose2 13 + 13 * 3 := by decide
theorem activeDirections (a b j : Nat) (hb : b ≤ 2)
    (h : 6 * a + 21 * b = 78 + 13 * j) : a + b ≥ 8 := by omega
theorem t2 : 2 * 6 > 8 := by decide
theorem t3 : 3 * 3 > 8 := by decide
theorem t4 : 4 * 3 > 8 := by decide
theorem quadraticRange : 2 * (6 * 5 / 2) + 1 * 6 > 2 * 13 := by decide
theorem planarRich (r : Nat) (hr : r ≤ 2) : 8 - r > 3 := by omega
theorem totalDefectBound (e J : Nat) (hJ : J ≤ 6)
    (h : 112 + 13 * e ≤ 13 * (56 + J) - 65 * e) : e ≤ 8 := by omega

-- Exact least-residue sums of D+7 s^6 in F_13, where the sign is irrelevant
-- because multiplication of s by a nonsquare interchanges the nonzero cosets.
def pow6 (x : Nat) : Nat := x^6 % 13

def residueMass (d : Fin 13) : Nat :=
    (List.range 13).foldl (fun acc x => acc + (d.val + 7 * pow6 x) % 13) 0

theorem exceptionalRange : ∀ d : Fin 13,
    residueMass d ≤ 26 →
    (residueMass d = 13 ∧ d.val = 7) ∨ (residueMass d = 26 ∧ d.val = 8) := by decide

-- Selected-point projection: a direction with <=3 unordered collisions
-- survives the forbidden-direction estimate in four dimensions.
theorem projectionF13 :
    (13^3 + 13^2 + 13 + 1 - (103 + 103 * 102 / 12)) * 4 > choose2 104 := by decide

theorem projectionF13Higher :
    (13^4 + 13^3 + 13^2 + 13 + 1 - (103 + 103 * 102 / 12)) > choose2 104 := by decide

theorem projectionF11 :
    (11^3 + 11^2 + 11 + 1 - (76 + 76 * 75 / 10)) * 4 > choose2 77 := by decide

#print axioms weightedOverlap
#print axioms threeB
#print axioms threeHeavy
#print axioms sixCenters
#print axioms dirtyLine
#print axioms highDegreePairs
#print axioms activeDirections
#print axioms t2
#print axioms t3
#print axioms t4
#print axioms quadraticRange
#print axioms planarRich
#print axioms totalDefectBound
#print axioms exceptionalRange
#print axioms projectionF13
#print axioms projectionF13Higher
#print axioms projectionF11
