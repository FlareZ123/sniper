import Std

/-!
Independent Agent18 core for rational Dyck valley complexes.
The geometric declarations model strict chains between lattice points in
B*y >= A*x, and prove a sharp gap completion with explicit witnesses.
The grid declarations prove the exact coefficient recurrence for arbitrary
predecessor coefficient arrays, not a bounded parameter computation.
No Mathlib, external solver, or unchecked axiom is used.
-/
namespace DyckGridAgent18

abbrev Point := Nat × Nat

def Strict (p q : Point) : Prop := p.1 < q.1 ∧ p.2 < q.2

def Above (B A : Nat) (p : Point) : Prop := A * p.1 ≤ B * p.2

def step (p : Point) : Point := (p.1 + 1, p.2 + 1)

def Chain : Point → List Point → Point → Prop
  | p, [], q => Strict p q
  | p, a :: as, q => Strict p a ∧ Chain a as q

def diag : Point → Nat → List Point
  | _, 0 => []
  | p, n + 1 => step p :: diag (step p) n

theorem diag_length (p : Point) (n : Nat) : (diag p n).length = n := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih => simp [diag, ih]

theorem chain_upper (p q : Point) (l : List Point) (h : Chain p l q) :
    p.1 + l.length + 1 ≤ q.1 ∧ p.2 + l.length + 1 ≤ q.2 := by
  induction l generalizing p with
  | nil => exact h
  | cons a as ih =>
    have hp : Strict p a := h.1
    have ht := ih a h.2
    simp only [List.length_cons]
    unfold Strict at hp
    omega

theorem diag_chain (p q : Point) (n : Nat)
    (hx : p.1 + n + 1 ≤ q.1) (hy : p.2 + n + 1 ≤ q.2) : Chain p (diag p n) q := by
  induction n generalizing p with
  | zero =>
    change Strict p q
    unfold Strict
    omega
  | succ n ih =>
    change Strict p (step p) ∧ Chain (step p) (diag (step p) n) q
    constructor
    · simp [Strict, step]
    · apply ih
      · simp only [step]; omega
      · simp only [step]; omega

theorem step_above {A B : Nat} {p : Point} (hs : A ≤ B) (hp : Above B A p) :
    Above B A (step p) := by
  unfold Above at *
  simp only [step, Nat.mul_add, Nat.mul_one]
  omega

theorem diag_above {A B : Nat} (hs : A ≤ B) (p : Point) (hp : Above B A p)
    (n : Nat) : ∀ a ∈ diag p n, Above B A a := by
  induction n generalizing p with
  | zero => simp [diag]
  | succ n ih =>
    intro a ha
    simp only [diag, List.mem_cons] at ha
    have hp' := step_above hs hp
    rcases ha with rfl | ha
    · exact hp'
    · exact ih (step p) hp' a ha

/-- An actual extremal admissible chain, not just a scalar inequality. -/
theorem sharp_gap {A B : Nat} (hs : A ≤ B) (p q : Point)
    (hp : Above B A p) (h : Strict p q) :
    let n := min (q.1 - p.1) (q.2 - p.2) - 1
    (∀ l, Chain p l q → l.length ≤ n) ∧
    (diag p n).length = n ∧ Chain p (diag p n) q ∧
    (∀ a ∈ diag p n, Above B A a) := by
  dsimp only
  have hpos : p.1 < q.1 ∧ p.2 < q.2 := h
  let n := min (q.1 - p.1) (q.2 - p.2) - 1
  have hx : p.1 + n + 1 ≤ q.1 := by dsimp [n]; omega
  have hy : p.2 + n + 1 ≤ q.2 := by dsimp [n]; omega
  refine ⟨?_, diag_length p n, diag_chain p q n hx hy, diag_above hs p hp n⟩
  intro l hl
  have hh := chain_upper p q l hl
  omega

/-- Coordinatewise order on equal-length lists. -/
def CoordLE : List Point → List Point → Prop
  | [], [] => True
  | a :: as, b :: bs => (a.1 ≤ b.1 ∧ a.2 ≤ b.2) ∧ CoordLE as bs
  | _, _ => False

theorem diag_first (p p' q : Point) (l : List Point)
    (hx : p.1 ≤ p'.1) (hy : p.2 ≤ p'.2) (h : Chain p' l q) :
    CoordLE (diag p l.length) l := by
  induction l generalizing p p' with
  | nil => trivial
  | cons a as ih =>
    change (p.1 + 1 ≤ a.1 ∧ p.2 + 1 ≤ a.2) ∧ CoordLE (diag (step p) as.length) as
    have hh : Strict p' a := h.1
    unfold Strict at hh
    constructor
    · omega
    · apply ih (step p) a
      · simp only [step]; omega
      · simp only [step]; omega
      · exact h.2

/-- Merging k diagonal predecessor gaps into one final facet gap. -/
theorem merged_gap (k d e : Nat) (h : min d e = 1) : min (k + d) (k + e) = k + 1 := by
  omega

/-- The non-diagonal final gap rule for a strictly wider rational slope. -/
theorem final_not_diagonal (a b x y : Nat) (h : a < b)
    (hx : x + 1 = b) (hy : y + 1 = a) (hp : a * x ≤ b * y) : False := by
  -- A direct expansion at the final diagonal step.
  have heq : a * (x + 1) = b * (y + 1) := by rw [hx, hy, Nat.mul_comm]
  simp only [Nat.mul_add, Nat.mul_one] at heq
  omega

-- Finite coefficient sums over strict predecessor rectangles.
def sumN : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_congr (n : Nat) (f g : Nat → Nat) (h : ∀ i, i < n → f i = g i) :
    sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_add (n : Nat) (f g : Nat → Nat) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN, ih]

abbrev Coeff := Nat → Nat → Nat → Nat

def shifted (C : Coeff) (p q s d : Nat) : Nat :=
  if d ≤ s then C p q (s - d) else 0

def weightedRect (C : Coeff) (x y s : Nat) : Nat :=
  sumN x (fun p => sumN y (fun q => shifted C p q s (min (x-p) (y-q))))

def row (C : Coeff) (x y s : Nat) : Nat := sumN y (fun q => C x q s)

def col (C : Coeff) (x y s : Nat) : Nat := sumN x (fun p => C p y s)

theorem shifted_succ (C : Coeff) (p q s d : Nat) :
    shifted C p q (s+1) (d+1) = shifted C p q s d := by
  unfold shifted
  by_cases h : d ≤ s
  · rw [ite_eq_left h, ite_eq_left (by omega)]
    have e : s + 1 - (d + 1) = s - d := by omega
    rw [e]
  · rw [ite_eq_right h, ite_eq_right (by omega)]

theorem shifted_one (C : Coeff) (p q s : Nat) : shifted C p q (s+1) 1 = C p q s := by
  unfold shifted
  rw [ite_eq_left (by omega)]
  simp

/-- Each predecessor with positive dx,dy contributes a positive minimum.
No predecessor can contribute to degree zero. -/
theorem weightedRect_zero (C : Coeff) (x y : Nat) : weightedRect C x y 0 = 0 := by
  unfold weightedRect
  calc
    _ = sumN x (fun _ => 0) := by
      apply sumN_congr
      intro p hp
      calc
        _ = sumN y (fun _ => 0) := by
          apply sumN_congr
          intro q hq
          unfold shifted
          rw [ite_eq_right (by omega)]
        _ = 0 := sumN_zero y
    _ = 0 := sumN_zero x

/-- Universal coefficient identity behind the O(B*A) ring-operation DP.
Works for all arrays, including zero masks for forbidden lattice points. -/
theorem weightedRect_succ (C : Coeff) (x y s : Nat) :
    weightedRect C (x+1) (y+1) (s+1) =
      weightedRect C x y s + row C x (y+1) s + col C x y s := by
  unfold weightedRect row col
  rw [sumN]
  have hr : sumN (y+1) (fun q => shifted C x q (s+1) (min (x+1-x) (y+1-q))) =
      sumN (y+1) (fun q => C x q s) := by
    apply sumN_congr
    intro q hq
    have hm : min (x+1-x) (y+1-q) = 1 := by omega
    rw [hm, shifted_one]
  rw [hr]
  have hcol : sumN x (fun p => sumN (y+1) (fun q => shifted C p q (s+1) (min (x+1-p) (y+1-q)))) =
      sumN x (fun p => sumN y (fun q => shifted C p q s (min (x-p) (y-q))) + C p y s) := by
    apply sumN_congr
    intro p hp
    rw [sumN]
    have hm : min (x+1-p) (y+1-y) = 1 := by omega
    rw [hm, shifted_one]
    congr 1
    apply sumN_congr
    intro q hq
    have hm2 : min (x+1-p) (y+1-q) = min (x-p) (y-q) + 1 := by omega
    rw [hm2, shifted_succ]
  rw [hcol, sumN_add]
  omega

-- The facet predecessor condition is min(dx,dy)=1, and its marked
-- condition excludes the southwest diagonal neighbor.
def facetTerm (C : Coeff) (p q x y s : Nat) : Nat :=
  if x-p = 1 ∧ y-q = 1 then C p q s
  else if min (x-p) (y-q) = 1 then shifted C p q s 1
  else 0

def facetRect (C : Coeff) (x y s : Nat) : Nat :=
  sumN x (fun p => sumN y (fun q => facetTerm C p q x y s))

theorem facetRect_formula (C : Coeff) (x y s : Nat) :
    facetRect C (x+1) (y+1) s = C x y s +
    (if s = 0 then 0 else row C x y (s-1) + col C x y (s-1)) := by
  unfold facetRect
  rw [sumN]
  have hr : sumN (y+1) (fun q => facetTerm C x q (x+1) (y+1) s) =
    sumN y (fun q => shifted C x q s 1) + C x y s := by
    rw [sumN]
    have hlast : facetTerm C x y (x+1) (y+1) s = C x y s := by
      unfold facetTerm
      rw [ite_eq_left (by omega)]
    rw [hlast]
    congr 1
    apply sumN_congr
    intro q hq
    unfold facetTerm
    rw [ite_eq_right (by omega), ite_eq_left (by omega)]
  rw [hr]
  have hc : sumN x (fun p => sumN (y+1) (fun q => facetTerm C p q (x+1) (y+1) s)) =
    sumN x (fun p => shifted C p y s 1) := by
    apply sumN_congr
    intro p hp
    rw [sumN]
    have hlast : facetTerm C p y (x+1) (y+1) s = shifted C p y s 1 := by
      unfold facetTerm
      rw [ite_eq_right (by omega), ite_eq_left (by omega)]
    rw [hlast]
    have hz : sumN y (fun q => facetTerm C p q (x+1) (y+1) s) = 0 := by
      calc
        _ = sumN y (fun _ => 0) := by
          apply sumN_congr
          intro q hq
          unfold facetTerm
          rw [ite_eq_right (by omega), ite_eq_right (by omega)]
        _ = 0 := sumN_zero y
    rw [hz, Nat.zero_add]
  rw [hc]
  by_cases hs : s = 0
  · subst s
    have h1 : sumN x (fun p => shifted C p y 0 1) = 0 := by
      calc
        _ = sumN x (fun _ => 0) := by apply sumN_congr; intro p hp; rfl
        _ = 0 := sumN_zero x
    have h2 : sumN y (fun q => shifted C x q 0 1) = 0 := by
      calc
        _ = sumN y (fun _ => 0) := by apply sumN_congr; intro q hq; rfl
        _ = 0 := sumN_zero y
    rw [h1,h2]
    simp
  · rw [ite_eq_right hs]
    unfold row col
    have h1 : sumN x (fun p => shifted C p y s 1) = sumN x (fun p => C p y (s-1)) := by
      apply sumN_congr; intro p hp; unfold shifted; rw [ite_eq_left (by omega)]
    have h2 : sumN y (fun q => shifted C x q s 1) = sumN y (fun q => C x q (s-1)) := by
      apply sumN_congr; intro q hq; unfold shifted; rw [ite_eq_left (by omega)]
    rw [h1,h2]
    omega

/-- Endpoint version: do not mark the final facet gap. -/
def unmarkedFacetRect (C : Coeff) (x y s : Nat) : Nat :=
  sumN x (fun p => sumN y (fun q => if min (x-p) (y-q) = 1 then C p q s else 0))

theorem unmarkedFacetRect_formula (C : Coeff) (x y s : Nat) :
    unmarkedFacetRect C (x+1) (y+1) s = C x y s + row C x y s + col C x y s := by
  unfold unmarkedFacetRect row col
  rw [sumN]
  have hr : sumN (y+1) (fun q => if min (x+1-x) (y+1-q) = 1 then C x q s else 0) =
    sumN y (fun q => C x q s) + C x y s := by
    calc
      _ = sumN (y+1) (fun q => C x q s) := by
        apply sumN_congr
        intro q hq
        rw [ite_eq_left (by omega)]
      _ = _ := rfl
  rw [hr]
  have hc : sumN x (fun p => sumN (y+1) (fun q => if min (x+1-p) (y+1-q) = 1 then C p q s else 0)) =
    sumN x (fun p => C p y s) := by
    apply sumN_congr
    intro p hp
    rw [sumN, ite_eq_left (by omega)]
    have hz : sumN y (fun q => if min (x+1-p) (y+1-q) = 1 then C p q s else 0) = 0 := by
      calc
        _ = sumN y (fun _ => 0) := by
          apply sumN_congr
          intro q hq
          rw [ite_eq_right (by omega)]
        _ = 0 := sumN_zero y
    rw [hz, Nat.zero_add]
  rw [hc]
  omega

#print axioms sharp_gap
#print axioms diag_first
#print axioms merged_gap
#print axioms final_not_diagonal
#print axioms weightedRect_zero
#print axioms weightedRect_succ
#print axioms facetRect_formula
#print axioms unmarkedFacetRect_formula
end DyckGridAgent18
