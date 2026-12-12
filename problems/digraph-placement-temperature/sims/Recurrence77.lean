import Std

namespace Recurrence77

-- A finite-support linear form is interpreted in the partially ordered
-- additive short-game group. Only closure of its nonnegative cone is used.
abbrev Form := Nat → Int

def basis (n : Nat) : Form := fun i => if i = n then 1 else 0
def one : Form := basis 0
def D (h : Nat) : Form := basis h

def zero : Form := fun _ => 0
def add (x y : Form) : Form := fun i => x i + y i
def sub (x y : Form) : Form := fun i => x i - y i
def mul (k : Int) (x : Form) : Form := fun i => k * x i

structure Cone where
  nonneg : Form → Prop
  zero_mem : nonneg zero
  add_mem : ∀ x y, nonneg x → nonneg y → nonneg (add x y)
  scale_mem : ∀ k x, 0 ≤ k → nonneg x → nonneg (mul k x)

def a (b : Int) : Nat → Int
  | 0 => 1
  | 1 => b
  | h+2 => b * a b (h+1) - b * a b h

def F (b : Int) (h : Nat) : Form :=
  add (sub (D (h+2)) (mul b (D (h+1)))) (mul b (D h))

def X (b : Int) (h : Nat) : Form := sub (D h) (mul (a b h) one)
def Y (b : Int) (h : Nat) : Form := sub (X b (h+1)) (mul (b-2) (X b h))

theorem X_zero (b : Int) : X b 0 = zero := by
  funext i; simp [X, D, one, a, sub, mul, zero]

theorem Y_zero (b : Int) : Y b 0 = X b 1 := by
  rw [Y, X_zero]
  funext i; simp [zero, mul, sub]

theorem X_next (b : Int) (h : Nat) :
    X b (h+1) = add (Y b h) (mul (b-2) (X b h)) := by
  funext i; simp [Y, add, sub, mul]

theorem Y_next (b : Int) (h : Nat) :
    Y b (h+1) = add (add (F b h) (mul 2 (Y b h))) (mul (b-4) (X b h)) := by
  funext i
  simp [Y, X, F, a, add, sub, mul, Int.mul_sub, Int.sub_mul, Int.mul_assoc, Nat.add_assoc]
  omega

theorem lower_bound (C : Cone) (b : Int) (hb : 4 ≤ b)
    (first : C.nonneg (X b 1)) (step : ∀ h, C.nonneg (F b h)) :
    ∀ h, C.nonneg (X b h) := by
  have both : ∀ h, C.nonneg (X b h) ∧ C.nonneg (Y b h) := by
    intro h
    induction h with
    | zero =>
      rw [X_zero, Y_zero]
      exact ⟨C.zero_mem, first⟩
    | succ h ih =>
      constructor
      · rw [X_next]
        exact C.add_mem _ _ ih.2 (C.scale_mem _ _ (by omega) ih.1)
      · rw [Y_next]
        exact C.add_mem _ _ (C.add_mem _ _ (step h) (C.scale_mem _ _ (by decide) ih.2))
          (C.scale_mem _ _ (by omega) ih.1)
  exact fun h => (both h).1

theorem a_four (h : Nat) : a 4 h = (Int.ofNat h + 1) * (2 : Int)^h := by
  induction h using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => decide
    | 1 => decide
    | k+2 =>
      rw [a, ih (k+1) (by omega), ih k (by omega)]
      simp only [Int.ofNat_eq_natCast, Int.natCast_add, Int.pow_succ]
      simp only [Int.mul_add, Int.add_mul, ← Int.mul_assoc]
      rw [show 4 * (↑k : Int) * 2 ^ k = 4 * ((↑k : Int) * 2 ^ k) by simp only [Int.mul_assoc]]
      omega

#print axioms X_zero
#print axioms Y_zero
#print axioms X_next
#print axioms Y_next
#print axioms lower_bound
#print axioms a_four

end Recurrence77
