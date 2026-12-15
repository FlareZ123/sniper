import Lean
open Std Lean.Grind

/-! Exact scalar semantics of the A147 masked rank-three reduction.
The finite-system theorem is over Rat; the same algebraic identities hold
over any field. This is not a formalization of the grid algorithm, rank
factorization, or the complexity-class reduction. -/
namespace MaskedRankThree147

theorem maskedMulIdentity (p q u v z w B H : Rat) :
    (p*u + q*v + B*q + B*v + B*B + H*w + H*B + z) -
    (p*v + q*u + B*p + B*u + H*z + w + B) =
    (p-q-B)*(u-v-B) - (H-1)*(z-w-B) := by
  grind

theorem maskedAddIdentity (p q u v z w B : Rat) :
    (p+u+w)-(z+q+v+B) = (p-q-B)+(u-v-B)-(z-w-B) := by
  grind

theorem chainIdentity (x y : Rat) (h : y+x+x=x*x+2) :
    y = 1+(x-1)*(x-1) := by grind

theorem coordinateChange (x y z a b c : Rat) :
    x*a+(y+z)*b+z*(c-b)=x*a+y*b+z*c := by grind

theorem decodeMul (A B C H e : Rat)
    (h : A*B=(H-1)*C) (hinv : e*(H-1)=1) :
    (e*A)*(e*B)=e*C := by
  calc
    (e*A)*(e*B) = e*e*(A*B) := by grind
    _ = e*e*((H-1)*C) := by rw [h]
    _ = (e*(H-1))*(e*C) := by grind
    _ = e*C := by rw [hinv]; grind

inductive Gate where
  | plus (x y z : Nat)
  | times (x y z : Nat)
  | zero (x : Nat)
  | half (x : Nat)
  | one (x : Nat)
  | two (x : Nat)

def RawSat (v : Nat → Rat) : Gate → Prop
  | .plus x y z => v x+v y=v z
  | .times x y z => v x*v y=v z
  | .zero x => v x=0
  | .half x => v x+v x=1
  | .one x => v x=1
  | .two x => v x=2

def MaskSat (p q : Nat → Rat) (H : Rat) : Gate → Prop
  | .plus x y z => p x+p y+q z=p z+q x+q y+2
  | .times x y z =>
      p x*p y+q x*q y+2*q x+2*q y+2*2+H*q z+H*2+p z =
      p x*q y+q x*p y+2*p x+2*p y+H*p z+q z+2
  | .zero x => p x=q x+2
  | .half x => p x+p x+1=q x+q x+2+2+H
  | .one x => p x+1=q x+2+H
  | .two x => p x+2=q x+2+H+H

def decode (p q : Nat → Rat) (e : Rat) (x : Nat) : Rat :=
  e*(p x-q x-2)

theorem gateSound (p q : Nat → Rat) (H e : Rat)
    (hinv : e*(H-1)=1) (g : Gate) (h : MaskSat p q H g) :
    RawSat (decode p q e) g := by
  cases g with
  | plus x y z =>
    simp only [MaskSat] at h
    simp only [RawSat, decode]
    grind
  | times x y z =>
    simp only [MaskSat] at h
    simp only [RawSat, decode]
    have hi := maskedMulIdentity (p x) (q x) (p y) (q y) (p z) (q z) 2 H
    have hm : (p x-q x-2)*(p y-q y-2)=(H-1)*(p z-q z-2) := by grind
    exact decodeMul _ _ _ _ _ hm hinv
  | zero x =>
    simp only [MaskSat] at h
    simp only [RawSat, decode]
    grind
  | half x =>
    simp only [MaskSat] at h
    simp only [RawSat, decode]
    have hx : (p x-q x-2)+(p x-q x-2)=H-1 := by grind
    calc
      e*(p x-q x-2)+e*(p x-q x-2) =
          e*((p x-q x-2)+(p x-q x-2)) := by grind
      _ = e*(H-1) := by rw [hx]
      _ = 1 := hinv
  | one x =>
    simp only [MaskSat] at h
    simp only [RawSat, decode]
    have hx : p x-q x-2=H-1 := by grind
    rw [hx]
    exact hinv
  | two x =>
    simp only [MaskSat] at h
    simp only [RawSat, decode]
    have hx : p x-q x-2=(H-1)+(H-1) := by grind
    rw [hx]
    calc
      e*((H-1)+(H-1)) = e*(H-1)+e*(H-1) := by grind
      _ = 2 := by rw [hinv]; grind

def encode (q v : Nat → Rat) (H : Rat) (x : Nat) : Rat :=
  q x+2+(H-1)*v x

theorem gateComplete (q v : Nat → Rat) (H : Rat) (g : Gate)
    (h : RawSat v g) : MaskSat (encode q v H) q H g := by
  cases g with
  | plus x y z =>
    simp only [RawSat] at h
    simp only [MaskSat, encode]
    grind
  | times x y z =>
    simp only [RawSat] at h
    let p := encode q v H
    have hx : p x-q x-2=(H-1)*v x := by simp only [p, encode]; grind
    have hy : p y-q y-2=(H-1)*v y := by simp only [p, encode]; grind
    have hz : p z-q z-2=(H-1)*v z := by simp only [p, encode]; grind
    have hm : (p x-q x-2)*(p y-q y-2)=(H-1)*(p z-q z-2) := by
      rw [hx,hy,hz]
      calc
        ((H-1)*v x)*((H-1)*v y) = (H-1)*(H-1)*(v x*v y) := by grind
        _ = (H-1)*((H-1)*v z) := by rw [h]; grind
    have hi := maskedMulIdentity (p x) (q x) (p y) (q y) (p z) (q z) 2 H
    change MaskSat p q H (.times x y z)
    simp only [MaskSat]
    grind
  | zero x =>
    simp only [RawSat] at h
    simp only [MaskSat, encode]
    grind
  | half x =>
    simp only [RawSat] at h
    simp only [MaskSat, encode]
    grind
  | one x =>
    simp only [RawSat] at h
    simp only [MaskSat, encode]
    grind
  | two x =>
    simp only [RawSat] at h
    simp only [MaskSat, encode]
    grind

theorem finiteSystemEquivalence (gates : List Gate) (H e : Rat)
    (hinv : e*(H-1)=1) :
    (∃ p q : Nat → Rat, ∀ g ∈ gates, MaskSat p q H g) ↔
      (∃ v : Nat → Rat, ∀ g ∈ gates, RawSat v g) := by
  constructor
  · rintro ⟨p,q,h⟩
    exact ⟨decode p q e, fun g hg => gateSound p q H e hinv g (h g hg)⟩
  · rintro ⟨v,h⟩
    exact ⟨encode (fun _ => 10) v H, (fun _ => 10),
      fun g hg => gateComplete (fun _ => 10) v H g (h g hg)⟩

theorem axisCoefficientNonzero (a c u : Rat)
    (h : a*u+c=0) (hc : c≠0) : a≠0 := by
  intro ha
  rw [ha] at h
  grind

theorem sumIncidence (a b c u v x y ai : Rat)
    (hf : a-b=0) (hu : a*u+c=0) (hv : b*v+c=0)
    (hg : a*x+b*y+c=0) (hi : ai*a=1) :
    u=v ∧ x+y=u := by
  have hab : b=a := by grind
  have huv : a*u=a*v := by grind
  have hxy : a*(x+y)=a*u := by grind
  constructor
  · calc
      u = ai*(a*u) := by grind
      _ = ai*(a*v) := by rw [huv]
      _ = v := by grind
  · calc
      x+y = ai*(a*(x+y)) := by grind
      _ = ai*(a*u) := by rw [hxy]
      _ = u := by grind

theorem slopeIncidence (a b x y z bi : Rat)
    (hj : a+b*y=0) (hg : a*x+b*z=0) (hi : bi*b=1) :
    x*y=z := by
  have h : b*(x*y)=b*z := by grind
  calc
    x*y = bi*(b*(x*y)) := by grind
    _ = bi*(b*z) := by rw [h]
    _ = z := by grind

theorem verticalIncidence (a c u x ai : Rat)
    (hu : a*u+c=0) (hx : a*x+c=0) (hi : ai*a=1) : x=u := by
  have h : a*x=a*u := by grind
  calc
    x = ai*(a*x) := by grind
    _ = ai*(a*u) := by rw [h]
    _ = u := by grind

theorem positiveWeightNonpos (h d : Rat) (hh : 0<h) (hd : d≤0) :
    h*d≤0 := by
  by_cases hz : d=0
  · rw [hz]; grind
  · have hl : d<0 := by grind
    have hp := OrderedRing.mul_lt_mul_of_pos_left hl hh
    grind

theorem privateProjectionForce (h1 h2 h3 d1 d2 d3 d4 : Rat)
    (hp1 : 0<h1) (hp2 : 0<h2) (hp3 : 0<h3)
    (hd1 : d1≤0) (hd2 : d2≤0) (hd3 : d3≤0) (hd4 : 0≤d4)
    (hrel : d4=h1*d1+h2*d2+h3*d3) :
    d1=0 ∧ d2=0 ∧ d3=0 := by
  have h1n := positiveWeightNonpos h1 d1 hp1 hd1
  have h2n := positiveWeightNonpos h2 d2 hp2 hd2
  have h3n := positiveWeightNonpos h3 d3 hp3 hd3
  have h1z : d1=0 := by
    by_contra hn
    have hl : d1<0 := by grind
    have hp := OrderedRing.mul_lt_mul_of_pos_left hl hp1
    grind
  have h2z : d2=0 := by
    by_contra hn
    have hl : d2<0 := by grind
    have hp := OrderedRing.mul_lt_mul_of_pos_left hl hp2
    grind
  have h3z : d3=0 := by
    by_contra hn
    have hl : d3<0 := by grind
    have hp := OrderedRing.mul_lt_mul_of_pos_left hl hp3
    grind
  exact ⟨h1z,h2z,h3z⟩

end MaskedRankThree147
#print axioms MaskedRankThree147.maskedMulIdentity
#print axioms MaskedRankThree147.maskedAddIdentity
#print axioms MaskedRankThree147.chainIdentity
#print axioms MaskedRankThree147.coordinateChange
#print axioms MaskedRankThree147.gateSound
#print axioms MaskedRankThree147.gateComplete
#print axioms MaskedRankThree147.finiteSystemEquivalence
#print axioms MaskedRankThree147.axisCoefficientNonzero
#print axioms MaskedRankThree147.sumIncidence
#print axioms MaskedRankThree147.slopeIncidence
#print axioms MaskedRankThree147.verticalIncidence
#print axioms MaskedRankThree147.privateProjectionForce
