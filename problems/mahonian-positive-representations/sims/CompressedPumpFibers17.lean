import Std

namespace CompressedPumpFibers17

-- Each positive-cost extra letter has its slope and a flag saying whether
-- its rank interval also has an eligible zero-slope run.
abbrev Letter := Int × Bool

def gain (x : Letter) : Int := if x.2 then 1 else 0
def charge (x : Letter) : Int := x.1 - gain x

def cost (xs : List Letter) : Int := (xs.map Prod.fst).sum
def degreeGain (xs : List Letter) : Int := (xs.map gain).sum
def excess (xs : List Letter) : Int := (xs.map charge).sum

theorem cost_gain_balance (xs : List Letter) :
    cost xs - degreeGain xs = excess xs := by
  induction xs with
  | nil => simp [cost, degreeGain, excess]
  | cons x xs ih =>
    simp [cost, degreeGain, excess, charge] at *
    omega

theorem charge_nonnegative (x : Letter) (h : 1 ≤ x.1) : 0 ≤ charge x := by
  rcases x with ⟨a,z⟩
  cases z <;> simp [charge,gain] at * <;> omega

theorem charge_zero (x : Letter) (h : 1 ≤ x.1) :
    charge x = 0 ↔ x.1 = 1 ∧ x.2 = true := by
  rcases x with ⟨a,z⟩
  cases z <;> simp [charge,gain] at * <;> omega

theorem excess_nonnegative (xs : List Letter)
    (h : ∀ x ∈ xs, 1 ≤ x.1) : 0 ≤ excess xs := by
  induction xs with
  | nil => simp [excess]
  | cons x xs ih =>
    have hx := charge_nonnegative x (h x (by simp))
    have hr : ∀ y ∈ xs, 1 ≤ y.1 := by
      intro y hy
      exact h y (by simp [hy])
    specialize ih hr
    simp [excess] at *
    omega

theorem excess_zero (xs : List Letter)
    (h : ∀ x ∈ xs, 1 ≤ x.1) :
    excess xs = 0 ↔ ∀ x ∈ xs, x.1 = 1 ∧ x.2 = true := by
  induction xs with
  | nil => simp [excess]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hr : ∀ y ∈ xs, 1 ≤ y.1 := by
      intro y hy
      exact h y (by simp [hy])
    have hc := charge_nonnegative x hx
    have he := excess_nonnegative xs hr
    specialize ih hr
    constructor
    · intro hz
      have hh : charge x + excess xs = 0 := by
        simpa [excess] using hz
      have hcx : charge x = 0 := by omega
      have hcs : excess xs = 0 := by omega
      intro y hy
      simp only [List.mem_cons] at hy
      rcases hy with eq | hm
      · subst y
        exact (charge_zero x hx).mp hcx
      · exact (ih.mp hcs) y hm
    · intro hs
      have hcx := (charge_zero x hx).mpr (hs x (by simp))
      have hcs : excess xs = 0 := ih.mpr (by
        intro y hy
        exact hs y (by simp [hy]))
      simp [excess] at *
      omega

-- b = baseline score, t = number of zero-slope rank intervals.
-- d = polynomial degree, k = score after adding the positive-cost letters.
theorem defect_balance (xs : List Letter) (b t : Int) :
    (b + cost xs) - (t + degreeGain xs - 1) = b - t + 1 + excess xs := by
  have h := cost_gain_balance xs
  omega

theorem global_degree_bound (xs : List Letter) (b t : Int)
    (hb : t - 1 ≤ b) (h : ∀ x ∈ xs, 1 ≤ x.1) :
    t + degreeGain xs - 1 ≤ b + cost xs := by
  have h0 := excess_nonnegative xs h
  have h1 := defect_balance xs b t
  omega

theorem dominant_iff (xs : List Letter) (b t : Int)
    (hb : t - 1 ≤ b) (h : ∀ x ∈ xs, 1 ≤ x.1) :
    t + degreeGain xs - 1 = b + cost xs ↔
    b = t - 1 ∧ (∀ x ∈ xs, x.1 = 1 ∧ x.2 = true) := by
  have h0 := excess_nonnegative xs h
  have h1 := defect_balance xs b t
  constructor
  · intro he
    have hb' : b = t - 1 := by omega
    have hx : excess xs = 0 := by omega
    exact ⟨hb', (excess_zero xs h).mp hx⟩
  · intro he
    have hx := (excess_zero xs h).mpr he.2
    omega

-- If a skeleton has defect at most J, its baseline b is at most B+2J.
-- Here the analytic estimate on the square root has already supplied
-- 2(t-1) <= B+b. This is the arithmetic step in the finite cutoff.
theorem finite_defect_cutoff (b t B J : Int)
    (hb : b - t + 1 ≤ J) (ht : 2*(t-1) ≤ B+b) :
    b ≤ B+2*J := by omega

-- Nonnegative integer leading contributions at each k cannot overlap.
-- Any tight skeleton with two slope-one intervals contributes >=2 at b+1.
def lead (b s k : Nat) : Nat :=
  if k < b then 0 else
  match s with
  | 0 => if k = b then 1 else 0
  | 1 => 1
  | _+2 => if k = b then 1 else 2
-- For s>=2 this is a lower bound, sufficient for the uniqueness argument.

theorem lead_two_excluded (b s : Nat) (hs : 2 ≤ s) :
    2 ≤ lead b s (b+1) := by
  have h1 : ¬ b+1 < b := by omega
  rcases s with _ | _ | s <;> simp [lead, h1] at * <;> omega

theorem terminal_tail (b k : Nat) (h : b ≤ k) : lead b 1 k = 1 := by
  simp [lead, Nat.not_lt.mpr h]

def lowerCount (ss : List (Nat × Nat)) (k : Nat) : Nat :=
  (ss.map fun x => lead x.1 x.2 k).sum

theorem member_le_lowerCount (ss : List (Nat × Nat)) (x : Nat × Nat)
    (hx : x ∈ ss) (k : Nat) : lead x.1 x.2 k ≤ lowerCount ss k := by
  induction ss with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    rcases hx with he | hm
    · subst y
      simp [lowerCount]
    · specialize ih hm
      simp [lowerCount] at *
      omega

theorem no_two_competitors (ss : List (Nat × Nat))
    (h : ∀ k, lowerCount ss k ≤ 1) :
    ∀ x ∈ ss, x.2 ≤ 1 := by
  intro x hx
  apply Classical.byContradiction
  intro he
  have h1 := lead_two_excluded x.1 x.2 (by omega)
  have h2 := member_le_lowerCount ss x hx (x.1+1)
  have h3 := h (x.1+1)
  omega

theorem no_overlap (b c k : Nat) (hb : b ≤ k) (hc : c ≤ k) :
    2 ≤ lead b 1 k + lead c 1 k := by
  rw [terminal_tail b k hb, terminal_tail c k hc]
  omega

#print axioms cost_gain_balance
#print axioms excess_zero
#print axioms defect_balance
#print axioms global_degree_bound
#print axioms dominant_iff
#print axioms finite_defect_cutoff
#print axioms no_two_competitors
#print axioms no_overlap

end CompressedPumpFibers17
