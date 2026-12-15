import Std

namespace OddTrifference72

def dif (a b : Fin 3) : Nat := if a = b then 0 else 1

def rain (a b c : Fin 3) : Nat := if a ≠ b ∧ b ≠ c ∧ c ≠ a then 1 else 0

theorem local_parity : ∀ a b c : Fin 3,
    (dif a b + dif a c + dif b c) % 2 = rain a b c := by decide

theorem local_fourword : ∀ a b c w : Fin 3,
    rain a b c = 1 → rain a b w + rain a c w + rain b c w = 1 := by decide

def rainSum (l : List (Fin 3 × Fin 3 × Fin 3)) : Nat :=
  (l.map fun (a,b,c) => rain a b c).sum

def pairSum (l : List (Fin 3 × Fin 3 × Fin 3)) : Nat :=
  (l.map fun (a,b,c) => dif a b + dif a c + dif b c).sum

theorem word_parity (l : List (Fin 3 × Fin 3 × Fin 3)) :
    pairSum l % 2 = rainSum l % 2 := by
  induction l with
  | nil => rfl
  | cons h t ih =>
    rcases h with ⟨a,b,c⟩
    simp only [pairSum, rainSum, List.map_cons, List.sum_cons] at *
    have he := local_parity a b c
    omega

def bit1 (a : Fin 3) : Nat := if a = 1 then 0 else 1

def bit2 (a : Fin 3) : Nat := if a = 0 then 0 else 1

theorem symplectic_diff : ∀ a b : Fin 3,
  (bit1 a * bit2 b + bit2 a * bit1 b) % 2 = dif a b := by decide

theorem odd_boundary_bits : ∀ a b c : Fin 2,
    (a.val+b.val+c.val)%2=1 →
    (c.val+(a.val+c.val)*(b.val+c.val))%2=1 →
    a.val=1 ∧ b.val=1 ∧ c.val=1 := by decide

theorem restriction_color (e f g a b c : Nat)
    (h : (a+e+f)%2=1) (h0 : (a+b+c)%2=0) :
    ((e+b+g)%2 + (f+c+g)%2)%2=1 := by omega

#print axioms local_parity
#print axioms local_fourword
#print axioms word_parity
#print axioms symplectic_diff
#print axioms odd_boundary_bits
#print axioms restriction_color
end OddTrifference72
