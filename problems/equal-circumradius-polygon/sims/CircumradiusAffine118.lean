
import Lean
namespace CircumradiusAffine118
open Lean.Grind

-- An arbitrary affine image of a fixed rectangular lattice cell is a
-- parallelogram. The two triangles across its diagonal have identical
-- edge squares and absolute double areas, even under a non-similarity.
structure V (K : Type) where
  x : K
  y : K

section Ring
variable {K : Type} [CommRing K]
def add (a b : V K) : V K := ⟨a.x+b.x,a.y+b.y⟩
def sub (a b : V K) : V K := ⟨a.x-b.x,a.y-b.y⟩
def neg (a : V K) : V K := ⟨-a.x,-a.y⟩
def sq (a : V K) : K := a.x*a.x+a.y*a.y
def det (a b : V K) : K := a.x*b.y-a.y*b.x
def num (a b : V K) : K := sq a * sq b * sq (sub a b)
def den (a b : V K) : K := det a b * det a b

theorem affine_complement_num (a b : V K) :
    num (neg a) (neg b) = num a b := by
  simp [num,sq,sub,neg]; grind

theorem affine_complement_den (a b : V K) :
    den (neg a) (neg b) = den a b := by
  simp [den,det,neg]; grind

-- Parallelogram vertices p,p+a,p+b,p+a+b; its diagonal joins p+a,p+b.
theorem lattice_translation (p a b : V K) :
    sub (add p a) p = a ∧ sub (add p b) p = b := by
  cases p; cases a; cases b
  simp [add,sub,V.mk.injEq]; grind

theorem lattice_half (p a b : V K) :
    sub (add p a) (add (add p a) b) = neg b ∧
    sub (add p b) (add (add p a) b) = neg a := by
  cases p; cases a; cases b
  simp [add,sub,neg,V.mk.injEq]; grind

theorem swap_num (a b : V K) : num a b = num b a := by
  simp [num,sq,sub]; grind

theorem swap_den (a b : V K) : den a b = den b a := by
  simp [den,det]; grind

-- Solve the two projection equations (independent affine linear forms).
theorem coordinate_identity (a b c d x y z w : K)
    (h1 : a*x+b*y=z) (h2 : c*x+d*y=w) :
    (a*d-b*c)*x=d*z-b*w ∧
    (a*d-b*c)*y=a*w-c*z := by grind

end Ring

section Field
variable {K : Type} [Field K]
theorem affine_complement_radius (a b : V K) :
    num (neg b) (neg a) / (4*den (neg b) (neg a))
      = num a b / (4*den a b) := by
  rw [affine_complement_num,affine_complement_den,swap_num b a,swap_den b a]
end Field

-- All selections of one of two outgoing edges at each interior node.
-- `choices` is the row-choice expansion index set (not a determinant).
def choices : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (choices n).map (List.cons false) ++ (choices n).map (List.cons true)

theorem choices_length (n : Nat) : (choices n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [choices,ih,Nat.pow_succ]
    omega

theorem forest_count_bound (n : Nat) (isForest : List Bool → Bool) :
    ((choices n).filter isForest).length ≤ 2^n := by
  rw [← choices_length]
  exact List.length_filter_le _ _

-- Every interior full-tent center uses two positive-area triangles;
-- at least one further boundary triangle is required by the vertical edge.
theorem exponent_budget (m k b : Nat) (hb : 1 ≤ b) (h : 2*k+b ≤ m) :
    k ≤ (m-1)/2 := by omega

theorem denominator_bound (m k b d : Nat) (hb : 1 ≤ b)
    (h : 2*k+b ≤ m) (hd : d ≤ 2^k) : d ≤ 2^((m-1)/2) := by
  exact Nat.le_trans hd (Nat.pow_le_pow_right (by decide : 0 < 2) (exponent_budget m k b hb h))

-- Number of congruent right-triangular halves in the p by k rectangle
-- and k by k sloping triangular cap.
theorem trapezoid_count (p k : Nat) :
    2*p*k+k*k = (p+k)*(p+k)-p*p := by
  have he : (p+k)*(p+k) = p*p+(2*p*k+k*k) := by grind
  omega

-- Planar connected skeleton, m bounded faces, n original boundary
-- corners, B atomic boundary edges, S total true piece-side count.
-- Euler and degree budget imply at most 4m+n-6 fan triangles.
theorem cyclic_to_triangular_bound (V E m n B S t : Nat)
    (he : V+m=E+1) (hd : 3*V ≤ 2*E+n)
    (hb : n ≤ B) (hs : S+B ≤ 2*E)
    (ht : t+2*m=S) :
    t+6 ≤ 4*m+n := by omega

#print axioms affine_complement_num
#print axioms affine_complement_den
#print axioms lattice_translation
#print axioms lattice_half
#print axioms swap_num
#print axioms swap_den
#print axioms coordinate_identity
#print axioms affine_complement_radius
#print axioms choices_length
#print axioms forest_count_bound
#print axioms exponent_budget
#print axioms denominator_bound
#print axioms trapezoid_count
#print axioms cyclic_to_triangular_bound
end CircumradiusAffine118
