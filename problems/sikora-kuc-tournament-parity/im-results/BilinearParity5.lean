import Std

namespace BilinearParity5

def bx (a b : Bool) : Bool := a != b

def bxsum : List Bool -> Bool
  | [] => false
  | a :: as => bx a (bxsum as)

theorem bx_assoc (a b c : Bool) : bx (bx a b) c = bx a (bx b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem bx_comm (a b : Bool) : bx a b = bx b a := by
  cases a <;> cases b <;> decide

@[simp] theorem bx_false (a : Bool) : bx a false = a := by cases a <;> decide
@[simp] theorem false_bx (a : Bool) : bx false a = a := by cases a <;> decide
@[simp] theorem bx_self (a : Bool) : bx a a = false := by cases a <;> decide

theorem bx_cancel (a b : Bool) : bx (bx a b) b = a := by
  cases a <;> cases b <;> decide

theorem bxsum_append (l r : List Bool) : bxsum (l ++ r) = bx (bxsum l) (bxsum r) := by
  induction l with
  | nil => simp [bxsum]
  | cons a l ih => simp [bxsum, ih, bx_assoc]

-- The actual row parity changes by the XOR of its edge-reversal bits.
theorem row_flip (l : List (Bool × Bool)) :
    bxsum (l.map fun p => bx p.1 p.2) =
      bx (bxsum (l.map Prod.fst)) (bxsum (l.map Prod.snd)) := by
  induction l with
  | nil => decide
  | cons p l ih =>
    simp only [List.map_cons, bxsum, ih]
    generalize bxsum (l.map Prod.fst) = a
    generalize bxsum (l.map Prod.snd) = b
    rcases p with ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> decide

section Group
variable {G : Type} (z : G) (add : G -> G -> G)
variable (hzero : ∀ a, add a z = a)
variable (hcomm : ∀ a b, add a b = add b a)
variable (hassoc : ∀ a b c, add (add a b) c = add a (add b c))
variable (hself : ∀ a, add a a = z)

def gsum : List G -> G
  | [] => z
  | a :: as => add a (gsum as)

include hzero hcomm hassoc in
theorem gsum_append (l r : List G) : gsum z add (l ++ r) = add (gsum z add l) (gsum z add r) := by
  induction l with
  | nil => simp [gsum, hcomm z _, hzero]
  | cons a l ih => simp [gsum, ih, hassoc]

def toggle (v : G) (p : G × Bool) : G := if p.2 then add p.1 v else p.1

-- Explicit translation of a tuple by one vector in an even number of coordinates.
include hzero hcomm hassoc hself in
theorem gsum_toggle (v : G) (l : List (G × Bool)) :
    gsum z add (l.map (toggle add v)) =
      add (gsum z add (l.map Prod.fst)) (if bxsum (l.map Prod.snd) then v else z) := by
  induction l with
  | nil => simp [gsum, bxsum, hzero]
  | cons p l ih =>
    rcases p with ⟨a,t⟩
    simp only [List.map_cons, gsum, bxsum, ih, toggle]
    generalize gsum z add (l.map Prod.fst) = s
    generalize bxsum (l.map Prod.snd) = b
    cases t <;> cases b
    · simp [bx, hzero]
    · simp [bx, hassoc]
    · simp [bx, hzero]
      rw [hassoc a v s, hcomm v s, ← hassoc]
    · simp [bx, hzero]
      rw [hassoc a v (add s v), ← hassoc v s v, hcomm v s,
        hassoc s v v, hself, hzero]

-- Translation is an involution coordinatewise, hence a fibre bijection.
include hzero hassoc hself in
theorem toggle_involution (a v : G) (t : Bool) :
    toggle add v (toggle add v (a,t),t) = a := by
  cases t <;> simp [toggle, hassoc, hself, hzero]

variable (b : G -> G -> Bool)
variable (bzero : ∀ a, b a z = false)
variable (badd : ∀ a x y, b a (add x y) = bx (b a x) (b a y))

include bzero badd in
theorem b_gsum (a : G) (l : List G) : b a (gsum z add l) = bxsum (l.map (b a)) := by
  induction l with
  | nil => exact bzero a
  | cons x l ih => simp [gsum, badd, bxsum, ih]

-- A sample split at vertex a: the diagonal is removed exactly once.
include bzero badd in
theorem row_bilinear (a : G) (l r : List G) :
    bxsum ((l ++ r).map (b a)) =
      bx (b a (gsum z add (l ++ a :: r))) (b a a) := by
  rw [b_gsum z add b bzero badd a (l ++ a :: r)]
  simp only [List.map_append, List.map_cons, bxsum_append, bxsum]
  generalize bxsum (l.map (b a)) = x
  generalize bxsum (r.map (b a)) = y
  generalize b a a = t
  cases x <;> cases y <;> cases t <;> decide

-- Actual graph-row change and the characteristic-vector formula.
include bzero badd in
theorem reversed_row_characteristic (a c : G) (l r : List G)
    (hc : ∀ x, b x c = b x x) :
    bxsum ((l ++ r).map (b a)) = b a (add (gsum z add (l ++ a :: r)) c) := by
  rw [row_bilinear z add b bzero badd a l r, badd, hc]

variable (ell : G -> Bool)
variable (elladd : ∀ x y, ell (add x y) = bx (ell x) (ell y))

-- Toggling coordinates implements any chosen XOR difference word.
include elladd in
theorem toggle_profile (v : G) (hv : ell v = true) (l : List (G × Bool)) :
    (l.map (toggle add v)).map ell = l.map (fun p => bx (ell p.1) p.2) := by
  induction l with
  | nil => rfl
  | cons p l ih =>
    rcases p with ⟨a,t⟩
    simp only [List.map_cons, ih, toggle]
    cases t <;> simp [elladd, hv]

-- In the nonzero-character case, any even mask preserves the total
-- and changes the profile by that mask. This is the exact fibre transport.
include hzero hcomm hassoc hself elladd in
theorem fibre_transport (v : G) (hv : ell v = true) (l : List (G × Bool))
    (he : bxsum (l.map Prod.snd) = false) :
    gsum z add (l.map (toggle add v)) = gsum z add (l.map Prod.fst) ∧
    (l.map (toggle add v)).map ell = l.map (fun p => bx (ell p.1) p.2) := by
  constructor
  · rw [gsum_toggle z add hzero hcomm hassoc hself v l, he]
    simp [hzero]
  · exact toggle_profile add ell elladd v hv l

end Group

#print axioms row_flip
#print axioms gsum_toggle
#print axioms toggle_involution
#print axioms row_bilinear
#print axioms reversed_row_characteristic
#print axioms fibre_transport

end BilinearParity5
