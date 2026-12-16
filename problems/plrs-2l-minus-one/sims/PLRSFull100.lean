import Lean

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace PLRSFull100

-- All term indices are zero-based: h n denotes H_{n+1}.
def coeff : List Nat := [1,0,2,2,1,4,1,4,2,2,3,1,2]

-- A reverse list of the first n values of an arbitrary infinite sequence.
def historyOf (h : Nat → Nat) : Nat → List Nat
  | 0 => []
  | n+1 => h n :: historyOf h n

def next (c hist : List Nat) : Nat :=
  (List.zipWith Nat.mul c hist).sum + (if hist.length < c.length then 1 else 0)

-- Exact source definition, restricted to the intended L ≥ 2 range.
def IsPLRS (c : List Nat) (h : Nat → Nat) : Prop :=
  2 ≤ c.length ∧ 0 < c.headD 0 ∧ 0 < c.getLast?.getD 0 ∧ h 0 = 1 ∧
  (∀ n : Nat, 0 < h n) ∧
  ∀ n : Nat, h (n+1) = next c (historyOf h (n+1))

def history : Nat → List Nat
  | 0 => []
  | n+1 => if n = 0 then [1] else
      next coeff (history n) :: history n

def H (n : Nat) : Nat := (history (n+1)).headD 0

theorem history_succ (n : Nat) : history (n+1) = H n :: history n := by
  cases n with
  | zero => rfl
  | succ n => simp [H, history]

theorem history_correct (n : Nat) : history n = historyOf H n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [history_succ, ih, historyOf]

theorem historyOf_length (h : Nat → Nat) (n : Nat) : (historyOf h n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [historyOf, ih]

theorem historyOf_lag (h : Nat → Nat) (n i : Nat) (hi : i < n) :
    (historyOf h n).getD i 0 = h (n-1-i) := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => simp [historyOf, List.getD]
    | succ i =>
      have hi' : i < n := by omega
      simp only [historyOf, List.getD_cons_succ]
      rw [ih i hi']
      congr 1
      omega

theorem H_succ (n : Nat) : H (n+1) = next coeff (historyOf H (n+1)) := by
  rw [← history_correct]
  simp [H, history]

def prefixSum (h : Nat → Nat) (n : Nat) : Nat := (historyOf h n).sum

def brownGap (h : Nat → Nat) (n : Nat) : Int :=
  1 + (prefixSum h n : Int) - (h n : Int)

-- Reach h n t means t is a sum of a subset of the first n indexed terms.
-- Each step may use the newly available index zero or one times, never twice.
inductive Reach (h : Nat → Nat) : Nat → Nat → Prop where
  | empty : Reach h 0 0
  | skip {n t} : Reach h n t → Reach h (n+1) t
  | take {n t} : Reach h n t → Reach h (n+1) (t + h n)

def IsComplete (h : Nat → Nat) : Prop := ∀ t : Nat, 0 < t → ∃ n : Nat, Reach h n t

theorem mono_of_steps (f : Nat → Nat) (hs : ∀ n, f n ≤ f (n+1)) {a b : Nat} (hab : a ≤ b) : f a ≤ f b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a ≤ b
    · exact Nat.le_trans (ih h) (hs b)
    · have ha : a = b+1 := by omega
      subst a
      exact Nat.le_refl _

theorem H_mono_step (n : Nat) : H n ≤ H (n+1) := by
  rw [H_succ]
  simp only [historyOf, next, coeff, List.zipWith_cons_cons, List.sum_cons]
  rw [show Nat.mul 1 (H n) = H n from Nat.one_mul _]
  omega

theorem H_positive (n : Nat) : 0 < H n := by
  have h := mono_of_steps H H_mono_step (Nat.zero_le n)
  have h0 : H 0 = 1 := by decide
  rw [h0] at h
  omega

theorem valid : IsPLRS coeff H := by
  exact ⟨by decide, by decide, by decide, by decide, H_positive, H_succ⟩

theorem prefixSum_step (h : Nat → Nat) (n : Nat) : prefixSum h (n+1) = h n + prefixSum h n := by
  rfl

theorem prefixSum_mono (h : Nat → Nat) {a b : Nat} (hab : a ≤ b) : prefixSum h a ≤ prefixSum h b :=
  mono_of_steps (prefixSum h) (fun n => by rw [prefixSum_step]; omega) hab

theorem reach_le (h : Nat → Nat) {n t : Nat} (hr : Reach h n t) : t ≤ prefixSum h n := by
  induction hr with
  | empty => simp [prefixSum, historyOf]
  | skip hr ih => rw [prefixSum_step]; omega
  | take hr ih => rw [prefixSum_step]; omega

theorem reach_succ {h : Nat → Nat} {n t : Nat} (hr : Reach h (n+1) t) :
    Reach h n t ∨ ∃ u, Reach h n u ∧ t = u + h n := by
  cases hr with
  | skip h => exact Or.inl h
  | take h => exact Or.inr ⟨_, h, rfl⟩

theorem early_gaps : ∀ n : Fin 28, 0 ≤ brownGap H n.val := by decide

theorem sum28 : prefixSum H 28 = 211520424 := by decide

theorem term29 : H 28 = 211520426 := by decide

theorem gap29 : brownGap H 28 = -1 := by decide

theorem no_missing (n : Nat) : ¬ Reach H n 211520425 := by
  induction n with
  | zero => intro hr; cases hr
  | succ n ih =>
    intro hr
    by_cases hn : n+1 ≤ 28
    · have h1 := reach_le H hr
      have h2 := prefixSum_mono H hn
      rw [sum28] at h2
      omega
    · rcases reach_succ hr with h | ⟨u, _, hu⟩
      · exact ih h
      · have hlarge := mono_of_steps H H_mono_step (show 28 ≤ n by omega)
        rw [term29] at hlarge
        omega

theorem incomplete : ¬ IsComplete H := by
  intro h
  obtain ⟨n, hn⟩ := h 211520425 (by decide)
  exact no_missing n hn

theorem cutoff_passes : ∀ n : Nat, n+1 ≤ 2*coeff.length-1 → 0 ≤ brownGap H n := by
  intro n hn
  have hlen : coeff.length = 13 := by decide
  rw [hlen] at hn
  exact early_gaps ⟨n, by omega⟩

-- Complete logical negation of the original conjecture on L ≥ 2.
theorem refutation : ¬ (∀ (c : List Nat) (h : Nat → Nat), IsPLRS c h →
    (∀ n : Nat, n+1 ≤ 2*c.length-1 → 0 ≤ brownGap h n) → IsComplete h) := by
  intro conjecture
  exact incomplete (conjecture coeff H valid cutoff_passes)

#print axioms historyOf_lag
#print axioms valid
#print axioms early_gaps
#print axioms incomplete
#print axioms refutation

end PLRSFull100
