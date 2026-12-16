import Std
set_option warningAsError true
set_option autoImplicit false

namespace SaturatedSubgroups120

abbrev Vec (r : Nat) := Fin r → Int

def Level {r : Nat} (p : Int) (f : Fin r → Nat) (t : Nat) (d : Vec r) : Prop :=
  ∀ j, p ^ t ∣ d j ∧ (f j ≤ t → d j = 0)

/-- The active-basis implication at level t in the residue group. -/
def FilterStep {r : Nat} (p : Int) (f : Fin r → Nat) (K : Vec r → Prop) : Prop :=
  ∀ d t, K d → Level p f t d → ∀ j, p ^ (t + 1) ∣ d j

/-- Every lift relation divisible by p^k gives a residue relation after
    division if k≤s. In the application this follows because p^s-torsion
    in the lift group projects to zero. -/
def TorsionStep {r : Nat} (p : Int) (s : Nat) (K L : Vec r → Prop) : Prop :=
  ∀ d e k, L d → k ≤ s → (∀ j, d j = p ^ k * e j) → K e

theorem bounded_multiple_zero (m d : Int) (hm : 0 < m)
    (hd : m ∣ d) (lo : -m < d) (hi : d < m) : d = 0 := by
  obtain ⟨k, hk⟩ := hd
  have hk0 : k = 0 := by
    by_cases hz : k = 0
    · exact hz
    · have hor : 1 ≤ k ∨ k ≤ -1 := by omega
      rcases hor with h | h
      · have h' := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hm)
        rw [Int.mul_one, ← hk] at h'
        omega
      · have h' := Int.mul_le_mul_of_nonneg_left h (Int.le_of_lt hm)
        rw [Int.mul_neg, Int.mul_one, ← hk] at h'
        omega
  rw [hk, hk0, Int.mul_zero]

/-- Ordinary active-basis reduction up to the first nonzero axis expiry. -/
theorem first_expiry {r : Nat} {p : Int} {f : Fin r → Nat}
    {K : Vec r → Prop} (hf : FilterStep p f K)
    {d : Vec r} (hk : K d) {a : Nat}
    (oldzero : ∀ j, f j < a → d j = 0) :
    ∀ t, t < a → Level p f t d := by
  intro t
  induction t with
  | zero =>
    intro ht j
    constructor
    · simp
    · intro hj
      exact oldzero j (by omega)
  | succ t ih =>
    intro ht j
    constructor
    · exact hf d t hk (ih (by omega)) j
    · intro hj
      exact oldzero j (by omega)

/-- Each permissible torsion division adds another p-adic digit of
    divisibility at the first nonzero expiry. -/
theorem extra_digit {r : Nat} {p : Int} {f : Fin r → Nat}
    {K L : Vec r → Prop} {s : Nat}
    (hf : FilterStep p f K) (ht : TorsionStep p s K L)
    {d : Vec r} (hl : L d) {a k : Nat}
    (ha : 1 ≤ a) (hks : k + 1 ≤ s)
    (oldzero : ∀ j, f j < a → d j = 0)
    (hd : ∀ j, p ^ (a + k) ∣ d j) :
    ∀ j, p ^ (a + k + 1) ∣ d j := by
  classical
  let w : Vec r := fun j => Classical.choose (hd j)
  have hw : ∀ j, d j = p ^ (a + k) * w j := fun j => Classical.choose_spec (hd j)
  let e : Vec r := fun j => if f j < a then 0 else p ^ (a - 1) * w j
  have hfac : ∀ j, d j = p ^ (k + 1) * e j := by
    intro j
    unfold e
    split
    · rename_i h
      rw [oldzero j h, Int.mul_zero]
    · have heq : k + 1 + (a - 1) = a + k := by omega
      rw [← Int.mul_assoc, ← Int.pow_add, heq, ← hw]
  have hke : K e := ht d e (k+1) hl hks hfac
  have helev : Level p f (a-1) e := by
    intro j
    constructor
    · unfold e
      split
      · exact Int.dvd_zero _
      · exact ⟨w j, rfl⟩
    · intro h
      have h' : f j < a := by omega
      simp [e, h']
  have hnext := hf e (a-1) hke helev
  have hexp : a - 1 + 1 = a := by omega
  rw [hexp] at hnext
  intro j
  obtain ⟨z, hz⟩ := hnext j
  have heq : k + 1 + a = a + k + 1 := by omega
  refine ⟨z, ?_⟩
  rw [hfac j, hz, ← Int.mul_assoc, ← Int.pow_add, heq]

/-- Abstract kernel version of the enlarged lift box lemma. The axis is
    chosen among nonzero coefficients with least width. -/
theorem enlarged_lift_box_axis {r : Nat} {p : Int} {f : Fin r → Nat}
    {K L : Vec r → Prop} {s : Nat} (hp : 0 < p)
    (hf : FilterStep p f K) (ht : TorsionStep p s K L)
    {d : Vec r} (hl : L d) (axis : Fin r)
    (ha : 1 ≤ f axis)
    (oldzero : ∀ j, f j < f axis → d j = 0)
    (lo : -(p ^ (f axis + s)) < d axis)
    (hi : d axis < p ^ (f axis + s)) : d axis = 0 := by
  have hk : K d := ht d d 0 hl (by omega) (by intro j; simp)
  have hlev := first_expiry hf hk oldzero (f axis - 1) (by omega)
  have hd := hf d (f axis - 1) hk hlev
  have hexp : f axis - 1 + 1 = f axis := by omega
  rw [hexp] at hd
  have allk : ∀ k, k ≤ s → ∀ j, p ^ (f axis + k) ∣ d j := by
    intro k
    induction k with
    | zero => intro _ j; simpa using hd j
    | succ k ih =>
      intro hk'
      exact extra_digit hf ht hl ha hk' oldzero (ih (by omega))
  exact bounded_multiple_zero _ _ (Int.pow_pos hp) (allk s (by omega) axis) lo hi

/-- Positive integer weight list with only one unit of excess above its
    cardinality. This is the numerical core of the near-maximal cyclic inverse. -/
theorem near_budget (l : List Nat) (hp : ∀ x ∈ l, 1 ≤ x)
    (hs : l.sum ≤ l.length + 1) :
    (∀ x ∈ l, x = 1 ∨ x = 2) ∧ (l.filter (fun x => x == 2)).length ≤ 1 := by
  have base : ∀ (l : List Nat), (∀ x ∈ l, 1 ≤ x) → l.length ≤ l.sum := by
    intro l
    induction l with
    | nil => simp
    | cons x xs ih =>
      intro h
      have hx := h x (by simp)
      have hxs := ih (by intro y hy; exact h y (by simp [hy]))
      simp only [List.length_cons, List.sum_cons]
      omega
  have noExcess : ∀ (l : List Nat), (∀ x ∈ l, 1 ≤ x) → l.sum ≤ l.length →
      ∀ x ∈ l, x = 1 := by
    intro l
    induction l with
    | nil => simp
    | cons x xs ih =>
      intro h hsum y hy
      have hx := h x (by simp)
      have hxs : ∀ z ∈ xs, 1 ≤ z := by intro z hz; exact h z (by simp [hz])
      have hbase := base xs hxs
      simp only [List.sum_cons, List.length_cons] at hsum
      have hx1 : x = 1 := by omega
      simp only [List.mem_cons] at hy
      rcases hy with he | hm
      · exact he.trans hx1
      · exact ih hxs (by omega) y hm
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := hp x (by simp)
    have hxs : ∀ y ∈ xs, 1 ≤ y := by intro y hy; exact hp y (by simp [hy])
    have hb := base xs hxs
    simp only [List.sum_cons, List.length_cons] at hs
    have hx12 : x = 1 ∨ x = 2 := by omega
    rcases hx12 with h1 | h2
    · have q := ih hxs (by omega)
      constructor
      · intro y hy
        simp only [List.mem_cons] at hy
        rcases hy with he | hm
        · exact Or.inl (he.trans h1)
        · exact q.1 y hm
      · simpa [h1] using q.2
    · have q := noExcess xs hxs (by omega)
      have hnone : xs.filter (fun y => y == 2) = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro y hy
        simp [q y hy]
      constructor
      · intro y hy
        simp only [List.mem_cons] at hy
        rcases hy with he | hm
        · exact Or.inr (he.trans h2)
        · exact Or.inl (q y hm)
      · simp [h2, hnone]

#print axioms first_expiry
#print axioms extra_digit
#print axioms enlarged_lift_box_axis
#print axioms near_budget
end SaturatedSubgroups120
