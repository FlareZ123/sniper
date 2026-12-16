import Std
namespace Microcanonical33

-- Rational algebra underlying the squared Hellinger stock certificate.
theorem triangular_identity (x y : Rat) :
    2*(x*x+y*y)*(x-y)*(x-y) - (x*x-y*y)*(x*x-y*y)
      = (x-y)*(x-y)*(x-y)*(x-y) := by grind

-- Factorization of the probability of a literal prefix and its completion.
def wt (p q : Rat) : List Bool -> Rat
  | [] => 1
  | x :: xs => (if x then p else q) * wt p q xs

theorem weight_append (p q : Rat) (u v : List Bool) :
    wt p q (u ++ v) = wt p q u * wt p q v := by
  induction u with
  | nil => simp [wt]
  | cons x xs ih => simp [wt, ih, Rat.mul_assoc]

def aCount : List Bool -> Nat
  | [] => 0
  | x :: xs => (if x then 1 else 0) + aCount xs

theorem rank_append (u v : List Bool) :
    aCount (u ++ v) = aCount u + aCount v := by
  induction u with
  | nil => simp [aCount]
  | cons x xs ih => simp [aCount, ih, Nat.add_assoc]

theorem finite_boundary (i j K N : Nat) (hi : i <= K) (hj : j <= K)
    (hN : 2*K < N) : i+j < N := by omega

-- Transfer from a bias deficit to a normalized squared-root gap.
theorem half_deficit (F G eta : Rat) (hF : F <= 1)
    (h1 : 1-G >= eta) (h2 : 1-F <= eta/2) : F-G >= eta/2 := by grind

#print axioms triangular_identity
#print axioms weight_append
#print axioms rank_append
#print axioms finite_boundary
#print axioms half_deficit
end Microcanonical33
