import Std
open Lean.Grind Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-! Algebraic enclosing-ball bridge for three points. Coordinates are arbitrary
finite lists, over any linearly ordered commutative ring. The geometric
existence of a minimum-ball contact certificate is proved separately in prose. -/
namespace TriBorsukPrior22
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

private theorem sq_nonneg (x : R) : 0 ≤ x*x := by
  have h := OrderedRing.sq_nonneg (a := x)
  have e : x^2=x*x := by grind
  rwa [e] at h

theorem weight_sum_bound (a b c : R) (h : a+b+c=1) : 3*(a*b+a*c+b*c) ≤ 1 := by
  have p := sq_nonneg (a-b)
  have q := sq_nonneg (b-c)
  have r := sq_nonneg (c-a)
  have e : 2*(1-3*(a*b+a*c+b*c)) = (a-b)*(a-b)+(b-c)*(b-c)+(c-a)*(c-a) := by grind
  have g : 0 ≤ (a-b)*(a-b)+(b-c)*(b-c)+(c-a)*(c-a) := by grind
  have g' : 0 ≤ 2*(1-3*(a*b+a*c+b*c)) := e ▸ g
  grind

-- A coordinate list simultaneously specifies three vectors in the same dimension.
abbrev Triple (R : Type) := R × R × R
abbrev Quad (R : Type) := R × R × R × R

def sumCoords {A : Type} (f : A → R) : List A → R
  | [] => 0
  | x :: xs => f x + sumCoords f xs

def sq (x : R) := x*x

def d12 (xs : List (Triple R)) := sumCoords (fun p => sq (p.1-p.2.1)) xs
def d13 (xs : List (Triple R)) := sumCoords (fun p => sq (p.1-p.2.2)) xs
def d23 (xs : List (Triple R)) := sumCoords (fun p => sq (p.2.1-p.2.2)) xs

def center (a b c : R) (p : Triple R) := a*p.1+b*p.2.1+c*p.2.2
def dc1 (a b c : R) (xs : List (Triple R)) := sumCoords (fun p => sq (p.1-center a b c p)) xs
def dc2 (a b c : R) (xs : List (Triple R)) := sumCoords (fun p => sq (p.2.1-center a b c p)) xs
def dc3 (a b c : R) (xs : List (Triple R)) := sumCoords (fun p => sq (p.2.2-center a b c p)) xs

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in theorem variance_identity (xs : List (Triple R)) (a b c : R) (h : a+b+c=1) :
    a*dc1 a b c xs+b*dc2 a b c xs+c*dc3 a b c xs =
    a*b*d12 xs+a*c*d13 xs+b*c*d23 xs := by
  induction xs with
  | nil => simp [dc1, dc2, dc3, d12, d13, d23, sumCoords]; grind
  | cons p xs ih =>
    cases p with
    | mk x yz =>
      cases yz with
      | mk y z =>
        simp only [dc1, dc2, dc3, d12, d13, d23, sumCoords, center, sq] at ih ⊢
        grind

-- Active contacts: their squared center distances equal radiusSquared; zero
-- weights allow a repeated point or an inactive point to have smaller distance.
theorem contact_radius_upper (xs : List (Triple R)) (a b c radiusSquared : R)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hw : a+b+c=1)
    (h12 : d12 xs ≤ 1) (h13 : d13 xs ≤ 1) (h23 : d23 xs ≤ 1)
    (h1 : a*dc1 a b c xs = a*radiusSquared)
    (h2 : b*dc2 a b c xs = b*radiusSquared)
    (h3 : c*dc3 a b c xs = c*radiusSquared) : 3*radiusSquared ≤ 1 := by
  have v := variance_identity xs a b c hw
  rw [h1,h2,h3] at v
  have e : radiusSquared = a*b*d12 xs+a*c*d13 xs+b*c*d23 xs := by grind
  have ab := OrderedRing.mul_nonneg ha hb
  have ac := OrderedRing.mul_nonneg ha hc
  have bc := OrderedRing.mul_nonneg hb hc
  have p := OrderedRing.mul_le_mul_of_nonneg_left h12 ab
  have q := OrderedRing.mul_le_mul_of_nonneg_left h13 ac
  have r := OrderedRing.mul_le_mul_of_nonneg_left h23 bc
  have s : radiusSquared ≤ a*b+a*c+b*c := by grind
  have t := weight_sum_bound a b c hw
  grind

-- A four-coordinate list specifies three vectors plus any proposed center.
def e1 (xs : List (Quad R)) := sumCoords (fun p => sq (p.1-p.2.2.2)) xs
def e2 (xs : List (Quad R)) := sumCoords (fun p => sq (p.2.1-p.2.2.2)) xs
def e3 (xs : List (Quad R)) := sumCoords (fun p => sq (p.2.2.1-p.2.2.2)) xs
def points (xs : List (Quad R)) : List (Triple R) := xs.map (fun p => (p.1,p.2.1,p.2.2.1))
def defect (xs : List (Quad R)) := sumCoords (fun p => sq (p.1+p.2.1+p.2.2.1-3*p.2.2.2)) xs

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in theorem arbitrary_center_identity (xs : List (Quad R)) :
    3*(e1 xs+e2 xs+e3 xs) = d12 (points xs)+d13 (points xs)+d23 (points xs)+defect xs := by
  induction xs with
  | nil => simp [e1,e2,e3,d12,d13,d23,points,defect,sumCoords]; grind
  | cons p xs ih =>
    rcases p with ⟨x,y,z,w⟩
    simp only [e1,e2,e3,d12,d13,d23,points,defect,sumCoords,List.map_cons,sq] at ih ⊢
    grind

theorem defect_nonnegative (xs : List (Quad R)) : 0 ≤ defect xs := by
  induction xs with
  | nil => simp [defect,sumCoords]
  | cons p xs ih =>
    simp only [defect,sumCoords,sq] at ih ⊢
    have h := sq_nonneg (p.1+p.2.1+p.2.2.1-3*p.2.2.2)
    grind

theorem equilateral_radius_lower (xs : List (Quad R)) (radiusSquared : R)
    (h12 : d12 (points xs)=1) (h13 : d13 (points xs)=1) (h23 : d23 (points xs)=1)
    (h1 : e1 xs ≤ radiusSquared) (h2 : e2 xs ≤ radiusSquared)
    (h3 : e3 xs ≤ radiusSquared) : 1 ≤ 3*radiusSquared := by
  have v := arbitrary_center_identity xs
  have h := defect_nonnegative xs
  grind

-- When 3*t=1, the center is the centroid. These identities prove that a
-- unit equilateral triangle actually fits in a ball of squared radius 1/3.
omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in theorem centroid_identity (xs : List (Triple R)) (t : R) (ht : 3*t=1) :
    9*dc1 t t t xs = 2*d12 xs+2*d13 xs-d23 xs ∧
    9*dc2 t t t xs = 2*d12 xs+2*d23 xs-d13 xs ∧
    9*dc3 t t t xs = 2*d13 xs+2*d23 xs-d12 xs := by
  induction xs with
  | nil => simp [dc1,dc2,dc3,d12,d13,d23,sumCoords]; grind
  | cons p xs ih =>
    rcases p with ⟨x,y,z⟩
    simp only [dc1,dc2,dc3,d12,d13,d23,sumCoords,center,sq] at ih ⊢
    grind

theorem equilateral_centroid (xs : List (Triple R)) (t : R) (ht : 3*t=1)
    (h12 : d12 xs=1) (h13 : d13 xs=1) (h23 : d23 xs=1) :
    3*dc1 t t t xs=1 ∧ 3*dc2 t t t xs=1 ∧ 3*dc3 t t t xs=1 := by
  have h := centroid_identity xs t ht
  grind

end TriBorsukPrior22
#print axioms TriBorsukPrior22.weight_sum_bound
#print axioms TriBorsukPrior22.variance_identity
#print axioms TriBorsukPrior22.contact_radius_upper
#print axioms TriBorsukPrior22.arbitrary_center_identity
#print axioms TriBorsukPrior22.defect_nonnegative
#print axioms TriBorsukPrior22.equilateral_radius_lower

#print axioms TriBorsukPrior22.centroid_identity
#print axioms TriBorsukPrior22.equilateral_centroid
