import Std
set_option warningAsError true
namespace FullereneParity78

-- A graph path in the canonical bipartite double cover flips sheet at
-- every step. This is the finite algebra, not the topological gluing.
def flipWalk : Nat → Bool → Bool
  | 0, b => b
  | n+1, b => !(flipWalk n b)

theorem flipWalk_parity (n : Nat) (b : Bool) :
    flipWalk n b = if n%2=0 then b else !b := by
  induction n with
  | zero => simp [flipWalk]
  | succ n ih =>
    simp only [flipWalk, ih]
    by_cases h : n%2=0
    · have h' : (n+1)%2≠0 := by omega
      simp [h,h']
    · have h' : (n+1)%2=0 := by omega
      simp [h,h']

theorem odd_closed_walk_mismatch (m d : Nat) (h : (m+d)%2=1) :
    m%2 ≠ d%2 := by omega

theorem mismatch_from_sheet_flip (m d : Nat)
    (h : flipWalk (m+d) false = true) : m%2 ≠ d%2 := by
  rw [flipWalk_parity] at h
  by_cases h' : (m+d)%2=0
  · simp [h'] at h
  · omega

-- On the double cover (v,s)--(w,!s), even and odd lifts carry the
-- adjacency operator A and -A, respectively. Integer-valued exact
-- formulas extend by the same additive-group calculation over reals.
def adj {V : Type} (nb : V → List V) (f : V → Int) (v : V) : Int :=
  ((nb v).map f).sum

def evenLift {V : Type} (f : V → Int) (v : V × Bool) : Int := f v.1

def oddLift {V : Type} (f : V → Int) (v : V × Bool) : Int :=
  if v.2 then -(f v.1) else f v.1

def liftNeighbors {V : Type} (nb : V → List V) (v : V × Bool) : List (V × Bool) :=
  (nb v.1).map fun w => (w,!v.2)

theorem even_adjacency {V : Type} (nb : V → List V) (f : V → Int) (v : V × Bool) :
    adj (liftNeighbors nb) (evenLift f) v = evenLift (adj nb f) v := by
  simp [adj, liftNeighbors, evenLift, List.map_map, Function.comp_def]

private theorem sum_neg {V : Type} (f : V → Int) (xs : List V) :
    (xs.map (fun x => -f x)).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih]; omega

theorem odd_adjacency {V : Type} (nb : V → List V) (f : V → Int) (v : V × Bool) :
    adj (liftNeighbors nb) (oddLift f) v = -(oddLift (adj nb f) v) := by
  rcases v with ⟨v,b⟩
  cases b <;> simp [adj, liftNeighbors, oddLift, List.map_map, Function.comp_def, sum_neg]

#print axioms flipWalk_parity
#print axioms odd_closed_walk_mismatch
#print axioms mismatch_from_sheet_flip
#print axioms even_adjacency
#print axioms odd_adjacency
end FullereneParity78
