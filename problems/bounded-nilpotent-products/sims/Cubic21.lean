import Std
open Lean.Grind

/-! Torsion-safe ring identities for the cubic exponent-five theorem.
Only explicit residue-comparability and unit-witness assumptions are used. -/
namespace Cubic21
variable {R : Type} [CommRing R]

def LeResidue (p a b : R) : Prop := ∃ c v : R, a=c*b+p*v

def Chain (p : R) : Prop := ∀ a b : R, LeResidue p a b ∨ LeResidue p b a

def StrongChain (p : R) : Prop := ∀ a b c : R,
  LeResidue p b a ∨ (∃ t v u : R, a=t*b+p*v ∧ u*(1+c*t)=1)

theorem residueTrans {p a b c : R} (h1 : LeResidue p a b) (h2 : LeResidue p b c) : LeResidue p a c := by
  obtain ⟨r,u,hu⟩ := h1
  obtain ⟨s,v,hv⟩ := h2
  exact ⟨r*s,r*v+u,by grind⟩

theorem chain3 (p x y z : R) (ch : Chain p) :
    (LeResidue p y x ∧ LeResidue p z x) ∨
    (LeResidue p x y ∧ LeResidue p z y) ∨
    (LeResidue p x z ∧ LeResidue p y z) := by
  rcases ch x y with hxy | hyx
  · rcases ch y z with hyz | hzy
    · exact Or.inr (Or.inr ⟨residueTrans hxy hyz,hyz⟩)
    · exact Or.inr (Or.inl ⟨hxy,hzy⟩)
  · rcases ch x z with hxz | hzx
    · exact Or.inr (Or.inr ⟨hxz,residueTrans hyx hxz⟩)
    · exact Or.inl ⟨hyx,hzx⟩

-- x^3=y^3=0, y=a*x+p*b implies these three identities without cancellation.
theorem residual3 (p x a b : R) (hx : x^3=0) (hy : (a*x+p*b)^3=0) :
    p^3*x^2*b^3=0 := by
  have h := congrArg (fun z : R => x^2*z) hy
  grind

theorem residual3bin (x a b : R) (hx : x^3=0) (hy : (a*x+2*b)^3=0) :
    16*b^3*(a*x+b)=0 := by
  have h := congrArg (fun z : R => (2*b-a*x)*z) hy
  grind

theorem residual3ter (x a b : R) (hx : x^3=0) (hy : (a*x+3*b)^3=0) :
    81*x*b^2*(a*x+b)=0 := by
  have h := congrArg (fun z : R => 3*x*z) hy
  grind

theorem smallB (p x b : R) (hp : p^5=0) (hx : x^3=0)
    (hb : LeResidue p b x) : p^4*x*b^3=0 ∧ p^4*x^2*b^2=0 := by
  obtain ⟨c,v,eq⟩ := hb
  constructor <;> grind

theorem binB (x a b : R) (hp : (2:R)^5=0) (hx : x^3=0)
    (hy : (a*x+2*b)^3=0) (sch : StrongChain (2:R)) :
    (2:R)^4*x*b^3=0 ∧ (2:R)^4*x^2*b^2=0 := by
  rcases sch x b a with h | ⟨t,v,u,hx',hu⟩
  · exact smallB 2 x b hp hx h
  · have h := residual3bin x a b hx hy
    have hb0 : (2:R)^4*b^4*(1+a*t)=0 := by
      clear hy hx sch hu u
      calc
        (2:R)^4*b^4*(1+a*t) = 16*b^3*(a*x+b) - (2:R)^5*a*v*b^3 := by
          clear h hp
          grind
        _ = 0 := by rw [h,hp]; grind
    have hb : (2:R)^4*b^4=0 := by
      clear hy hx sch h hp hx'
      calc
        (2:R)^4*b^4 = ((2:R)^4*b^4*(1+a*t))*u := by
          clear hb0
          grind
        _ = 0 := by rw [hb0]; grind
    clear hy hx sch h hb0 hu a u
    constructor
    · calc
        (2:R)^4*x*b^3 = t*((2:R)^4*b^4)+(2:R)^5*v*b^3 := by clear hp hb; grind
        _ = 0 := by rw [hb,hp]; grind
    · calc
        (2:R)^4*x^2*b^2 = t^2*((2:R)^4*b^4)+(2:R)^5*(2*t*b^3*v+2*b^2*v^2) := by clear hp hb; grind
        _ = 0 := by rw [hb,hp]; grind

theorem terB (x a b : R) (hp : (3:R)^5=0) (hx : x^3=0)
    (hy : (a*x+3*b)^3=0) (sch : StrongChain (3:R)) :
    (3:R)^4*x*b^3=0 ∧ (3:R)^4*x^2*b^2=0 := by
  rcases sch x b a with h | ⟨t,v,u,hx',hu⟩
  · exact smallB 3 x b hp hx h
  · have h := residual3ter x a b hx hy
    have hb0 : (3:R)^4*x*b^3*(1+a*t)=0 := by
      clear hy hx sch hu u
      calc
        (3:R)^4*x*b^3*(1+a*t) = 81*x*b^2*(a*x+b) - (3:R)^5*x*b^2*a*v := by
          clear h hp
          grind
        _ = 0 := by rw [h,hp]; grind
    have hb : (3:R)^4*x*b^3=0 := by
      clear hy hx sch h hp hx'
      calc
        (3:R)^4*x*b^3 = ((3:R)^4*x*b^3*(1+a*t))*u := by
          clear hb0
          grind
        _ = 0 := by rw [hb0]; grind
    refine ⟨hb,?_⟩
    clear hy hx sch h hb0 hu a u
    calc
      (3:R)^4*x^2*b^2 = t*((3:R)^4*x*b^3)+(3:R)^5*x*b^2*v := by clear hb hp; grind
      _ = 0 := by rw [hb,hp]; grind

theorem tripleBase (p x b c d : R) (hp : p^5=0)
    (h3 : p^3*x^2*b^3=0) (h4 : p^4*x^2*b^2=0)
    (hc : LeResidue p c b) (hd : LeResidue p d b) : p^3*x^2*b*c*d=0 := by
  obtain ⟨s,u,hs⟩ := hc
  obtain ⟨t,v,ht⟩ := hd
  grind

theorem triple (p x b c d : R) (hp : p^5=0) (ch : Chain p)
    (hb3 : p^3*x^2*b^3=0) (hb4 : p^4*x^2*b^2=0)
    (hc3 : p^3*x^2*c^3=0) (hc4 : p^4*x^2*c^2=0)
    (hd3 : p^3*x^2*d^3=0) (hd4 : p^4*x^2*d^2=0) : p^3*x^2*b*c*d=0 := by
  rcases chain3 p b c d ch with h | h | h
  · exact tripleBase p x b c d hp hb3 hb4 h.1 h.2
  · have hh := tripleBase p x c b d hp hc3 hc4 h.1 h.2
    grind
  · have hh := tripleBase p x d b c hp hd3 hd4 h.1 h.2
    grind

theorem quadBase (p x b c d e : R) (hp : p^5=0)
    (hb : p^4*x*b^3=0) (hc : LeResidue p c b) (hd : LeResidue p d b) :
    p^4*x*b*c*d*e=0 := by
  obtain ⟨s,u,hs⟩ := hc
  obtain ⟨t,v,ht⟩ := hd
  calc
    p^4*x*b*c*d*e = s*t*e*(p^4*x*b^3)+p^5*(x*b*e*(s*b*v+t*b*u+p*u*v)) := by clear hp hb; grind
    _ = 0 := by rw [hb,hp]; grind

theorem quad (p x b c d e : R) (hp : p^5=0) (ch : Chain p)
    (hb : p^4*x*b^3=0) (hc : p^4*x*c^3=0) (hd : p^4*x*d^3=0) :
    p^4*x*b*c*d*e=0 := by
  rcases chain3 p b c d ch with h | h | h
  · exact quadBase p x b c d e hp hb h.1 h.2
  · have hh := quadBase p x c b d e hp hc h.1 h.2
    grind
  · have hh := quadBase p x d b c e hp hd h.1 h.2
    grind

-- The exact expansion of the five factors, after x^3=0.
theorem expansion (p x a b c d h i j k : R) (hx : x^3=0) :
    x*(a*x+p*h)*(b*x+p*i)*(c*x+p*j)*(d*x+p*k) =
      a*(p^3*x^2*i*j*k)+b*(p^3*x^2*h*j*k)+c*(p^3*x^2*h*i*k)+d*(p^3*x^2*h*i*j)+p^4*x*h*i*j*k := by
  grind

theorem mainBase (p x a b c d h i j k : R) (hp : p^5=0) (hx : x^3=0)
    (ch : Chain p)
    (hh : (a*x+p*h)^3=0) (hi : (b*x+p*i)^3=0) (hj : (c*x+p*j)^3=0) (hk : (d*x+p*k)^3=0)
    (H : p^4*x*h^3=0 ∧ p^4*x^2*h^2=0) (I : p^4*x*i^3=0 ∧ p^4*x^2*i^2=0)
    (J : p^4*x*j^3=0 ∧ p^4*x^2*j^2=0) (K : p^4*x*k^3=0 ∧ p^4*x^2*k^2=0) :
    x*(a*x+p*h)*(b*x+p*i)*(c*x+p*j)*(d*x+p*k)=0 := by
  have H3 := residual3 p x a h hx hh
  have I3 := residual3 p x b i hx hi
  have J3 := residual3 p x c j hx hj
  have K3 := residual3 p x d k hx hk
  rw [expansion p x a b c d h i j k hx]
  rw [triple p x i j k hp ch I3 I.2 J3 J.2 K3 K.2,
      triple p x h j k hp ch H3 H.2 J3 J.2 K3 K.2,
      triple p x h i k hp ch H3 H.2 I3 I.2 K3 K.2,
      triple p x h i j hp ch H3 H.2 I3 I.2 J3 J.2,
      quad p x h i j k hp ch H.1 I.1 J.1]
  grind

theorem binaryBase (x a b c d h i j k : R) (hp : (2:R)^5=0) (hx : x^3=0)
    (ch : Chain (2:R)) (sch : StrongChain (2:R))
    (hh : (a*x+2*h)^3=0) (hi : (b*x+2*i)^3=0) (hj : (c*x+2*j)^3=0) (hk : (d*x+2*k)^3=0) :
    x*(a*x+2*h)*(b*x+2*i)*(c*x+2*j)*(d*x+2*k)=0 := by
  exact mainBase 2 x a b c d h i j k hp hx ch hh hi hj hk
    (binB x a h hp hx hh sch) (binB x b i hp hx hi sch)
    (binB x c j hp hx hj sch) (binB x d k hp hx hk sch)

theorem ternaryBase (x a b c d h i j k : R) (hp : (3:R)^5=0) (hx : x^3=0)
    (ch : Chain (3:R)) (sch : StrongChain (3:R))
    (hh : (a*x+3*h)^3=0) (hi : (b*x+3*i)^3=0) (hj : (c*x+3*j)^3=0) (hk : (d*x+3*k)^3=0) :
    x*(a*x+3*h)*(b*x+3*i)*(c*x+3*j)*(d*x+3*k)=0 := by
  exact mainBase 3 x a b c d h i j k hp hx ch hh hi hj hk
    (terB x a h hp hx hh sch) (terB x b i hp hx hi sch)
    (terB x c j hp hx hj sch) (terB x d k hp hx hk sch)

end Cubic21
#print axioms Cubic21.residual3
#print axioms Cubic21.residual3bin
#print axioms Cubic21.residual3ter
#print axioms Cubic21.binB
#print axioms Cubic21.terB
#print axioms Cubic21.triple
#print axioms Cubic21.quad
#print axioms Cubic21.binaryBase
#print axioms Cubic21.ternaryBase
