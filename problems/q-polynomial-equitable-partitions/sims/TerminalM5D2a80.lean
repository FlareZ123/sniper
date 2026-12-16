import Std.Tactic

/-- A rank word with a duplicated maximum realizes every lower rank. -/
def Reach2 (a b t : Nat) : Prop := t <= max a b ∧ (a = b ∨ t = max a b)

theorem doubledMax (h m t : Nat) (hh : h <= m) (ht : t <= m) :
    Reach2 m m t ∧ max h m = m := by
  simp [Reach2, ht, Nat.max_eq_right hh]

/-- A singleton and two independently adjustable pairs. -/
def PairSingle (a c b : Nat) : Prop := (c <= a ∧ b <= a) ∨ (a < c ∧ b = c)

theorem residualDominance {a c b : Nat} (h : PairSingle a c b) (hneq : b ≠ c) :
    max b c <= a := by
  unfold PairSingle at h
  omega

theorem coverByPairs {a b c d t0 t1 t2 t3 : Nat}
    (h0 : t0 <= a) (h1 : t1 <= b) (h2 : t2 <= c) (h3 : t3 <= d) :
    t0 <= max a b ∧ t1 <= max a b ∧ t2 <= max c d ∧ t3 <= max c d := by
  omega

theorem privateThreshold {b c a : Nat} (hc : ¬ b <= c) (ha : ¬ b <= a) :
    max a c < b := by omega

/-- A grade-six pair congruent to a nonterminal pair has a nonprincipal collision. -/
def EqPair (f : Nat → Nat) (a b c d : Nat) : Prop :=
    (f a = f c ∧ f b = f d) ∨ (f a = f d ∧ f b = f c)
theorem gradeSixCollision (f : Nat → Nat) (l h : Nat)
    (hl : 1 <= l) (hlh : l <= h) (hh : h <= 5) (e : EqPair f 5 6 l h) :
    ∃ j, 1 <= j ∧ j <= 5 ∧ f 6 = f j := by
  rcases e with e | e
  · exact ⟨h, by omega, hh, e.2⟩
  · exact ⟨l, hl, by omega, e.2⟩

theorem maximalLiftCollision (f : Nat → Nat) (l h : Nat)
    (hl : 4 <= l) (hlh : l <= h) (hh : h <= 5) (e : EqPair f 5 6 l h) :
    f 6 = f 4 ∨ f 6 = f 5 := by
  rcases e with e | e
  · have hh' : h = 4 ∨ h = 5 := by omega
    rcases hh' with h4 | h5
    · left; simpa [h4] using e.2
    · right; simpa [h5] using e.2
  · have hl' : l = 4 ∨ l = 5 := by omega
    rcases hl' with l4 | l5
    · left; simpa [l4] using e.2
    · right; simpa [l5] using e.2

theorem gradeOneCollision (f : Nat → Nat) (k l h : Nat)
    (hl : 2 <= l) (hlh : l <= h) (hh : h <= 6) (e : EqPair f 1 k l h) :
    ∃ j, 2 <= j ∧ j <= 6 ∧ f 1 = f j := by
  rcases e with e | e
  · exact ⟨l, hl, by omega, e.1⟩
  · exact ⟨h, by omega, hh, e.1⟩

/-- At least one of two pair ranks is dominated by the other. -/
theorem orientShared (a b : Nat) : a <= b ∨ b <= a := Nat.le_total a b

#print axioms doubledMax
#print axioms residualDominance
#print axioms coverByPairs
#print axioms privateThreshold
#print axioms gradeSixCollision
#print axioms maximalLiftCollision
#print axioms gradeOneCollision
#print axioms orientShared
