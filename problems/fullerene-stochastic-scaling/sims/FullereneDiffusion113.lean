import Std

set_option warningAsError true

namespace FullereneDiffusion113

/-- Forward martingale increments along a path with a specified conditional
    mean `p`. The algebra does not require the path to be a random walk. -/
def forward {V : Type} (f p : V → Int) (x : V) : List V → Int
  | [] => 0
  | y :: ys => (f y - p x) + forward f p y ys

/-- Sum of reverse martingale increments, in chronological pair order.
    Reversing the path changes only the order of addition. -/
def reverseSum {V : Type} (f p : V → Int) (x : V) : List V → Int
  | [] => 0
  | y :: ys => (f x - p y) + reverseSum f p y ys

def endpoint {V : Type} (x : V) : List V → V
  | [] => x
  | y :: ys => endpoint y ys

/-- The forward-minus-backward sum telescopes to the increment of f + Pf.
    Universal over every finite path, not an expectation or simulation. -/
theorem reversible_path_identity {V : Type} (f p : V → Int) (x : V) (xs : List V) :
    forward f p x xs - reverseSum f p x xs =
      (f (endpoint x xs) + p (endpoint x xs)) - (f x + p x) := by
  induction xs generalizing x with
  | nil => simp [forward, reverseSum, endpoint]
  | cons y ys ih =>
    simp only [forward, reverseSum, endpoint]
    have h := ih y
    omega

/-- Splitting at a time gives the forward partial sum and suffix reverse sum. -/
theorem forward_append {V : Type} (f p : V → Int) (x : V) (xs ys : List V) :
    forward f p x (xs ++ ys) =
      forward f p x xs + forward f p (endpoint x xs) ys := by
  induction xs generalizing x with
  | nil => simp [forward, endpoint]
  | cons y zs ih =>
    simp only [List.cons_append, forward, endpoint]
    rw [ih]
    omega

theorem reverse_append {V : Type} (f p : V → Int) (x : V) (xs ys : List V) :
    reverseSum f p x (xs ++ ys) =
      reverseSum f p x xs + reverseSum f p (endpoint x xs) ys := by
  induction xs generalizing x with
  | nil => simp [reverseSum, endpoint]
  | cons y zs ih =>
    simp only [List.cons_append, reverseSum, endpoint]
    rw [ih]
    omega

/-- Exact full-horizon formula: the reverse contribution of the prefix is
    the total reverse sum minus the reverse contribution of the suffix. -/
theorem prefix_horizon_identity {V : Type} (f p : V → Int) (x : V) (xs ys : List V) :
    forward f p x xs -
      (reverseSum f p x (xs ++ ys) - reverseSum f p (endpoint x xs) ys) =
      (f (endpoint x xs) + p (endpoint x xs)) - (f x + p x) := by
  rw [reverse_append]
  have h := reversible_path_identity f p x xs
  omega

/-- The symmetrized observable differs from twice f only by p-f. -/
theorem corrector_identity (a b pa pb : Int) :
    2*(b-a) = ((b+pb)-(a+pa)) + ((b-pb)-(a-pa)) := by omega

#print axioms reversible_path_identity
#print axioms forward_append
#print axioms reverse_append
#print axioms prefix_horizon_identity
#print axioms corrector_identity

end FullereneDiffusion113
