import Std
namespace CheegerThree35
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

def bit (a : Fin 8) (i : Nat) : Bool := ((a.val / 2^i) % 2 == 1)
def cross (p q : Bool) : Nat := if p != q then 1 else 0
def cut (f : Fin 8 → Bool) (a b : Fin 8) := cross (f a) (f b)
def H (a b : Fin 8) := cross (bit a 0) (bit b 0) + cross (bit a 1) (bit b 1) + cross (bit a 2) (bit b 2)
def P (i : Nat) (a : Fin 8) : Bool := a.val == 2^i
def G (i : Nat) (a : Fin 8) : Bool := a.val == 0 || P i a
def R (a : Fin 8) : Bool := a.val == 7
def E (i : Nat) (a : Fin 8) : Bool := (a.val == 3 || a.val == 5 || a.val == 6 || R a || P i a)
def F (i : Nat) (a : Fin 8) : Bool := !(E i a)
def ind (b : Bool) : Nat := if b then 1 else 0
def sum9 (f : Nat → Fin 8 → Bool) (a b : Fin 8) := cut (f 0) a b + cut (f 1) a b + cut (f 2) a b

theorem caseOne : ∀ (a b : Fin 8) (i : Fin 3),
    cut (G i.val) a b + cut (F i.val) a b + cut R a b ≤ H a b := by decide

theorem caseTwo : ∀ (a b : Fin 8),
    sum9 P a b + sum9 G a b + sum9 E a b + 4 * cut R a b ≤ 4 * H a b := by decide

theorem countOne : ∀ (a : Fin 8) (i : Fin 3),
    ind (G i.val a) + ind (F i.val a) + ind (bit a 0) + ind (bit a 1) + ind (bit a 2) = 2 + ind (R a) := by decide

theorem countTwo : ∀ (a : Fin 8),
    ind (P 0 a) + ind (P 1 a) + ind (P 2 a) + ind (G 0 a) + ind (G 1 a) + ind (G 2 a) + ind (E 0 a) + ind (E 1 a) + ind (E 2 a) = 3 := by decide

theorem massOne : ∀ a : Fin 8,
    ind (bit a 0) + ind (bit a 1) + ind (bit a 2) ≤ 3 ∧
    ind (bit a 0) + ind (bit a 1) + ind (bit a 2) ≤ 2 + ind (R a) := by decide

theorem massTwo : ∀ a : Fin 8,
    4*(ind (bit a 0) + ind (bit a 1) + ind (bit a 2)) + 8*ind (a.val == 0) + 4*(ind (P 0 a)+ind (P 1 a)+ind (P 2 a)) = 8+4*ind (R a) := by decide

#print axioms caseOne
#print axioms caseTwo
#print axioms countOne
#print axioms countTwo
#print axioms massOne
#print axioms massTwo
end CheegerThree35
