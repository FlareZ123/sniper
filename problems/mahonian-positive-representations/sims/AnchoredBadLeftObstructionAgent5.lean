import Std

namespace AnchoredBadLeftObstruction

def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n+n

theorem pairs_ge (c : Nat) : c ≤ pairs c+1 := by
  induction c with
  | zero => simp [pairs]
  | succ c ih =>
    cases c with
    | zero => simp [pairs]
    | succ k => simp [pairs] at * <;> omega

theorem pairs_strict (c : Nat) (hc : 3 ≤ c) : c < pairs c+1 := by
  induction c with
  | zero => omega
  | succ c ih =>
    have hp := pairs_ge c
    simp [pairs]
    omega

theorem pairs_equality (c : Nat) : pairs c+1=c ↔ c=1 ∨ c=2 := by
  constructor
  · intro h
    by_cases hc : 3 ≤ c
    · have hp := pairs_strict c hc; omega
    · cases c with
      | zero => simp [pairs] at h
      | succ k => omega
  · intro h
    rcases h with h | h <;> subst c <;> decide

def score (B d C J T : Nat) : Int :=
  (B : Int)+d+1-2*(C : Int)-2*(J : Int)+2*(T : Int)

/-- Lower bound from the crossing-pair injection and first-edge charge. -/
theorem score_nonneg (B d C J T : Nat)
    (hJ : J≤1) (hd : C+J≤d) (hB : pairs C+J*C≤B) :
    0≤score B d C J T := by
  have hp := pairs_ge C
  by_cases hj : J=0
  · subst J; simp [score] at *; omega
  · have hj1 : J=1 := by omega
    subst J; simp [score] at *; omega

/-- Upper bound by unused earlier slots, with the first-pair slack when
    neither crossing penalty nor first-descent penalty is present. -/
theorem score_range (B d C J T N : Nat)
    (h : B+d+2*T≤N) (hs : C+J=0 → B+d+2*T+1≤N) :
    score B d C J T≤(N : Int) := by
  by_cases hz : C+J=0
  · have hs' := hs hz; simp [score]; omega
  · simp [score]; omega

theorem score_no_max (B d C J T N : Nat)
    (h : B+d+2*T≤N) (hs : C+J=0 → B+d+2*T+2≤N) :
    score B d C J T < (N : Int) := by
  by_cases hz : C+J=0
  · have hs' := hs hz; simp [score]; omega
  · simp [score]; omega

/-- Exact zero forces equality in the two lower-bound injections. -/
theorem zero_case (B d C : Nat) (hd : C≤d) (hB : pairs C≤B)
    (hz : score B d C 0 0=0) :
    (C=1 ∨ C=2) ∧ d=C ∧ B=pairs C := by
  have hp := pairs_ge C
  simp [score] at hz
  have he : pairs C+1=C := by omega
  exact ⟨(pairs_equality C).mp he, by omega, by omega⟩

end AnchoredBadLeftObstruction

#print axioms AnchoredBadLeftObstruction.pairs_ge
#print axioms AnchoredBadLeftObstruction.pairs_strict
#print axioms AnchoredBadLeftObstruction.pairs_equality
#print axioms AnchoredBadLeftObstruction.score_nonneg
#print axioms AnchoredBadLeftObstruction.score_range
#print axioms AnchoredBadLeftObstruction.score_no_max
#print axioms AnchoredBadLeftObstruction.zero_case
