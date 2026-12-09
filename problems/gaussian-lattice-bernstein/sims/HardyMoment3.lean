import Std

namespace HardyMoment3

def diff : Nat → (Rat → Rat) → Rat → Rat
  | 0, f, x => f x
  | k+1, f, x => diff k f (x+1) - diff k f x

def mult : Nat → Rat
  | 0 => 0
  | k+1 => mult k + 1

theorem diff_const_succ (k : Nat) (a x : Rat) :
    diff (k+1) (fun _ => a) x = 0 := by
  induction k generalizing x with
  | zero => simp [diff, Rat.sub_self]
  | succ k ih =>
    change diff (k+1) (fun _ => a) (x+1) - diff (k+1) (fun _ => a) x = 0
    rw [ih (x+1), ih x, Rat.sub_self]

theorem diff_mul_x (k : Nat) (f : Rat → Rat) (x : Rat) :
    diff (k+1) (fun z => z * f z) x =
      x * diff (k+1) f x + mult (k+1) * diff k f (x+1) := by
  induction k generalizing x with
  | zero =>
    simp [diff, mult, Rat.zero_add, Rat.one_mul]
    grind
  | succ k ih =>
    change diff (k+1) (fun z => z * f z) (x+1) -
      diff (k+1) (fun z => z * f z) x =
      x * (diff (k+1) f (x+1) - diff (k+1) f x) +
      (mult (k+1) + 1) * diff (k+1) f (x+1)
    rw [ih (x+1), ih x]
    have h : diff (k+1) f (x+1) = diff k f (x+1+1) - diff k f (x+1) := rfl
    rw [h]
    grind

theorem diff_pow_zero (j k : Nat) (x : Rat) (h : j < k) :
    diff k (fun z => z ^ j) x = 0 := by
  induction j generalizing k x with
  | zero =>
    cases k with
    | zero => omega
    | succ k =>
      have e : (fun z : Rat => z ^ 0) = fun _ => 1 := by funext z; exact Rat.pow_zero z
      rw [e, diff_const_succ]
  | succ j ih =>
    cases k with
    | zero => omega
    | succ k =>
      have e : (fun z : Rat => z ^ (j+1)) = fun z => z * z ^ j := by
        funext z
        rw [Rat.pow_succ, Rat.mul_comm]
      rw [e, diff_mul_x, ih (k+1) x (by omega), ih k (x+1) (by omega)]
      simp [Rat.mul_zero, Rat.add_zero]

def factorialR : Nat → Rat
  | 0 => 1
  | k+1 => mult (k+1) * factorialR k

theorem diff_pow_top (k : Nat) (x : Rat) :
    diff k (fun z => z ^ k) x = factorialR k := by
  induction k generalizing x with
  | zero => simp [diff, factorialR, Rat.pow_zero]
  | succ k ih =>
    have e : (fun z : Rat => z ^ (k+1)) = fun z => z * z ^ k := by
      funext z
      rw [Rat.pow_succ, Rat.mul_comm]
    rw [e, diff_mul_x, diff_pow_zero k (k+1) x (by omega), ih (x+1)]
    simp [factorialR, Rat.mul_zero, Rat.zero_add]

abbrev Atoms := List (Rat × Rat)

def weighted (xs : Atoms) (f : Rat → Rat) : Rat :=
  (xs.map fun z => z.1 * f z.2).sum

def shift (xs : Atoms) : Atoms := xs.map fun z => (z.1,z.2+1)
def negCoeffs (xs : Atoms) : Atoms := xs.map fun z => (-z.1,z.2)

def diffAtoms : Nat → Atoms
  | 0 => [(1,0)]
  | k+1 => shift (diffAtoms k) ++ negCoeffs (diffAtoms k)

theorem weighted_append (xs ys : Atoms) (f : Rat → Rat) :
    weighted (xs ++ ys) f = weighted xs f + weighted ys f := by
  simp [weighted, List.map_append, List.sum_append]

theorem weighted_shift (xs : Atoms) (f : Rat → Rat) :
    weighted (shift xs) f = weighted xs (fun z => f (z+1)) := by
  simp [weighted, shift, List.map_map, Function.comp_def]

theorem weighted_negCoeffs (xs : Atoms) (f : Rat → Rat) :
    weighted (negCoeffs xs) f = -weighted xs f := by
  induction xs with
  | nil => simp [weighted, negCoeffs, Rat.neg_zero]
  | cons a xs ih =>
    simp only [weighted, negCoeffs, List.map_cons, List.sum_cons] at *
    rw [ih, Rat.neg_mul]
    grind

theorem diffAtoms_correct (k : Nat) (f : Rat → Rat) (x : Rat) :
    weighted (diffAtoms k) (fun z => f (x+z)) = diff k f x := by
  induction k generalizing x with
  | zero => simp [weighted, diffAtoms, diff, Rat.one_mul, Rat.add_zero]
  | succ k ih =>
    simp only [diffAtoms, weighted_append, weighted_shift, weighted_negCoeffs]
    have e : (fun z : Rat => f (x+(z+1))) = fun z => f (x+1+z) := by
      funext z
      congr 1
      grind
    rw [e, ih (x+1), ih x]
    simp [diff, Rat.sub_eq_add_neg]

def moment (xs : Atoms) (j : Nat) : Rat := weighted xs (fun z => z ^ j)

theorem diffAtoms_moment_zero (k j : Nat) (h : j < k) :
    moment (diffAtoms k) j = 0 := by
  have t := diffAtoms_correct k (fun z => z ^ j) 0
  simp only [Rat.zero_add] at t
  rw [moment, t, diff_pow_zero j k 0 h]

theorem diffAtoms_moment_top (k : Nat) :
    moment (diffAtoms k) k = factorialR k := by
  have t := diffAtoms_correct k (fun z => z ^ k) 0
  simp only [Rat.zero_add] at t
  rw [moment, t, diff_pow_top]

#print axioms diff_mul_x
#print axioms diff_pow_zero
#print axioms diff_pow_top
#print axioms diffAtoms_correct
#print axioms diffAtoms_moment_zero
#print axioms diffAtoms_moment_top


-- The far-node correction works for any low-moment cluster.
def adjust (L : Rat) (xs : Atoms) : Atoms :=
  xs.map fun z => (L*z.1/(L-z.2),z.2)

theorem adjust_step (L : Rat) (xs : Atoms) (j : Nat)
    (h : ∀ z ∈ xs, z.2 ≠ L) :
    L * moment (adjust L xs) j - moment (adjust L xs) (j+1) = L * moment xs j := by
  induction xs with
  | nil => simp [moment, weighted, adjust, Rat.mul_zero, Rat.sub_self]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hrest : ∀ z ∈ xs, z.2 ≠ L := fun z hz => h z (by simp [hz])
    have hneq : L-a.2 ≠ 0 := by
      intro hz
      apply ha
      grind
    have hx : (L*a.1/(L-a.2)) * (L-a.2) = L*a.1 := Rat.div_mul_cancel hneq
    have ht := ih hrest
    change L * ((L*a.1/(L-a.2))*a.2^j + moment (adjust L xs) j) -
      ((L*a.1/(L-a.2))*a.2^(j+1) + moment (adjust L xs) (j+1)) =
      L*(a.1*a.2^j + moment xs j)
    rw [Rat.pow_succ]
    grind

theorem adjusted_geometric (L : Rat) (xs : Atoms) (K j : Nat)
    (hsep : ∀ z ∈ xs, z.2 ≠ L) (hlo : ∀ i < K, moment xs i = 0)
    (hj : j ≤ K) :
    moment (adjust L xs) j = moment (adjust L xs) 0 * L^j := by
  induction j with
  | zero => simp [Rat.pow_zero, Rat.mul_one]
  | succ j ih =>
    have hs := adjust_step L xs j hsep
    rw [hlo j (by omega), Rat.mul_zero, ih (by omega)] at hs
    rw [Rat.pow_succ]
    grind

def corrected (L : Rat) (xs : Atoms) : Atoms :=
  adjust L xs ++ [(-moment (adjust L xs) 0,L)]

theorem corrected_zero (L : Rat) (xs : Atoms) (K j : Nat)
    (hsep : ∀ z ∈ xs, z.2 ≠ L) (hlo : ∀ i < K, moment xs i = 0)
    (hj : j ≤ K) : moment (corrected L xs) j = 0 := by
  have h := adjusted_geometric L xs K j hsep hlo hj
  change weighted (adjust L xs ++ [(-moment (adjust L xs) 0,L)]) (fun z => z^j) = 0
  rw [weighted_append]
  change moment (adjust L xs) j + (-moment (adjust L xs) 0 * L^j + 0) = 0
  rw [h]
  grind

theorem diffAtoms_bounds (k : Nat) (z : Rat × Rat) (hz : z ∈ diffAtoms k) :
    0 ≤ z.2 ∧ z.2 ≤ mult k := by
  induction k generalizing z with
  | zero =>
    simp [diffAtoms] at hz
    subst z
    simp [mult]
  | succ k ih =>
    simp only [diffAtoms, List.mem_append, shift, negCoeffs, List.mem_map] at hz
    cases hz with
    | inl h =>
      obtain ⟨a,ha,e⟩ := h
      subst z
      have hb := ih a ha
      simp only [mult]
      grind
    | inr h =>
      obtain ⟨a,ha,e⟩ := h
      subst z
      have hb := ih a ha
      simp only [mult]
      grind

theorem exact_far_moment (K j : Nat) (L : Rat) (hL : mult K < L) (hj : j ≤ K) :
    moment (corrected L (diffAtoms K)) j = 0 := by
  apply corrected_zero L (diffAtoms K) K j
  · intro z hz h
    have hb := diffAtoms_bounds K z hz
    grind
  · intro i hi
    exact diffAtoms_moment_zero K i hi
  · exact hj

#print axioms adjust_step
#print axioms adjusted_geometric
#print axioms corrected_zero
#print axioms exact_far_moment

end HardyMoment3
