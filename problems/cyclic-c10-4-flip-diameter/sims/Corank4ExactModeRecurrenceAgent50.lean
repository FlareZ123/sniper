import Lean

/-!
Exact arithmetic in Z[omega], omega^2 + omega + 1 = 0.
The Python companion checks every eligible mode for L <= 24. This Lean
module kernel-checks the coefficient-field identities and representative
scalar determinant recurrences from both normalization branches.
-/

structure Eisenstein where
  re : Int
  im : Int
  deriving DecidableEq, Repr

namespace Eisenstein

def add (x y : Eisenstein) : Eisenstein := ⟨x.re + y.re, x.im + y.im⟩
def neg (x : Eisenstein) : Eisenstein := ⟨-x.re, -x.im⟩
def mul (x y : Eisenstein) : Eisenstein :=
  ⟨x.re * y.re - x.im * y.im,
   x.re * y.im + x.im * y.re - x.im * y.im⟩
def smul (n : Int) (x : Eisenstein) : Eisenstein := ⟨n*x.re,n*x.im⟩
def omega : Eisenstein := ⟨0,1⟩
def one : Eisenstein := ⟨1,0⟩
def zero : Eisenstein := ⟨0,0⟩

@[simp] theorem omega_sq : mul omega omega = ⟨-1,-1⟩ := by decide
@[simp] theorem omega_cube : mul (mul omega omega) omega = one := by decide
@[simp] theorem cube_sum : add one (add omega (mul omega omega)) = zero := by decide

end Eisenstein

open Eisenstein

def scalarDetRec (N : Nat) (lam mu : Eisenstein) : Nat → Eisenstein
  | 0 => one
  | 1 => neg lam
  | 2 => add (mul lam lam) mu
  | h+3 =>
      add
        (add (neg (mul lam (scalarDetRec N lam mu (h+2))))
          (smul (Int.ofNat (h+2)) (mul mu (scalarDetRec N lam mu (h+1)))))
        (smul
          (Int.ofNat ((h+2)*(h+1)) * (Int.ofNat N - Int.ofNat h))
          (scalarDetRec N lam mu h))

/- For alpha = -1/3, R_h = 3^h D_h clears every denominator. -/
def scalarDetRecThirds (N : Nat) (lam mu : Eisenstein) : Nat → Eisenstein
  | 0 => one
  | 1 => neg lam
  | 2 => add (mul lam lam) (smul 3 mu)
  | h+3 =>
      add
        (add (neg (mul lam (scalarDetRecThirds N lam mu (h+2))))
          (smul (3 * Int.ofNat (h+2))
            (mul mu (scalarDetRecThirds N lam mu (h+1)))))
        (smul
          (27 * Int.ofNat ((h+2)*(h+1)) * (Int.ofNat N - Int.ofNat h))
          (scalarDetRecThirds N lam mu h))

/- Exact sample modes: L=4,5 use alpha=-1; L=6,9 use alpha=-1/3. -/
example : scalarDetRec 2 ⟨1,0⟩ ⟨1,0⟩ 4 = zero := by decide
example : scalarDetRec 4 ⟨2,0⟩ ⟨2,0⟩ 5 = zero := by decide
example : scalarDetRecThirds 4 ⟨3,3⟩ ⟨0,-3⟩ 6 = zero := by decide
example : scalarDetRecThirds 7 ⟨-6,-6⟩ ⟨0,6⟩ 9 = zero := by decide
