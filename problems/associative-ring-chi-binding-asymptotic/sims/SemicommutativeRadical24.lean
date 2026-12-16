import Std
open Lean.Grind

/-! Zero-subring ideal generation in a possibly nonunital semicommutative ring.
The cardinality and logarithmic bridges are separate analytic arguments. -/
namespace SemicommutativeRadical24

section Algebra
variable {R : Type} [AddCommGroup R] [Mul R]

inductive Gen (S : R → Prop) : R → Prop where
  | zero : Gen S 0
  | base {x} : S x → Gen S x
  | add {x y} : Gen S x → Gen S y → Gen S (x+y)
  | neg {x} : Gen S x → Gen S (-x)
  | left (r : R) {x} : Gen S x → Gen S (r*x)
  | right (r : R) {x} : Gen S x → Gen S (x*r)

def IsIdeal (I : R → Prop) : Prop :=
  I 0 ∧ (∀ x y, I x → I y → I (x+y)) ∧ (∀ x, I x → I (-x)) ∧
  (∀ r x, I x → I (r*x)) ∧ (∀ r x, I x → I (x*r))

def ZeroProducts (S : R → Prop) : Prop := ∀ x y, S x → S y → x*y=0

theorem gen_ideal (S : R → Prop) : IsIdeal (Gen S) := by
  exact ⟨Gen.zero,fun _ _ => Gen.add,fun _ => Gen.neg,fun r _ => Gen.left r,fun r _ => Gen.right r⟩

theorem gen_minimal (S I : R → Prop) (hI : IsIdeal I) (hS : ∀ x, S x → I x) :
    ∀ x, Gen S x → I x := by
  rintro x h
  rcases hI with ⟨h0,ha,hn,hl,hr⟩
  induction h with
  | zero => exact h0
  | base h => exact hS _ h
  | add _ _ h1 h2 => exact ha _ _ h1 h2
  | neg _ h => exact hn _ h
  | left r _ h => exact hl r _ h
  | right r _ h => exact hr r _ h

variable (assoc : ∀ x y z : R, (x*y)*z=x*(y*z))
variable (zm : ∀ x : R, 0*x=0) (mz : ∀ x : R, x*0=0)
variable (ld : ∀ x y z : R, x*(y+z)=x*y+x*z)
variable (rd : ∀ x y z : R, (x+y)*z=x*z+y*z)
variable (semi : ∀ x y : R, x*y=0 → ∀ r : R, (x*r)*y=0)

include ld mz in
theorem neg_right_zero (x y : R) (h : x*y=0) : x*(-y)=0 := by
  have h1 := ld x (-y) y
  rw [AddCommGroup.neg_add_cancel, mz, h, AddCommMonoid.add_zero] at h1
  exact h1.symm

include rd zm in
theorem neg_left_zero (x y : R) (h : x*y=0) : (-x)*y=0 := by
  have h1 := rd (-x) x y
  rw [AddCommGroup.neg_add_cancel, zm, h, AddCommMonoid.add_zero] at h1
  exact h1.symm

include assoc zm mz ld semi in
theorem annihilate_gen (S : R → Prop) (x : R)
    (h : ∀ y, S y → x*y=0) : ∀ y, Gen S y → x*y=0 := by
  intro y hy
  induction hy with
  | zero => exact mz _
  | base hy => exact h _ hy
  | add _ _ h1 h2 => rw [ld,h1,h2,AddCommMonoid.add_zero]
  | neg _ h1 => exact neg_right_zero mz ld _ _ h1
  | left r _ h1 => rw [← assoc]; exact semi _ _ h1 r
  | right r _ h1 => rw [← assoc,h1,zm]

-- The generated ideal of ANY zero-product subset is square-zero.
-- No unitality or commutativity assumptions are hidden in the statement.
include assoc zm mz ld rd semi in
theorem gen_zero_products (S : R → Prop) (hS : ZeroProducts S) : ZeroProducts (Gen S) := by
  intro x y hx hy
  induction hx with
  | zero => exact zm _
  | base hx => exact annihilate_gen assoc zm mz ld semi S _ (fun z hz => hS _ _ hx hz) _ hy
  | add _ _ h1 h2 => rw [rd,h1,h2,AddCommMonoid.add_zero]
  | neg _ h1 => exact neg_left_zero zm rd _ _ h1
  | left r _ h1 => rw [assoc,h1,mz]
  | right r _ h1 => exact semi _ _ h1 r

include assoc zm mz ld rd semi in
theorem maximal_zero_contains (I S : R → Prop)
    (hI : ∀ J : R → Prop, IsIdeal J → ZeroProducts J →
        (∀ x, I x → J x) → ∀ x, J x → I x)
    (hIS : ∀ x, I x → S x) (hS : ZeroProducts S) : ∀ x, S x → I x := by
  intro x hx
  exact hI (Gen S) (gen_ideal S) (gen_zero_products assoc zm mz ld rd semi S hS)
    (fun z hz => Gen.base (hIS z hz)) _ (Gen.base hx)

-- If I is a maximal square-zero two-sided ideal, any square-zero x
-- annihilating I on both sides must belong to I. The predicate union
-- suffices; no unstated subgroup closure is used.
include assoc zm mz ld rd semi in
theorem anisotropic_annihilator (I : R → Prop) (x : R)
    (hI : ∀ J : R → Prop, IsIdeal J → ZeroProducts J →
        (∀ z, I z → J z) → ∀ z, J z → I z)
    (hzero : ZeroProducts I) (hL : ∀ y, I y → x*y=0)
    (hR : ∀ y, I y → y*x=0) (hxx : x*x=0) : I x := by
  apply maximal_zero_contains assoc zm mz ld rd semi I (fun z => I z ∨ z=x) hI
      (fun z hz => Or.inl hz) _ x (Or.inr rfl)
  intro u v hu hv
  rcases hu with hu|rfl <;> rcases hv with hv|rfl
  · exact hzero _ _ hu hv
  · exact hR _ hu
  · exact hL _ hv
  · exact hxx

-- A quotient with an off-diagonal matrix corner cannot occur after
-- lifting the two orthogonal matrix-unit idempotents. This is the
-- literal insertion obstruction, not a claim about arbitrary quotients.
include semi in
theorem no_lifted_corner (e f r : R) (hef : e*f=0) : (e*r)*f=0 := semi e f hef r

include assoc mz in
theorem comm_semicommutative (comm : ∀ x y : R, x*y=y*x)
    (x y : R) (hxy : x*y=0) (r : R) : (x*r)*y=0 := by
  rw [comm x r,assoc,hxy,mz]

-- Equality of left or right actions is preserved under both ring
-- actions in a semicommutative ring. These lemmas use only additive
-- group axioms and the displayed distributive/associative laws.
include rd zm in
theorem left_difference_zero (a b x : R) (h : a*x=b*x) : (a-b)*x=0 := by
  have h1 := rd (-b) b x
  rw [AddCommGroup.neg_add_cancel,zm] at h1
  rw [AddCommGroup.sub_eq_add_neg,rd,h]
  rw [AddCommMonoid.add_comm]
  exact h1.symm

include ld mz in
theorem right_difference_zero (a b x : R) (h : x*a=x*b) : x*(a-b)=0 := by
  have h1 := ld x (-b) b
  rw [AddCommGroup.neg_add_cancel,mz] at h1
  rw [AddCommGroup.sub_eq_add_neg,ld,h]
  rw [AddCommMonoid.add_comm]
  exact h1.symm

include rd zm in
theorem left_difference_eq (a b x : R) (h : (a-b)*x=0) : a*x=b*x := by
  have h1 := rd (-b) b x
  rw [AddCommGroup.neg_add_cancel,zm] at h1
  rw [AddCommGroup.sub_eq_add_neg,rd] at h
  have he : a*x+(-b)*x+b*x=b*x := by rw [h,AddCommMonoid.add_comm 0,AddCommMonoid.add_zero]
  rw [AddCommMonoid.add_assoc,← h1,AddCommMonoid.add_zero] at he
  exact he

include ld mz in
theorem right_difference_eq (a b x : R) (h : x*(a-b)=0) : x*a=x*b := by
  have h1 := ld x (-b) b
  rw [AddCommGroup.neg_add_cancel,mz] at h1
  rw [AddCommGroup.sub_eq_add_neg,ld] at h
  have he : x*a+x*(-b)+x*b=x*b := by rw [h,AddCommMonoid.add_comm 0,AddCommMonoid.add_zero]
  rw [AddCommMonoid.add_assoc,← h1,AddCommMonoid.add_zero] at he
  exact he

-- The kernel of any left action is a two-sided ideal, and likewise
-- for right actions, in a semicommutative ring. In particular agreement
-- of both actions on generators implies agreement on the entire ideal.
include assoc zm mz ld rd semi in
theorem both_actions_determined (S : R → Prop) (a b : R)
    (h : ∀ x, S x → a*x=b*x ∧ x*a=x*b) :
    ∀ x, Gen S x → a*x=b*x ∧ x*a=x*b := by
  intro x hx
  have hl : ∀ y, S y → (a-b)*y=0 := fun y hy => left_difference_zero zm rd a b y (h y hy).1
  have hr : ∀ y, S y → y*(a-b)=0 := fun y hy => right_difference_zero mz ld a b y (h y hy).2
  have hright : x*(a-b)=0 := by
    induction hx with
    | zero => exact zm _
    | base hy => exact hr _ hy
    | add _ _ h1 h2 => rw [rd,h1,h2,AddCommMonoid.add_zero]
    | neg _ h1 => exact neg_left_zero zm rd _ _ h1
    | left r _ h1 => rw [assoc,h1,mz]
    | right r _ h1 => exact semi _ _ h1 r
  have hleft := annihilate_gen assoc zm mz ld semi S (a-b) hl x hx
  exact ⟨left_difference_eq zm rd a b x hleft,right_difference_eq mz ld a b x hright⟩

end Algebra

section Diagonal
variable {X Y : Type} [AddCommGroup X] [AddCommGroup Y]
variable (beta : X → X → Y)
variable (bl : ∀ x y z, beta (x+y) z=beta x z+beta y z)
variable (br : ∀ x y z, beta x (y+z)=beta x y+beta x z)
variable (bs : ∀ x y, beta x y=beta y x)
variable (bz : ∀ y, beta 0 y=0)
variable (htwo : ∀ x : X, x+x=0)
include bl bz htwo in
theorem image_double_zero (x y : X) : beta x y+beta x y=0 := by
  have h := bl x x y
  rw [htwo,bz] at h
  exact h.symm

include bl br bs bz htwo in
theorem diagonal_additive (x y : X) :
    beta (x+y) (x+y)=beta x x+beta y y := by
  have h := image_double_zero beta bl bz htwo x y
  rw [bl,br,br,bs y x,AddCommMonoid.add_assoc (beta x x),
    ← AddCommMonoid.add_assoc (beta x y),h,AddCommMonoid.add_comm 0,AddCommMonoid.add_zero]

include bl br bs bz htwo in
theorem anisotropic_diagonal_injective (han : ∀ x, beta x x=0 → x=0)
    (x y : X) (h : beta x x=beta y y) : x=y := by
  have hd := diagonal_additive beta bl br bs bz htwo x y
  rw [h,image_double_zero beta bl bz htwo] at hd
  have hxy := han (x+y) hd
  have hy := htwo y
  calc
    x = x+0 := (AddCommMonoid.add_zero x).symm
    _ = x+(y+y) := by rw [hy]
    _ = (x+y)+y := (AddCommMonoid.add_assoc x y y).symm
    _ = 0+y := by rw [hxy]
    _ = y := by rw [AddCommMonoid.add_comm,AddCommMonoid.add_zero]
end Diagonal

-- Exact integer-scaled arithmetic used after taking log cardinalities.
-- The analytic proof applies the same polynomial identities to real logs.
theorem commuting_action_bound (a s u : Int)
    (h : u ≤ s*(a-s)) : 4*u ≤ a*a := by
  have hs : 0 ≤ (a-2*s)*(a-2*s) := by
    rcases Int.le_total 0 (a-2*s) with h'|h'
    · exact Int.mul_nonneg h' h'
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h' h'
  grind

theorem semicommutative_log_bound (a l p u : Int)
    (ha : 0 ≤ a) (hal : a ≤ l) (hu : 2*u ≤ a*a)
    (hp : p ≤ u+3*a) : 2*p ≤ l*l+6*l := by
  have h1 : a*a ≤ l*l := by
    calc
      a*a ≤ l*a := Int.mul_le_mul_of_nonneg_right hal ha
      _ ≤ l*l := Int.mul_le_mul_of_nonneg_left hal (by omega)
  omega

theorem commutative_log_bound (a l p u : Int)
    (ha : 0 ≤ a) (hal : a ≤ l) (hu : 4*u ≤ a*a)
    (hp : p ≤ u+3*a) : 4*p ≤ l*l+12*l := by
  have h1 : a*a ≤ l*l := by
    calc
      a*a ≤ l*a := Int.mul_le_mul_of_nonneg_right hal ha
      _ ≤ l*l := Int.mul_le_mul_of_nonneg_left hal (by omega)
  omega

theorem commutative_mixed_log_bound (a b p : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : 12*p ≤ 3*(a*a)+2*(b*b)+24*a+36*b) :
    12*p ≤ 3*((a+b)*(a+b))+24*(a+b)+36 := by
  have hp := Int.mul_nonneg ha hb
  have hs : 0 ≤ (b-6)*(b-6) := by
    rcases Int.le_total 0 (b-6) with hh|hh
    · exact Int.mul_nonneg hh hh
    · exact Int.mul_nonneg_of_nonpos_of_nonpos hh hh
  grind

#print axioms gen_ideal
#print axioms gen_minimal
#print axioms annihilate_gen
#print axioms gen_zero_products
#print axioms maximal_zero_contains
#print axioms anisotropic_annihilator
#print axioms no_lifted_corner
#print axioms comm_semicommutative
#print axioms left_difference_zero
#print axioms right_difference_zero
#print axioms left_difference_eq
#print axioms right_difference_eq
#print axioms both_actions_determined
#print axioms image_double_zero
#print axioms diagonal_additive
#print axioms anisotropic_diagonal_injective
#print axioms commuting_action_bound
#print axioms semicommutative_log_bound
#print axioms commutative_log_bound
#print axioms commutative_mixed_log_bound
end SemicommutativeRadical24
