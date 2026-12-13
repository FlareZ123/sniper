import Std

namespace Width55

-- A nonidentity permutation of a finite ordered set has a strict drop.
theorem noDropFixed {n : Nat} (p : Fin n → Fin n)
    (hinj : Function.Injective p) (hmono : ∀ i, i.val ≤ (p i).val) :
    ∀ i, p i = i := by
  have hfix : ∀ k : Nat, ∀ i : Fin n, n - i.val = k → p i = i := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro i hi
      by_cases h : p i = i
      · exact h
      have hgt : i.val < (p i).val := by
        have hn : i.val ≠ (p i).val := by
          intro he
          exact h (Fin.ext he.symm)
        have hm := hmono i
        omega
      have hdec : n - (p i).val < k := by
        have hp := (p i).isLt
        omega
      have hfixed := ih _ hdec (p i) rfl
      exact hinj hfixed
  intro i
  exact hfix _ i rfl

theorem permutationHasDrop {n : Nat} (p : Fin n → Fin n)
    (hinj : Function.Injective p) (hne : ∃ i, p i ≠ i) :
    ∃ i, (p i).val < i.val := by
  classical
  by_cases h : ∃ i, (p i).val < i.val
  · exact h
  exfalso
  have hm : ∀ i, i.val ≤ (p i).val := by
    intro i
    by_cases hn : i.val ≤ (p i).val
    · exact hn
    exact False.elim (h ⟨i, by omega⟩)
  obtain ⟨i, hi⟩ := hne
  exact hi (noDropFixed p hinj hm i)

theorem sumMapLe {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb := ih (by intro x hx; exact h x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sumMapLt {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x)
    (hw : ∃ x ∈ xs, f x < g x) :
    (xs.map f).sum < (xs.map g).sum := by
  induction xs with
  | nil => simp at hw
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ xs, f x ≤ g x := by
      intro x hx
      exact h x (by simp [hx])
    obtain ⟨x, hx, hlt⟩ := hw
    simp only [List.mem_cons] at hx
    simp only [List.map_cons, List.sum_cons]
    rcases hx with rfl | hx
    · have hb := sumMapLe xs f g ht
      omega
    · have hb := ih ht ⟨x,hx,hlt⟩
      omega

def detWeight {n : Nat} (w : Fin n → Fin n → Int) (p : Fin n → Fin n) : Int :=
    ((List.finRange n).map (fun i => w (p i) i)).sum

-- Additive valuation weights of the diagonal term dominate each other term.
-- This is the arbitrary-dimensional combinatorial core of rainbow determinants.
theorem diagonalStrictMax {n : Nat} (w : Fin n → Fin n → Int)
    (hweak : ∀ i j, w j i ≤ w i i)
    (hstrict : ∀ i j, j.val < i.val → w j i < w i i)
    (p : Fin n → Fin n) (hinj : Function.Injective p)
    (hne : ∃ i, p i ≠ i) :
    detWeight w p < detWeight w id := by
  obtain ⟨i, hi⟩ := permutationHasDrop p hinj hne
  unfold detWeight
  exact sumMapLt _ _ _ (by intro j hj; exact hweak j (p j))
    ⟨i, List.mem_finRange i, hstrict i (p i) hi⟩

-- Reciprocal powers and geometric sums for the explicit polytope.
def rp (r : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => r * rp r n

def geom (r : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => r * (1 + geom r n)

theorem rpPosLeOne (r : Rat) (hr : 0 < r) (hr1 : r < 1) (n : Nat) :
    0 < rp r n ∧ rp r n ≤ 1 := by
  induction n with
  | zero => simp [rp] <;> decide
  | succ n ih =>
    change 0 < r * rp r n ∧ r * rp r n ≤ 1
    have hl := Rat.mul_le_mul_of_nonneg_left ih.2 (Rat.le_of_lt hr)
    exact ⟨Rat.mul_pos hr ih.1, by simp at hl; exact Rat.le_trans hl (Rat.le_of_lt hr1)⟩

theorem rpSuccLtOne (r : Rat) (hr : 0 < r) (hr1 : r < 1) (n : Nat) :
    rp r (n+1) < 1 := by
  change r * rp r n < 1
  have hl := Rat.mul_le_mul_of_nonneg_left (rpPosLeOne r hr hr1 n).2 (Rat.le_of_lt hr)
  simp at hl
  grind

theorem rpLaterLtFirst (r : Rat) (hr : 0 < r) (hr1 : r < 1) (n : Nat) :
    rp r (n+2) < r := by
  change r * rp r (n+1) < r
  have h := Rat.mul_lt_mul_of_pos_left (rpSuccLtOne r hr hr1 n) hr
  simpa using h

theorem geomBounds (r : Rat) (hr : 0 < r) (hr2 : r < 1/2) (n : Nat) :
    0 ≤ geom r n ∧ geom r n < 1 := by
  induction n with
  | zero => simp [geom] <;> decide
  | succ n ih =>
    change 0 ≤ r * (1 + geom r n) ∧ r * (1 + geom r n) < 1
    have ha : 0 ≤ 1 + geom r n := by grind
    have hb : 1 + geom r n < 2 := by grind
    have hc := Rat.mul_lt_mul_of_pos_left hb hr
    have hd : r * 2 < 1 := by grind
    exact ⟨Rat.mul_nonneg (Rat.le_of_lt hr) ha, by grind⟩

theorem geomAtLeastFirst (r : Rat) (hr : 0 < r) (hr2 : r < 1/2) (n : Nat) :
    r ≤ geom r (n+1) := by
  change r ≤ r * (1 + geom r n)
  have h : 1 ≤ 1 + geom r n := by have := (geomBounds r hr hr2 n).1; grind
  have h' := Rat.mul_le_mul_of_nonneg_left h (Rat.le_of_lt hr)
  simpa using h'

theorem barycentricBounds (r : Rat) (hr : 0 < r) (hr2 : r < 1/2) (n : Nat) :
    -rp r (n+2) < 0 ∧
    0 < geom r (n+1) - rp r (n+2) ∧
    geom r (n+1) - rp r (n+2) < 1 ∧
    0 < 1 - (geom r (n+1) - rp r (n+2)) ∧
    1 - (geom r (n+1) - rp r (n+2)) < 1 := by
  have hr1 : r < 1 := by grind
  have hp := (rpPosLeOne r hr hr1 (n+2)).1
  have hlt := rpLaterLtFirst r hr hr1 n
  have hg := geomAtLeastFirst r hr hr2 n
  have hb := (geomBounds r hr hr2 (n+1)).2
  grind

theorem reciprocalStep (t r : Rat) (h : t * r = 1) (n : Nat) :
    t * rp r (n+1) = rp r n := by
  change t * (r * rp r n) = rp r n
  rw [← Rat.mul_assoc, h, Rat.one_mul]

theorem firstCoordinateCancellation (t r : Rat) (h : t * r = 1) (n : Nat) :
    t * (-rp r (n+1)) + rp r n = 0 := by
  have h' := reciprocalStep t r h n
  grind

-- Color lists of the two simplices, for each of the valuation cases.
def s0small (n : Nat) := 0 :: 0 :: List.range' 1 (n+1)
def s0tie (n : Nat) := 0 :: 1 :: List.range' 1 (n+1)
def s1small (n : Nat) := 0 :: (n+2) :: List.range' 1 (n+1)
def s0large (n : Nat) := 0 :: List.range' 1 (n+2)
def s1large (n : Nat) := 0 :: (n+2) :: List.range' 2 (n+1)
def s1scaled (n : Nat) := 0 :: 0 :: List.range' 2 (n+1)

theorem smallColors (n : Nat) : ¬ (s0small n).Nodup ∧ (s1small n).Nodup := by
  constructor
  · simp [s0small]
  · simp only [s1small, List.nodup_cons]
    constructor
    · simp [List.mem_range'] <;> omega
    constructor
    · simp only [List.mem_range', not_exists]
      intro i hi
      omega
    · exact List.nodup_range'

theorem tieColors (n : Nat) : ¬ (s0tie n).Nodup ∧ (s1small n).Nodup := by
  constructor
  · intro h
    have hh := (List.nodup_cons.mp h).2
    have hn := (List.nodup_cons.mp hh).1
    exact hn (List.mem_range'.2 ⟨0, by omega, by simp⟩)
  · exact (smallColors n).2

theorem largeColors (n : Nat) : (s0large n).Nodup ∧ ¬ (s1large n).Nodup := by
  constructor
  · simp only [s0large, List.nodup_cons]
    constructor
    · simp [List.mem_range'] <;> omega
    · exact List.nodup_range'
  · intro h
    have hh := (List.nodup_cons.mp h).2
    have hn := (List.nodup_cons.mp hh).1
    exact hn (List.mem_range'.2 ⟨n, by omega, by simp; omega⟩)

theorem scaledColors (n : Nat) : (s0large n).Nodup ∧ ¬ (s1scaled n).Nodup := by
  exact ⟨(largeColors n).1, by simp [s1scaled]⟩

#print axioms noDropFixed
#print axioms permutationHasDrop
#print axioms sumMapLe
#print axioms sumMapLt
#print axioms diagonalStrictMax
#print axioms rpPosLeOne
#print axioms rpSuccLtOne
#print axioms rpLaterLtFirst
#print axioms geomBounds
#print axioms geomAtLeastFirst
#print axioms barycentricBounds
#print axioms reciprocalStep
#print axioms firstCoordinateCancellation
#print axioms smallColors
#print axioms tieColors
#print axioms largeColors
#print axioms scaledColors
end Width55
