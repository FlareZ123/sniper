import Std
open Lean.Grind

/- Independent algebraic kernel for the pair-torus incidence argument.
   All geometric predicates use squared coordinates (not a metric axiom).
   This file does not formalize Bezout, divisor theory, FPS, or asymptotics. -/
namespace AxisColourReview135

variable {R : Type} [CommRing R]

structure V3 (R : Type) where
  x : R
  y : R
  z : R

 def normSq (a : V3 R) : R := a.x*a.x + a.y*a.y + a.z*a.z
 def dot (a b : V3 R) : R := a.x*b.x + a.y*b.y + a.z*b.z
 def sub (a b : V3 R) : V3 R := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
 def add (a b : V3 R) : V3 R := ⟨a.x+b.x,a.y+b.y,a.z+b.z⟩
 def scale (s : R) (a : V3 R) : V3 R := ⟨s*a.x,s*a.y,s*a.z⟩
 def cross (a b : V3 R) : V3 R :=
  ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩

 theorem gram_identity (a b : V3 R) :
    normSq (cross a b) = normSq a * normSq b - dot a b * dot a b := by
  cases a; cases b
  simp [normSq,cross,dot]
  grind

 theorem scale_norm (a : V3 R) (s : R) :
    normSq (scale s a) = s*s*normSq a := by
  cases a
  simp [normSq,scale]
  grind

 theorem legs (w e : V3 R) (d : R) (he : normSq e = 1) :
    normSq (sub w (scale d e)) = normSq w + d*d - 2*d*dot e w ∧
    normSq (add w (scale d e)) = normSq w + d*d + 2*d*dot e w := by
  cases w; cases e
  simp [normSq,sub,add,scale,dot] at *
  constructor <;> grind

 theorem cross_legs (w e : V3 R) (d : R) :
    cross (scale (-2*d) e) (sub w (scale d e)) = scale (-2*d) (cross e w) := by
  cases w; cases e
  simp [cross,scale,sub]
  congr 1 <;> grind

 theorem norm_cross_legs (w e : V3 R) (d : R) (he : normSq e = 1) :
    normSq (cross (scale (-2*d) e) (sub w (scale d e))) =
      4*d*d*(normSq w - dot e w * dot e w) := by
  rw [cross_legs, scale_norm, gram_identity, he]
  grind

 theorem norm_chord (e : V3 R) (d : R) (he : normSq e = 1) :
    normSq (scale (-2*d) e) = 4*d*d := by
  rw [scale_norm, he]
  grind

-- This is the denominator-cleared Euclidean circumdiameter-one criterion.
-- For noncollinear triples the squared cross product is nonzero, and the
-- usual circumradius formula is exactly this equality.
 def unitCircEq (p q z : V3 R) : Prop :=
    normSq (sub z p) * normSq (sub z q) * normSq (sub q p) =
      normSq (cross (sub q p) (sub z p))

 theorem centred_subs (c e w : V3 R) (d : R) :
    sub (add c w) (add c (scale d e)) = sub w (scale d e) ∧
    sub (add c w) (sub c (scale d e)) = add w (scale d e) ∧
    sub (sub c (scale d e)) (add c (scale d e)) = scale (-2*d) e := by
  cases c; cases e; cases w
  simp [sub,add,scale]
  constructor
  · congr 1 <;> grind
  constructor <;> congr 1 <;> grind

variable {F : Type} [Field F] [LE F] [LT F]
  [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]

 theorem torus_exact (c e w : V3 F) (d rho : F)
    (he : normSq e = 1) (hd : d ≠ 0)
    (hr : 4*(d*d+rho*rho)=1) :
    unitCircEq (add c (scale d e)) (sub c (scale d e)) (add c w) ↔
    (normSq w - d*d - 2*rho*rho)*(normSq w - d*d - 2*rho*rho)
       +4*rho*rho*dot e w*dot e w-rho*rho=0 := by
  obtain ⟨h1,h2,h3⟩ := centred_subs c e w d
  unfold unitCircEq
  rw [h1,h2,h3,norm_chord e d he,norm_cross_legs w e d he]
  obtain ⟨h4,h5⟩ := legs w e d he
  rw [h4,h5]
  have hn : 4*d*d ≠ 0 := by grind
  have hid : (normSq w + d*d - 2*d*dot e w)*
      (normSq w + d*d + 2*d*dot e w)-(normSq w-dot e w*dot e w) =
      (normSq w-d*d-2*rho*rho)*(normSq w-d*d-2*rho*rho)
         +4*rho*rho*dot e w*dot e w-rho*rho := by grind
  constructor <;> intro h <;> grind

 theorem collinear_roots (d rho t : F) (hd : d ≠ 0)
    (hr : 4*(d*d+rho*rho)=1) :
    (t*t-d*d-2*rho*rho)*(t*t-d*d-2*rho*rho)
      +4*rho*rho*t*t-rho*rho=0 ↔ t=d ∨ t= -d := by
  have hid : (t*t-d*d-2*rho*rho)*(t*t-d*d-2*rho*rho)
      +4*rho*rho*t*t-rho*rho=(t-d)*(t-d)*(t+d)*(t+d) := by grind
  rw [hid]
  constructor <;> intro h <;> grind

-- FPS dual K_{2,T}, dimension 6, and the summable rich-axis decay.
 theorem dual_exponents : (6*2-1 : Nat)=11 ∧ (6-1)*2=10 ∧ 6*(2-1)=6 ∧
    2*10+6=26 ∧ (2: Int)*11-3*10 = -8 ∧
    (26:Nat)*17 < 42*11 ∧ 26*5 < 12*11 := by decide

#print axioms gram_identity
#print axioms scale_norm
#print axioms legs
#print axioms cross_legs
#print axioms norm_cross_legs
#print axioms norm_chord
#print axioms centred_subs
#print axioms torus_exact
#print axioms collinear_roots
#print axioms dual_exponents
end AxisColourReview135
