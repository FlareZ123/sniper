import Std.Tactic

/-!
Finite Gaussian residue identities used by the Awan auxiliary-prime sieve.
This file certifies the fixed base computations in F_7[i]; the universal
exponent-class argument is given algebraically in the accompanying manuscript.
-/

structure G7 where
  re : Fin 7
  im : Fin 7
  deriving DecidableEq, Repr

def f7 (n : Nat) : Fin 7 := ⟨n % 7, Nat.mod_lt _ (by decide)⟩
def add7 (a b : Fin 7) : Fin 7 := f7 (a.val + b.val)
def sub7 (a b : Fin 7) : Fin 7 := f7 (a.val + 7 - b.val)
def mul7 (a b : Fin 7) : Fin 7 := f7 (a.val * b.val)

def gmul7 (z w : G7) : G7 :=
  ⟨sub7 (mul7 z.re w.re) (mul7 z.im w.im),
   add7 (mul7 z.re w.im) (mul7 z.im w.re)⟩

def gone7 : G7 := ⟨f7 1, f7 0⟩

def gpow7 (z : G7) : Nat → G7
  | 0 => gone7
  | n + 1 => gmul7 (gpow7 z n) z

def pi13 : G7 := ⟨f7 3, f7 2⟩
def pi17 : G7 := ⟨f7 1, f7 4⟩
def pi73 : G7 := ⟨f7 3, f7 1⟩
def pi29 : G7 := ⟨f7 5, f7 2⟩

theorem pi13_sq : gpow7 pi13 2 = ⟨f7 5, f7 5⟩ := by decide
theorem pi13_four : gpow7 pi13 4 = ⟨f7 0, f7 1⟩ := by decide
theorem pi17_sq : gpow7 pi17 2 = ⟨f7 6, f7 1⟩ := by decide
theorem pi17_four : gpow7 pi17 4 = ⟨f7 0, f7 5⟩ := by decide
theorem pi73_sq : gpow7 pi73 2 = ⟨f7 1, f7 6⟩ := by decide
theorem pi73_four : gpow7 pi73 4 = ⟨f7 0, f7 5⟩ := by decide
theorem pi29_sq : gpow7 pi29 2 = ⟨f7 0, f7 6⟩ := by decide
theorem pi29_four : gpow7 pi29 4 = ⟨f7 6, f7 0⟩ := by decide
theorem pi29_eight : gpow7 pi29 8 = gone7 := by decide
