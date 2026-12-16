import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def gaps (a b c d : Fin 4) : List Nat :=
  [a.val+1,b.val+1,c.val+1,d.val+1]

def points (a b c d : Fin 4) : List Nat :=
  let x := a.val+1; let y := b.val+1; let z := c.val+1; let t := d.val+1
  [0,x,x+y,x+y+z,x+y+z+t]

def diffCount (v : List Nat) (k : Nat) : Nat :=
  (v.filter (fun x => v.contains (x+k))).length

def hits (v : List Nat) (k : Nat) : Nat :=
  (v.filter (fun x => v.contains (x+k) || (x+k >= 4 && v.contains (x+k-4)))).length

def repeatedFour (v : List Nat) : Bool :=
  [1,2,3,4].all (fun k => diffCount v k >= 2)

def fivePatterns : List (List Nat) :=
  [[1,1,2,1], [1,2,1,1], [2,1,1,2], [2,1,1,3], [3,1,1,2]]

theorem repeated_four_classification : ∀ a b c d : Fin 4,
    repeatedFour (points a b c d) = true ↔ fivePatterns.contains (gaps a b c d) = true := by decide

theorem repeated_four_extremes : ∀ a b c d : Fin 4,
    repeatedFour (points a b c d) = true → diffCount (points a b c d) 4 = 2 := by decide

theorem repeated_four_middle_obstruction : ∀ a b c d : Fin 4,
    repeatedFour (points a b c d) = true →
    [1,2,3].any (fun k => hits (points a b c d) k <= 3) = true := by decide

-- A positive cyclic translate of an interval of length five in the
-- eight consecutive residues 1,...,8 is confined to 1,...,4.
theorem interval_start (q r : Nat) (hq : 9 ≤ q) (hr : 1 ≤ r ∧ r ≤ 8)
    (h : ∀ k : Nat, k ≤ 4 → 1 ≤ (r+k)%q ∧ (r+k)%q ≤ 8) : r ≤ 4 := by
  by_cases hn : r ≤ 4
  · exact hn
  exfalso
  have hk : 9-r ≤ 4 := by omega
  have hh := h (9-r) hk
  have he : r+(9-r)=9 := by omega
  rw [he] at hh
  by_cases hq9 : q=9
  · subst q; simp at hh
  · have hlt : 9<q := by omega
    rw [Nat.mod_eq_of_lt hlt] at hh
    omega

-- Each 4-represented sum using four possible consecutive starting
-- residues must be one of the two central residues.
theorem four_start_centers (j : Nat) (h1 : 1 ≤ j ∧ j ≤ 5)
    (h4 : 4 ≤ j ∧ j ≤ 8) : j = 4 ∨ j = 5 := by omega

def activeEight : List Nat := [1,2,3,4,5,6,7,8]
def allowed (q : Nat) (v : List Nat) : List Nat :=
  activeEight.filter (fun r => v.all (fun k => activeEight.contains ((r+k)%q)))
def fourPopular (q : Nat) (v : List Nat) : List Nat :=
  activeEight.filter (fun s =>
    ((allowed q v).filter (fun r => v.any (fun k => (r+k)%q == s))).length >= 4)

theorem missing_point_cyclic : ∀ q : Fin 5,
    fourPopular (q.val+9) [0,1,3,4,5] = [] ∧
    fourPopular (q.val+9) [0,2,3,4,5] = [] := by decide

#print axioms missing_point_cyclic
#print axioms repeated_four_classification
#print axioms repeated_four_extremes
#print axioms repeated_four_middle_obstruction
#print axioms interval_start
#print axioms four_start_centers
