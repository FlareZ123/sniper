import Std

namespace ThresholdAgent75

structure State where
  M : Nat
  U : Nat
  deriving DecidableEq, Repr

def feasible (a b : Nat) (s : State) : Prop := a ≤ s.M ∧ b ≤ s.U

def skip (y : Nat) (s : State) : State :=
  ⟨s.M, if s.M < y then min s.U y else s.U⟩

def take (L y : Nat) (s : State) : State :=
  ⟨max s.M y, if y < s.U then L else s.U⟩

-- If the new rank differs from every old label, no old chosen maximum is y.
theorem skip_threshold (a b y : Nat) (s : State) (hne : s.M ≠ y) :
    feasible a b (skip y s) ↔
    feasible (if y < b then max a (y+1) else a) b s := by
  unfold feasible skip
  by_cases h : s.M < y <;> by_cases h' : y < b <;>
    simp [h, h', Nat.le_min, Nat.max_le] <;> omega

-- y is a true positive rank; b is at most the new sentinel.
theorem take_threshold (a b y L : Nat) (s : State)
    (_hy : 0 < y) (hb : b ≤ L) (hne : s.U ≠ y) :
    feasible a b (take L y s) ↔
    feasible (if a ≤ y then 0 else a) (min b y) s := by
  unfold feasible take
  by_cases h : y < s.U <;> by_cases h' : a ≤ y <;>
    by_cases h'' : b ≤ y <;> by_cases hm : s.M ≤ y <;>
    simp [h, h', Nat.min_def, Nat.max_def, h'', hm] <;> omega

def relabel (y x : Nat) := if x < y then x else x+1

def uncut (y x : Nat) := if y < x then x-1 else x

theorem relabel_threshold (y a x : Nat) :
    a ≤ relabel y x ↔ uncut y a ≤ x := by
  unfold relabel uncut
  by_cases h : x < y <;> by_cases h' : y < a <;> simp [h,h'] <;> omega

-- Cost/count semiring with zero as a count and no candidate as none.
abbrev Best := Option (Nat × Nat)

def merge (T : Nat) (x y : Best) : Best :=
  match x, y with
  | none, b => b
  | a, none => a
  | some (d,c), some (e,f) =>
      if d < e then some (d,c) else if e < d then some (e,f)
      else some (d,min T (c+f))

def bump (K : Nat) : Best → Best
  | none => none
  | some (d,c) => if d < K then some (d+1,c) else none

def candidates (K : Nat) (l : List Nat) := l.filter (· ≤ K)

def best (K T : Nat) (l : List Nat) : Best :=
  (candidates K l).foldr (fun d s => merge T (some (d,min T 1)) s) none

theorem cap_add_assoc (T a b c : Nat) :
    min T (min T (a+b)+c) = min T (a+min T (b+c)) := by
  simp only [Nat.min_def]
  split <;> split <;> split <;> split <;> omega

theorem merge_none (T : Nat) (x : Best) : merge T x none = x := by cases x <;> rfl

theorem merge_assoc (T : Nat) (x y z : Best) :
    merge T (merge T x y) z = merge T x (merge T y z) := by
  cases x with
  | none => rfl
  | some x =>
    cases y with
    | none => rfl
    | some y =>
      cases z with
      | none => simp only [merge_none]
      | some z =>
        obtain ⟨a,ca⟩ := x
        obtain ⟨b,cb⟩ := y
        obtain ⟨c,cc⟩ := z
        by_cases hab : a < b <;> by_cases hba : b < a <;>
          by_cases hbc : b < c <;> by_cases hcb : c < b <;>
          by_cases hac : a < c <;> by_cases hca : c < a <;>
          simp [merge,hab,hba,hbc,hcb,hac,hca,cap_add_assoc] <;> omega

theorem best_append (K T : Nat) (l r : List Nat) :
    best K T (l++r) = merge T (best K T l) (best K T r) := by
  induction l with
  | nil => simp [best,candidates,merge]
  | cons d l ih =>
    by_cases h : d ≤ K
    · simp [best,candidates,h] at ih ⊢
      rw [ih,merge_assoc]
    · simp [best,candidates,h] at ih ⊢
      exact ih

-- A capped optimum with cost at least K disappears on increment; otherwise
-- the increment is injective on costs and preserves the tied count.
theorem bump_merge (K T : Nat) (x y : Best) :
    bump K (merge T x y) = merge T (bump K x) (bump K y) := by
  cases x with
  | none => simp [merge,bump]
  | some x =>
    cases y with
    | none => cases x <;> simp [merge,bump]; split <;> rfl
    | some y =>
      obtain ⟨a,ca⟩ := x
      obtain ⟨b,cb⟩ := y
      by_cases ha : a < K <;> by_cases hb : b < K <;>
        by_cases hab : a < b <;> by_cases hba : b < a <;>
        simp [merge,bump,ha,hb,hab,hba,Nat.add_lt_add_iff_right] <;> omega

theorem best_bump (K T : Nat) (l : List Nat) :
    best K T (l.map (·+1)) = bump K (best K T l) := by
  induction l with
  | nil => rfl
  | cons d l ih =>
    by_cases h : d < K
    · have h' : d+1 ≤ K := by omega
      have h'' : d ≤ K := by omega
      simp [best,candidates,h',h''] at ih ⊢
      rw [ih,bump_merge]
      simp [bump,h]
    · have h' : ¬ d+1 ≤ K := by omega
      by_cases h'' : d ≤ K
      · simp [best,candidates,h',h''] at ih ⊢
        rw [ih,bump_merge]
        simp [bump,h,merge]
      · simpa [best,candidates,h',h''] using ih

#print axioms skip_threshold
#print axioms take_threshold
#print axioms relabel_threshold
#print axioms merge_assoc
#print axioms best_append
#print axioms best_bump
end ThresholdAgent75
