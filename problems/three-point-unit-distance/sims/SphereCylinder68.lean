import Std
open Lean.Grind

namespace SphereCylinder68

-- U=|z-m|^2, D=|p-q|^2/4, T=(e dot (z-m))^2.
-- The product of the two squared legs minus the squared radial distance.
theorem torus_identity {R : Type} [CommRing R] (U D T : R) :
    (U+D)*(U+D)-4*D*T-(U-T) =
      (U-D)*(U-D)-(1-4*D)*(U-T) := by grind

-- P is the square of the major radius, with 4(D+P)=1.
theorem complete_square {R : Type} [CommRing R] (U D T P : R)
    (h : 4*(D+P)=1) :
    (U-D)*(U-D)-4*P*(U-T) =
      (U-D-2*P)*(U-D-2*P)+4*P*T-P := by grind

-- After restricting z to a sphere, the two squared terms are affine in z.
theorem sphere_section {R : Type} [CommRing R]
    (U D P T t r m k : R) (h : 4*(D+P)=1)
    (hu : U=r+m-2*k) (ht : T=t*t) :
    (U-D)*(U-D)-(1-4*D)*(U-T) =
      (r+m-2*k-D-2*P)*(r+m-2*k-D-2*P)+4*P*t*t-P := by grind

variable {R : Type} [Field R] [LE R] [LT R]
  [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

-- Affine image of a circle in R^2. Five exact points suffice to determine
-- the first and second harmonics. a,d are the constant terms; (b,e),(c,f)
-- are the two columns of the linear part.
theorem circle_coefficients (a b c d e f K : R)
    (h1 : (a+b)*(a+b)+(d+e)*(d+e)=K)
    (h2 : (a-b)*(a-b)+(d-e)*(d-e)=K)
    (h3 : (a+c)*(a+c)+(d+f)*(d+f)=K)
    (h4 : (a-c)*(a-c)+(d-f)*(d-f)=K)
    (h5 : (5*a+3*b+4*c)*(5*a+3*b+4*c)+
          (5*d+3*e+4*f)*(5*d+3*e+4*f)=25*K) :
    a*b+d*e=0 ∧ a*c+d*f=0 ∧ b*b+e*e=c*c+f*f ∧
      b*c+e*f=0 ∧ a*a+d*d+b*b+e*e=K := by
  have h12 : a*b+d*e=0 := by grind
  have h34 : a*c+d*f=0 := by grind
  have hl : b*b+e*e=c*c+f*f := by grind
  have hk : a*a+d*d+b*b+e*e=K := by grind
  have hc : b*c+e*f=0 := by grind
  exact ⟨h12,h34,hl,hc,hk⟩

-- Two orthogonal equal nonzero columns are independent; the constant vector
-- orthogonal to both is zero. This also transfers the norm to the rows.
theorem circle_rank_two (a b c d e f K : R)
    (ha : a*b+d*e=0) (hd : a*c+d*f=0)
    (hl : b*b+e*e=c*c+f*f) (ho : b*c+e*f=0)
    (hk : a*a+d*d+b*b+e*e=K) (hpos : 0<b*b+e*e) :
    a=0 ∧ d=0 ∧ b*b+c*c=K ∧ e*e+f*f=K ∧ b*e+c*f=0 := by
  have hdet : (b*f-c*e)*(b*f-c*e)=(b*b+e*e)*(b*b+e*e) := by grind
  have hn : b*f-c*e ≠ 0 := by
    intro h
    have hp := OrderedRing.mul_pos hpos hpos
    grind
  have hza : a*(b*f-c*e)=0 := by grind
  have hzd : d*(b*f-c*e)=0 := by grind
  have ha0 : a=0 := by grind
  have hd0 : d=0 := by grind
  have hK : K=b*b+e*e := by grind
  have hKne : K≠0 := by grind
  have hr1 : K*(b*b+c*c-K)=0 := by grind
  have hr2 : K*(e*e+f*f-K)=0 := by grind
  have hr3 : K*(b*e+c*f)=0 := by grind
  exact ⟨ha0,hd0,by grind,by grind,by grind⟩

-- If both columns have zero squared norm the entire linear part vanishes.
theorem circle_rank_zero (b c e f : R)
    (h : b*b+e*e=0) (hl : b*b+e*e=c*c+f*f) :
    b=0 ∧ c=0 ∧ e=0 ∧ f=0 := by
  have hs (x : R) : 0≤x*x := by
    by_cases h : 0≤x
    · exact OrderedRing.mul_nonneg h h
    · have hnx : 0≤-x := by grind
      have hp := OrderedRing.mul_nonneg hnx hnx
      grind
  have hb := hs b
  have hc := hs c
  have he := hs e
  have hf := hs f
  have hb0 : b*b=0 := by grind
  have hc0 : c*c=0 := by grind
  have he0 : e*e=0 := by grind
  have hf0 : f*f=0 := by grind
  grind

-- Rank-two circle: T is the square of the normal projection of the chord
-- direction. If T>0, orthogonality makes the displacement tangential.
-- Clearing the radius equation then forces T*(1-4P*(1-T))=0.
theorem meridian_normal (P T r2 : R) (hP : 0<P) (hP1 : 4*P<1)
    (hT : 0≤T) (_hT1 : T<1) (hr : 4*r2*(1-T)=1)
    (hcircle : 4*P*(1-T)+4*r2=1+4*P) : T=0 := by
  have hp := OrderedRing.mul_nonneg (show 0≤P by grind) hT
  have hfac : T*(1-4*P*(1-T))=0 := by grind
  have hn : 0<1-4*P*(1-T) := by grind
  grind

-- The nonparallel comparison exception is an involutory reflection;
-- equality of Lorentz norms after w' = +/- (lambda*N-w) gives this scalar.
theorem reflection_parameter (lam N W : R) (h : lam≠0)
    (he : lam*lam*N-2*lam*W=0) : lam*N=2*W := by
  have hf : lam*(lam*N-2*W)=0 := by grind
  grind

-- Exponents: dimension 4 yields 9/4, dimension 6 yields 30/13;
-- both strictly smaller than 7/3, and the latter smaller than 12/5.
theorem exponent_arithmetic :
    (2*4+2*(5*4-6))*4=9*(5*4-4) ∧
    (2*6+2*(5*6-6))*13=30*(5*6-4) ∧
    9*3<7*4 ∧ 30*3<7*13 ∧ 30*5<12*13 := by decide

#print axioms torus_identity
#print axioms complete_square
#print axioms sphere_section
#print axioms circle_coefficients
#print axioms circle_rank_two
#print axioms circle_rank_zero
#print axioms meridian_normal
#print axioms reflection_parameter
#print axioms exponent_arithmetic
end SphereCylinder68
