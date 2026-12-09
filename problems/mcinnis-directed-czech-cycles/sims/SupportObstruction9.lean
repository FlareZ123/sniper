import Lean

namespace SupportObstruction9

inductive Colour (k : Nat) where
  | x : Colour k
  | y : Fin k -> Colour k

inductive FirstType (k : Nat) where
  | full : FirstType k
  | star : Fin k -> FirstType k

inductive LastType (k : Nat) where
  | full : LastType k
  | omit : Fin k -> LastType k

def firstHas {k : Nat} : FirstType k -> Colour k -> Prop
  | .full, .x => False
  | .full, .y _ => True
  | .star _, .x => True
  | .star i, .y j => i = j

def lastHas {k : Nat} : LastType k -> Colour k -> Prop
  | .full, .x => False
  | .full, .y _ => True
  | .omit _, .x => True
  | .omit j, .y i => Not (i = j)

def contained {k : Nat} (a : FirstType k) (b : LastType k) : Prop :=
  forall c, firstHas a c -> lastHas b c

theorem fullToFull (k : Nat) : contained (FirstType.full : FirstType k) LastType.full := by
  intro c hc
  cases c <;> simp [firstHas, lastHas] at hc ⊢

theorem starToOmit {k : Nat} (i j : Fin k) :
    contained (FirstType.star i) (LastType.omit j) <-> Not (i = j) := by
  constructor
  · intro h
    exact h (.y i) (by simp [firstHas])
  · intro h c hc
    cases c with
    | x => trivial
    | y l =>
      have hi : i = l := hc
      subst l
      exact h

theorem fullNotOmit {k : Nat} (j : Fin k) :
    Not (contained (FirstType.full : FirstType k) (LastType.omit j)) := by
  intro h
  have hj : lastHas (LastType.omit j) (.y j) := h (.y j) (by simp [firstHas])
  exact (show Not (j = j) from hj) rfl

theorem starNotFull {k : Nat} (i : Fin k) :
    Not (contained (FirstType.star i) (LastType.full : LastType k)) := by
  intro h
  exact h .x (by simp [firstHas])

theorem residualBound (p d k r : Nat) (hr : 0 < r)
    (h : 2 * (p*k+r) <= (p+d)*k) : p < d := by
  by_cases hp : p < d
  · exact hp
  · have hd : d <= p := by omega
    have hm := Nat.mul_le_mul_right k hd
    rw [Nat.add_mul] at h
    omega

theorem gapAbove (num den a b : Nat) (hgt : 2*den < num)
    (h : num*b <= (2*b+a)*den) : b <= a*den := by
  have hm := Nat.mul_le_mul_right b (show 2*den+1 <= num by omega)
  simp only [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at hm h
  rw [Nat.mul_comm den b] at hm
  omega

theorem gapBelow (num den a b : Nat) (hlt : num < 2*den)
    (h : (2*b)*den <= num*b + a*den) : b <= a*den := by
  have hm := Nat.mul_le_mul_right b (show num+1 <= 2*den by omega)
  simp only [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at hm h
  rw [Nat.mul_comm den b] at hm
  omega

#print axioms fullToFull
#print axioms starToOmit
#print axioms fullNotOmit
#print axioms starNotFull
#print axioms residualBound
#print axioms gapAbove
#print axioms gapBelow
end SupportObstruction9
