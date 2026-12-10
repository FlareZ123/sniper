import Std
open Lean.Grind

namespace YuR32
set_option warningAsError true
set_option maxHeartbeats 0

-- The final obstruction is a genuine four-distinct-node cubic impossibility.
def cubic {R : Type u} [CommRing R] (b x : R) : R := x*x*(2*x+b)

theorem cubic_difference {R : Type u} [CommRing R] (b x y : R) :
  cubic b x - cubic b y = (x-y)*(2*(x*x+x*y+y*y)+b*(x+y)) := by
  unfold cubic
  grind

theorem four_distinct_cubic_impossible {R : Type u} [Field R]
    (b a x y z w : R) (h2 : (2:R) ≠ 0)
    (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w)
    (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w)
    (h1 : cubic b x = a) (h3 : cubic b y = a)
    (h4 : cubic b z = a) (h5 : cubic b w = a) : False := by
  have p := cubic_difference b x y
  have q := cubic_difference b x z
  have r := cubic_difference b x w
  have p0 : 2*(x*x+x*y+y*y)+b*(x+y)=0 := by grind
  have q0 : 2*(x*x+x*z+z*z)+b*(x+z)=0 := by grind
  have r0 : 2*(x*x+x*w+w*w)+b*(x+w)=0 := by grind
  have pq : (y-z)*(2*(x+y+z)+b)=0 := by grind
  have pr : (y-w)*(2*(x+y+w)+b)=0 := by grind
  have pq0 : 2*(x+y+z)+b=0 := by grind
  have pr0 : 2*(x+y+w)+b=0 := by grind
  have h : (2:R)*(z-w)=0 := by grind
  grind

-- The precise scalar contradiction after fixing m-1 entries of the subset.
-- P is their nonzero product; s is twice their sum minus the total sum.
theorem subset_cubic_impossible {R : Type u} [Field R]
    (P s A x y z w : R) (hP : P ≠ 0) (h2 : (2:R) ≠ 0)
    (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w)
    (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w)
    (h1 : (P*x)*(P*x)*(2*x+s)=A)
    (h3 : (P*y)*(P*y)*(2*y+s)=A)
    (h4 : (P*z)*(P*z)*(2*z+s)=A)
    (h5 : (P*w)*(P*w)*(2*w+s)=A) : False := by
  have hx : cubic s x = A/(P*P) := by unfold cubic; grind
  have hy : cubic s y = A/(P*P) := by unfold cubic; grind
  have hz : cubic s z = A/(P*P) := by unfold cubic; grind
  have hw : cubic s w = A/(P*P) := by unfold cubic; grind
  exact four_distinct_cubic_impossible s _ x y z w h2 hxy hxz hxw hyz hyw hzw hx hy hz hw

-- A complement action computed coefficientwise by inclusion-exclusion.
-- All lower-order coefficient sums vanish; the remaining singleton sum is
-- the top signed coefficient. This lemma is the scalar sum step for D E p.
theorem signed_sum_single {R : Type u} [CommRing R] (xs : List R) (c : R)
    (hz : ∀ x ∈ xs, x=0) : (xs ++ [c]).sum = c := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    have hx := hz x (by simp)
    have hy : ∀ y ∈ xs, y=0 := by intro y hy; exact hz y (by simp [hy])
    simp [hx, ih hy]; grind

-- All-length polynomial moment elimination. The nodes are actual field
-- elements, weights are arbitrary, and evaluation uses Horner coefficients.
def eval {R : Type u} [CommRing R] : List R → R → R
  | [], _ => 0
  | a::as, x => a + x*eval as x

def functional {R : Type u} [CommRing R] (xs : List (R × R)) (f : R → R) : R :=
  (xs.map fun p => p.2*f p.1).sum

def moment {R : Type u} [CommRing R] (xs : List (R × R)) (j : Nat) : R :=
  functional xs (fun x => x^j)

theorem functional_add {R : Type u} [CommRing R] (xs : List (R × R)) (f g : R → R) :
  functional xs (fun x => f x+g x)=functional xs f+functional xs g := by
  induction xs with
  | nil => simp [functional]; grind
  | cons p xs ih => simp [functional] at ih ⊢; grind

theorem functional_scale {R : Type u} [CommRing R] (xs : List (R × R)) (a : R) (f : R → R) :
  functional xs (fun x => a*f x)=a*functional xs f := by
  induction xs with
  | nil => simp [functional]; grind
  | cons p xs ih => simp [functional] at ih ⊢; grind

theorem moment_horner {R : Type u} [CommRing R] (xs : List (R × R)) (cs : List R) (j : Nat) :
  functional xs (fun x => x^j*eval cs x) =
  match cs with
  | [] => 0
  | a::as => a*moment xs j + functional xs (fun x => x^(j+1)*eval as x) := by
  cases cs with
  | nil => induction xs with
    | nil => simp [functional]
    | cons p xs ih => simp [functional,eval] at ih ⊢; grind
  | cons a as =>
    have eq1 : (fun x : R => x^j * eval (a::as) x) = (fun x : R => a*x^j+x^(j+1)*eval as x) := by
      funext x; simp [eval, Semiring.pow_succ]; grind
    rw [eq1, functional_add, functional_scale]
    rfl

theorem moment_annihilates_polynomial {R : Type u} [CommRing R] (xs : List (R × R))
    (cs : List R) (j : Nat) (h : ∀ i, j ≤ i → i < j+cs.length → moment xs i=0) :
    functional xs (fun x => x^j*eval cs x)=0 := by
  induction cs generalizing j with
  | nil => rw [moment_horner]
  | cons a as ih =>
    rw [moment_horner]
    change a*moment xs j + functional xs (fun x => x^(j+1)*eval as x)=0
    have hj : moment xs j=0 := h j (by omega) (by simp)
    have ht := ih (j+1) (by intro i h1 h2; apply h i (by omega); simp at *; omega)
    rw [hj,ht]
    grind

-- Weighted rational identity used in the residue computation, universal
-- in every field and not an evaluation at selected sample nodes.
theorem partial_fraction_split {R : Type u} [Field R] (t x y : R)
    (hxy : y ≠ x) (hty : t ≠ y) (htx : t ≠ x) :
    1/((y-x)*(t-y)) = (1/(t-x))*(1/(y-x)+1/(t-y)) := by grind

-- Commutator/norm reduction is checked in an arbitrary associative ring.
-- P = E g, and the degree-dependent commutators are the two scalar
-- identities F E g = E F g + 3g and F E (F g) = E F^2 g + 5 F g.
theorem lower_twice_image {R : Type u} [Ring R] (E F g P : R)
    (hp : P=E*g) (h1 : F*(E*g)=E*(F*g)+3*g)
    (h2 : F*(E*(F*g))=E*(F*(F*g))+5*(F*g)) :
    F*(F*P)=E*(F*(F*g))+8*(F*g) := by
  rw [hp,h1,Semiring.left_distrib,h2]
  grind

theorem image_primitive_coefficient {R : Type u} [Ring R] (E F g P : R)
    (hp : P=E*g) (h1 : F*(E*g)=E*(F*g)+3*g) (hg : F*g=0) :
    E*(F*P)=3*P := by
  rw [hp,h1,hg,Semiring.mul_zero]
  grind

#print axioms cubic_difference
#print axioms four_distinct_cubic_impossible
#print axioms subset_cubic_impossible
#print axioms signed_sum_single
#print axioms moment_annihilates_polynomial
#print axioms partial_fraction_split
#print axioms lower_twice_image
#print axioms image_primitive_coefficient
end YuR32
