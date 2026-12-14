import Init
import Lean

/- The local necessary condition for a substring of the extremal run language:
   every symbol is zero or at least three, and a zero (unless the last
   symbol of the substring) is followed by four. -/
def Good : List Nat → Prop
  | [] => True
  | [a] => a = 0 ∨ 3 ≤ a
  | a :: b :: xs => (a = 0 ∧ b = 4 ∨ 3 ≤ a) ∧ Good (b :: xs)

theorem pairThree (a b : Nat) (h : a = 0 ∧ b = 4 ∨ 3 ≤ a) : 3 ≤ a + b := by
  omega

theorem pairEquality (a b : Nat) (h : a = 0 ∧ b = 4 ∨ 3 ≤ a)
    (he : a + b = 3) : a = 3 ∧ b = 0 := by
  omega

theorem fourSeven (a b c d : Nat) (hab : a = 0 ∧ b = 4 ∨ 3 ≤ a)
    (hbc : b = 0 ∧ c = 4 ∨ 3 ≤ b) (hcd : c = 0 ∧ d = 4 ∨ 3 ≤ c) :
    7 ≤ a+b+c+d := by
  have h1 := pairThree a b hab
  have h2 := pairThree c d hcd
  by_cases hn : 7 ≤ a+b+c+d
  · exact hn
  · have he1 : a+b=3 := by omega
    have he2 : c+d=3 := by omega
    have := pairEquality a b hab he1
    have := pairEquality c d hcd he2
    omega

theorem goodTail (a : Nat) (xs : List Nat) (h : Good (a::xs)) : Good xs := by
  cases xs with
  | nil => trivial
  | cons b ys => exact h.2

theorem evenMass : (xs : List Nat) → Good xs → xs.length % 2 = 0 →
    3 * xs.length ≤ 2 * xs.sum
  | [], _, _ => by simp
  | [a], _, h => by simp at h
  | a::b::xs, h, hn => by
    have hp : a = 0 ∧ b = 4 ∨ 3 ≤ a := h.1
    have ht : Good xs := goodTail b xs h.2
    have hx : xs.length % 2 = 0 := by simp at hn; omega
    have ih := evenMass xs ht hx
    have hl := pairThree a b hp
    simp only [List.length_cons, List.sum_cons]
    omega

theorem lengthFourMass (xs : List Nat) (hg : Good xs) (hl : xs.length = 4) :
    7 ≤ xs.sum := by
  cases xs with
  | nil => simp at hl
  | cons a xs => cases xs with
    | nil => simp at hl
    | cons b xs => cases xs with
      | nil => simp at hl
      | cons c xs => cases xs with
        | nil => simp at hl
        | cons d xs =>
          have h := fourSeven a b c d hg.1 hg.2.1 hg.2.2.1
          simp only [List.sum_cons]
          omega

theorem noLongWitness (xs : List Nat) (hg : Good xs) (hpar : xs.length % 2 = 0)
    (hmin : 4 ≤ xs.length) (hcap : xs.sum ≤ xs.length + 2) : False := by
  by_cases he : xs.length = 4
  · have := lengthFourMass xs hg he
    omega
  · have := evenMass xs hg hpar
    omega

#print axioms pairThree
#print axioms pairEquality
#print axioms fourSeven
#print axioms goodTail
#print axioms evenMass
#print axioms lengthFourMass
#print axioms noLongWitness
