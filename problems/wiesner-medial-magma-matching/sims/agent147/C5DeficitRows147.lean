import Std

/-- Sum of row incident deficits. -/
def deltaSum : List (Nat × Bool) → Nat
  | [] => 0
  | p :: ps => p.1 + deltaSum ps

/-- Number of entries carrying positive pair-deficit. -/
def posDeltaCount : List (Nat × Bool) → Nat
  | [] => 0
  | p :: ps => (if 0 < p.1 then 1 else 0) + posDeltaCount ps

/-- Number of nondefault rows whose incident pair-deficit is zero. -/
def tightNondefaultCount : List (Nat × Bool) → Nat
  | [] => 0
  | p :: ps => (if p.1 = 0 ∧ p.2 then 1 else 0) + tightNondefaultCount ps

/-- Number of nondefault rows. -/
def nondefaultCount : List (Nat × Bool) → Nat
  | [] => 0
  | p :: ps => (if p.2 then 1 else 0) + nondefaultCount ps

/-- A positive row deficit costs at least one unit of the total row-deficit sum. -/
theorem posDeltaCount_le_sum (xs : List (Nat × Bool)) :
    posDeltaCount xs ≤ deltaSum xs := by
  induction xs with
  | nil => simp [posDeltaCount, deltaSum]
  | cons p ps ih =>
      rcases p with ⟨d, b⟩
      cases d with
      | zero => simpa [posDeltaCount, deltaSum] using ih
      | succ n =>
          have h := ih
          simp [posDeltaCount, deltaSum]
          omega

/-- Every nondefault row is either a positive-deficit row or a zero-deficit
    nondefault row. -/
theorem nondefault_le_pos_plus_tight (xs : List (Nat × Bool)) :
    nondefaultCount xs ≤ posDeltaCount xs + tightNondefaultCount xs := by
  induction xs with
  | nil => simp [nondefaultCount, posDeltaCount, tightNondefaultCount]
  | cons p ps ih =>
      by_cases hp : 0 < p.1
      · by_cases hb : p.2
        · simp [nondefaultCount, posDeltaCount, tightNondefaultCount, hp, hb]
          omega
        · simp [nondefaultCount, posDeltaCount, tightNondefaultCount, hp, hb]
          omega
      · have hz : p.1 = 0 := by omega
        by_cases hb : p.2
        · simp [nondefaultCount, posDeltaCount, tightNondefaultCount, hz, hb]
          omega
        · simp [nondefaultCount, posDeltaCount, tightNondefaultCount, hz, hb]
          omega

/-- If at least eight rows are nondefault and the sum of their incident
    pair-deficits is 2D, at least 8-2D nondefault rows have zero deficit. -/
theorem c5_tight_nondefault_rows (xs : List (Nat × Bool)) (D : Nat)
    (_hrows : xs.length = 11)
    (hnd : 8 ≤ nondefaultCount xs)
    (hdef : deltaSum xs = 2 * D) :
    8 - 2 * D ≤ tightNondefaultCount xs := by
  have hp := posDeltaCount_le_sum xs
  have hn := nondefault_le_pos_plus_tight xs
  omega

/-- For a nonstar restoration, the strengthened star inequality and the
    four-way budget force D <= e_w. -/
theorem c5_nonstar_deficit_cap (e_w P X D : Nat)
    (he : e_w ≤ 2)
    (hcost : P + X ≥ 7 - e_w)
    (hbudget : P + 5 + X + D = 12) :
    D ≤ e_w := by omega

/-- If the unique restoration is at a nonstar colour with e_w <= 2,
    at least four of the eight nondefault rows have zero incident deficit. -/
theorem c5_nonstar_four_tight_rows (xs : List (Nat × Bool)) (e_w P X D : Nat)
    (_hrows : xs.length = 11)
    (hnd : 8 ≤ nondefaultCount xs)
    (hdef : deltaSum xs = 2 * D)
    (he : e_w ≤ 2)
    (hcost : P + X ≥ 7 - e_w)
    (hbudget : P + 5 + X + D = 12) :
    4 ≤ tightNondefaultCount xs := by
  have hD := c5_nonstar_deficit_cap e_w P X D he hcost hbudget
  have ht := c5_tight_nondefault_rows xs D _hrows hnd hdef
  omega

/-- If the nonstar restored colour has e_w=1, at least six nondefault rows
    have zero incident deficit. -/
theorem c5_nonstar_six_tight_rows (xs : List (Nat × Bool)) (P X D : Nat)
    (_hrows : xs.length = 11)
    (hnd : 8 ≤ nondefaultCount xs)
    (hdef : deltaSum xs = 2 * D)
    (hcost : P + X ≥ 6)
    (hbudget : P + 5 + X + D = 12) :
    6 ≤ tightNondefaultCount xs := by
  have hD : D ≤ 1 := by omega
  have ht := c5_tight_nondefault_rows xs D _hrows hnd hdef
  omega

/-- If the unique restoration is at the star colour, D <= 3 and at least two
    nondefault rows have zero incident deficit. -/
theorem c5_star_two_tight_rows (xs : List (Nat × Bool)) (P X D : Nat)
    (_hrows : xs.length = 11)
    (hnd : 8 ≤ nondefaultCount xs)
    (hdef : deltaSum xs = 2 * D)
    (hcost : P + X ≥ 4)
    (hbudget : P + 5 + X + D = 12) :
    2 ≤ tightNondefaultCount xs := by
  have hD : D ≤ 3 := by omega
  have ht := c5_tight_nondefault_rows xs D _hrows hnd hdef
  omega

#print axioms c5_tight_nondefault_rows
#print axioms c5_nonstar_four_tight_rows
#print axioms c5_nonstar_six_tight_rows
#print axioms c5_star_two_tight_rows
