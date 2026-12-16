import Std

/-! Algebraic support for finite-control transport.  The semigroup finiteness,
Fitting decomposition, cycle coding, automata synthesis and rank-one reduction
are proved in the manuscript, not claimed kernel-checked here. -/
namespace FiniteControlTransport31

variable {M : Type} (mul : M → M → M) (one : M)
variable (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
variable (leftId : ∀ a, mul one a = a)
variable (rightId : ∀ a, mul a one = a)

def pow (a : M) : Nat → M
  | 0 => one
  | n+1 => mul a (pow a n)

include assoc leftId rightId in
theorem transportPow (a b q : M) (h : mul q a = mul b q) (n : Nat) :
    mul q (pow mul one a n) = mul (pow mul one b n) q := by
  induction n with
  | zero => simp [pow, leftId, rightId]
  | succ n ih =>
    simp only [pow]
    rw [← assoc, h, assoc, ih, ← assoc]

def prod : List M → M
  | [] => one
  | x :: xs => mul x (prod xs)

include assoc leftId in
theorem prod_append (xs ys : List M) :
    prod mul one (xs ++ ys) = mul (prod mul one xs) (prod mul one ys) := by
  induction xs with
  | nil => simp [prod, leftId]
  | cons x xs ih => simp only [List.cons_append, prod, ih, assoc]

include assoc in
theorem swapPrefix (u v : M) (rest : List M) (h : mul u v = mul v u) :
    prod mul one (u :: v :: rest) = prod mul one (v :: u :: rest) := by
  simp only [prod]
  rw [← assoc, h, assoc]

-- A finite-state edge identity composes along the entire input word.
variable {S A : Type} (step : S → A → S) (label : S → A → M)
variable (control : S → M) (letter : A → M)

def walk (s : S) : List A → S
  | [] => s
  | a :: w => walk (step s a) w

def weights (s : S) : List A → List M
  | [] => []
  | a :: w => label s a :: weights (step s a) w

include assoc leftId rightId in
theorem telescope (h : ∀ s a,
    mul (control s) (letter a) = mul (label s a) (control (step s a)))
    (s : S) (w : List A) :
    mul (control s) (prod mul one (w.map letter)) =
      mul (prod mul one (weights step label s w)) (control (walk step s w)) := by
  induction w generalizing s with
  | nil => simp [prod, weights, walk, leftId, rightId]
  | cons a w ih =>
    simp only [List.map_cons, prod, weights, walk]
    rw [← assoc, h, assoc, ih, ← assoc]

-- Transport across two control factors follows from the individual lifts.
include assoc in
theorem composeTransport (q r x y z : M)
    (h1 : mul r x = mul y r) (h2 : mul q y = mul z q) :
    mul (mul q r) x = mul z (mul q r) := by
  rw [assoc, h1, ← assoc, h2, assoc]

#print axioms transportPow
#print axioms prod_append
#print axioms swapPrefix
#print axioms telescope
#print axioms composeTransport
end FiniteControlTransport31
