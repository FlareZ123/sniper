import Std
namespace Profile417

def profile : List (Nat × Nat × Nat × Nat) :=
  [(0,2,3,10),(0,3,2,11),(1,2,2,15),(1,3,1,11),(2,0,3,11),
   (2,1,2,16),(2,2,1,16),(2,3,0,10),(3,0,2,10),(3,1,1,10)]

def sizes (r : Nat) : Nat := ((profile.filter fun h => h.2.1 == r).map fun h => h.2.2.2).sum

def caps (r : Nat) : Nat := (profile.filter fun h => h.2.1 == r).length

theorem profile_data : (profile.map fun h => h.2.2.2).sum = 120 ∧
  (profile.map fun h => h.2.1 * h.2.2.2).sum = 6*34 ∧
  (List.range 4).map sizes = [21,26,41,32] ∧
  (List.range 4).map caps = [2,2,3,3] ∧
  (profile.filter fun h => h.2.1 > 3) = [] := by decide +kernel

theorem hole_count (M B covered : Nat) (hM : M = 34) (hB : B = 16) (hc : covered = B) : M-covered = 18 := by omega

-- A row is represented by (lower bound, upper bound, actual count).
def forced (l r : Nat) (t : Nat × Nat × Nat) : Bool := decide (l ≤ t.1 ∧ t.2.1 ≤ r)
def actual (l r : Nat) (t : Nat × Nat × Nat) : Bool := decide (l ≤ t.2.2 ∧ t.2.2 ≤ r)
def valid (t : Nat × Nat × Nat) : Prop := t.1 ≤ t.2.2 ∧ t.2.2 ≤ t.2.1

theorem forced_actual (l r : Nat) (t : Nat × Nat × Nat) (h : valid t) : forced l r t = true → actual l r t = true := by
  simp [forced, actual, valid] at *
  omega

theorem count_forced_le (l r : Nat) (xs : List (Nat × Nat × Nat))
  (h : ∀ t ∈ xs, valid t) : (xs.filter (forced l r)).length ≤ (xs.filter (actual l r)).length := by
  induction xs with
  | nil => simp
  | cons t ts ih =>
    have ht : valid t := h t (by simp)
    have hts : ∀ u ∈ ts, valid u := fun u hu => h u (by simp [hu])
    have hi := ih hts
    have hfa := forced_actual l r t ht
    cases hf : forced l r t <;> cases ha : actual l r t <;> simp [hf,ha] at * <;> omega

-- If the forced rows already exhaust the capacity, all rows not forced
-- into the interval must be outside it. Here the remaining list excludes t.
theorem saturated_row (l r C : Nat) (t : Nat × Nat × Nat) (xs : List (Nat × Nat × Nat))
  (h : ∀ u ∈ xs, valid u) (hf : forced l r t = false)
  (hs : ((t::xs).filter (forced l r)).length = C)
  (hc : ((t::xs).filter (actual l r)).length ≤ C) : actual l r t = false := by
  have hh := count_forced_le l r xs h
  cases ha : actual l r t <;> simp [hf,ha] at * <;> omega

-- Each block contributes either 0 or 1 to a row. At an extremal
-- count bound, each ambiguous block is forced to the extremal choice.
theorem force_zero (base other x R : Nat) (h : base ≤ other)
  (hr : base = R) (hx : other+x ≤ R) : x = 0 := by omega

theorem force_one (base other x L : Nat) (h : other ≤ base)
  (hl : base+1 = L) (hx : L ≤ other+x) (hu : x ≤ 1) : x = 1 := by omega

#print axioms profile_data
#print axioms hole_count
#print axioms forced_actual
#print axioms count_forced_le
#print axioms saturated_row
#print axioms force_zero
#print axioms force_one
end Profile417
