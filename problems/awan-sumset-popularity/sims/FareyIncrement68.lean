import Std

/-! Discrete arithmetic core for the Farey insertion formula and exposure reversal.
The analytic counting theorem and unimodular fan deletion are proved separately. -/

def posPart (a : Int) : Int := max 0 a

def joinPart (a b : Int) : Int := max 0 (max a b)

theorem mediant_join_sum (a b : Int) :
    joinPart a (a+b) + joinPart b (a+b) =
      posPart a + posPart b + posPart (a+b) := by
  unfold joinPart posPart
  omega

theorem mediant_triple_join (a b : Int) :
    max 0 (max a (max b (a+b))) = posPart a + posPart b := by
  unfold posPart
  omega

theorem increment_cancels (G : Int → Int) (a b c x y : Int)
    (hs : x+y=a+b+c) (hx : x=c) :
    G c - G x - G y + G (a+b) = 0 := by
  have hy : y=a+b := by omega
  rw [hx, hy]
  omega

theorem argument_recovery (X Y Z W s t : Int)
    (he : X+W=Y+Z) (h1 : s=X-Y) (h2 : t=X-Z) :
    X=W+s+t ∧ Y=W+t ∧ Z=W+s := by omega

/-! Coordinatewise reversal, formulated directly in the composition fiber. -/

def unitAt (i l : Nat) : Int := if l = i then 1 else 0
def Nonneg (x : Nat → Int) : Prop := ∀ l, 0 ≤ x l

theorem reverse_competitor_nonneg (z : Nat → Int) (i j : Nat)
    (hn : Nonneg z) (hj : 0 < z j) :
    Nonneg (fun l => z l + unitAt i l - unitAt j l) := by
  intro l
  have h := hn l
  by_cases hjl : l = j
  · subst l
    by_cases hij : j = i
    · subst j
      simp [unitAt]
      omega
    · simp [unitAt, hij]
      omega
  · by_cases hi : l = i
    · subst l
      simp [unitAt, hjl]
      have hn0 := hn i
      omega
    · simp [unitAt, hi, hjl]
      exact h

theorem reverse_competitor_positive (z : Nat → Int) (i j : Nat)
    (hn : Nonneg z) (hij : i ≠ j) :
    0 < z i + unitAt i i - unitAt j i := by
  have h := hn i
  simp [unitAt, hij]
  omega

theorem reverse_difference_transport (x d z : Nat → Int) (i j : Nat) :
    (fun l => x l - unitAt j l - (z l + unitAt i l - unitAt j l)) =
    (fun l => (x l - d l - unitAt i l - z l) + d l) := by
  funext l
  omega

theorem reverse_twice (x d : Nat → Int) :
    (fun l => x l - d l - (-d l)) = x := by
  funext l
  omega

#print axioms mediant_join_sum
#print axioms mediant_triple_join
#print axioms increment_cancels
#print axioms argument_recovery
#print axioms reverse_competitor_nonneg
#print axioms reverse_competitor_positive
#print axioms reverse_difference_transport
#print axioms reverse_twice
