import Std

/-! Independent finite checks for Olshanskii Q4/Q5 and the associative
    radical-path companion.  No mathlib, no new axioms. -/
namespace VarietyGrowthAgent19

local instance : Std.Commutative (fun a b : Bool => a ^^ b) := ⟨Bool.xor_comm⟩

-- The mod-3 word projector. The sign bit means the exponent +1 when true
-- and -1 when false. Its output agrees with 2(1 + epsilon alpha)a mod 3.
def signExp (s : Bool) : Fin 3 := if s then 1 else 2

def project (desired actual : Bool) (a : Fin 3) : Fin 3 :=
  2 * (a + signExp desired * (signExp actual * a))

theorem project_spec (desired actual : Bool) (a : Fin 3) :
    project desired actual a = if desired = actual then a else 0 := by
  revert desired actual a
  decide

def projects (pairs : List (Bool × Bool)) (a : Fin 3) : Fin 3 :=
  pairs.foldl (fun x p => project p.1 p.2 x) a

theorem projects_spec (pairs : List (Bool × Bool)) (a : Fin 3) :
    projects pairs a = if pairs.all (fun p => p.1 == p.2) then a else 0 := by
  induction pairs generalizing a with
  | nil => simp [projects]
  | cons p ps ih =>
    simp only [projects, List.foldl_cons, List.all_cons]
    change projects ps (project p.1 p.2 a) = _
    rw [ih, project_spec]
    by_cases h : p.1 = p.2
    · simp [h]
    · simp [h]

-- A literal 3x3 upper triangular matrix over F_2, with a switch that kills
-- only the radical product E12 E23. False is the split extension.
structure Tri where
  d1 : Bool
  d2 : Bool
  d3 : Bool
  u12 : Bool
  u23 : Bool
  u13 : Bool
  deriving DecidableEq, Repr

def zero : Tri := ⟨false,false,false,false,false,false⟩
def add (a b : Tri) : Tri :=
  ⟨a.d1 ^^ b.d1, a.d2 ^^ b.d2, a.d3 ^^ b.d3,
   a.u12 ^^ b.u12, a.u23 ^^ b.u23, a.u13 ^^ b.u13⟩
def mul (chain : Bool) (a b : Tri) : Tri :=
  ⟨a.d1 && b.d1, a.d2 && b.d2, a.d3 && b.d3,
   (a.d1 && b.u12) ^^ (a.u12 && b.d2),
   (a.d2 && b.u23) ^^ (a.u23 && b.d3),
   (a.d1 && b.u13) ^^ (a.u13 && b.d3) ^^ (chain && a.u12 && b.u23)⟩

theorem tri_eq (a b : Tri)
    (h1 : a.d1 = b.d1) (h2 : a.d2 = b.d2) (h3 : a.d3 = b.d3)
    (h4 : a.u12 = b.u12) (h5 : a.u23 = b.u23) (h6 : a.u13 = b.u13) : a = b := by
  cases a; cases b; simp_all

theorem tri_assoc (chain : Bool) (a b c : Tri) :
    mul chain (mul chain a b) c = mul chain a (mul chain b c) := by
  apply tri_eq <;> simp only [mul, Bool.and_xor_distrib_left, Bool.and_xor_distrib_right] <;> ac_rfl

theorem tri_left_distrib (chain : Bool) (a b c : Tri) :
    mul chain a (add b c) = add (mul chain a b) (mul chain a c) := by
  apply tri_eq <;> simp only [mul, add, Bool.and_xor_distrib_left] <;> ac_rfl

theorem tri_right_distrib (chain : Bool) (a b c : Tri) :
    mul chain (add a b) c = add (mul chain a c) (mul chain b c) := by
  apply tri_eq <;> simp only [mul, add, Bool.and_xor_distrib_left, Bool.and_xor_distrib_right] <;> ac_rfl

def e1 : Tri := ⟨true,false,false,false,false,false⟩
def e2 : Tri := ⟨false,true,false,false,false,false⟩
def e3 : Tri := ⟨false,false,true,false,false,false⟩
def e12 : Tri := ⟨false,false,false,true,false,false⟩
def e23 : Tri := ⟨false,false,false,false,true,false⟩
def e13 : Tri := ⟨false,false,false,false,false,true⟩
def es : Fin 3 → Tri := fun i => if i = 0 then e1 else if i = 1 then e2 else e3

theorem tri_idempotent (chain : Bool) (i : Fin 3) : mul chain (es i) (es i) = es i := by
  revert chain i; decide

theorem tri_orthogonal (chain : Bool) (i j : Fin 3) (h : i ≠ j) :
    mul chain (es i) (es j) = zero := by
  revert chain i j; decide

def path3 (chain : Bool) (i j k : Fin 3) (a b : Tri) : Tri :=
  mul chain (mul chain (mul chain (mul chain (es i) a) (es j)) b) (es k)

theorem full_path_witness : path3 true 0 1 2 e12 e23 = e13 := by decide

theorem full_path_nonzero : path3 true 0 1 2 e12 e23 ≠ zero := by decide

theorem split_pair_witness : mul false (mul false e1 e12) e2 ≠ zero := by decide

theorem split_no_distinct_triple (i j k : Fin 3) (a b : Tri)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    path3 false i j k a b = zero := by
  -- First reduce the finite index possibilities, then prove the arbitrary
  -- matrix-entry identity symbolically.
  have split : ∀ i : Fin 3, i = 0 ∨ i = 1 ∨ i = 2 := by decide
  rcases split i with rfl | rfl | rfl <;>
    rcases split j with rfl | rfl | rfl <;>
    rcases split k with rfl | rfl | rfl <;>
    first | contradiction | (apply tri_eq <;> simp [path3, es, e1, e2, e3, zero, mul])

-- The quotient kills E13. The full and split multiplications coincide
-- after projection, and E13 is square-zero with the same two-sided action.
def kill13 (a : Tri) : Tri := {a with u13 := false}
def inN (a : Tri) : Prop := a.d1 = false ∧ a.d2 = false ∧ a.d3 = false ∧
  a.u12 = false ∧ a.u23 = false

theorem quotient_same (a b : Tri) : kill13 (mul true a b) = kill13 (mul false a b) := by
  rfl

theorem N_square_zero (chain : Bool) (a b : Tri) (ha : inN a) (hb : inN b) :
    mul chain a b = zero := by
  rcases ha with ⟨h1,h2,h3,h4,h5⟩
  rcases hb with ⟨g1,g2,g3,g4,g5⟩
  apply tri_eq <;> simp [mul, zero, h1,h2,h3,h4,h5,g1,g2,g3,g4,g5]

theorem N_left_action_same (a b : Tri) (hb : inN b) : mul true a b = mul false a b := by
  rcases hb with ⟨g1,g2,g3,g4,g5⟩
  apply tri_eq <;> simp [mul,g5]

theorem N_right_action_same (a b : Tri) (ha : inN a) : mul true a b = mul false a b := by
  rcases ha with ⟨h1,h2,h3,h4,h5⟩
  apply tri_eq <;> simp [mul,h4]

-- An arbitrary product of factors with individual masks. This is the
-- literal support argument in the general ring lower bound. Constants have
-- mask true; an idempotent selector has mask true precisely on its target.
def unmaskedProduct {A : Type} (mul : A → A → A) (one : A)
    (xs : List (Bool × A)) : A :=
  xs.foldr (fun p y => mul p.2 y) one

def maskedProduct {A : Type} (mul : A → A → A) (zero one : A)
    (xs : List (Bool × A)) : A :=
  xs.foldr (fun p y => mul (if p.1 then p.2 else zero) y) one

theorem masked_product_spec {A : Type} (mul : A → A → A) (zero one : A)
    (leftZero : ∀ a, mul zero a = zero) (rightZero : ∀ a, mul a zero = zero)
    (xs : List (Bool × A)) :
    maskedProduct mul zero one xs =
      if xs.all Prod.fst then unmaskedProduct mul one xs else zero := by
  induction xs with
  | nil => simp [maskedProduct, unmaskedProduct]
  | cons p xs ih =>
    cases p with
    | mk b a =>
      cases b
      · simp [maskedProduct, unmaskedProduct, leftZero]
      · change mul a (maskedProduct mul zero one xs) =
          if xs.all Prod.fst then mul a (unmaskedProduct mul one xs) else zero
        rw [ih]
        split <;> simp_all

-- Literal order-108 group multiplication, restricted to the Heisenberg
-- subgroup and its diagonal sign action. The checks below specify the two
-- axis subgroups and their commutator exactly, not just a cardinality model.
structure Heis where
  a : Fin 3
  b : Fin 3
  c : Fin 3
  deriving DecidableEq, Repr

def hmul (u v : Heis) : Heis :=
  ⟨u.a + v.a, u.b + v.b, u.c + v.c + u.a * v.b⟩
def hinv (u : Heis) : Heis := ⟨-u.a, -u.b, -u.c + u.a*u.b⟩
def hone : Heis := ⟨0,0,0⟩
def hsign (s t : Bool) (u : Heis) : Heis :=
  ⟨signExp s * u.a, signExp t * u.b, signExp s * signExp t * u.c⟩
def xaxis (a : Fin 3) : Heis := ⟨a,0,0⟩
def yaxis (a : Fin 3) : Heis := ⟨0,a,0⟩
def zaxis (a : Fin 3) : Heis := ⟨0,0,a⟩
def hpow2 (u : Heis) : Heis := hmul u u
def hpowSign (s : Bool) (u : Heis) : Heis := if s then u else hinv u
def hproject (d s t : Bool) (u : Heis) : Heis :=
  hpow2 (hmul u (hpowSign d (hsign s t u)))
def hcomm (u v : Heis) : Heis := hmul (hmul (hmul u v) (hinv u)) (hinv v)

theorem xaxis_project (d s t : Bool) (a : Fin 3) :
    hproject d s t (xaxis a) = xaxis (project d s a) := by
  revert d s t a; decide

theorem yaxis_project (d s t : Bool) (a : Fin 3) :
    hproject d s t (yaxis a) = yaxis (project d t a) := by
  revert d s t a; decide

theorem axes_commutator (a b : Fin 3) :
    hcomm (xaxis a) (yaxis b) = zaxis (a*b) := by
  revert a b; decide

theorem hsign_z (s t : Bool) (a : Fin 3) :
    hsign s t (zaxis a) = zaxis (signExp s * signExp t * a) := by
  revert s t a; decide

theorem zaxis_central (a : Fin 3) (u : Heis) :
    hmul (zaxis a) u = hmul u (zaxis a) := by
  rcases u with ⟨x,y,z⟩
  revert a x y z; decide

#print axioms project_spec
#print axioms projects_spec
#print axioms tri_assoc
#print axioms tri_left_distrib
#print axioms tri_right_distrib
#print axioms tri_idempotent
#print axioms tri_orthogonal
#print axioms full_path_nonzero
#print axioms split_pair_witness
#print axioms split_no_distinct_triple
#print axioms quotient_same
#print axioms N_square_zero
#print axioms N_left_action_same
#print axioms N_right_action_same
#print axioms masked_product_spec
#print axioms xaxis_project
#print axioms yaxis_project
#print axioms axes_commutator
#print axioms hsign_z
#print axioms zaxis_central

end VarietyGrowthAgent19
