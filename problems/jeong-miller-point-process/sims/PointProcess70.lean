import Std

namespace PointProcess70

/-- Pascal coefficients count ways of choosing occurring events. -/
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def sgn : Nat → Int
  | 0 => 1
  | n + 1 => -sgn n

def alt (n : Nat) : Nat → Int
  | 0 => 1
  | t + 1 => alt n t + sgn (t + 1) * (choose n (t + 1) : Int)

def noEvents (n : Nat) : Int := if n = 0 then 1 else 0

private theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

private theorem sgn_cases (t : Nat) : sgn t = 1 ∨ sgn t = -1 := by
  induction t with
  | zero => exact Or.inl rfl
  | succ t ih =>
    rcases ih with h | h
    · right; simp [sgn, h]
    · left; simp [sgn, h]

private theorem alt_zero (t : Nat) : alt 0 t = 1 := by
  induction t with
  | zero => rfl
  | succ t ih => simp [alt, choose, ih]

/-- Exact alternating Pascal identity, for every truncation order. -/
theorem alt_pascal (n t : Nat) : alt (n + 1) t = sgn t * (choose n t : Int) := by
  induction t with
  | zero => simp [alt, sgn, choose_zero]
  | succ t ih =>
    rw [alt, ih]
    simp only [sgn, choose, Int.natCast_add, Int.mul_add, Int.neg_mul]
    omega

/-- Pointwise Bonferroni error; no upper bound on the number of events. -/
theorem bonferroni_error (n t : Nat) :
    -(choose n (t+1) : Int) ≤ noEvents n - alt n t ∧
      noEvents n - alt n t ≤ (choose n (t+1) : Int) := by
  cases n with
  | zero => simp [noEvents, alt_zero, choose]
  | succ n =>
    rw [alt_pascal]
    simp only [noEvents, Nat.succ_ne_zero, ite_false, Int.zero_sub, choose, Int.natCast_add]
    rcases sgn_cases t with h | h
    · rw [h]; simp only [Int.one_mul]; omega
    · rw [h]; simp only [Int.neg_one_mul, Int.neg_neg]; omega

/-- Count subcollections of a truth vector whose members all occur. -/
def trueCount : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + trueCount bs

def allTrueSubsets : List Bool → Nat → Nat
  | [], 0 => 1
  | [], _+1 => 0
  | _ :: _, 0 => 1
  | b :: bs, k+1 => allTrueSubsets bs (k+1) + if b then allTrueSubsets bs k else 0

/-- The Pascal formula is about the literal event truth vector. -/
theorem subset_count (bs : List Bool) (k : Nat) :
    allTrueSubsets bs k = choose (trueCount bs) k := by
  induction bs generalizing k with
  | nil => cases k <;> rfl
  | cons b bs ih =>
    cases k with
    | zero => simp [allTrueSubsets, choose_zero]
    | succ k =>
      cases b
      · simp [allTrueSubsets, trueCount, ih]
      · simp only [allTrueSubsets, trueCount, ite_true, ih]
        rw [Nat.add_comm 1]
        rw [choose]
        omega

/-- A finite nonnegative integer measure (common rational denominator).
    An outcome carries the number of events occurring and its mass. -/
def weightedSum (xs : List (Nat × Nat)) (f : Nat → Int) : Int :=
  (xs.map (fun x => (x.2 : Int) * f x.1)).sum

/-- Bonferroni survives integration against any nonnegative finite measure. -/
theorem weighted_bonferroni (xs : List (Nat × Nat)) (t : Nat) :
    -weightedSum xs (fun n => (choose n (t+1) : Int)) ≤
      weightedSum xs noEvents - weightedSum xs (fun n => alt n t) ∧
    weightedSum xs noEvents - weightedSum xs (fun n => alt n t) ≤
      weightedSum xs (fun n => (choose n (t+1) : Int)) := by
  induction xs with
  | nil => simp [weightedSum]
  | cons x xs ih =>
    have hb := bonferroni_error x.1 t
    have hw : 0 ≤ (x.2 : Int) := Int.natCast_nonneg _
    have hl := Int.mul_le_mul_of_nonneg_left hb.1 hw
    have hu := Int.mul_le_mul_of_nonneg_left hb.2 hw
    simp only [Int.mul_neg, Int.mul_sub] at hl hu
    simp only [weightedSum, List.map_cons, List.sum_cons] at ih ⊢
    omega

section Closure
variable {Site Label : Type}

/-- Literal representation-label occurrence from occupied ground sites. -/
def occurs (occ : Site → Prop) (ground : Label → List Site) (e : Label) : Prop :=
  ∀ x ∈ ground e, occ x

def covered (ground : Label → List Site) (selected : Label → Prop) (e : Label) : Prop :=
  ∀ x ∈ ground e, ∃ f, selected f ∧ x ∈ ground f

/-- Every realization of a representation process is ground-closed. -/
theorem ground_closed (occ : Site → Prop) (ground : Label → List Site)
    (e : Label) (h : covered ground (occurs occ ground) e) : occurs occ ground e := by
  intro x hx
  obtain ⟨f, hf, hxf⟩ := h x hx
  exact hf x hxf

/-- A missing covered center is impossible in every actual representation law. -/
theorem hidden_center_impossible (ground : Label → List Site)
    (selected : Label → Prop) (e : Label)
    (hc : covered ground selected e) (hm : ¬ selected e) :
    ¬ ∃ occ : Site → Prop, ∀ f, selected f ↔ occurs occ ground f := by
  intro h
  obtain ⟨occ, hocc⟩ := h
  apply hm
  apply (hocc e).mpr
  apply ground_closed
  intro x hx
  obtain ⟨f, hf, hxf⟩ := hc x hx
  exact ⟨f, (hocc f).mp hf, hxf⟩

end Closure

/-- The degree-one sites of a forest retain all their row coefficients.
    This checks the arithmetic that rules out an extra h-supported row. -/
theorem forest_leaf_bound (h s c v l : Int)
    (hv : v = s*(h-1)+c) (hd : l+2*(v-l) ≤ s*h) :
    s*(h-2)+2*c ≤ l := by
  simp only [Int.mul_sub, Int.mul_one] at hv hd ⊢
  omega

theorem leaves_exceed_support (h s c l : Int)
    (hh : 3 ≤ h) (hs : 2 ≤ s) (hc : 1 ≤ c)
    (hl : s*(h-2)+2*c ≤ l) : h < l := by
  have hm := Int.mul_le_mul_of_nonneg_right hs (show 0 ≤ h-2 by omega)
  omega

/-- Numerator of the critical-tree exponent, without any real arithmetic. -/
theorem critical_tree_exponent (h t j : Int) :
    t*(j*(h-1)+1) - j*(t*(h-1)+1) = t-j := by
  simp only [Int.mul_add, Int.mul_one]
  rw [Int.mul_left_comm t j]
  omega

/-- Non-tree connected patterns have a strictly negative critical exponent. -/
theorem critical_nontree_exponent (h t r v : Int)
    (ht : 0 ≤ t) (hv : v ≤ r*(h-1)) :
    t*v - r*(t*(h-1)+1) ≤ -r := by
  have hm := Int.mul_le_mul_of_nonneg_left hv ht
  simp only [Int.mul_add, Int.mul_one] at hm ⊢
  rw [Int.mul_left_comm r t]
  omega

/-- An h-leaf hidden-center star has exactly h^2 sites. -/
theorem hidden_star_sites (h : Int) : (h+1)*(h-1)+1 = h*h := by
  simp only [Int.add_mul, Int.mul_sub, Int.mul_one, Int.one_mul]
  omega

#print axioms alt_pascal
#print axioms bonferroni_error
#print axioms subset_count
#print axioms weighted_bonferroni
#print axioms ground_closed
#print axioms hidden_center_impossible
#print axioms forest_leaf_bound
#print axioms leaves_exceed_support
#print axioms critical_tree_exponent
#print axioms critical_nontree_exponent
#print axioms hidden_star_sites

end PointProcess70
