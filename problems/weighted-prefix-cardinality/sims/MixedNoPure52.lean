import Std

namespace MixedNoPure52

abbrev Word := List Bool
abbrev Code := Word → Prop
def Factors (C : Code) (xs : List Word) : Prop := ∀ w ∈ xs, C w
def UD (C : Code) : Prop := ∀ xs ys, Factors C xs → Factors C ys → xs.flatten = ys.flatten → xs = ys

def aab : Word := [true,true,false]
def baa : Word := [false,true,true]
def aba : Word := [true,false,true]
def aaba : Word := [true,true,false,true]
def abaa : Word := [true,false,true,true]

theorem collision_forward (C : Code) (h : UD C)
    (ha : C aab) (hb : C aba) (hc : C aaba) : False := by
  have he := h [aab,aaba] [aaba,aba]
    (by simpa [Factors] using And.intro ha hc)
    (by simpa [Factors] using And.intro hc hb) rfl
  have hn : [aab,aaba] ≠ [aaba,aba] := by decide
  exact hn he

theorem collision_reverse (C : Code) (h : UD C)
    (ha : C baa) (hb : C aba) (hc : C abaa) : False := by
  have he := h [abaa,baa] [aba,abaa]
    (by simpa [Factors] using And.intro hc ha)
    (by simpa [Factors] using And.intro hb hc) rfl
  have hn : [abaa,baa] ≠ [aba,abaa] := by decide
  exact hn he

theorem first_positive (q m : Int) (hq : 0 ≤ q) (hm : m ≤ 3)
    (he : ¬ (q = 0 ∧ m = 3)) : 1 ≤ 3 + q - m := by omega

theorem degree_two (q1 q2 m1 m2 h1 : Int)
    (hpos : 1 ≤ h1) (hstep : h1 = 3 + q1 - m1)
    (hcount : m1 + m2 ≤ 6) (hq : q2 ≤ q1 + 1)
    (hstock : 2 + h1 ≤ q2 + 1) : 0 ≤ 3*h1 + q2 - m2 := by omega

theorem degree_three (h1 h2 q3 : Int) (ha : 1 ≤ h1) (hb : 0 ≤ h2)
    (hc : q3 ≤ 4) : ¬ (4 + 2*h1 + h2 ≤ q3 + 1) := by omega

theorem pow_stock_aux (n : Nat) : 2^(n+3) > n+6 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show n+1+3 = n+3+1 by omega, Nat.pow_succ]
    omega

theorem pow_stock (s : Nat) (hs : 4 ≤ s) : 2^(s-1) > s+2 := by
  have h := pow_stock_aux (s-4)
  rw [show s-4+3 = s-1 by omega, show s-4+6 = s+2 by omega] at h
  exact h

#print axioms collision_forward
#print axioms collision_reverse
#print axioms first_positive
#print axioms degree_two
#print axioms degree_three
#print axioms pow_stock

end MixedNoPure52
