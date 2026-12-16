import Std

namespace GreedyWeightedPrefix

/-- High-to-low denomination counts, with smallest denomination 1. -/
def mass : List Nat → Nat
  | [] => 0
  | c :: cs => c * 2 ^ cs.length + mass cs

/-- Greedy removes as many coins of the current highest power as the target permits. -/
def greedy : List Nat → Nat → List Nat × Nat
  | [], w => ([], w)
  | c :: cs, w =>
    let x := min c (w / 2 ^ cs.length)
    let (rs, r) := greedy cs (w - x * 2 ^ cs.length)
    ((c - x) :: rs, r)

/-- Positive count at every denomination in a contiguous normalized interval. -/
def positive (cs : List Nat) : Prop := ∀ c ∈ cs, 0 < c

theorem mass_min (cs : List Nat) (h : positive cs) : 2 ^ cs.length ≤ mass cs + 1 := by
  induction cs with
  | nil => simp [mass]
  | cons c cs ih =>
    have hc : 0 < c := h c (by simp)
    have ht : positive cs := fun x hx => h x (by simp [hx])
    have hi := ih ht
    have hm : 2 ^ cs.length ≤ c * 2 ^ cs.length := by
      simpa using Nat.mul_le_mul_right (2 ^ cs.length) hc
    simp only [List.length_cons, mass, Nat.pow_succ]
    omega

theorem greedy_success (cs : List Nat) (h : positive cs) (w : Nat) (hw : w ≤ mass cs) :
    (greedy cs w).2 = 0 := by
  induction cs generalizing w with
  | nil => simp [mass] at hw; simp [greedy, hw]
  | cons c cs ih =>
    have ht : positive cs := fun x hx => h x (by simp [hx])
    let p : Nat := 2 ^ cs.length
    have hp : 0 < p := Nat.pow_pos (by decide)
    let x := min c (w / p)
    have hx : x * p ≤ w := by
      exact Nat.le_trans (Nat.mul_le_mul_right p (Nat.min_le_right c (w / p))) (Nat.div_mul_le_self w p)
    have hr : w - x * p ≤ mass cs := by
      by_cases hc : c ≤ w / p
      · have he : x = c := Nat.min_eq_left hc
        simp [mass] at hw
        dsimp [p] at *
        rw [he]
        omega
      · have he : x = w / p := Nat.min_eq_right (by omega)
        rw [he, Nat.mul_comm, ← Nat.mod_def]
        have hmod := Nat.mod_lt w hp
        have hm := mass_min cs ht
        change p ≤ mass cs + 1 at hm
        omega
    change (greedy cs (w - x * p)).2 = 0
    exact ih ht _ hr

/-- The selected weight is exactly the target minus the returned remainder. -/
theorem greedy_mass (cs : List Nat) (w : Nat) :
    mass (greedy cs w).1 + w = mass cs + (greedy cs w).2 := by
  induction cs generalizing w with
  | nil => simp [greedy,mass]
  | cons c cs ih =>
    let p : Nat := 2 ^ cs.length
    let x := min c (w / p)
    have hx : x * p ≤ w := Nat.le_trans (Nat.mul_le_mul_right p (Nat.min_le_right c (w / p))) (Nat.div_mul_le_self w p)
    have hxc : x ≤ c := Nat.min_le_left _ _
    have hlen : ∀ l : List Nat, ∀ n : Nat, (greedy l n).1.length = l.length := by
      intro l; induction l with
      | nil => intro n; rfl
      | cons c l il => intro n; simp [greedy,il]
    have hi := ih (w - x * p)
    simp only [greedy, mass]
    change (c - x) * 2 ^ (greedy cs (w - x*p)).1.length + mass (greedy cs (w-x*p)).1 + w = c*p + mass cs + (greedy cs (w-x*p)).2
    rw [hlen]
    change (c-x)*p + mass (greedy cs (w-x*p)).1 + w = _
    have hsplit : (c-x)*p + x*p = c*p := by rw [← Nat.add_mul, Nat.sub_add_cancel hxc]
    omega


/-- All counts except the last are at least two; the last is positive. -/
inductive LowGood : List Nat → Prop
  | nil : LowGood []
  | single (c : Nat) (hc : 0 < c) : LowGood [c]
  | cons (c d : Nat) (ds : List Nat) (hc : 2 ≤ c) (ht : LowGood (d::ds)) : LowGood (c::d::ds)

/-- A positive list, possibly followed by a single zero. -/
inductive TailShape : List Nat → Prop
  | nil : TailShape []
  | lastZero : TailShape [0]
  | cons (c : Nat) (cs : List Nat) (hc : 0 < c) (ht : TailShape cs) : TailShape (c::cs)

/-- A (possibly empty) interval of positive counts, allowing leading zeroes. -/
inductive IntervalShape : List Nat → Prop
  | tail (cs : List Nat) (h : TailShape cs) : IntervalShape cs
  | leadZero (cs : List Nat) (h : IntervalShape cs) : IntervalShape (0::cs)

/-- A highest endpoint may be one; lower interior counts have multiplicity two. -/
inductive Strong : List Nat → Prop
  | nil : Strong []
  | cons (c : Nat) (cs : List Nat) (hc : 0 < c) (ht : LowGood cs) : Strong (c::cs)

theorem LowGood.strong (cs : List Nat) (h : LowGood cs) : Strong cs := by
  cases h with
  | nil => exact Strong.nil
  | single c hc => exact Strong.cons c [] hc LowGood.nil
  | cons c d ds hc ht => exact Strong.cons c (d::ds) (by omega) ht

theorem greedy_small (cs : List Nat) (hg : LowGood cs) (w : Nat) (hw : w < 2 ^ cs.length) :
    TailShape (greedy cs w).1 := by
  induction hg generalizing w with
  | nil => exact TailShape.nil
  | single c hc =>
    have hw' : w < 2 := by simpa using hw
    have hx : min c w ≤ 1 := by omega
    simp only [greedy, List.length_nil, Nat.pow_zero, Nat.div_one]
    by_cases hz : c - min c w = 0
    · rw [hz]; exact TailShape.lastZero
    · exact TailShape.cons _ [] (by omega) TailShape.nil
  | cons c d ds hc ht ih =>
    let p : Nat := 2 ^ (d::ds : List Nat).length
    let x := min c (w/p)
    have hp : 0 < p := Nat.pow_pos (by decide)
    have hw' : w < p*2 := by simpa [p, Nat.pow_succ] using hw
    have hdiv : w/p < 2 := (Nat.div_lt_iff_lt_mul hp).2 (by omega)
    have hx : x = w/p := Nat.min_eq_right (by omega)
    have hpos : 0 < c-x := by omega
    have hr : w-x*p < p := by
      rw [hx, Nat.mul_comm, ← Nat.mod_def]
      exact Nat.mod_lt w hp
    change TailShape ((c-x) :: (greedy (d::ds) (w-x*p)).1)
    exact TailShape.cons _ _ hpos (ih _ hr)

theorem greedy_interval (cs : List Nat) (hg : Strong cs) (w : Nat) : IntervalShape (greedy cs w).1 := by
  induction cs generalizing w with
  | nil => exact IntervalShape.tail [] TailShape.nil
  | cons c cs ih =>
    cases hg with
    | cons _ _ hc ht =>
      let p : Nat := 2 ^ cs.length
      let x := min c (w/p)
      have hp : 0 < p := Nat.pow_pos (by decide)
      change IntervalShape ((c-x) :: (greedy cs (w-x*p)).1)
      by_cases hz : c-x = 0
      · rw [hz]
        exact IntervalShape.leadZero _ (ih (LowGood.strong _ ht) _)
      · have hx : x = w/p := Nat.min_eq_right (by omega)
        have hr : w-x*p < p := by
          rw [hx,Nat.mul_comm, ← Nat.mod_def]
          exact Nat.mod_lt w hp
        exact IntervalShape.tail _ (TailShape.cons _ _ (by omega) (greedy_small _ ht _ hr))

/-- Neighbor sums produced by the two children of each available binary prefix. -/
def adjacent (c : Nat) : List Nat → List Nat
  | [] => [c]
  | d::ds => (c+d) :: adjacent d ds

def expand : List Nat → List Nat
  | [] => []
  | c::cs => c :: adjacent c cs

theorem adjacent_good (c : Nat) (hc : 0 < c) (cs : List Nat) (ht : positive cs) :
    LowGood (adjacent c cs) := by
  induction cs generalizing c with
  | nil => exact LowGood.single c hc
  | cons d ds ih =>
    have hd : 0 < d := ht d (by simp)
    have hds : positive ds := fun x hx => ht x (by simp [hx])
    have hh := ih d hd hds
    cases ds with
    | nil => exact LowGood.cons _ _ [] (by omega) hh
    | cons e es => exact LowGood.cons _ _ _ (by omega) hh

theorem expand_strong (cs : List Nat) (h : positive cs) : Strong (expand cs) := by
  cases cs with
  | nil => exact Strong.nil
  | cons c cs =>
    have hc : 0 < c := h c (by simp)
    exact Strong.cons _ _ hc (adjacent_good c hc cs (fun x hx => h x (by simp [hx])))

#print axioms mass_min
#print axioms greedy_success
#print axioms greedy_mass
#print axioms greedy_interval
#print axioms expand_strong

end GreedyWeightedPrefix
