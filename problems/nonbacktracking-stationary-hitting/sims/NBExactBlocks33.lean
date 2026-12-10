import Std

namespace NBExactBlocks33

-- The energy identity is supplied by the two optimality orthogonalities.
-- Lists encode the edge set, including edges whose resistance is unchanged.
def sumOn {I : Type} (es : List I) (f : I → Rat) : Rat := (es.map f).sum

theorem sum_sub {I : Type} (es : List I) (f g : I → Rat) :
    sumOn es f - sumOn es g = sumOn es (fun e => f e - g e) := by
  induction es with
  | nil => simp [sumOn] <;> grind
  | cons e es ih =>
    simp only [sumOn, List.map_cons, List.sum_cons] at *
    grind

theorem cross_energy {I : Type} (es : List I)
    (r0 r1 i0 i1 : I → Rat) (E0 E1 : Rat)
    (h0 : E0 = sumOn es (fun e => r0 e * i0 e * i1 e))
    (h1 : E1 = sumOn es (fun e => r1 e * i0 e * i1 e)) :
    E1 - E0 = sumOn es (fun e => (r1 e-r0 e)*i0 e*i1 e) := by
  rw [h1,h0,sum_sub]
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

-- Centering one distinguished terminal current and d-1 equal currents.
theorem terminal_cross (d mu a b x y : Rat)
    (h0 : a+(d-1)*x=d*mu) (h1 : b+(d-1)*y=d*mu) :
    (d-1)*((a-mu)*(b-mu)+(d-1)*(x-mu)*(y-mu)) =
      d*(a-mu)*(b-mu) := by
  grind

-- Two distinguished currents and q identical currents, d=q+2.
-- Averages and half-differences are explicit; no division hypotheses.
theorem bulk_cross (q mu a0 b0 x0 a1 b1 x1 t0 t1 z0 z1 : Rat)
    (ht0 : 2*t0=a0+b0) (ht1 : 2*t1=a1+b1)
    (hz0 : z0=a0-b0) (hz1 : z1=a1-b1)
    (hm0 : a0+b0+q*x0=(q+2)*mu)
    (hm1 : a1+b1+q*x1=(q+2)*mu) :
    2*(q+2)*((a0-mu)*(a1-mu)+(b0-mu)*(b1-mu)+q*(x0-mu)*(x1-mu)) =
      (q+2)*z0*z1+4*q*(t0-x0)*(t1-x1) := by
  grind

-- Subtract the equations for the two terminals, and subtract the
-- average terminal equation from the common remaining-bulk equation.
theorem bulk_scattering (q l a b x Sa Sb Sx t : Rat)
    (ha : a+q*l*(a-x)=Sa)
    (hb : b+q*l*(b-x)=Sb)
    (hx : x+l*(2*x-a-b)=Sx)
    (ht : 2*t=a+b) :
    (1+q*l)*(a-b)=Sa-Sb ∧
    2*(1+(q+2)*l)*(t-x)=Sa+Sb-2*Sx := by
  constructor <;> grind

-- The ring port-current numerator's increment equals mu times the
-- total resistance increment; hence the centered current is rescaled.
theorem ring_center (T B a mu p p0 : Rat)
    (h : (T+B*a)*p=T*p0+B*a*mu) :
    (T+B*a)*(p-mu)=T*(p0-mu) := by grind

-- Identity for the coefficient of alpha in the ring numerator.
-- This is cleared of the positive denominator 2*k*d*(d+1).
theorem ring_numerator (d k n : Rat) (hn : n=k*(d+1)) :
    n*(2*k-1)+k*(d-1)=2*k*(n-1) := by grind

-- A closed rational expression for the regular-ring terminal p0-mu.
theorem ring_base_center (d k n p mu : Rat)
    (_hn : n=k*(d+1)) (hp : 2*n*p=n-(d-1))
    (hm : d*n*mu=n-1) :
    2*d*n*(p-mu)=(d-2)*n-d*(d-1)+2 := by grind

-- Variance sum for the two-mode local solution with the constraints
-- produced by the electrical equations at alpha=0 and alpha=1/d.
-- The conclusion is the cleared exact formula for gamma, not a sample.
theorem bulk_formula (q mu a0 b0 x0 a1 b1 x1 t0 t1 z0 z1 A0 A1 B0 B1 D S : Rat)
    (ht0 : 2*t0=a0+b0) (ht1 : 2*t1=a1+b1)
    (hz0 : z0=a0-b0) (hz1 : z1=a1-b1)
    (hm0 : a0+b0+q*x0=(q+2)*mu)
    (hm1 : a1+b1+q*x1=(q+2)*mu)
    (hA0 : A0*z0=D) (hA1 : A1*z1=D)
    (hB0 : 2*B0*(t0-x0)=S) (hB1 : 2*B1*(t1-x1)=S) :
    2*(q+2)*A0*A1*B0*B1*((a0-mu)*(a1-mu)+(b0-mu)*(b1-mu)+q*(x0-mu)*(x1-mu)) =
      (q+2)*B0*B1*D*D+q*A0*A1*S*S := by
  have h := bulk_cross q mu a0 b0 x0 a1 b1 x1 t0 t1 z0 z1 ht0 ht1 hz0 hz1 hm0 hm1
  grind

#print axioms cross_energy
#print axioms terminal_cross
#print axioms bulk_cross
#print axioms bulk_scattering
#print axioms ring_center
#print axioms ring_numerator
#print axioms ring_base_center
#print axioms bulk_formula
end NBExactBlocks33
