import Std
namespace RotationPolar97
variable {F : Type}
structure Q (F : Type) where
  x : F
  t : F
  r : F
  s : F
@[ext] theorem Q.ext' (a b : Q F) (hx : a.x = b.x) (ht : a.t = b.t)
    (hr : a.r = b.r) (hs : a.s = b.s) : a = b := by
  cases a; cases b; simp_all
variable [Lean.Grind.Field F]
def mul (a b : Q F) : Q F :=
  ⟨a.x*b.x-a.t*b.t+a.r*b.r+a.s*b.s,
   a.x*b.t+a.t*b.x+a.r*b.s-a.s*b.r,
   a.x*b.r+a.r*b.x+a.t*b.s-a.s*b.t,
   a.x*b.s+a.s*b.x-a.t*b.r+a.r*b.t⟩
def norm (a : Q F) : F := a.x^2+a.t^2-a.r^2-a.s^2
def h (a : Q F) : F := a.x^2+a.t^2
def boost (r s : F) : Q F := ⟨1,0,r,s⟩
def rot (x t : F) : Q F := ⟨x,t,0,0⟩
def scale (c : F) (a : Q F) : Q F := ⟨c*a.x,c*a.t,c*a.r,c*a.s⟩
def projective (a b : Q F) : Prop := ∃ c : F, c ≠ 0 ∧ a = scale c b

theorem norm_mul (a b : Q F) : norm (mul a b) = norm a * norm b := by
  simp [norm,mul]; grind

theorem boost_left (a : Q F) (hh : h a ≠ 0) :
  mul (boost ((a.x*a.r+a.t*a.s)/h a) ((a.x*a.s-a.t*a.r)/h a)) (rot a.x a.t) = a := by
  apply Q.ext' <;> simp [mul,boost,rot,h] at * <;> grind

theorem boost_right (a : Q F) (hh : h a ≠ 0) :
  mul (rot a.x a.t) (boost ((a.x*a.r-a.t*a.s)/h a) ((a.x*a.s+a.t*a.r)/h a)) = a := by
  apply Q.ext' <;> simp [mul,boost,rot,h] at * <;> grind

-- Exact ray factorization: if a factorization holds up to scale, the rotation
-- is uniquely determined by the scalar and time entries and the boost is unique.
theorem left_projective_unique (a : Q F) (hh : h a ≠ 0)
    (u v x t : F) (hp : projective a (mul (boost u v) (rot x t))) :
    projective (rot a.x a.t) (rot x t) ∧
    u = (a.x*a.r+a.t*a.s)/h a ∧ v = (a.x*a.s-a.t*a.r)/h a := by
  obtain ⟨c,hc,he⟩ := hp
  have ex := congrArg Q.x he
  have et := congrArg Q.t he
  have er := congrArg Q.r he
  have es := congrArg Q.s he
  simp [scale,mul,boost,rot] at ex et er es
  constructor
  · exact ⟨c,hc,by apply Q.ext' <;> simp [scale,rot,ex,et] <;> grind⟩
  · simp [h] at hh ⊢
    constructor <;> grind

theorem right_projective_unique (a : Q F) (hh : h a ≠ 0)
    (u v x t : F) (hp : projective a (mul (rot x t) (boost u v))) :
    projective (rot a.x a.t) (rot x t) ∧
    u = (a.x*a.r-a.t*a.s)/h a ∧ v = (a.x*a.s+a.t*a.r)/h a := by
  obtain ⟨c,hc,he⟩ := hp
  have ex := congrArg Q.x he
  have et := congrArg Q.t he
  have er := congrArg Q.r he
  have es := congrArg Q.s he
  simp [scale,mul,boost,rot] at ex et er es
  constructor
  · exact ⟨c,hc,by apply Q.ext' <;> simp [scale,rot,ex,et] <;> grind⟩
  · simp [h] at hh ⊢
    constructor <;> grind

-- The actual algebraic existence criterion, with all invertibility assumptions.
theorem polar_iff (a : Q F) (ha : norm a ≠ 0) :
    (h a ≠ 0) ↔ ∃ u v x t : F,
      norm (boost u v) ≠ 0 ∧ norm (rot x t) ≠ 0 ∧
      projective a (mul (boost u v) (rot x t)) := by
  constructor
  · intro hh
    let u := (a.x*a.r+a.t*a.s)/h a
    let v := (a.x*a.s-a.t*a.r)/h a
    have he : mul (boost u v) (rot a.x a.t) = a := boost_left a hh
    have hn : norm (boost u v) * norm (rot a.x a.t) = norm a := by
      rw [← norm_mul,he]
    have hb : norm (boost u v) ≠ 0 := by grind
    have hr : norm (rot a.x a.t) ≠ 0 := by simp [norm,rot,h] at hh ⊢; grind
    refine ⟨u,v,a.x,a.t,hb,hr,1,by grind,?_⟩
    rw [he]; apply Q.ext' <;> simp [scale] <;> grind
  · rintro ⟨u,v,x,t,hb,hr,c,hc,he⟩
    have ex := congrArg Q.x he
    have et := congrArg Q.t he
    simp [scale,mul,boost,rot] at ex et
    simp [norm,rot] at hr
    simp [h]
    grind

def halfSpread (a : Q F) : F := (a.t^2-a.r^2-a.s^2)/norm a

theorem wigner_formula (r s u v : F) :
    let a := mul (boost r s) (boost u v)
    halfSpread (rot a.x a.t) =
      ((r^2+s^2)*(u^2+v^2)-(r*u+s*v)^2) /
      (1+2*(r*u+s*v)+(r^2+s^2)*(u^2+v^2)) := by
  dsimp [halfSpread,norm,mul,boost,rot]
  congr 1 <;> grind

theorem wigner_norm (r s u v : F) :
    let a := mul (boost r s) (boost u v)
    norm (rot a.x a.t) = 1+2*(r*u+s*v)+(r^2+s^2)*(u^2+v^2) := by
  simp [norm,mul,boost,rot]; grind

-- Coordinate dictionary for the source's 2 by 2 matrix representation.
def m11 (a : Q F) := a.x+a.s
def m12 (a : Q F) := a.r-a.t
def m21 (a : Q F) := a.r+a.t
def m22 (a : Q F) := a.x-a.s
theorem matrix_det (a : Q F) : m11 a * m22 a - m12 a * m21 a = norm a := by
  simp [m11,m12,m21,m22,norm]; grind

theorem matrix_product (a b : Q F) :
    m11 (mul a b) = m11 a*m11 b + m12 a*m21 b ∧
    m12 (mul a b) = m11 a*m12 b + m12 a*m22 b ∧
    m21 (mul a b) = m21 a*m11 b + m22 a*m21 b ∧
    m22 (mul a b) = m21 a*m12 b + m22 a*m22 b := by
  simp [m11,m12,m21,m22,mul]; repeat' constructor <;> grind

theorem norm_scale (a : Q F) (c : F) : norm (scale c a) = c^2*norm a := by
  simp [norm,scale]; grind

theorem spinor_ray (a b : Q F) (hp : projective a b) :
    ∃ c : F, c ≠ 0 ∧ norm a = c^2*norm b := by
  obtain ⟨c,hc,rfl⟩ := hp
  exact ⟨c,hc,norm_scale b c⟩

-- Polynomial homogeneous section: no density, square roots, or divisions.
def secA (k : F) : Q F := ⟨2+2*k^2,0,1+2*k^2,0⟩
def secB (k : F) : Q F := ⟨1+2*k^2,0,-2*k^2,2*k⟩
theorem section_norms (k : F) :
    norm (secA k) = 3+4*k^2 ∧ norm (secB k) = 1 := by
  simp [norm,secA,secB]; constructor <;> grind

theorem section_product (k : F) :
    let a := mul (secA k) (secB k)
    a.x = 2*(1+2*k^2) ∧ a.t = k*a.x := by
  simp [mul,secA,secB]; constructor <;> grind

section Ordered
open Std
variable [LE F] [LT F] [LawfulOrderLT F] [IsLinearOrder F] [Lean.Grind.OrderedRing F]
def physical (a : Q F) : Prop := a.t = 0 ∧ 0 < a.x ∧ 0 < norm a

theorem section_physical (k : F) : physical (secA k) ∧ physical (secB k) := by
  have hk : 0 ≤ k^2 := Lean.Grind.OrderedRing.sq_nonneg
  obtain ⟨h1,h2⟩ := section_norms k
  unfold physical
  rw [h1,h2]
  simp [secA,secB]
  constructor <;> constructor <;> grind

theorem finite_anchor_realization (k : F) :
    ∃ a b : Q F, physical a ∧ physical b ∧
      projective (rot (mul a b).x (mul a b).t) (rot 1 k) ∧
      (k ≠ 0 → a.r*b.s-a.s*b.r ≠ 0) := by
  obtain ⟨hA,hB⟩ := section_physical k
  obtain ⟨hx,ht⟩ := section_product k
  have hk : 0 ≤ k^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hc : (mul (secA k) (secB k)).x ≠ 0 := by grind
  refine ⟨secA k,secB k,hA,hB,⟨_,hc,?_⟩,?_⟩
  · apply Q.ext' <;> simp [rot,scale,ht] <;> grind
  · intro hn
    simp [secA,secB]
    grind
-- The excluded half-turn is impossible over every ordered field.
theorem physical_product_x_pos (a b : Q F) (ha : physical a) (hb : physical b) :
    0 < (mul a b).x := by
  obtain ⟨hat,hax,han⟩ := ha
  obtain ⟨hbt,hbx,hbn⟩ := hb
  let X := a.x*b.x
  let D := a.r*b.r+a.s*b.s
  let A := a.r^2+a.s^2
  let B := b.r^2+b.s^2
  have hX : 0 < X := Lean.Grind.OrderedRing.mul_pos hax hbx
  have hAr : 0 ≤ a.r^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hAs : 0 ≤ a.s^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hBr : 0 ≤ b.r^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hBs : 0 ≤ b.s^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hcross : 0 ≤ (a.r*b.s-a.s*b.r)^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hA : 0 ≤ A := by dsimp [A]; grind
  have hB : 0 ≤ B := by dsimp [B]; grind
  have h1 : A < a.x^2 := by simp [norm,hat] at han; dsimp [A]; grind
  have h2 : B < b.x^2 := by simp [norm,hbt] at hbn; dsimp [B]; grind
  have hbx2 : 0 < b.x^2 := Lean.Grind.OrderedRing.sq_pos (by grind)
  have h3 := Lean.Grind.OrderedRing.mul_lt_mul_of_pos_right h1 hbx2
  have h4 := Lean.Grind.OrderedRing.mul_le_mul_of_nonneg_left (show B ≤ b.x^2 by grind) hA
  have he : X^2 = a.x^2*b.x^2 := by dsimp [X]; grind
  have hf : A*B-D^2 = (a.r*b.s-a.s*b.r)^2 := by dsimp [A,B,D]; grind
  have h5 : 0 < X^2-D^2 := by grind
  have h6 : 0 < X+D := by
    by_cases hn : 0 < X+D
    · exact hn
    have hl : X+D ≤ 0 := by grind
    have hr : 0 ≤ X-D := by grind
    have hh := Lean.Grind.OrderedRing.mul_nonpos_of_nonpos_of_nonneg hl hr
    have hg : (X+D)*(X-D) = X^2-D^2 := by grind
    grind
  have hx : (mul a b).x = X+D := by simp [mul,X,D,hat,hbt] <;> grind
  rw [hx]; exact h6

theorem physical_polar (a : Q F) (ha : 0 < norm a) :
    ∃ u v u' v' : F, physical (boost u v) ∧ physical (boost u' v') ∧
      0 < norm (rot a.x a.t) ∧
      mul (boost u v) (rot a.x a.t) = a ∧
      mul (rot a.x a.t) (boost u' v') = a := by
  have hr2 : 0 ≤ a.r^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hs2 : 0 ≤ a.s^2 := Lean.Grind.OrderedRing.sq_nonneg
  have hh : 0 < h a := by simp [norm] at ha; simp [h]; grind
  have hh' : h a ≠ 0 := by grind
  let u := (a.x*a.r+a.t*a.s)/h a
  let v := (a.x*a.s-a.t*a.r)/h a
  let u' := (a.x*a.r-a.t*a.s)/h a
  let v' := (a.x*a.s+a.t*a.r)/h a
  have he : mul (boost u v) (rot a.x a.t) = a := boost_left a hh'
  have he' : mul (rot a.x a.t) (boost u' v') = a := boost_right a hh'
  have hn : norm (boost u v) * norm (rot a.x a.t) = norm a := by rw [← norm_mul,he]
  have hn' : norm (rot a.x a.t) * norm (boost u' v') = norm a := by rw [← norm_mul,he']
  have hrot : 0 < norm (rot a.x a.t) := by simp [norm,rot,h] at hh ⊢; grind
  have hb : 0 < norm (boost u v) := by
    have hb' := (Lean.Grind.OrderedRing.mul_pos_iff.mp (show 0 < norm (boost u v) * norm (rot a.x a.t) by grind))
    grind
  have hb' : 0 < norm (boost u' v') := by
    have hb'' := (Lean.Grind.OrderedRing.mul_pos_iff.mp (show 0 < norm (rot a.x a.t) * norm (boost u' v') by grind))
    grind
  refine ⟨u,v,u',v',?_,?_,hrot,he,he'⟩
  · unfold physical; simp [boost]; exact ⟨by grind,hb⟩
  · unfold physical; simp [boost]; exact ⟨by grind,hb'⟩

end Ordered

#print axioms matrix_det
#print axioms matrix_product
#print axioms spinor_ray
#print axioms section_norms
#print axioms section_product
#print axioms section_physical
#print axioms finite_anchor_realization
#print axioms physical_product_x_pos
#print axioms physical_polar
#print axioms norm_mul
#print axioms boost_left
#print axioms boost_right
#print axioms left_projective_unique
#print axioms right_projective_unique
#print axioms polar_iff
#print axioms wigner_formula
#print axioms wigner_norm
end RotationPolar97
