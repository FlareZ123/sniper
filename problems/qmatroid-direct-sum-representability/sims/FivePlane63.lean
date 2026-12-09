import Std
namespace FivePlane63
open Lean.Grind

/-- Five Plucker quadrics restricted to the four-dimensional wedge space.
    Homogeneous classification over any field, including characteristic two. -/
theorem five_plucker_lines {K : Type} [Field K] (x y z t : K)
    (h1 : (x-t)*y=0) (h2 : (x-t)*z=0) (h3 : t*(x-z)=0)
    (h4 : z*(t+y)=0) (h5 : t*(z+y)=0) :
    (y=0 ∧ z=0 ∧ t=0) ∨ (x=0 ∧ z=0 ∧ t=0) ∨
    (x=0 ∧ y=0 ∧ t=0) ∨ (x=0 ∧ y=0 ∧ z=0) ∨
    (x=t ∧ y= -t ∧ z=t) := by
  by_cases ht : t=0
  · by_cases hx : x=0
    · by_cases hz : z=0
      · exact Or.inr (Or.inl ⟨hx,hz,ht⟩)
      · have hy' : z*y=0 := by grind
        have hy := (Field.of_mul_eq_zero hy').resolve_left hz
        exact Or.inr (Or.inr (Or.inl ⟨hx,hy,ht⟩))
    · have hy' : x*y=0 := by grind
      have hz' : x*z=0 := by grind
      exact Or.inl ⟨(Field.of_mul_eq_zero hy').resolve_left hx,
        (Field.of_mul_eq_zero hz').resolve_left hx, ht⟩
  · have hxz := (Field.of_mul_eq_zero h3).resolve_left ht
    have hzy := (Field.of_mul_eq_zero h5).resolve_left ht
    by_cases hz : z=0
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by grind,by grind,hz⟩)))
    · have hxt := (Field.of_mul_eq_zero h2).resolve_right hz
      exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by grind,by grind,by grind⟩)))

/-- The Plucker quadratic is identically zero for any two-vector wedge. -/
theorem plucker_identity {K : Type} [CommRing K] (a b c d e f g h : K) :
    (a*f-b*e)*(c*h-d*g) - (a*g-c*e)*(b*h-d*f) +
      (a*h-d*e)*(b*g-c*f) = 0 := by grind

/-- The five coordinate quadrics of the specified wedge space are exactly
    the hypotheses of `five_plucker_lines`. -/
theorem quad_expansion {K : Type} [CommRing K] (x y z t : K) :
    let p12 := x-t
    let p13 : K := 0
    let p14 := -t
    let p15 := z
    let p23 : K := 0
    let p24 := -t
    let p25 := t
    let p34 := y
    let p35 := z
    let p45 := t
    (p12*p34-p13*p24+p14*p23=(x-t)*y) ∧
    (p12*p35-p13*p25+p15*p23=(x-t)*z) ∧
    (p12*p45-p14*p25+p15*p24=t*(x-z)) ∧
    (p13*p45-p14*p35+p15*p34=z*(t+y)) ∧
    (p23*p45-p24*p35+p25*p34=t*(z+y)) := by
  dsimp; grind

/-- Clearing the rational parametrization gives these seven coefficients. -/
theorem coefficient_expansion {K : Type} [CommRing K]
    (a b u0 u1 u2 u3 u4 u5 u6 : K) :
    (a-b)*(u0+u1*a+u2*b+u3*a*b)+b*(1+a)*(u4+u5*a+u6*b) =
      u0*a+(-u0+u4)*b+u1*a*a+(-u2+u6)*b*b+
      (-u1+u2+u4+u5)*a*b+(u3+u5)*a*a*b+(-u3+u6)*a*b*b := by grind

/-- Coefficient equations after clearing a-b.  The kernel is exactly the
    unique relation ac-bc-b-ab, in any characteristic. -/
theorem unique_relation {K : Type} [CommRing K] (u0 u1 u2 u3 u4 u5 u6 : K)
    (hA : u0=0) (hB : -u0+u4=0) (hAA : u1=0) (hBB : -u2+u6=0)
    (hAB : -u1+u2+u4+u5=0) (hAAB : u3+u5=0) (_hABB : -u3+u6=0) :
    u0=0 ∧ u1=0 ∧ u4=0 ∧ u3=u2 ∧ u5= -u2 ∧ u6=u2 := by grind

/-- Literal relation for the generic two-row matrix, no division needed. -/
theorem determinant_relation {K : Type} [CommRing K] (a b c : K)
    (h : (a-b)*c=b*(1+a)) :
    -b-a*b+a*c-b*c=0 := by grind

/-- Exact coordinates of w5=w1-w2+w3+w4 and its decomposable generator.
    Coordinates are ordered 12,13,14,15,23,24,25,34,35,45. -/
theorem fifth_wedge {K : Type} [CommRing K] :
    let u : Fin 5 → K := fun i => if i=3 then 0 else 1
    let v : Fin 5 → K := fun i => if i=3 then -1 else if i=4 then 1 else 0
    (u 0*v 1-u 1*v 0=0) ∧ (u 0*v 2-u 2*v 0=0) ∧
    (u 0*v 3-u 3*v 0= -1) ∧ (u 0*v 4-u 4*v 0=1) ∧
    (u 1*v 2-u 2*v 1=0) ∧ (u 1*v 3-u 3*v 1= -1) ∧
    (u 1*v 4-u 4*v 1=1) ∧ (u 2*v 3-u 3*v 2= -1) ∧
    (u 2*v 4-u 4*v 2=1) ∧ (u 3*v 4-u 4*v 3=1) := by
  dsimp
  simp
  grind

/-- Pairwise plane disjointness: all ten coordinate comparisons. -/
def plane {K : Type} [CommRing K] (i : Fin 5) (a b : K) : K × K × K × K × K :=
  if i=0 then (a,b,0,0,0)
  else if i=1 then (0,0,a,b,0)
  else if i=2 then (a,0,a,0,b)
  else if i=3 then (b,a+b,0,a,b)
  else (a,a,a,-b,a+b)

theorem disjoint_pair {K : Type} [CommRing K] (i j : Fin 5) (a b c d : K)
    (hij : i ≠ j) (h : plane i a b = plane j c d) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have hi : i=0 ∨ i=1 ∨ i=2 ∨ i=3 ∨ i=4 := by omega
  have hj : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
  rcases hi with rfl|rfl|rfl|rfl|rfl <;>
    rcases hj with rfl|rfl|rfl|rfl|rfl <;>
    simp [plane] at h hij ⊢ <;> grind

#print axioms five_plucker_lines
#print axioms plucker_identity
#print axioms quad_expansion
#print axioms coefficient_expansion
#print axioms unique_relation
#print axioms determinant_relation
#print axioms fifth_wedge
#print axioms disjoint_pair
end FivePlane63
