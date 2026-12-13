import Std

/-! Independent finite dyadic packing core for the A51 stopping argument.
A perfect dyadic tree has nonnegative integer masses at the leaves.
At height h the cell length is 2^h. A cell is good iff B <= length * mass.
`charge B t` is 2^h times the sum over good descendant cells of B / length.
No analytic or infinite-series assertions are formalized here. -/
namespace PrefixStopping23

inductive MassTree : Nat → Type where
  | leaf (m : Nat) : MassTree 0
  | node {h : Nat} (l r : MassTree h) : MassTree (h+1)

def mass : {h : Nat} → MassTree h → Nat
  | _, .leaf m => m
  | _, .node l r => mass l + mass r

def good (B : Nat) {h : Nat} (t : MassTree h) : Prop := B ≤ 2^h * mass t

instance (B : Nat) {h : Nat} (t : MassTree h) : Decidable (good B t) :=
  inferInstanceAs (Decidable (B ≤ 2^h * mass t))

def charge (B : Nat) : {h : Nat} → MassTree h → Nat
  | _, .leaf m => if B ≤ m then B else 0
  | _h+1, .node l r => (if good B (.node l r) then B else 0) + 2 * (charge B l + charge B r)

theorem good_child_left (B : Nat) {h : Nat} (l r : MassTree h) :
    good B l → good B (.node l r) := by
  intro hl
  unfold good at *
  simp only [mass, Nat.pow_succ, Nat.mul_add, Nat.mul_assoc] at *
  have hs : 2^h * mass l ≤ 2^h * (2 * mass l) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem good_child_right (B : Nat) {h : Nat} (l r : MassTree h) :
    good B r → good B (.node l r) := by
  intro hr
  unfold good at *
  simp only [mass, Nat.pow_succ, Nat.mul_add, Nat.mul_assoc] at *
  have hs : 2^h * mass r ≤ 2^h * (2 * mass r) := Nat.mul_le_mul_left _ (by omega)
  omega

theorem charge_zero (B : Nat) {h : Nat} (t : MassTree h) :
    ¬ good B t → charge B t = 0 := by
  induction t with
  | leaf m =>
    intro hn
    have hb : ¬ B ≤ m := by simpa [good, mass] using hn
    simp [charge, hb]
  | @node h l r ihl ihr =>
    intro hn
    have hl : ¬ good B l := fun x => hn (good_child_left B l r x)
    have hr : ¬ good B r := fun x => hn (good_child_right B l r x)
    simp [charge, hn, ihl hl, ihr hr]

/-- The factor 2 packing constant, with one root-charge of slack at every good node. -/
theorem dyadic_packing_slack (B : Nat) {h : Nat} (t : MassTree h) :
    charge B t + (if good B t then B else 0) ≤ 2 * (2^h * mass t) := by
  induction t with
  | leaf m =>
    by_cases hg : B ≤ m
    · simp [charge, good, mass, hg]
      omega
    · simp [charge, good, mass, hg]
  | @node h l r ihl ihr =>
    by_cases hg : good B (.node l r)
    · have hbudget : B ≤ 2^(h+1) * (mass l + mass r) := hg
      have heq : 2^(h+1) * (mass l + mass r) = 2*(2^h*mass l + 2^h*mass r) := by
        simp [Nat.pow_succ, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm]
      rw [heq] at hbudget
      by_cases hl : good B l
      · simp only [hl, ite_true] at ihl
        by_cases hr : good B r
        · simp only [hr, ite_true] at ihr
          simp only [charge, hg, ite_true, mass, heq]
          omega
        · have hz := charge_zero B r hr
          simp only [charge, hg, ite_true, mass, heq, hz]
          omega
      · have hz := charge_zero B l hl
        by_cases hr : good B r
        · simp only [hr, ite_true] at ihr
          simp only [charge, hg, ite_true, mass, heq, hz]
          omega
        · have hz' := charge_zero B r hr
          simp only [charge, hg, ite_true, mass, heq, hz, hz']
          omega
    · rw [charge_zero B (.node l r) hg]
      simp [hg]

theorem dyadic_packing (B : Nat) {h : Nat} (t : MassTree h) :
    charge B t ≤ 2 * (2^h * mass t) := by
  have h := dyadic_packing_slack B t
  omega

-- Exactly the finite budget sum Σ_{j=0}^k (j+1)2^{k-j}.
def dyadWeight : Nat → Nat
  | 0 => 1
  | k+1 => 2 * dyadWeight k + (k+2)

theorem dyadWeight_identity (k : Nat) : dyadWeight k + k + 3 = 2^(k+2) := by
  induction k with
  | zero => decide
  | succ k ih =>
    simp only [dyadWeight, Nat.pow_succ] at *
    omega

theorem dyadWeight_bound (k : Nat) : dyadWeight k ≤ 4*2^k := by
  have h := dyadWeight_identity k
  simp only [Nat.pow_succ] at h
  omega

-- A fixed cutoff must pay M+n*2^(-h) <= 2M, in scaled integer form.
theorem proximity_bound (M n h : Nat) (hh : n ≤ M*2^h) :
    M*2^h + n ≤ 2*(M*2^h) := by omega

-- Window mass W <= prefix M: scaled form of W²/M <= W.
theorem window_square (W M : Nat) (hw : W ≤ M) : W*W ≤ W*M :=
  Nat.mul_le_mul_left W hw

-- One logarithmic overhead per dyadic group costs O(n), not O(n log n).
theorem log_overhead_bound (k : Nat) : (k+2)*(k+3) ≤ 6*2^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hf : k+4 ≤ 2*(k+2) := by omega
    calc
      (k+1+2)*(k+1+3) = (k+3)*(k+4) := by rfl
      _ ≤ (k+3)*(2*(k+2)) := Nat.mul_le_mul_left _ hf
      _ = 2*((k+2)*(k+3)) := by ac_rfl
      _ ≤ 2*(6*2^k) := Nat.mul_le_mul_left 2 ih
      _ = 6*2^(k+1) := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm]

-- A dyadic mass scale 2^k <= n: exact budget for all prefix groups.
theorem total_prefix_budget (k n : Nat) (hn : 2^k ≤ n) :
    dyadWeight k + (k+2)*(k+3) ≤ 10*n := by
  have hw := dyadWeight_bound k
  have hl := log_overhead_bound k
  omega

#print axioms dyadic_packing_slack
#print axioms dyadic_packing
#print axioms dyadWeight_identity
#print axioms dyadWeight_bound
#print axioms proximity_bound
#print axioms window_square
#print axioms log_overhead_bound
#print axioms total_prefix_budget
end PrefixStopping23
