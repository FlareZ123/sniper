import Std
open Lean.Grind

/-! Torsion-safe universal cubic exponent-five theorem. All ring arguments
use explicit divisibility witnesses modulo p. No characteristic restriction. -/
namespace CubicUniversal21
variable {R : Type} [CommRing R]

def LeResidue (p a b : R) : Prop := ∃ c v : R, a=c*b+p*v

def Chain (p : R) : Prop := ∀ a b : R, LeResidue p a b ∨ LeResidue p b a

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

-- Two universal ring identities, valid even with arbitrary p-torsion.
theorem residual3 (p x a b : R) (hx : x^3=0) (hy : (a*x+p*b)^3=0) :
    p^3*x^2*b^3=0 := by
  have h := congrArg (fun z : R => x^2*z) hy
  grind

theorem residual4 (p x a b : R) (hx : x^3=0) (hy : (a*x+p*b)^3=0) :
    p^4*x*b^4=0 := by
  have h3 := residual3 p x a b hx hy
  have h := congrArg (fun z : R => x*(p*b-a*x)*z) hy
  grind

-- A second residue comparison, between t and b when x=t*b modulo p,
-- turns the fourth-power residual into the needed mixed square.
theorem mixedSquare (p x b : R) (hp : p^5=0) (hx : x^3=0)
    (hb : p^4*x*b^4=0) (ch : Chain p) : p^4*x^2*b^2=0 := by
  rcases ch b x with ⟨s,v,hv⟩ | ⟨t,v,hv⟩
  · calc
      p^4*x^2*b^2 = (p^4*x^3)*(s^2*x+2*s*p*v)+p^5*(p*x^2*v^2) := by clear hp hx hb ch; grind
      _ = 0 := by rw [hx,hp]; grind
  · rcases ch t b with ⟨s,u,hu⟩ | ⟨s,u,hu⟩
    · calc
        p^4*x^2*b^2 = s*(p^4*x*b^4)+p^5*(x*b^2*(u*b+v)) := by clear hp hx hb ch; grind
        _ = 0 := by rw [hb,hp]; grind
    · calc
        p^4*x^2*b^2 = s*(p^4*x^3)+p^5*(x^2*(u*b-s*v)) := by clear hp hx hb ch; grind
        _ = 0 := by rw [hx,hp]; grind

theorem tripleBase (p x b c d : R) (hp : p^5=0)
    (h3 : p^3*x^2*b^3=0) (h4 : p^4*x^2*b^2=0)
    (hc : LeResidue p c b) (hd : LeResidue p d b) : p^3*x^2*b*c*d=0 := by
  obtain ⟨s,u,hs⟩ := hc
  obtain ⟨t,v,ht⟩ := hd
  calc
    p^3*x^2*b*c*d = s*t*(p^3*x^2*b^3)+(s*v+t*u)*(p^4*x^2*b^2)+p^5*x^2*b*u*v := by clear hp h3 h4; grind
    _ = 0 := by rw [h3,h4,hp]; grind

theorem triple (p x b c d : R) (hp : p^5=0) (ch : Chain p)
    (hb3 : p^3*x^2*b^3=0) (hb4 : p^4*x^2*b^2=0)
    (hc3 : p^3*x^2*c^3=0) (hc4 : p^4*x^2*c^2=0)
    (hd3 : p^3*x^2*d^3=0) (hd4 : p^4*x^2*d^2=0) : p^3*x^2*b*c*d=0 := by
  rcases chain3 p b c d ch with h | h | h
  · exact tripleBase p x b c d hp hb3 hb4 h.1 h.2
  · have hh := tripleBase p x c b d hp hc3 hc4 h.1 h.2
    clear hp ch hb3 hb4 hc3 hc4 hd3 hd4 h
    grind
  · have hh := tripleBase p x d b c hp hd3 hd4 h.1 h.2
    clear hp ch hb3 hb4 hc3 hc4 hd3 hd4 h
    grind

theorem quadBase (p x b c d e : R) (hp : p^5=0)
    (hb : p^4*x*b^4=0) (hc : LeResidue p c b) (hd : LeResidue p d b) (he : LeResidue p e b) :
    p^4*x*b*c*d*e=0 := by
  obtain ⟨s,u,hs⟩ := hc
  obtain ⟨t,v,ht⟩ := hd
  obtain ⟨r,w,hw⟩ := he
  calc
    p^4*x*b*c*d*e = s*t*r*(p^4*x*b^4)+p^5*(x*b*(s*t*b^2*w+s*r*b^2*v+t*r*b^2*u+p*s*b*v*w+p*t*b*u*w+p*r*b*u*v+p^2*u*v*w)) := by clear hp hb; grind
    _ = 0 := by rw [hb,hp]; grind

theorem quad (p x b c d e : R) (hp : p^5=0) (ch : Chain p)
    (hb : p^4*x*b^4=0) (hc : p^4*x*c^4=0) (hd : p^4*x*d^4=0) (he : p^4*x*e^4=0) :
    p^4*x*b*c*d*e=0 := by
  rcases chain3 p b c d ch with h | h | h
  · rcases ch e b with h1 | h1
    · exact quadBase p x b c d e hp hb h.1 h.2 h1
    · have h2 := quadBase p x e b c d hp he h1 (residueTrans h.1 h1) (residueTrans h.2 h1)
      clear hp ch hb hc hd he h h1
      grind
  · rcases ch e c with h1 | h1
    · have h2 := quadBase p x c b d e hp hc h.1 h.2 h1
      clear hp ch hb hc hd he h h1
      grind
    · have h2 := quadBase p x e c b d hp he h1 (residueTrans h.1 h1) (residueTrans h.2 h1)
      clear hp ch hb hc hd he h h1
      grind
  · rcases ch e d with h1 | h1
    · have h2 := quadBase p x d b c e hp hd h.1 h.2 h1
      clear hp ch hb hc hd he h h1
      grind
    · have h2 := quadBase p x e d b c hp he h1 (residueTrans h.1 h1) (residueTrans h.2 h1)
      clear hp ch hb hc hd he h h1
      grind

theorem expansion (p x a b c d h i j k : R) (hx : x^3=0) :
    x*(a*x+p*h)*(b*x+p*i)*(c*x+p*j)*(d*x+p*k) =
      a*(p^3*x^2*i*j*k)+b*(p^3*x^2*h*j*k)+c*(p^3*x^2*h*i*k)+d*(p^3*x^2*h*i*j)+p^4*x*h*i*j*k := by grind

theorem universalBase (p x a b c d h i j k : R) (hp : p^5=0) (hx : x^3=0) (ch : Chain p)
    (hh : (a*x+p*h)^3=0) (hi : (b*x+p*i)^3=0) (hj : (c*x+p*j)^3=0) (hk : (d*x+p*k)^3=0) :
    x*(a*x+p*h)*(b*x+p*i)*(c*x+p*j)*(d*x+p*k)=0 := by
  have H3 := residual3 p x a h hx hh
  have I3 := residual3 p x b i hx hi
  have J3 := residual3 p x c j hx hj
  have K3 := residual3 p x d k hx hk
  have H4 := residual4 p x a h hx hh
  have I4 := residual4 p x b i hx hi
  have J4 := residual4 p x c j hx hj
  have K4 := residual4 p x d k hx hk
  have HS := mixedSquare p x h hp hx H4 ch
  have IS := mixedSquare p x i hp hx I4 ch
  have JS := mixedSquare p x j hp hx J4 ch
  have KS := mixedSquare p x k hp hx K4 ch
  rw [expansion p x a b c d h i j k hx]
  rw [triple p x i j k hp ch I3 IS J3 JS K3 KS,
      triple p x h j k hp ch H3 HS J3 JS K3 KS,
      triple p x h i k hp ch H3 HS I3 IS K3 KS,
      triple p x h i j hp ch H3 HS I3 IS J3 JS,
      quad p x h i j k hp ch H4 I4 J4 K4]
  grind

end CubicUniversal21
#print axioms CubicUniversal21.residual3
#print axioms CubicUniversal21.residual4
#print axioms CubicUniversal21.mixedSquare
#print axioms CubicUniversal21.triple
#print axioms CubicUniversal21.quad
#print axioms CubicUniversal21.universalBase
