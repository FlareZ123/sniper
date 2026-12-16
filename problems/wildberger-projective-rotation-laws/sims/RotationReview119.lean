import Std
namespace RotationReview119
set_option linter.unusedSectionVars false
variable {F : Type} [Lean.Grind.Field F]
structure V (F : Type) where
  t : F
  r : F
  s : F
@[ext] theorem V.ext' (u v : V F) (ht : u.t = v.t) (hr : u.r = v.r) (hs : u.s = v.s) : u = v := by
  cases u; cases v; simp_all
def scale (k : F) (v : V F) : V F := ⟨k*v.t,k*v.r,k*v.s⟩
def add (u v : V F) : V F := ⟨u.t+v.t,u.r+v.r,u.s+v.s⟩
def dot (e : F) (u v : V F) : F := u.t*v.t+e*(u.r*v.r+u.s*v.s)
def cross (e : F) (u v : V F) : V F := ⟨u.r*v.s-u.s*v.r,e*(u.s*v.t-u.t*v.s),e*(u.t*v.r-u.r*v.t)⟩
def den (e d : F) (v u : V F) : F := 1+d*dot e v u
def step (e g d : F) (v u : V F) : V F := scale (den e d v u)⁻¹ (add (add v u) (scale g (cross e v u)))
def AssocOnDomain (e g d : F) : Prop := ∀ v u w : V F,
  den e d v u ≠ 0 → den e d u w ≠ 0 →
  den e d (step e g d v u) w ≠ 0 → den e d v (step e g d u w) ≠ 0 →
  step e g d (step e g d v u) w = step e g d v (step e g d u w)
-- Explicit witness, with the original partial operation and all four domain conditions.
theorem witness (e g d a b : F) (he : e*e=1)
    (hq : e*(a*a+b*b) ≠ 0) (hE : 1+d*(e*(a*a+b*b)) ≠ 0)
    (h : AssocOnDomain e g d) : d = -(g*g) := by
  let v : V F := ⟨1,0,0⟩
  let u : V F := ⟨0,a,b⟩
  have hvu : den e d v u = 1 := by simp [v,u,den,dot]; grind
  have huu : den e d u u = 1+d*(e*(a*a+b*b)) := by simp [u,den,dot]; grind
  have hleft : den e d (step e g d v u) u = 1+d*(e*(a*a+b*b)) := by
    simp [step,scale,add,cross,v,u,den,dot]; grind
  have hright : den e d v (step e g d u u) = 1 := by
    simp [step,scale,add,cross,v,u,den,dot]; grind
  have h1 : (1:F) ≠ 0 := by grind
  have H := h v u u (by rw [hvu]; exact h1) (by rw [huu]; exact hE)
      (by rw [hleft]; exact hE) (by rw [hright]; exact h1)
  have ht := congrArg V.t H
  have ht' : (1+d*(e*(a*a+b*b)))⁻¹*(1-g*g*(e*(a*a+b*b))) = 1 := by
    simp [step,scale,add,cross,v,u,den,dot] at ht
    grind
  have hInv := Lean.Grind.Field.mul_inv_cancel hE
  grind

theorem necessity (e g d : F) (he : e*e=1) (hchar : (1:F)+1 ≠ 0)
    (h : AssocOnDomain e g d) : d = -(g*g) := by
  by_cases hE : 1+d*e=0
  · apply witness e g d 1 1 he (by grind) (by grind) h
  · apply witness e g d 1 0 he (by grind) (by grind) h

structure H (F : Type) where
  w : F
  v : V F
@[ext] theorem H.ext' (a b : H F) (hw : a.w=b.w) (hv : a.v=b.v) : a=b := by
  cases a; cases b; simp_all
def hscale (k : F) (a : H F) : H F := ⟨k*a.w,scale k a.v⟩
def lift (v : V F) : H F := ⟨1,v⟩
def mul (e g : F) (a b : H F) : H F :=
  ⟨a.w*b.w-g*g*dot e a.v b.v,
  add (add (scale a.w b.v) (scale b.w a.v)) (scale g (cross e a.v b.v))⟩
theorem mul_assoc (e g : F) (he : e*e=1) (a b c : H F) :
    mul e g (mul e g a b) c = mul e g a (mul e g b c) := by
  apply H.ext'
  · simp [mul,dot,add,scale,cross]; grind
  · apply V.ext' <;> simp [mul,dot,add,scale,cross] <;> grind

theorem scale_left (e g k : F) (a b : H F) : mul e g (hscale k a) b = hscale k (mul e g a b) := by
  apply H.ext'
  · simp [mul,hscale,dot,scale]; grind
  · apply V.ext' <;> simp [mul,hscale,add,scale,cross] <;> grind

theorem scale_right (e g k : F) (a b : H F) : mul e g a (hscale k b) = hscale k (mul e g a b) := by
  apply H.ext'
  · simp [mul,hscale,dot,scale]; grind
  · apply V.ext' <;> simp [mul,hscale,add,scale,cross] <;> grind

theorem scale_twice (k l : F) (a : H F) : hscale k (hscale l a) = hscale (k*l) a := by
  apply H.ext'
  · simp [hscale]; grind
  · apply V.ext' <;> simp [hscale,scale] <;> grind

theorem chart (e g : F) (a b : V F) (hd : den e (-(g*g)) a b ≠ 0) :
    mul e g (lift a) (lift b) =
      hscale (den e (-(g*g)) a b) (lift (step e g (-(g*g)) a b)) := by
  have hinv := Lean.Grind.Field.mul_inv_cancel hd
  apply H.ext'
  · simp [mul,lift,hscale,den]; grind
  · apply V.ext' <;> simp [mul,lift,hscale,step,scale,add,cross] <;> grind

theorem normalized_unique (k l : F) (hk : k ≠ 0) (a b : V F)
    (h : hscale k (lift a) = hscale l (lift b)) : a=b := by
  have hw := congrArg H.w h
  have hk' : k=l := by simp [hscale,lift] at hw; grind
  have hv := congrArg H.v h
  have ht := congrArg V.t hv
  have hr := congrArg V.r hv
  have hs := congrArg V.s hv
  apply V.ext' <;> simp [hscale,lift,scale] at ht hr hs <;> grind

theorem sufficient (e g : F) (he : e*e=1) : AssocOnDomain e g (-(g*g)) := by
  intro a b c hab hbc hl hr
  have H := mul_assoc e g he (lift a) (lift b) (lift c)
  rw [chart e g a b hab, chart e g b c hbc, scale_left, scale_right,
    chart e g (step e g (-(g*g)) a b) c hl,
    chart e g a (step e g (-(g*g)) b c) hr, scale_twice, scale_twice] at H
  apply normalized_unique _ _ (by grind) _ _ H

theorem iff_assoc (e g d : F) (he : e*e=1) (hchar : (1:F)+1 ≠ 0) :
    AssocOnDomain e g d ↔ d= -(g*g) := by
  constructor
  · exact necessity e g d he hchar
  · intro hd; rw [hd]; exact sufficient e g he

#print axioms witness
#print axioms necessity
#print axioms sufficient
#print axioms iff_assoc
end RotationReview119
