import Std
namespace OrderedDecoder88

def par (f : Nat → Bool) (xs : List Nat) : Bool :=
  xs.foldr (fun x z => f x ^^ z) false

theorem par_append (f : Nat → Bool) (xs ys : List Nat) :
    par f (xs ++ ys) = (par f xs ^^ par f ys) := by
  induction xs with
  | nil => simp [par]
  | cons x xs ih =>
    simp only [par, List.cons_append, List.foldr_cons] at *
    rw [ih]
    cases f x <;> cases List.foldr (fun x z => f x ^^ z) false xs <;>
      cases List.foldr (fun x z => f x ^^ z) false ys <;> decide

def A (B : Nat → Nat → Bool) (c d : Nat) : Bool :=
  true ^^ B c d ^^ B d c

theorem A_diag (B : Nat → Nat → Bool) (c : Nat) : A B c c = true := by
  cases h : B c c <;> simp [A,h]

theorem A_symm (B : Nat → Nat → Bool) (c d : Nat) : A B c d = A B d c := by
  cases h : B c d <;> cases h2 : B d c <;> simp [A,h,h2]

-- Actual indegree: earlier letters contribute 1+B(d,c), later letters B(c,d).
def indegreeParity (B : Nat → Nat → Bool) (c : Nat) (pre post : List Nat) : Bool :=
  par (fun d => true ^^ B d c) pre ^^ par (B c) post

theorem par_xor (f g : Nat → Bool) (xs : List Nat) :
    par (fun x => f x ^^ g x) xs = (par f xs ^^ par g xs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    change ((f x ^^ g x) ^^ par (fun x => f x ^^ g x) xs) =
      ((f x ^^ par f xs) ^^ (g x ^^ par g xs))
    rw [ih]
    cases f x <;> cases g x <;> cases par f xs <;> cases par g xs <;> decide

-- Prefix formula using the total word with the current occurrence removed.
theorem degree_prefix (B : Nat → Nat → Bool) (c : Nat) (pre post : List Nat) :
    indegreeParity B c pre post = (par (B c) (pre ++ post) ^^ par (A B c) pre) := by
  have heq : A B c = (fun x => B c x ^^ (true ^^ B x c)) := by
    funext x
    cases h : B c x <;> cases h2 : B x c <;> simp [A,h,h2]
  rw [par_append, heq, par_xor]
  unfold indegreeParity
  cases par (fun d => true ^^ B d c) pre <;> cases par (B c) post <;>
    cases par (B c) pre <;> decide

def sgn (x : Bool) : Int := if x then -1 else 1

theorem reverse_edge (a u : Bool) : sgn (a ^^ u ^^ true) = -sgn (a ^^ u) := by
  cases a <;> cases u <;> decide

-- The mod-four potential changes by the directed edge sign.
theorem potential_step (a u v : Bool) :
    (sgn a * sgn u + (if v then 2 else 0)) % 4 = sgn (a ^^ u ^^ v) % 4 := by
  cases a <;> cases u <;> cases v <;> decide

theorem endpoint_mod4 (h p : Int) :
    ((2*h+1)*(2*h+1) - 2*p*(2*h+1)) % 4 = (1-2*p) % 4 := by
  have h1 : (2*h+1)*(2*h+1)-2*p*(2*h+1) = 4*(h*h+h-p*h)+(1-2*p) := by grind
  rw [h1]
  omega

-- Numerical-radius estimate: the termwise AM-GM inequality for an oriented edge.
theorem edge_amgm (x y w : Rat) (hw : 0 ≤ w) : 2*w*x*y ≤ w*(x*x+y*y) := by
  have h : 0 ≤ (x-y)*(x-y) := by
    rcases (Rat.le_total : x ≤ y ∨ y ≤ x) with h | h
    · have h2 := Rat.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ y-x by grind)
      grind
    · exact Rat.mul_nonneg (by grind) (by grind)
  have h2 := Rat.mul_nonneg hw h
  grind

#print axioms A_diag
#print axioms A_symm
#print axioms degree_prefix
#print axioms reverse_edge
#print axioms potential_step
#print axioms endpoint_mod4
#print axioms edge_amgm
end OrderedDecoder88
