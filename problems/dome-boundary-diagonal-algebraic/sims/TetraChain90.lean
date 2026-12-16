import Lean
import Std

namespace TetraChain90
open Lean.Grind Std

variable {K : Type} [CommRing K]

def energy (u v w : K) : K :=
  u^2+v^2+w^2+(u+v)^2+(v+w)^2+(u+v+w)^2

def linear (u v w : K) : K := 3*u+4*v+3*w

theorem cauchy_identity (u v w : K) :
  5*energy u v w-(linear u v w)^2 =
  2*(u-v)^2+4*(u-w)^2+2*(v-w)^2 := by
  unfold energy linear
  grind

def pairEnergy (a b c d : K) : K :=
  (a-b)^2+(a-c)^2+(a-d)^2+(b-c)^2+(b-d)^2+(c-d)^2

theorem tetra_variance (x y z : K) :
  pairEnergy (x+y+z) (x-y-z) (-x+y-z) (-x-y+z) =
  16*(x*x+y*y+z*z) := by
  unfold pairEnergy
  grind

theorem gaps_energy (a u v w : K) :
  pairEnergy a (a+u) (a+u+v) (a+u+v+w)=energy u v w := by
  unfold pairEnergy energy
  grind

inductive Rank where
  | first | second | third | fourth

def oldRank (i : Rank) (u v w : K) : K :=
  match i with
  | .first => 0
  | .second => u
  | .third => u+v
  | .fourth => u+v+w

def remaining (i : Rank) (u v w : K) : K × K × K :=
  match i with
  | .first => (u,u+v,u+v+w)
  | .second => (0,u+v,u+v+w)
  | .third => (0,u,u+v+w)
  | .fourth => (0,u,u+v)

def insert (j : Rank) (p : K × K × K) (e : K) : K × K × K × K :=
  match j with
  | .first => (e,p.1,p.2.1,p.2.2)
  | .second => (p.1,e,p.2.1,p.2.2)
  | .third => (p.1,p.2.1,e,p.2.2)
  | .fourth => (p.1,p.2.1,p.2.2,e)

def potential20 (p : K × K × K × K) : K :=
  3*(p.1+p.2.2.2)+7*(p.2.1+p.2.2.1)

def oldHeights (u v w : K) : K × K × K × K := (0,u,u+v,u+v+w)

theorem potential_center (a u v w : K) :
  potential20 (a,a+u,a+u+v,a+u+v+w) -
  5*(a+(a+u)+(a+u+v)+(a+u+v+w)) = 2*(u-w) := by
  unfold potential20
  grind

/-- Ten times a translation-equivariant potential on a sorted unit triangle. -/
def facePotential10 (p : K × K × K) : K := 3*p.1+4*p.2.1+3*p.2.2

theorem face_center (a b c : K) :
  3*facePotential10 (a,b,c)-10*(a+b+c)=(b-a)-(c-b) := by
  unfold facePotential10
  grind

theorem extreme_face_difference (u v w : K) :
  facePotential10 (remaining .first u v w)-facePotential10 (remaining .fourth u v w)=
  linear u v w := by
  unfold facePotential10 remaining linear
  grind

/-- The six off-diagonal cross-edge squared lengths for scalar coordinates. -/
def cross6 (d r0 r1 r2 s0 s1 s2 : K) : K :=
  (d+r0-s1)^2+(d+r0-s2)^2+(d+r1-s0)^2+(d+r1-s2)^2+
  (d+r2-s0)^2+(d+r2-s1)^2

theorem octa_cross_identity (d r0 r1 r2 s0 s1 s2 : K)
    (hr : r0+r1+r2=0) (hs : s0+s1+s2=0) :
  cross6 d r0 r1 r2 s0 s1 s2 = 6*d^2+
    (r0^2+r1^2+r2^2)+(s0^2+s1^2+s2^2)+
    ((r0+s0)^2+(r1+s1)^2+(r2+s2)^2) := by
  unfold cross6
  grind

structure V (K : Type) where
  x : K
  y : K
  z : K

def vsq (p : V K) : K := p.x^2+p.y^2+p.z^2
def vadd (p q : V K) : V K := ⟨p.x+q.x,p.y+q.y,p.z+q.z⟩
def vsub (p q : V K) : V K := ⟨p.x-q.x,p.y-q.y,p.z-q.z⟩
def cross6V (d r0 r1 r2 s0 s1 s2 : V K) : K :=
  vsq (vadd d (vsub r0 s1))+vsq (vadd d (vsub r0 s2))+
  vsq (vadd d (vsub r1 s0))+vsq (vadd d (vsub r1 s2))+
  vsq (vadd d (vsub r2 s0))+vsq (vadd d (vsub r2 s1))

theorem octa_vector_identity (d r0 r1 r2 s0 s1 s2 : V K)
    (hr : vadd (vadd r0 r1) r2=⟨0,0,0⟩)
    (hs : vadd (vadd s0 s1) s2=⟨0,0,0⟩) :
  cross6V d r0 r1 r2 s0 s1 s2 = 6*vsq d+
    (vsq r0+vsq r1+vsq r2)+(vsq s0+vsq s1+vsq s2)+
    (vsq (vadd r0 s0)+vsq (vadd r1 s1)+vsq (vadd r2 s2)) := by
  have hrx := congrArg V.x hr
  have hry := congrArg V.y hr
  have hrz := congrArg V.z hr
  have hsx := congrArg V.x hs
  have hsy := congrArg V.y hs
  have hsz := congrArg V.z hs
  simp [vadd] at hrx hry hrz hsx hsy hsz
  have hx := octa_cross_identity d.x r0.x r1.x r2.x s0.x s1.x s2.x hrx hsx
  have hy := octa_cross_identity d.y r0.y r1.y r2.y s0.y s1.y s2.y hry hsy
  have hz := octa_cross_identity d.z r0.z r1.z r2.z s0.z s1.z s2.z hrz hsz
  unfold cross6 at hx hy hz
  unfold cross6V vsq vadd vsub
  grind

-- Coarea weights, scaled by ten, depend only on number of port vertices below a cut.
def mass10 (n : Nat) : Int := match n with
  | 0 => 10 | 1 => 7 | 2 => 3 | _ => 0

def activePort (n : Nat) : Int := if n=1 ∨ n=2 then 1 else 0

-- Categories 0,1,2,3,4 = one low, two low, middle, two high, one high.
def cutCrossMin (k : Nat) : Int := match k with
  | 0 => 4 | 1 => 6 | 2 => 7 | 3 => 6 | _ => 4

def cutOK (k n : Nat) : Bool := match k with
  | 0 => n≤1 | 1 => n≤2 | 2 => n≤3 | 3 => 1≤n && n≤3 | _ => 2≤n && n≤3

theorem all_cut_inequalities : ∀ k ∈ List.range 5,
    ∀ a ∈ List.range 4, ∀ b ∈ List.range 4,
      cutOK k a = true → cutOK k b = true →
        7*(mass10 b-mass10 a) ≤ 10*(cutCrossMin k-activePort a-activePort b) := by decide

theorem arbitrary_cross_count (k a b : Nat) (c : Int)
    (hk : k ∈ List.range 5) (ha : a ∈ List.range 4) (hb : b ∈ List.range 4)
    (hA : cutOK k a = true) (hB : cutOK k b = true)
    (hc : cutCrossMin k ≤ c) :
    7*(mass10 b-mass10 a) ≤ 10*(c-activePort a-activePort b) := by
  have h := all_cut_inequalities k hk a ha b hb hA hB
  omega

section Ordered
variable [LE K] [LT K] [IsLinearOrder K] [LawfulOrderLT K] [OrderedRing K]

def sorted4 (p : K × K × K × K) : Prop :=
  p.1 ≤ p.2.1 ∧ p.2.1 ≤ p.2.2.1 ∧ p.2.2.1 ≤ p.2.2.2

/-- The actual new sorted heights for every tetrahedral reflection. -/
theorem potential_step (i j : Rank) (u v w e : K)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w)
    (hr : 3*e = 2*((remaining i u v w).1+(remaining i u v w).2.1+
                         (remaining i u v w).2.2)-3*oldRank i u v w)
    (hs : sorted4 (insert j (remaining i u v w) e)) :
    potential20 (insert j (remaining i u v w) e) -
      potential20 (oldHeights u v w) ≤ 2*linear u v w := by
  cases i <;> cases j <;>
    simp [remaining, oldRank, insert, sorted4, potential20, oldHeights, linear] at * <;> grind

theorem linear_square_bound (u v w : K) (hE : energy u v w=2) :
    (linear u v w)^2 ≤ 10 := by
  have h := cauchy_identity u v w
  have h1 : 0 ≤ (u-v)^2 := by
    exact OrderedRing.sq_nonneg
  have h2 : 0 ≤ (u-w)^2 := by
    exact OrderedRing.sq_nonneg
  have h3 : 0 ≤ (v-w)^2 := by
    exact OrderedRing.sq_nonneg
  rw [hE] at h
  grind

/-- If s is the positive square root of ten, the actual potential grows
    by at most 2s, i.e. the unscaled potential grows by 1/s. -/
theorem step_bound (i j : Rank) (u v w e s : K)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w)
    (hE : energy u v w=2) (hsqrt : s*s=10) (hpos : 0 ≤ s)
    (hr : 3*e = 2*((remaining i u v w).1+(remaining i u v w).2.1+
                         (remaining i u v w).2.2)-3*oldRank i u v w)
    (hs : sorted4 (insert j (remaining i u v w) e)) :
    potential20 (insert j (remaining i u v w) e) -
      potential20 (oldHeights u v w) ≤ 2*s := by
  have hb := potential_step i j u v w e hu hv hw hr hs
  have he := linear_square_bound u v w hE
  have hL : 0 ≤ linear u v w := by unfold linear; grind
  have hLs : linear u v w ≤ s := by
    apply Classical.byContradiction; intro hneg
    have hl : s < linear u v w := by grind
    have hpp : 0 < linear u v w := by grind
    have h1 := OrderedRing.mul_lt_mul_of_pos_left hl hpp
    have h2 : s*s ≤ s*linear u v w :=
      OrderedRing.mul_le_mul_of_nonneg_left (Std.le_of_lt hl) hpos
    rw [Semiring.pow_two] at he
    grind
  grind

/-- Any two triangular faces of one regular tetrahedron have potential
    difference at most the extremal face difference. -/
theorem face_step (i j : Rank) (u v w : K)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w) :
    facePotential10 (remaining i u v w)-facePotential10 (remaining j u v w) ≤
      linear u v w := by
  cases i <;> cases j <;> simp [facePotential10,remaining,linear] <;> grind

theorem face_step_bound (i j : Rank) (u v w s : K)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hw : 0 ≤ w)
    (hE : energy u v w=2) (hsqrt : s*s=10) (hpos : 0 ≤ s) :
    facePotential10 (remaining i u v w)-facePotential10 (remaining j u v w) ≤ s := by
  have hb := face_step i j u v w hu hv hw
  have he := linear_square_bound u v w hE
  have hL : 0 ≤ linear u v w := by unfold linear; grind
  have hLs : linear u v w ≤ s := by
    apply Classical.byContradiction; intro hneg
    have hl : s < linear u v w := by grind
    have hpp : 0 < linear u v w := by grind
    have h1 := OrderedRing.mul_lt_mul_of_pos_left hl hpp
    have h2 : s*s ≤ s*linear u v w :=
      OrderedRing.mul_le_mul_of_nonneg_left (Std.le_of_lt hl) hpos
    rw [Semiring.pow_two] at he
    grind
  grind

theorem face_center_bound (a b c : K) (hab : a≤b) (hbc : b≤c) (hspan : c-a≤1) :
    -1 ≤ 3*facePotential10 (a,b,c)-10*(a+b+c) ∧
    3*facePotential10 (a,b,c)-10*(a+b+c) ≤ 1 := by
  rw [face_center]
  grind

theorem vsq_nonneg (p : V K) : 0 ≤ vsq p := by
  have hx : 0 ≤ p.x^2 := OrderedRing.sq_nonneg
  have hy : 0 ≤ p.y^2 := OrderedRing.sq_nonneg
  have hz : 0 ≤ p.z^2 := OrderedRing.sq_nonneg
  unfold vsq
  grind

theorem octa_centroid_bound (d r0 r1 r2 s0 s1 s2 : V K)
    (hr : vadd (vadd r0 r1) r2=⟨0,0,0⟩)
    (hs : vadd (vadd s0 s1) s2=⟨0,0,0⟩)
    (hR : vsq r0+vsq r1+vsq r2=1)
    (hS : vsq s0+vsq s1+vsq s2=1)
    (hc : cross6V d r0 r1 r2 s0 s1 s2=6) :
    3*vsq d ≤ 2 := by
  have h := octa_vector_identity d r0 r1 r2 s0 s1 s2 hr hs
  have h0 := vsq_nonneg (vadd r0 s0)
  have h1 := vsq_nonneg (vadd r1 s1)
  have h2 := vsq_nonneg (vadd r2 s2)
  rw [hc,hR,hS] at h
  grind

end Ordered

#print axioms cauchy_identity
#print axioms tetra_variance
#print axioms gaps_energy
#print axioms potential_center
#print axioms potential_step
#print axioms linear_square_bound
#print axioms step_bound
#print axioms face_center
#print axioms extreme_face_difference
#print axioms face_step
#print axioms face_step_bound
#print axioms octa_cross_identity
#print axioms octa_vector_identity
#print axioms all_cut_inequalities
#print axioms arbitrary_cross_count
#print axioms face_center_bound
#print axioms octa_centroid_bound
end TetraChain90
