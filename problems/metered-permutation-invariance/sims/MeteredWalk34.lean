import Std
import Lean

namespace Metered34

/-- Prefix counts C(i) of preferences in the i highest sites.
    Overflow before attaining slack t is the obstruction. -/
def Bad (t n : Nat) (C : Nat → Nat) : Prop :=
  ∃ k, k ≤ n ∧ k < C k ∧ ∀ i, i < k → C i ≤ i ∧ i < t + C i

theorem first_overflow (C : Nat → Nat) (k : Nat) (hk : k < C k) :
    ∃ j, j ≤ k ∧ j < C j ∧ ∀ i, i < j → C i ≤ i := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : ∃ i, i < k ∧ i < C i
    · obtain ⟨i, hi, hov⟩ := h
      obtain ⟨j, hj, hj', hall⟩ := ih i hi hov
      exact ⟨j, by omega, hj', hall⟩
    · exact ⟨k, by omega, hk, fun i hi => by
        by_cases hc : C i ≤ i
        · exact hc
        · exact False.elim (h ⟨i, hi, by omega⟩)⟩

theorem bad_monotone {t n : Nat} {C D : Nat → Nat}
    (hCD : ∀ i, i ≤ n → C i ≤ D i) (h : Bad t n C) : Bad t n D := by
  obtain ⟨k, hk, hov, hprev⟩ := h
  have hd : k < D k := by have := hCD k hk; omega
  obtain ⟨j, hj, hjov, hjprev⟩ := first_overflow D k hd
  refine ⟨j, by omega, hjov, ?_⟩
  intro i hi
  have h1 := (hprev i (by omega)).2
  have h2 := hCD i (by omega)
  exact ⟨hjprev i hi, by omega⟩

/-- Trim the first overflowing site to one excess car, and discard lower sites. -/
def trim (C : Nat → Nat) (k i : Nat) : Nat :=
  if i < k then C i else k+1

theorem trim_properties {t n k : Nat} {C : Nat → Nat}
    (hk : k ≤ n) (hov : k < C k)
    (hprev : ∀ i, i < k → C i ≤ i ∧ i < t+C i)
    (hmono : ∀ i j, i ≤ j → C i ≤ C j) :
    Bad t n (trim C k) ∧ trim C k n = k+1 ∧
    (∀ i, trim C k i ≤ C i) ∧
    (∀ i j, i ≤ j → trim C k i ≤ trim C k j) := by
  refine ⟨⟨k, hk, ?_, ?_⟩, ?_, ?_, ?_⟩
  · simp [trim]
  · intro i hi
    simpa [trim, hi] using hprev i hi
  · simp [trim, show ¬ n < k by omega]
  · intro i
    by_cases hi : i < k
    · simp [trim, hi]
    · have h := hmono k i (by omega)
      simp [trim, hi]
      omega
  · intro i j hij
    by_cases hi : i < k
    · by_cases hj : j < k
      · simpa [trim, hi, hj] using hmono i j hij
      · have h := (hprev i hi).1
        simp [trim, hi, hj]
        omega
    · have hj : ¬ j < k := by omega
      simp [trim, hi, hj]

/-- Every proper submultiset of a trimmed obstruction is classical-safe. -/
theorem deletion_classically_safe {n k : Nat} {C E : Nat → Nat}
    (_hk : k ≤ n)
    (hprev : ∀ i, i < k → C i ≤ i)
    (hsub : ∀ i, i ≤ n → E i ≤ trim C k i)
    (hstrict : E n < k+1)
    (hmono : ∀ i j, i ≤ j → E i ≤ E j) :
    ∀ i, i ≤ n → E i ≤ i := by
  intro i hi
  by_cases hik : i < k
  · have h := hsub i hi
    simp [trim, hik] at h
    exact Nat.le_trans h (hprev i hik)
  · have h := hmono i n hi
    omega

def Bounded (t h : Int) : List Int → Prop
  | [] => 0 ≤ h ∧ h ≤ t
  | d :: ds => 0 ≤ h ∧ h ≤ t ∧ Bounded t (h+d) ds

theorem downs_bounded (t h : Int) (c : Nat)
    (hlo : (c : Int) ≤ h) (hhi : h ≤ t) :
    Bounded t h (List.replicate c (-1)) := by
  induction c generalizing h with
  | zero => simp [Bounded]; omega
  | succ c ih =>
    rw [List.replicate_succ]
    simp only [Bounded]
    exact ⟨by omega, hhi, ih (h-1) (by omega) (by omega)⟩

/-- Each prefix-count step is an up-step followed by down-steps. -/
theorem block_bounded (t h : Int) (c : Nat)
    (hlo : 0 ≤ h) (hhi : h+1 ≤ t) (hend : (c : Int) ≤ h+1) :
    Bounded t h (1 :: List.replicate c (-1)) := by
  exact ⟨hlo, by omega, downs_bounded t (h+1) c hend hhi⟩

/-- Remove the final down-step of the overflowing block: height zero. -/
theorem final_block (t : Int) (h c : Nat)
    (ht : (h : Int)+1 ≤ t) (hc : c = h+2) :
    Bounded t h (1 :: List.replicate (c-1) (-1)) ∧
    (h : Int)+1-(c-1 : Nat) = 0 := by
  exact ⟨block_bounded t h (c-1) (by omega) ht (by omega), by omega⟩

#print axioms first_overflow
#print axioms bad_monotone
#print axioms trim_properties
#print axioms deletion_classically_safe
#print axioms downs_bounded
#print axioms block_bounded
#print axioms final_block

end Metered34
