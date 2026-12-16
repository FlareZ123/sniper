import Std

namespace Polygonal52

-- The pair-centre/variance change of columns cancels the simple
-- Vandermonde zero.  These are the exact scalar factors.
theorem pairTransform (a b c d h : Rat) (hh : h != 0) :
    (a+b)*((d-c)/(2*h)) - ((b-a)/(2*h))*(c+d) = (a*d-b*c)/h := by
  grind [Rat.div_def]

-- Local first derivatives of singleton and symmetric pair factors.
theorem singleFactor (s u a t : Rat) :
    (s-(u+a*t)) - (s-u) = -a*t := by grind

theorem pairFactor (s u a b t : Rat) :
    (s-(u+a*t))*(s-(u+a*t))-b*t-(s-u)*(s-u) =
      (-2*a*(s-u)-b)*t+a*a*t*t := by grind

theorem pairAtCentre (u a b t : Rat) :
    (u-(u+a*t))*(u-(u+a*t))-b*t = -b*t+a*a*t*t := by grind

-- Simultaneous one-per-side peeling gives the exact maximum count.
def peel (n : Nat) : Nat := n-1

def peelN : Nat -> Nat -> Nat
  | 0, n => n
  | k+1, n => peelN k (peel n)

theorem peel_iter (n k : Nat) : peelN k n = n-k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih =>
    rw [peelN, ih]
    unfold peel
    omega

theorem both_peeled (l r k : Nat) :
    peelN k l = 0 /\ peelN k r = 0 <-> max l r <= k := by
  rw [peel_iter, peel_iter]
  omega

-- Any admissible step removes at most one slot on a given side.
-- The initial count therefore cannot exceed the number of steps if
-- the final count is zero.
def admissible : List Nat -> Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => a <= b+1 /\ admissible (b::xs)

theorem countBound (a : Nat) (xs : List Nat) (h : admissible (a::xs)) :
    a <= (a::xs).getLast (by simp) + xs.length := by
  induction xs generalizing a with
  | nil => simp
  | cons b xs ih =>
    have hb : a <= b+1 /\ admissible (b::xs) := h
    have hb' := ih b hb.2
    have heq : (a::b::xs).getLast (by simp) = (b::xs).getLast (by simp) := by rfl
    rw [heq]
    simp only [List.length_cons]
    omega

#print axioms pairTransform
#print axioms singleFactor
#print axioms pairFactor
#print axioms pairAtCentre
#print axioms peel_iter
#print axioms both_peeled
#print axioms countBound
end Polygonal52
