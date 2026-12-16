import Std

namespace AdjacentOrbit58

/-- First-zero distance from carry h, with true/false steps +1 and -1 and
    an implicit infinite negative tail. -/
def firstZero : List Bool → Nat → Nat
  | _, 0 => 0
  | [], h+1 => h+1
  | b::bs, h+1 => 1 + firstZero bs (if b then h+2 else h)

/-- Two legal higher tails differ only by disjoint adjacent 0/2 swaps. -/
inductive TailRel : List Bool → List Bool → Prop where
  | nil : TailRel [] []
  | same (b : Bool) {xs ys} : TailRel xs ys → TailRel (b::xs) (b::ys)
  | downUp {xs ys} : TailRel xs ys → TailRel (false::true::xs) (true::false::ys)
  | upDown {xs ys} : TailRel xs ys → TailRel (true::false::xs) (false::true::ys)

theorem tailSymm {xs ys : List Bool} (hr : TailRel xs ys) : TailRel ys xs := by
  induction hr with
  | nil => exact .nil
  | same b h ih => exact .same b ih
  | downUp h ih => exact .upDown ih
  | upDown h ih => exact .downUp ih

theorem firstZero_pos (xs : List Bool) (h : Nat) (hh : 0 < h) : 0 < firstZero xs h := by
  cases h with
  | zero => omega
  | succ h => cases xs <;> simp [firstZero] <;> omega

/-- Strict carry order survives disjoint adjacent swaps in the higher tail. -/
theorem firstZero_strict {xs ys : List Bool} (hr : TailRel xs ys)
    (h k : Nat) (hk : h < k) : firstZero xs h < firstZero ys k := by
  induction hr generalizing h k with
  | nil => cases h <;> cases k <;> simp [firstZero] at * <;> omega
  | same b hr ih =>
    cases h with
    | zero => simp [firstZero]; exact firstZero_pos _ _ (by omega)
    | succ h =>
      cases k with
      | zero => omega
      | succ k =>
        cases b <;> simp [firstZero] <;> apply ih <;> omega
  | @downUp xs ys hr ih =>
    cases h with
    | zero => simp [firstZero]; exact firstZero_pos _ _ (by omega)
    | succ h =>
      cases k with
      | zero => omega
      | succ k =>
        cases h with
        | zero => simp [firstZero]; omega
        | succ h =>
          simp [firstZero]
          have := ih (h+2) (k+1) (by omega)
          omega
  | @upDown xs ys hr ih =>
    cases h with
    | zero => simp [firstZero]; exact firstZero_pos _ _ (by omega)
    | succ h =>
      cases k with
      | zero => omega
      | succ k =>
        cases k with
        | zero => omega
        | succ k =>
          simp [firstZero]
          have := ih (h+1) (k+2) (by omega)
          omega

/-- Every legal displacement has the parity of the carry at its label. -/
theorem firstZero_parity (xs : List Bool) (h : Nat) : firstZero xs h % 2 = h % 2 := by
  induction xs generalizing h with
  | nil => cases h <;> simp [firstZero]
  | cons b bs ih =>
    cases h with
    | zero => simp [firstZero]
    | succ h =>
      cases b
      · simp [firstZero]
        have := ih h
        omega
      · simp [firstZero]
        have := ih (h+2)
        omega

/-- A displacement at a label one position lower than another is offset by one.
    Equality of these distances forces the latter carry to be strictly larger,
    even when the higher tails differ by adjacent exchanges. -/
theorem offset_eq_gt {xs ys : List Bool} (hr : TailRel xs ys) (h k : Nat)
    (heq : 1 + firstZero xs h = firstZero ys k) : h < k := by
  by_cases hn : h < k
  · exact hn
  · have hle : k ≤ h := by omega
    rcases Nat.lt_or_eq_of_le hle with hlt | he
    · have := firstZero_strict (tailSymm hr) k h hlt
      omega
    · subst k
      have hp := firstZero_parity xs h
      have hq := firstZero_parity ys h
      omega

/-- The nonaligned nested/nested gap-one block is impossible: both
    first deletions cross the cutoff, so the first strict carry ordering
    survives to the second common recorded time and contradicts its reversal. -/
theorem nested_bad_impossible {xs ys xs' ys' : List Bool}
    (hr : TailRel xs ys) (hr' : TailRel xs' ys') (h k : Nat)
    (hh : 0 < h) (hk : 0 < k)
    (hx : 1 + firstZero xs h = firstZero ys k)
    (hy : firstZero xs' (h-1) = 1 + firstZero ys' (k-1)) : False := by
  have hlt := offset_eq_gt hr h k hx
  have hgt := offset_eq_gt (tailSymm hr') (k-1) (h-1) hy.symm
  omega

/-- Rank-level ordered-span test for two equal-length increasing lists. -/
def spans : List Nat → List Nat → Bool
  | [], [] => true
  | [_], [_] => true
  | a::a'::as, b::b'::bs => (max a b < min a' b') && spans (a'::as) (b'::bs)
  | _, _ => false

/-- The rank survivors after removing the four events of an exchanged pair.
    The small windows use local (zero-based) offsets. -/
def survivors (n : Nat) (removed : List Nat) : List Nat :=
  (List.range n).filter (fun i => !removed.contains i)

/-- Gap two: all possible disjoint and nested shapes delete four out of the
    five-rank local window. -/
def gapTwo (v : Fin 3) : List Nat :=
  if v.val = 0 then [0,1,2,3] else if v.val = 1 then [0,1,3,4] else [1,2,3,4]

theorem gapTwo_alignment : ∀ p q : Fin 3,
    spans (survivors 5 (gapTwo p)) (survivors 5 (gapTwo q)) = true := by decide

/-- Gap one: disjoint pairs occupy [1,4], while the two nested placements
    occupy [2,5] and [0,3] respectively. -/
def gapOneP (v : Fin 2) : List Nat := if v.val = 0 then [1,2,3,4] else [2,3,4,5]
def gapOneQ (v : Fin 2) : List Nat := if v.val = 0 then [1,2,3,4] else [0,1,2,3]

theorem gapOne_alignment : ∀ p q : Fin 2, p.val = 0 ∨ q.val = 0 →
    spans (survivors 6 (gapOneP p)) (survivors 6 (gapOneQ q)) = true := by decide

theorem gapOne_exception :
    spans (survivors 6 (gapOneP 1)) (survivors 6 (gapOneQ 1)) = false := by decide

/-- One-event alignment for an isolated record's three-rank window. -/
def singleRemoval (v : Fin 2) : List Nat := if v.val = 0 then [0,1] else [1,2]
theorem separated_alignment : ∀ p q : Fin 2,
    spans (survivors 3 (singleRemoval p)) (survivors 3 (singleRemoval q)) = true := by decide

/-- Rank balance before the first swapped record: Q has one extra lower
    event and no later lower events, so P has exactly one extra pair event. -/
theorem rank_balance (pl ql pp qp : Nat) (hl : ql = pl + 1)
    (ht : pl + pp = ql + qp) : pp = qp + 1 := by omega

/-- If the initially equal carry is decremented for every pair opening,
    rank balance yields the one-unit carry deficit used at the first record. -/
theorem carry_balance (z pp qp : Nat) (h1 : pp = qp + 1) (h2 : pp ≤ z) :
    z - qp = (z - pp) + 1 := by omega

#print axioms tailSymm
#print axioms firstZero_pos
#print axioms firstZero_strict
#print axioms firstZero_parity
#print axioms offset_eq_gt
#print axioms nested_bad_impossible
#print axioms gapTwo_alignment
#print axioms gapOne_alignment
#print axioms gapOne_exception
#print axioms separated_alignment
#print axioms rank_balance
#print axioms carry_balance

end AdjacentOrbit58
