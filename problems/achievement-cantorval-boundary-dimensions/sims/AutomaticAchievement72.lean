import Std

/- Integer carry equations under a common radix. This verifies the finite
   arithmetic invariant, not omega-automaton complementation or real analysis. -/
theorem carry_step (b c p d : Int) (h : c = p) :
    b * c + d = b * p + d := by rw [h]

def advance (b : Int) (c : Int) (ds : List Int) : Int :=
  ds.foldl (fun x d => b*x+d) c

theorem advance_append (b c : Int) (xs ys : List Int) :
    advance b c (xs ++ ys) = advance b (advance b c xs) ys := by
  simp [advance, List.foldl_append]

theorem advance_affine (b c e : Int) (ds : List Int) :
    advance b (c+e) ds = advance b c ds + b^ds.length*e := by
  induction ds generalizing c e with
  | nil => simp [advance]
  | cons d ds ih =>
    simp only [advance, List.foldl_cons, List.length_cons]
    have he : b*(c+e)+d = (b*c+d)+b*e := by simp [Int.mul_add, Int.add_assoc, Int.add_comm, Int.add_left_comm]
    rw [he]
    change advance b ((b*c+d)+b*e) ds = advance b (b*c+d) ds + b^(ds.length+1)*e
    rw [ih, Int.pow_succ, Int.mul_assoc]

/- Given a repeated finite state, the later orbit is periodic. -/
def orbit {α : Type} (f : α → α) (a : α) : Nat → α
  | 0 => a
  | n+1 => f (orbit f a n)

theorem orbit_repeat {α : Type} (f : α → α) (a : α) (i j : Nat)
    (h : orbit f a i = orbit f a j) (k : Nat) :
    orbit f a (i+k) = orbit f a (j+k) := by
  induction k with
  | zero => simpa using h
  | succ k ih => simpa [Nat.add_succ, orbit] using congrArg f ih

theorem cut_atom_count (v S R m : Nat) (hv : 0 < v) (h : m*v + R ≤ S) :
    m ≤ (S-R)/v := by
  apply (Nat.le_div_iff_mul_le hv).mpr
  omega

#print axioms carry_step
#print axioms advance_append
#print axioms advance_affine
#print axioms orbit_repeat
#print axioms cut_atom_count
