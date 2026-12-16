import Std

/- Scalar checks for the mass-204 triple-rechart argument.
   The field geometry and rational function valuation arguments are analytic. -/

theorem triplePoleInduction :
    ∀ c : Fin 4, ∀ j : Fin 13,
      1 ≤ c.val → 4 ≤ j.val →
      j.val * (j.val - 3) + j.val * (3 - c.val) <
        (17 - c.val) * (j.val - 3) := by decide

theorem triplePoleTerminal : ∀ den : Fin 4, 2 * den.val < 10 := by decide
theorem splitCurveCounts : ∀ d : Fin 4, 2 ≤ d.val →
    d.val * 14 - d.val * (d.val - 1) > (if d.val = 2 then 19 else 35) := by decide

theorem triplePencilPatterns : ∀ u d t : Fin 13,
    u.val + 2 * d.val + 3 * t.val = 12 → 0 < t.val →
    u.val + d.val + t.val ≤ 10 ∧
    (u.val = 0 → u.val + d.val + t.val ≤ 5) ∧
    (u.val + d.val + t.val = 10 → u.val = 9 ∧ d.val = 0 ∧ t.val = 1) ∧
    (u.val + d.val + t.val = 9 → u.val = 7 ∧ d.val = 1 ∧ t.val = 1) := by decide

theorem centreMass12 : ∀ a b c : Fin 4, 8 * (a.val + b.val) + c.val ≠ 12 := by decide
theorem zeroDirectionEveryNormal : ∀ w : Fin 12, 3 + w.val < 18 := by decide
theorem tripleLineCapTransfer (h a b : Nat) (hc : h ≤ 15)
    (hs : a ≤ 12) (hb : b ≤ 3) (he : h = a + b) (hh : b ≠ 3) : h ≤ 14 := by omega
theorem orderedBudget40 (j e n v D : Nat) (hj : j ≤ 10) (he : e ≤ 14)
    (hn : n ≤ 1) (hv : v = 2 * e + 2 * n) (hD : D = j + v) : D ≤ 40 := by omega
theorem orderedBudget38NoTriple (j e v D : Nat) (hj : j ≤ 10) (he : e ≤ 14)
    (hv : v = 2 * e) (hD : D = j + v) : D ≤ 38 := by omega
theorem tripleRechartBudget (D S : Nat) (hD : D ≤ 40) (hS : D = S + 6) : S ≤ 34 := by omega

def chooseLists : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (chooseLists k xs).map (x::·) ++ chooseLists (k+1) xs

theorem chooseLists_complete {xs ys : List Nat} (h : ys.Sublist xs) :
    ys ∈ chooseLists ys.length xs := by
  induction h with
  | slnil => simp [chooseLists]
  | @cons l1 l2 a h ih =>
    cases l1 with
    | nil => simp [chooseLists]
    | cons b bs =>
      simp only [List.length_cons, chooseLists, List.mem_append]
      exact Or.inr ih
  | cons_cons a h ih =>
    simp only [List.length_cons, chooseLists, List.mem_append, List.mem_map]
    exact Or.inl ⟨_, ih, rfl⟩

def baryProduct (X : List Nat) (x : Nat) : Nat :=
  X.foldl (fun p y => if y == x then p else (p * ((x + 17 - y) % 17)) % 17) 1

def parallelWeightCheck (U : List Nat) : Bool :=
  let X := 0 :: 1 :: U
  let p := baryProduct X 1
  let sameSq := U.all (fun x => let q := baryProduct X x; q*q%17 == p*p%17)
  if sameSq then U.all (fun x => baryProduct X x == p) && baryProduct X 0 == (2*p)%17
  else true

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem parallelWeightEnumeration :
    (chooseLists 7 (List.range' 2 15)).all parallelWeightCheck = true := by decide

def graphHeight (hyperbola : Bool) (s : Nat) : Nat :=
  if hyperbola then s^15 % 17 else s^9 % 17

def coveredSlopes (hyperbola : Bool) (h : Nat) : List Nat :=
  ((List.range' 1 16).map (fun s => ((graphHeight hyperbola s + 17 - h) * (s^15%17))%17)).eraseDups

theorem ordinaryCoverBound : ∀ h : Fin 17,
    (coveredSlopes false h.val).length ≤ 12 ∧
    (coveredSlopes true h.val).length ≤ 9 := by decide

#print axioms triplePoleInduction
#print axioms triplePoleTerminal
#print axioms splitCurveCounts
#print axioms triplePencilPatterns
#print axioms centreMass12
#print axioms zeroDirectionEveryNormal
#print axioms tripleLineCapTransfer
#print axioms orderedBudget40
#print axioms orderedBudget38NoTriple
#print axioms tripleRechartBudget
#print axioms chooseLists_complete
#print axioms parallelWeightEnumeration
#print axioms ordinaryCoverBound
