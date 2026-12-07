import Std

/-! Exact exponent certificates for the unweighted leaf obstruction.
The monomial ideal interpretation and the dimension-three reduction to degrees
one and two are given in the accompanying mathematical proof. -/
namespace LeafUnweighted103

abbrev Vec3 := Nat × Nat × Nat
abbrev Vec4 := Nat × Nat × Nat × Nat

def I : List Vec3 := [(0,2,3),(1,0,3),(1,2,2),(1,3,1),
  (2,1,2),(2,2,1),(3,1,0)]

def K : List Vec3 := [(1,0,3),(1,2,2),(1,3,1),(2,1,2),(2,2,1),(3,1,0)]

def J (ell : Nat) : List Vec4 := [(1,0,3,0),(1,2,2,0),(1,3,1,0),
  (2,1,2,0),(2,2,1,0),(3,1,0,0),(0,2,3,ell)]

def add3 (a b : Vec3) : Vec3 := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def add4 (a b : Vec4) : Vec4 := (a.1+b.1, a.2.1+b.2.1, a.2.2.1+b.2.2.1, a.2.2.2+b.2.2.2)
def le3 (u v : Vec3) : Bool := decide (u.1 ≤ v.1 ∧ u.2.1 ≤ v.2.1 ∧ u.2.2 ≤ v.2.2)
def le4 (u v : Vec4) : Bool := decide (u.1 ≤ v.1 ∧ u.2.1 ≤ v.2.1 ∧ u.2.2.1 ≤ v.2.2.1 ∧ u.2.2.2 ≤ v.2.2.2)

def cuts (k : Nat) (u : Vec3) : Prop :=
  let (a,b,c) := u
  3*b+c ≥ 3*k ∧ a+2*c ≥ 3*k ∧ 2*a+c ≥ 3*k ∧
  2*a+b ≥ 2*k ∧ 4*a+2*b+3*c ≥ 13*k ∧ 7*a+4*b+6*c ≥ 25*k

instance (k : Nat) (u : Vec3) : Decidable (cuts k u) := by unfold cuts; infer_instance

def one (u : Vec3) : Bool := I.any (fun g => le3 g u)
def two (u : Vec3) : Bool := I.any (fun g => I.any (fun h => le3 (add3 g h) u))

-- All six cuts are necessary, since every generator satisfies them.
theorem generators_meet_cuts : I.all (fun g => decide (cuts 1 g)) = true := by decide

-- Degree one and two: every integer vector passing the cuts in the
-- required bounding box has a literal generator word witness.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem degree_one : ∀ a b c : Fin 4, cuts 1 (a.val,b.val,c.val) →
    one (a.val,b.val,c.val) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem degree_two : ∀ a b c : Fin 7, cuts 2 (a.val,b.val,c.val) →
    two (a.val,b.val,c.val) = true := by decide

-- The actual old-variable intersection K = I ∩ (x): adding one
-- x to the sole x-free generator gives a multiple of (1,0,3).
theorem xfree_dominated : le3 (1,0,3) (1,2,3) = true := by decide

-- No two y-free generators divide x^3 z^3 w^3.
theorem hole_yfree : K.any (fun g => K.any (fun h => le3 (add3 g h) (3,3,3))) = false := by decide

def fitsTwo (ell : Nat) (u : Vec4) : Bool :=
  (J ell).any (fun g => (J ell).any (fun h => le4 (add4 g h) u))

-- Literal full intersection generators, arbitrary positive leaf weight.
theorem hole_all_weights (ell : Nat) (he : 0 < ell) : fitsTwo ell (3,3,3,0) = false := by
  have hn : ell ≠ 0 := by omega
  simp [fitsTwo, J, add4, le4, hn]

def word : List Vec4 := [(1,0,3,0),(1,0,3,0),(1,0,3,0),
  (1,3,1,0),(1,3,1,0),(1,3,1,0),(3,1,0,0),(3,1,0,0)]

def sum4 (w : List Vec4) : Vec4 := w.foldl add4 (0,0,0,0)

-- The fourth power of the displayed hole is divisible by a product of
-- eight generators, independently of ell.
theorem root_word_length : word.length = 8 := by decide

theorem root_word_members (ell : Nat) : ∀ g ∈ word, g ∈ J ell := by
  intro g hg
  simp [word] at hg
  rcases hg with h | h | h <;> subst g <;> simp [J]

theorem root_word_sum : sum4 word = (12,11,12,0) := by decide

theorem root_word_divides : le4 (sum4 word) (12,12,12,0) = true := by decide

-- A four-generator integrally closed nonnormal ideal in three variables.
def F : List Vec3 := [(0,1,3),(1,1,2),(1,2,0),(2,0,1)]
def Fcuts (u : Vec3) : Prop :=
  let (a,b,c) := u
  b+2*c ≥ 2 ∧ a+2*b ≥ 2 ∧ 3*a+c ≥ 3 ∧ 5*a+4*b+3*c ≥ 13
instance (u : Vec3) : Decidable (Fcuts u) := by unfold Fcuts; infer_instance

theorem F_generators_meet : F.all (fun g => decide (Fcuts g)) = true := by decide

theorem F_closed : ∀ a b : Fin 3, ∀ c : Fin 4,
    Fcuts (a.val,b.val,c.val) → F.any (fun g => le3 g (a.val,b.val,c.val)) = true := by decide

theorem F_hole : F.any (fun g => F.any (fun h => le3 (add3 g h) (2,2,3))) = false := by decide

theorem F_root : F.length = 4 ∧ F.foldl add3 (0,0,0) = (4,4,6) := by decide

#print axioms F_generators_meet
#print axioms F_closed
#print axioms F_hole
#print axioms F_root
#print axioms generators_meet_cuts
#print axioms degree_one
#print axioms degree_two
#print axioms xfree_dominated
#print axioms hole_yfree
#print axioms hole_all_weights
#print axioms root_word_length
#print axioms root_word_members
#print axioms root_word_sum
#print axioms root_word_divides
end LeafUnweighted103
