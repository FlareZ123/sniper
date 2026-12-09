import Std

namespace OuterplanarDetector34

def sign (b : Bool) : Int := if b then 1 else -1
def defect (a b : Bool) : Nat := if a = b then 1 else 0
def charge (a b : Bool) : Int := if a = b then sign a else 0

def wordCharge : List Bool → Int
  | [] => 0
  | x :: xs => sign x + wordCharge xs

def pathEnd (a : Bool) : List Bool → Bool
  | [] => a
  | b :: bs => pathEnd b bs

def pathDefects (a : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => defect a b + pathDefects b bs

def pathCharge (a : Bool) : List Bool → Int
  | [] => 0
  | b :: bs => charge a b + pathCharge b bs

theorem sign_bounds (a : Bool) : -1 ≤ sign a ∧ sign a ≤ 1 := by
  cases a <;> decide

theorem charge_identity (a b : Bool) : 2 * charge a b = sign a + sign b := by
  cases a <;> cases b <;> decide

theorem charge_bounds (a b : Bool) :
    -(Int.ofNat (defect a b)) ≤ charge a b ∧ charge a b ≤ Int.ofNat (defect a b) := by
  cases a <;> cases b <;> decide

theorem path_charge_bounds (a : Bool) (xs : List Bool) :
    -(Int.ofNat (pathDefects a xs)) ≤ pathCharge a xs ∧
      pathCharge a xs ≤ Int.ofNat (pathDefects a xs) := by
  induction xs generalizing a with
  | nil => simp [pathDefects, pathCharge]
  | cons b bs ih =>
    obtain ⟨hl, hu⟩ := ih b
    obtain ⟨hcl, hcu⟩ := charge_bounds a b
    simp only [pathDefects, pathCharge, Int.ofNat_eq_natCast, Int.natCast_add] at *
    omega

theorem path_charge_identity (a : Bool) (xs : List Bool) :
    2 * (sign a + wordCharge xs) =
      sign a + sign (pathEnd a xs) + 2 * pathCharge a xs := by
  induction xs generalizing a with
  | nil => simp [wordCharge, pathEnd, pathCharge]; omega
  | cons b bs ih =>
    have hb := ih b
    have hc := charge_identity a b
    simp only [wordCharge, pathEnd, pathCharge]
    omega

/-- An interval has imbalance at most its number of same-sign adjacencies plus one. -/
theorem interval_defect_bound (a : Bool) (xs : List Bool) :
    -(Int.ofNat (pathDefects a xs) + 1) ≤ sign a + wordCharge xs ∧
    sign a + wordCharge xs ≤ Int.ofNat (pathDefects a xs) + 1 := by
  have h := path_charge_identity a xs
  obtain ⟨hl, hu⟩ := path_charge_bounds a xs
  obtain ⟨hal, hau⟩ := sign_bounds a
  obtain ⟨hbl, hbu⟩ := sign_bounds (pathEnd a xs)
  omega

/-- A cyclic word's imbalance is bounded by the total number of defects. -/
theorem cyclic_defect_bound (a : Bool) (xs : List Bool) :
    -(Int.ofNat (pathDefects a xs + defect (pathEnd a xs) a)) ≤ sign a + wordCharge xs ∧
    sign a + wordCharge xs ≤ Int.ofNat (pathDefects a xs + defect (pathEnd a xs) a) := by
  have h := path_charge_identity a xs
  have hc := charge_identity (pathEnd a xs) a
  obtain ⟨hl, hu⟩ := path_charge_bounds a xs
  obtain ⟨hcl, hcu⟩ := charge_bounds (pathEnd a xs) a
  simp only [Int.ofNat_eq_natCast, Int.natCast_add] at *
  omega

theorem path_end_append_singleton (a b : Bool) (xs : List Bool) :
    pathEnd a (xs ++ [b]) = b := by
  induction xs generalizing a with
  | nil => rfl
  | cons x xs ih => exact ih x

theorem word_charge_append_singleton (b : Bool) (xs : List Bool) :
    wordCharge (xs ++ [b]) = wordCharge xs + sign b := by
  induction xs with
  | nil => simp [wordCharge]
  | cons x xs ih => simp only [List.cons_append, wordCharge, ih]; omega

/-- Removing a zero-charge interval cannot create additional cyclic defects. -/
theorem balanced_interval_removal (a b : Bool) (xs : List Bool)
    (hz : wordCharge xs = 0) : defect a b ≤ pathDefects a (xs ++ [b]) := by
  have h := path_charge_identity a (xs ++ [b])
  rw [path_end_append_singleton, word_charge_append_singleton, hz] at h
  obtain ⟨hl, hu⟩ := path_charge_bounds a (xs ++ [b])
  cases a <;> cases b <;> simp [sign, defect] at * <;> omega

/-- Two nonzero divisible interval blocks consume at least j defects. -/
theorem two_intervals (j a b s : Nat) (hj : 2 ≤ j) (ha : j ≤ a+1)
    (hb : j ≤ b+1) (hs : a+b ≤ s) : j ≤ s := by omega

/-- Block orders sum to n-1; each cyclic block costs at least three. -/
theorem general_order (n c j b : Nat) (hc : j+1 ≤ c)
    (hn : 3*c+b+1 ≤ n) : 3*j+4 ≤ n := by omega

/-- At cap three cyclic blocks are disjoint, and the defect bound also
    forces at least j vertices outside cyclic blocks. -/
theorem subcubic_order (n c j t : Nat) (hc : j+1 ≤ c) (ht : j ≤ t)
    (hn : 4*c+t ≤ n) : 5*j+4 ≤ n := by omega

/-- Coefficient lists in increasing degree. Arithmetic factor checks for
    9 times the two tail sums (denominator-free). -/
def conv : List Int → List Int → List Int
  | [], _ => []
  | a :: as, bs =>
      let c := bs.map (a * ·)
      let d := 0 :: conv as bs
      let n := max c.length d.length
      (List.range n).map (fun i => (c[i]?.getD 0) + (d[i]?.getD 0))

theorem tail_four_factor : conv [-3, 1] [-3, 2] = [9, -9, 2] := by decide

theorem tail_three_factor : conv (conv [-3,1] [-1,1]) [-3,2] = [-9,18,-11,2] := by decide

#print axioms path_charge_identity
#print axioms interval_defect_bound
#print axioms cyclic_defect_bound
#print axioms balanced_interval_removal
#print axioms two_intervals
#print axioms general_order
#print axioms subcubic_order
#print axioms tail_four_factor
#print axioms tail_three_factor

end OuterplanarDetector34
