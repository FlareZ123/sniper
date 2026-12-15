import Std

namespace Mod8Filter93

def qr2 (n : Nat) : Bool := n % 8 == 1 || n % 8 == 7

def plusOK (e k : Nat) : Bool :=
  (qr2 (1 + 2 * e * k) == (k % 2 == 0)) && qr2 (1 + 2 * e * (k + 1))

def minusOK (e k : Nat) : Bool :=
  qr2 (1 + 2 * e * k) &&
    (qr2 (1 + 2 * e * (k + 1)) == (k % 2 == 1))

theorem plus_e1_none : forall k : Fin 4, plusOK 1 k.val = false := by decide
theorem plus_e3_exact : forall k : Fin 4,
    plusOK 3 k.val = (k.val == 0 || k.val == 3) := by decide
theorem minus_e1_exact : forall k : Fin 4,
    minusOK 1 k.val = (k.val == 0 || k.val == 3) := by decide
theorem minus_e3_none : forall k : Fin 4, minusOK 3 k.val = false := by decide

theorem order_e_and_2e_divide_sixteenth_exponent (e K : Nat) (hK : 16 ∣ K) :
    e ∣ (2 * e * K) / 16 ∧ (2 * e) ∣ (2 * e * K) / 16 := by
  rcases hK with ⟨m, hm⟩
  subst K
  have h16 : 16 ∣ 16 * m := ⟨m, rfl⟩
  rw [Nat.mul_div_assoc (2 * e) h16]
  constructor
  · refine ⟨2 * m, ?_⟩
    simp [Nat.mul_left_comm, Nat.mul_comm]
  · refine ⟨m, ?_⟩
    simp [Nat.mul_left_comm, Nat.mul_comm]

def in13 (x : Fin 8) : Prop := x.val = 1 ∨ x.val = 3
def in17 (x : Fin 8) : Prop := x.val = 1 ∨ x.val = 7

theorem product13 (f c p m : Fin 8) (hf : in13 f) (hc : in13 c) (hp : in13 p)
    (h : c * p * m = f) : in13 m := by decide

theorem product17 (f c p m : Fin 8) (hf : in17 f) (hc : in17 c) (hp : in17 p)
    (h : c * p * m = f) : in17 m := by decide

#print axioms plus_e1_none
#print axioms plus_e3_exact
#print axioms minus_e1_exact
#print axioms minus_e3_none
#print axioms order_e_and_2e_divide_sixteenth_exponent
#print axioms product13
#print axioms product17

end Mod8Filter93
