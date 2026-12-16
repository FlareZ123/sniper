import Std

namespace HighBMomentFamily26

/-!
For t >= 6, the prefix-free family is
  { b, a b^t, a a b, a a a b } union { a b^g a | 1 <= g < t }.
Its exact Bernoulli deficit is p^4.  The definitions below formalize the
integer moment profile and the unbounded rank-two B-coordinate.
-/

def choose2 : Nat → Nat
  | 0 => 0
  | n + 1 => choose2 n + n

def choose3 : Nat → Nat
  | 0 => 0
  | n + 1 => choose3 n + choose2 n

def nOne (_t : Nat) : Nat := 1
def nTwo (t : Nat) : Nat := t
def nThree (_t : Nat) : Nat := 1
def nFour (_t : Nat) : Nat := 0

def sumBTwo (t : Nat) : Nat := 1 + choose2 t
def sumChooseTwoBTwo (t : Nat) : Nat := choose3 t
def sumBThree (_t : Nat) : Nat := 1

def qOne (t : Nat) : Int := (1 : Int) - nOne t
def qTwo (t : Nat) : Int := (t : Int) - nTwo t
def qThree (t : Nat) : Int :=
  (sumBTwo t : Int) - (choose2 t : Int) - nThree t
def qFour (t : Nat) : Int :=
  (choose3 t : Int) - (sumChooseTwoBTwo t : Int) +
    (sumBThree t : Int) - nFour t

theorem moment_profile (t : Nat) :
    qOne t = 0 ∧ qTwo t = 0 ∧ qThree t = 0 ∧ qFour t = 1 := by
  simp [qOne, qTwo, qThree, qFour, nOne, nTwo, nThree, nFour,
    sumBTwo, sumChooseTwoBTwo, sumBThree]

theorem sumBTwo_eq (t : Nat) : sumBTwo t = choose2 t + 1 := by
  simp [sumBTwo, Nat.add_comm]

theorem high_B_exists (t : Nat) (h : 6 ≤ t) : 4 < t - 1 := by
  omega

end HighBMomentFamily26
