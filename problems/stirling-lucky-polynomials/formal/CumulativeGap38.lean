import Std

namespace CumulativeGap38

def update (C : Nat -> Nat) (g x : Nat) : Nat :=
  if x <= g then C x - 1 else if x = g + 1 then C g else C (x - 2) + 1

def lucky (C : Nat -> Nat) (g : Nat) : Nat := if C g = 0 then 1 else 0

def suffixLucks (C : Nat -> Nat) : List Nat -> Nat
  | [] => 0
  | g :: gs => lucky C g + suffixLucks (fun x => update C g x) gs

/-- The cumulative update is monotone in the incoming state. -/
theorem update_mono (C D : Nat -> Nat) (g x : Nat)
    (hCD : forall y, C y <= D y) : update C g x <= update D g x := by
  unfold update
  by_cases h1 : x <= g
  · simp [h1]
    exact Nat.sub_le_sub_right (hCD x) 1
  · by_cases h2 : x = g + 1
    · simp [h1, h2]
      exact hCD g
    · simp [h1, h2]
      exact Nat.add_le_add_right (hCD (x - 2)) 1

/--
Moving an insertion gap to the right can only decrease the updated
cumulative-high profile, provided each new position contributes at most
one high.
-/
theorem update_gap_antitone (C : Nat -> Nat) (a b x : Nat)
    (hab : a <= b)
    (hstep : forall y, C (y + 1) <= C y + 1) :
    update C b x <= update C a x := by
  unfold update
  by_cases hxa : x <= a
  · simp [hxa, Nat.le_trans hxa hab]
  · by_cases hxb : x <= b
    · by_cases hxa1 : x = a + 1
      · have hxab : a + 1 <= b := by omega
        simp [hxa, hxb, hxa1]
        omega
      · have hxa2 : a + 2 <= x := by omega
        simp [hxa, hxb, hxa1]
        have h1 := hstep (x - 2)
        have h2 := hstep (x - 1)
        omega
    · by_cases hxb1 : x = b + 1
      · have hxa2 : a + 2 <= x := by omega
        simp [hxa, hxb, hxb1]
        have h1 := hstep (x - 2)
        omega
      · simp [hxa, hxb, hxb1]
        rfl

/-- A pointwise larger cumulative profile has no more lucky gaps. -/
theorem suffixLucks_antitone_state (C D : Nat -> Nat)
    (hCD : forall y, C y <= D y) (gaps : List Nat) :
    suffixLucks D gaps <= suffixLucks C gaps := by
  induction gaps with
  | nil => simp [suffixLucks]
  | cons g gs =>
      have hLucky : lucky D g <= lucky C g := by
        unfold lucky
        by_cases h : D g = 0
        · have hc : C g = 0 := by omega
          simp [h, hc]
        · simp [h]
      have hNext : forall y, update C g y <= update D g y := by
        intro y
        exact update_mono C D g y hCD
      simp [suffixLucks]
      exact Nat.add_le_add hLucky (ih hNext)

/--
After changing a B gap b to an earlier A gap a, the common suffix has
no more lucky steps in the target state than in the source state.
-/
theorem gap_flip_suffix (C : Nat -> Nat) (a b : Nat) (gaps : List Nat)
    (hab : a <= b)
    (hstep : forall y, C (y + 1) <= C y + 1) :
    suffixLucks (fun x => update C a x) gaps <=
      suffixLucks (fun x => update C b x) gaps := by
  apply suffixLucks_antitone_state (C := fun x => update C b x)
    (D := fun x => update C a x)
  · intro y
    exact update_gap_antitone C a b y hab hstep
  · exact gaps

#print axioms update_mono
#print axioms update_gap_antitone
#print axioms suffixLucks_antitone_state
#print axioms gap_flip_suffix

end CumulativeGap38
