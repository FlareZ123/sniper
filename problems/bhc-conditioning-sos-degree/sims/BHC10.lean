import Std

/- Algebraic core, over an arbitrary linearly ordered field, of the
   BHC-conditioning counterexample. Analytic polynomial Markov estimates,
   the interpretation of jets, Marshall's theorem, and the real asymptotics
   are proved or cited in the companion manuscript. -/
namespace BHC10
open Lean.Grind Std

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

-- A genuine ordered-field calculation, not numerical testing.
def family (x y z d e : R) : R :=
  (1-z)*(x*y+d) + z*(x+y) + e*z*(1-z)

theorem expanded (x y z d e : R) :
  family x y z d e = x*y-x*y*z+d+(e-d)*z+x*z+y*z-e*z*z := by
  unfold family
  grind

theorem face (x y d e : R) : family x y 0 d e = x*y+d := by
  unfold family
  grind

theorem active_chart (a b c d e : R) :
  family a b (1-c) d e = a+b+(d+e)*c - c*a-c*b-e*c*c+a*b*c := by
  unfold family
  grind

theorem box_archimedean_identity (u : R) :
  1-u*u = (1-u) + u*(1-u)*(1-u) + (1-u)*u*u := by
  grind

theorem nonnegative (x y z d e : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (hd : 0 < d) (he : 0 < e) : 0 ≤ family x y z d e := by
  have hxy : 0 ≤ x*y := OrderedRing.mul_nonneg hx hy
  have h1z : 0 ≤ 1-z := by grind
  have h1 : 0 ≤ x*y+d := by grind
  have h2 : 0 ≤ x+y := by grind
  have h3 : 0 ≤ e*z := OrderedRing.mul_nonneg (by grind) hz
  have ha := OrderedRing.mul_nonneg h1z h1
  have hb := OrderedRing.mul_nonneg hz h2
  have hc := OrderedRing.mul_nonneg h3 h1z
  unfold family
  grind

theorem unique_zero (x y z d e : R)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hz1 : z ≤ 1)
    (hd : 0 < d) (he : 0 < e) :
    family x y z d e = 0 ↔ x=0 ∧ y=0 ∧ z=1 := by
  constructor
  · intro h
    have hxy : 0 ≤ x*y := OrderedRing.mul_nonneg hx hy
    have h1z : 0 ≤ 1-z := by grind
    have h1 : 0 < x*y+d := by grind
    have h2 : 0 ≤ x+y := by grind
    have h3 : 0 ≤ e*z := OrderedRing.mul_nonneg (by grind) hz
    have hb := OrderedRing.mul_nonneg hz h2
    have hc := OrderedRing.mul_nonneg h3 h1z
    have hza : z=1 := by
      by_cases hn : z = 1
      · exact hn
      · have hp : 0 < 1-z := by grind
        have ha := OrderedRing.mul_pos hp h1
        unfold family at h
        grind
    subst z
    unfold family at h
    grind
  · intro h
    rcases h with ⟨rfl,rfl,rfl⟩
    unfold family
    grind

-- A four-coordinate jet of a polynomial in x,y at (0,0): coefficient
-- of 1, x, y, xy respectively. The multiplication below is exact in
-- R[x,y]/(x^2,y^2); hence the fourth coordinate is the mixed derivative.
structure Jet (R : Type) where
  v : R
  x : R
  y : R
  xy : R

def jadd (p q : Jet R) : Jet R :=
  ⟨p.v+q.v,p.x+q.x,p.y+q.y,p.xy+q.xy⟩
def jmul (p q : Jet R) : Jet R :=
  ⟨p.v*q.v,p.x*q.v+p.v*q.x,p.y*q.v+p.v*q.y,
   p.xy*q.v+p.x*q.y+p.y*q.x+p.v*q.xy⟩

def jone : Jet R := ⟨1,0,0,0⟩
def jx : Jet R := ⟨0,1,0,0⟩
def jy : Jet R := ⟨0,0,1,0⟩
def jmx : Jet R := ⟨1,-1,0,0⟩
def jmy : Jet R := ⟨1,0,-1,0⟩

theorem square_mixed (p : Jet R) :
    (jmul p p).xy = 2*(p.x*p.y+p.v*p.xy) := by
  simp [jmul]
  grind

theorem square_first (p : Jet R) :
    (jmul p p).x = 2*p.v*p.x ∧ (jmul p p).y = 2*p.v*p.y := by
  simp [jmul]
  grind

def certificateJet (p0 p1 p2 p3 p4 : Jet R) : Jet R :=
  jadd (jadd (jadd (jadd p0 (jmul jx p1)) (jmul jy p2))
    (jmul jmx p3)) (jmul jmy p4)

theorem certificate_mixed (p0 p1 p2 p3 p4 : Jet R) :
    (certificateJet p0 p1 p2 p3 p4).xy =
      p0.xy+p1.y+p2.x+p3.xy-p3.y+p4.xy-p4.x := by
  simp [certificateJet,jadd,jmul,jx,jy,jmx,jmy]
  grind

theorem mixed_bound (p0 p1 p2 p3 p4 : Jet R) (B : R)
    (h0 : p0.xy ≤ 192*B) (h1 : p1.y ≤ 192*B)
    (h2 : p2.x ≤ 192*B) (h3 : p3.xy ≤ 192*B)
    (h3' : -p3.y ≤ 16*B) (h4 : p4.xy ≤ 192*B)
    (h4' : -p4.x ≤ 16*B) (hB : 0 ≤ B)
    (hcert : (certificateJet p0 p1 p2 p3 p4).xy=1) : 1 ≤ 1000*B := by
  rw [certificate_mixed] at hcert
  grind

#print axioms expanded
#print axioms face
#print axioms active_chart
#print axioms box_archimedean_identity
#print axioms nonnegative
#print axioms unique_zero
#print axioms square_mixed
#print axioms square_first
#print axioms certificate_mixed
#print axioms mixed_bound
end BHC10
