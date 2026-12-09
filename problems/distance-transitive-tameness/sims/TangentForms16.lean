import Std
open Lean.Grind
namespace TangentForms16
set_option warningAsError true
set_option maxHeartbeats 2000000

section Scalar
variable {F : Type} [Field F] [IsCharP F 2]

def delta (A t : F) : F := A+t+t^2

def mob (a t : F) : F := (a+1)*(t+a)/(t+a+1)

def invMob (a s : F) : F := a+s/(s+a+1)

-- Artin-Schreier factorization of the deleted levels.
theorem delta_factor (a t : F) : delta (a^2+a) t = (t+a)*(t+a+1) := by
  unfold delta
  grind

theorem mob_identity (a t : F) (ht : t+a+1 ≠ 0) :
  mob a t + a = t/(t+a+1) := by
  unfold mob
  grind

theorem mob_inverse (a t : F) (ha : a+1 ≠ 0) (ht : t+a+1 ≠ 0) :
  invMob a (mob a t) = t := by
  unfold invMob mob
  grind

theorem mob_inverse_other (a s : F) (ha : a+1 ≠ 0) (hs : s+a+1 ≠ 0) :
  mob a (invMob a s) = s := by
  unfold mob invMob
  grind

theorem mob_norm (a t : F) (ht : t+a+1 ≠ 0) :
  let A := a^2+a
  let s := mob a t
  let b := 1/(t+a+1)
  A*b^2+s*b=delta A s := by
  dsimp [mob,delta]
  grind

theorem mob_cross (a t : F) (ht : t+a+1 ≠ 0) :
  let A := a^2+a
  let s := mob a t
  let h := t/(t+a+1)
  delta A s+h+h^2 = 0 := by
  dsimp [delta,mob]
  grind
theorem mob_ne_roots (a t : F) (ha : a+1 ≠ 0) (ht : t+a ≠ 0)
    (ht' : t+a+1 ≠ 0) (ht0 : t ≠ 0) :
    mob a t ≠ 0 ∧ mob a t+a ≠ 0 ∧ mob a t+a+1 ≠ 0 := by
  unfold mob
  grind

theorem invMob_ne_roots (a s : F) (ha : a+1 ≠ 0) (hs : s+a ≠ 0)
    (hs' : s+a+1 ≠ 0) (hs0 : s ≠ 0) :
    invMob a s ≠ 0 ∧ invMob a s+a ≠ 0 ∧ invMob a s+a+1 ≠ 0 := by
  unfold invMob
  grind
theorem norm_cancel (A b s t q c : F) (hs : s≠0) (ht : t≠0)
    (h : (s/t)^2*q+b^2*A+(s/t)*b*t=c) (h' : A*b^2+s*b=c) : q=0 := by
  grind
end Scalar

/-! A quadratic space interface only asking for the actual vector and scalar
identities needed below.  No finite enumeration or Hall hypothesis. -/
class Space2 (F V : Type) [Field F] extends AddCommMonoid V, SMul F V where
  add_self : ∀ v : V, v+v=0
  one_smul : ∀ v : V, (1:F) • v=v
  smul_smul : ∀ (a b : F) (v : V), a • (b • v)=(a*b) • v
  smul_add : ∀ (a : F) (v w : V), a • (v+w)=a • v+a • w

structure Quad2 (F V : Type) [Field F] [Space2 F V] where
  Q : V → F
  B : V → V → F
  qmix : ∀ (a b : F) (v w : V), Q (a • v + b • w)=a^2*Q v+b^2*Q w+a*b*B v w
  bmix : ∀ (a b : F) (v w u : V), B (a • v+b • w) u=a*B v u+b*B w u
  symm : ∀ v w : V, B v w=B w v
  alt : ∀ v : V, B v v=0

section Vector
variable {F V : Type} [Field F] [IsCharP F 2] [Space2 F V]
variable (g : Quad2 F V) (p : V) (a : F) (ap : g.Q p=a^2+a)

def val (g : Quad2 F V) (p : V) (v : V) : F := g.B v p

def Left (g : Quad2 F V) (p : V) (v : V) : Prop :=
  g.Q v=0 ∧ val g p v≠0 ∧ delta (g.Q p) (val g p v)≠0

def Right (g : Quad2 F V) (p : V) (v : V) : Prop :=
  g.Q v=delta (g.Q p) (val g p v) ∧ val g p v≠0 ∧ delta (g.Q p) (val g p v)≠0

def f (g : Quad2 F V) (p : V) (a : F) (v : V) : V :=
  let t:=val g p v
  (mob a t/t) • v + (1/(t+a+1)) • p

def i (g : Quad2 F V) (p : V) (a : F) (w : V) : V :=
  let s:=val g p w
  let t:=invMob a s
  (t/s) • (w+(1/(t+a+1)) • p)

-- The actual tangent relation between the two normalized points.
def tangent (g : Quad2 F V) (v w : V) : Prop :=
  g.Q v+g.Q w+g.B v w+(g.B v w)^2=0

include ap
theorem f_spec (ha : a+1≠0) (v : V) (hv : Left g p v) :
    Right g p (f g p a v) ∧ tangent g v (f g p a v) ∧
      val g p (f g p a v)=mob a (val g p v) := by
  obtain ⟨hq,ht,hd⟩:=hv
  let t:=val g p v
  let s:=mob a t
  let b:=1/(t+a+1)
  let l:=s/t
  have hroot : delta (a^2+a) t=(t+a)*(t+a+1) := delta_factor a t
  have ht1 : t+a≠0 := by grind
  have ht2 : t+a+1≠0 := by grind
  obtain ⟨hs,hs1,hs2⟩:=mob_ne_roots a t ha ht1 ht2 ht
  have hb : g.B (f g p a v) p=s := by
    change g.B (l • v+b • p) p=s
    rw [g.bmix,g.alt]
    change l*t+b*0=s
    dsimp [l]
    grind
  have hqf : g.Q (f g p a v)=delta (g.Q p) s := by
    change g.Q (l • v+b • p)=_
    rw [g.qmix,hq,ap]
    change l^2*0+b^2*(a^2+a)+l*b*t=delta (a^2+a) s
    have H:=mob_norm a t ht2
    dsimp only at H
    change (a^2+a)*b^2+s*b=delta (a^2+a) s at H
    dsimp [l]
    grind
  have hbvw : g.B v (f g p a v)=t/(t+a+1) := by
    rw [g.symm v]
    change g.B (l • v+b • p) v=_
    rw [g.bmix,g.alt,g.symm p v]
    change l*0+b*t=_
    dsimp [b]
    grind
  refine ⟨⟨?_,?_,?_⟩,?_,hb⟩
  · change g.Q (f g p a v)=delta (g.Q p) (g.B (f g p a v) p)
    rw [hb]; exact hqf
  · change g.B (f g p a v) p≠0
    rw [hb]; exact hs
  · change delta (g.Q p) (g.B (f g p a v) p)≠0
    rw [hb,ap,delta_factor]
    grind
  · unfold tangent
    rw [hq,hqf,hbvw,ap]
    have H:=mob_cross a t ht2
    dsimp only at H
    change delta (a^2+a) s+t/(t+a+1)+(t/(t+a+1))^2=0 at H
    grind

-- The prescribed f has an explicit inverse for every nonzero admissible level.
theorem f_left_inverse (ha : a+1≠0) (v : V) (hv : Left g p v) :
    i g p a (f g p a v)=v := by
  obtain ⟨hq,ht,hd⟩:=hv
  let t:=val g p v
  let s:=mob a t
  let b:=1/(t+a+1)
  have hroot : delta (a^2+a) t=(t+a)*(t+a+1) := delta_factor a t
  have ht1 : t+a≠0 := by grind
  have ht2 : t+a+1≠0 := by grind
  have hs := (mob_ne_roots a t ha ht1 ht2 ht).1
  have hh:= (f_spec g p a ap ha v ⟨hq,ht,hd⟩).2.2
  unfold i
  rw [hh]
  dsimp only
  rw [mob_inverse a t ha ht2]
  change (t/s) • (((s/t) • v+b • p)+b • p)=v
  rw [AddCommMonoid.add_assoc,Space2.add_self,AddCommMonoid.add_zero,Space2.smul_smul]
  have e : (t/s)*(s/t)=1 := by grind
  rw [e,Space2.one_smul]

theorem f_surjective (ha : a+1≠0) (w : V) (hw : Right g p w) :
    ∃ v, Left g p v ∧ f g p a v=w := by
  obtain ⟨hq,hs,hd⟩:=hw
  let s:=val g p w
  let t:=invMob a s
  have hroot : delta (a^2+a) s=(s+a)*(s+a+1) := delta_factor a s
  have hs1 : s+a≠0 := by grind
  have hs2 : s+a+1≠0 := by grind
  obtain ⟨ht,ht1,ht2⟩:=invMob_ne_roots a s ha hs1 hs2 hs
  have hst : mob a t=s := mob_inverse_other a s ha hs2
  let b:=1/(t+a+1)
  let v:= (t/s) • (w+b • p)
  have hlinear : (s/t) • v+b • p=w := by
    dsimp [v]
    rw [Space2.smul_smul]
    have e : (s/t)*(t/s)=1 := by grind
    rw [e,Space2.one_smul,AddCommMonoid.add_assoc,Space2.add_self,AddCommMonoid.add_zero]
  have hb : g.B v p=t := by
    have h := congrArg (fun u=>g.B u p) hlinear
    rw [g.bmix,g.alt] at h
    change (s/t)*g.B v p+b*0=s at h
    grind
  have hqv : g.Q v=0 := by
    have h := congrArg g.Q hlinear
    rw [g.qmix,hb,hq,ap] at h
    change (s/t)^2*g.Q v+b^2*(a^2+a)+(s/t)*b*t=delta (a^2+a) s at h
    have H:=mob_norm a t ht2
    dsimp only at H
    rw [hst] at H
    change (a^2+a)*b^2+s*b=delta (a^2+a) s at H
    exact norm_cancel (a^2+a) b s t (g.Q v) (delta (a^2+a) s) hs ht h H
  refine ⟨v,⟨hqv,?_,?_⟩,?_⟩
  · change g.B v p≠0; rw [hb]; exact ht
  · change delta (g.Q p) (g.B v p)≠0
    rw [hb,ap,delta_factor]; grind
  · unfold f; change (mob a (g.B v p)/(g.B v p)) • v+(1/(g.B v p+a+1)) • p=w
    rw [hb,hst]; exact hlinear

-- The literal relation is a full matching on the union of nonzero-level fibers.
theorem nonzero_level_tangent (ha : a+1≠0) :
    (∀ v, Left g p v → Right g p (f g p a v) ∧ tangent g v (f g p a v)) ∧
    (∀ v w, Left g p v → Left g p w → f g p a v=f g p a w → v=w) ∧
    (∀ w, Right g p w → ∃ v, Left g p v ∧ f g p a v=w) := by
  refine ⟨?_,?_,f_surjective g p a ap ha⟩
  · intro v hv; have h:=f_spec g p a ap ha v hv; exact ⟨h.1,h.2.1⟩
  · intro v w hv hw he
    have h:=congrArg (i g p a) he
    rw [f_left_inverse g p a ap ha v hv,f_left_inverse g p a ap ha w hw] at h
    exact h
omit ap in
def flip (g : Quad2 F V) (p : V) (c : F) (z : V) : V :=
  z+(1+c*val g p z) • p

omit ap in
theorem flip_level (c : F) (z : V) : val g p (flip g p c z)=val g p z := by
  change g.B (z+(1+c*g.B z p) • p) p=g.B z p
  have h:=g.bmix 1 (1+c*g.B z p) z p p
  rw [Space2.one_smul,g.alt] at h
  grind

omit ap in
theorem flip_twice (c : F) (z : V) : flip g p c (flip g p c z)=z := by
  unfold flip at ⊢
  have h:=flip_level g p c z
  unfold flip at h
  rw [h,AddCommMonoid.add_assoc,Space2.add_self,AddCommMonoid.add_zero]

omit ap in
theorem flip_norm (c : F) (hc : g.Q p*c^2+c=1) (z : V) :
    g.Q (flip g p c z)=g.Q z+delta (g.Q p) (val g p z) := by
  have h:=g.qmix 1 (1+c*val g p z) z p
  rw [Space2.one_smul] at h
  change g.Q (flip g p c z)=_ at h
  unfold delta val at *
  grind

omit ap in
theorem flip_cross (c : F) (z : V) :
    g.Q z+g.Q (flip g p c z)+g.B z (flip g p c z)+(g.B z (flip g p c z))^2 =
      (1+c*val g p z)^2*(g.Q p+(val g p z)^2) := by
  let d:=1+c*val g p z
  have h:=g.qmix 1 d z p
  rw [Space2.one_smul] at h
  change g.Q (flip g p c z)=_ at h
  have hB:=g.bmix 1 d z p z
  rw [Space2.one_smul,g.alt,g.symm p z] at hB
  change g.B (flip g p c z) z=_ at hB
  rw [←g.symm z] at hB
  rw [h,hB]
  dsimp [d,val]
  grind

omit ap in
theorem flip_non_tangent (c : F) (hc : g.Q p*c^2+c=1) (z : V)
    (hd : delta (g.Q p) (val g p z)≠0) (he : g.Q p+(val g p z)^2≠0) :
    ¬tangent g z (flip g p c z) := by
  have H:=flip_norm g p c hc z
  have J:=flip_cross g p c z
  have h := g.qmix 1 (1+c*val g p z) z p
  rw [Space2.one_smul] at h
  change g.Q (flip g p c z)=_ at h
  have hn : 1+c*val g p z≠0 := by
    change 1+c*g.B z p≠0
    unfold val at *
    grind
  unfold tangent
  rw [J]
  grind

end Vector

section Identities
variable {F : Type} [Field F]
-- The three-dimensional symmetric Gram determinant.
theorem symmetric_gram (c t : F) :
    1*(1-t*t)-c*(c-t)+(c*t-1)= -(c-t)^2 := by grind
-- The Hermitian determinant, with conjugate entries named separately.
theorem hermitian_gram (c cb t tb : F) :
    1*(1-t*tb)-c*(cb-t)+(cb*tb-1) = -(c-tb)*(cb-t) := by grind

variable [IsCharP F 2]
-- At the exceptional complement level, the pairing loses the two plane
-- coefficients and becomes the residual quadratic-form tangent relation.
theorem exceptional_cross (t u v C q r b : F) :
    (t^2*u^2+C*t^2+u*t+q)+(t^2*v^2+C*t^2+v*t+r)+
      (t*(u+v)+b)+(t*(u+v)+b)^2 = q+r+b+b^2 := by grind
end Identities
/-! The degenerate pair in the F4 Hermitian graph, expressed on its
nondegenerate orthogonal complement.  The fiber predicates encode the
literal trace constraints, and the cross value is the Hermitian pairing. -/
structure Herm2 (F V : Type) [Field F] [Space2 F V] where
  bar : F → F
  bar_add : ∀ a b, bar (a+b)=bar a+bar b
  bar_bar : ∀ a, bar (bar a)=a
  Q : V → F
  H : V → V → F
  fixed : ∀ u, bar (Q u)=Q u
  diag : ∀ u, H u u=Q u
  add_right : ∀ u v w, H u (v+w)=H u v+H u w
  polar : ∀ u v, Q (u+v)=Q u+Q v+H u v+bar (H u v)

section Hermitian
variable {F V : Type} [Field F] [IsCharP F 2] [Space2 F V]
variable (h : Herm2 F V)

def tr (h : Herm2 F V) (x : F) : F := x+h.bar x

def HL (h : Herm2 F V) (z : F × V) : Prop := tr h z.1=1+h.Q z.2
def HR (h : Herm2 F V) (z : F × V) : Prop := tr h z.1=h.Q z.2

def HC (h : Herm2 F V) (z w : F × V) : F := z.1+h.bar w.1+h.H z.2 w.2

def HF (h : Herm2 F V) (d : V) (c : F) (z : F × V) : F × V :=
  (h.bar (c+z.1+h.H z.2 (z.2+d)),z.2+d)

def HI (h : Herm2 F V) (d : V) (c : F) (w : F × V) : F × V :=
  (c+h.bar w.1+h.H (w.2+d) w.2,w.2+d)

theorem tr_add (a b : F) : tr h (a+b)=tr h a+tr h b := by
  unfold tr; rw [h.bar_add]; grind

theorem tr_bar (a : F) : tr h (h.bar a)=tr h a := by
  unfold tr; rw [h.bar_bar]; grind

theorem tr_diag (u : V) : tr h (h.Q u)=0 := by
  unfold tr; rw [h.fixed]; grind

theorem cross_trace (u d : V) : tr h (h.H u (u+d))=tr h (h.H u d) := by
  rw [h.add_right,h.diag,tr_add,tr_diag]
  grind

theorem HF_right (d : V) (c : F) (hc : tr h c=1+h.Q d) (z : F × V) (hz : HL h z) :
    HR h (HF h d c z) := by
  unfold HR HF HL at *
  dsimp only
  rw [tr_bar,tr_add,tr_add,cross_trace,hc,hz,h.polar]
  unfold tr; grind

theorem HF_cross (d : V) (c : F) (z : F × V) : HC h z (HF h d c z)=c := by
  unfold HC HF
  dsimp only
  rw [h.bar_bar]
  grind

omit [IsCharP F 2] in
theorem add2_twice (v d : V) : v+d+d=v := by
  rw [AddCommMonoid.add_assoc,Space2.add_self,AddCommMonoid.add_zero]

theorem HI_left (d : V) (c : F) (w : F × V) : HI h d c (HF h d c w)=w := by
  rcases w with ⟨a,u⟩
  unfold HI HF
  dsimp only
  rw [add2_twice u d,h.bar_bar]
  congr 1 <;> grind

theorem HF_inverse (d : V) (c : F) (w : F × V) : HF h d c (HI h d c w)=w := by
  rcases w with ⟨b,v⟩
  unfold HI HF
  dsimp only
  rw [add2_twice v d]
  have he : c+(c+h.bar b+h.H (v+d) v)+h.H (v+d) v=h.bar b := by grind
  rw [he,h.bar_bar]

theorem HI_membership (d : V) (c : F) (hc : tr h c=1+h.Q d) (w : F × V) (hw : HR h w) :
    HL h (HI h d c w) := by
  rcases w with ⟨b,v⟩
  unfold HR HL HI at *
  dsimp only
  have he : (v+d)+d=v := add2_twice v d
  have hb:=cross_trace h (v+d) d
  rw [he] at hb
  have hp:=h.polar (v+d) d
  rw [he] at hp
  rw [tr_add,tr_add,tr_bar,hc,hw,hb]
  unfold tr
  grind

theorem hermitian_fiber_matching (d : V) (c : F) (hc : tr h c=1+h.Q d) :
    (∀ z, HL h z → HR h (HF h d c z) ∧ HC h z (HF h d c z)=c) ∧
    (∀ z w, HF h d c z=HF h d c w → z=w) ∧
    (∀ w, HR h w → ∃ z, HL h z ∧ HF h d c z=w) := by
  refine ⟨?_,?_,?_⟩
  · intro z hz; exact ⟨HF_right h d c hc z hz,HF_cross h d c z⟩
  · intro z w he; have H:=congrArg (HI h d c) he
    rw [HI_left h d c z,HI_left h d c w] at H; exact H
  · intro w hw; exact ⟨HI h d c w,HI_membership h d c hc w hw,HF_inverse h d c w⟩

-- If the residual quadratic form has no norm-one vector then there
-- is literally no zero-cross-value edge, not just no chosen matching.
theorem no_zero_cross (z w : F × V) (hz : HL h z) (hw : HR h w) (hc : HC h z w=0)
    (hn : ∀ d : V, h.Q d≠1) : False := by
  have ht:=congrArg (tr h) hc
  unfold HC at ht
  rw [tr_add,tr_add,tr_bar] at ht
  unfold HL at hz; unfold HR at hw
  rw [hz,hw] at ht
  have hb : h.bar 0=0 := by
    have H:=h.bar_add 0 0
    grind
  have hp:=h.polar z.2 w.2
  unfold tr at ht
  rw [hb] at ht
  apply hn (z.2+w.2)
  grind
end Hermitian

section SmallFields
variable {F : Type} [Field F]
theorem symmetric_pair_cross (q r b delta : F) (h : (2:F)≠0) :
    (q-delta)/2 - (-r/2)+b=(q+r+2*b-delta)/2 := by grind
variable [IsCharP F 2]
theorem binary_pair_cross (q r b cx cy : F) :
    (1+cy+q)+(1+cx+r)+b=cx+cy+q+r+b := by grind
end SmallFields
end TangentForms16
#print axioms TangentForms16.delta_factor
#print axioms TangentForms16.mob_norm
#print axioms TangentForms16.mob_cross
#print axioms TangentForms16.mob_inverse
#print axioms TangentForms16.mob_inverse_other
#print axioms TangentForms16.nonzero_level_tangent

#print axioms TangentForms16.flip_twice
#print axioms TangentForms16.flip_norm
#print axioms TangentForms16.flip_non_tangent
#print axioms TangentForms16.symmetric_gram
#print axioms TangentForms16.hermitian_gram
#print axioms TangentForms16.exceptional_cross
#print axioms TangentForms16.hermitian_fiber_matching
#print axioms TangentForms16.no_zero_cross
#print axioms TangentForms16.symmetric_pair_cross
#print axioms TangentForms16.binary_pair_cross
