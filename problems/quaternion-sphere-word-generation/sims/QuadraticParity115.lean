import Lean

/-! Supporting algebra for the degree-two parity obstruction on the real
quaternion sphere. We use an arbitrary linearly ordered field, so every
statement applies to the real numbers. The manuscript separately supplies
coefficient extraction for the sphere restriction, real SVD, the small
rank dimension arguments, and the standard topological even-tangent-field
obstruction. This is not a formalization of topology or real polynomial rings. -/
namespace QuadraticParity115
open Lean.Grind Std
set_option linter.unusedSectionVars false
set_option maxHeartbeats 600000
variable {K : Type} [Field K] [LE K] [LT K] [IsLinearOrder K] [LawfulOrderLT K] [OrderedRing K]

theorem square_nonneg (x : K) : 0 ≤ x*x := by
  have h := OrderedRing.sq_nonneg (a := x)
  grind

theorem square_pos (x : K) (h : x ≠ 0) : 0 < x*x := by
  have h' := OrderedRing.sq_pos h
  grind

theorem one_pos : (0:K) < 1 := OrderedRing.zero_lt_one

-- The strict Cauchy obstruction used whenever a mixed derivative vanishes.
-- D = squared norm of the odd part, R = squared norm of the input.
-- c is the norm-square contribution 2*p·Q from the t² coefficient.
theorem strict_gap (R D : K) (hD : 0 < D) :
    4*R*(R-D) < (2*R-D)*(2*R-D) := by
  have hp := OrderedRing.mul_pos hD hD
  grind

theorem zero_mixed_contradiction (R D C : K) (hD : 0 < D)
    (hcoeff : 2*C = 2*R-D) (hcauchy : C*C ≤ R*(R-D)) : False := by
  have h := strict_gap R D hD
  have h₁ : 4*C*C = (2*R-D)*(2*R-D) := by grind
  have h₂ : 4*C*C ≤ 4*R*(R-D) := by
    have hh := OrderedRing.mul_le_mul_of_nonneg_left hcauchy (show (0:K) ≤ 4 by grind [one_pos])
    grind
  grind

-- Rank-one case, with a nonzero quadratic value in the odd direction.
-- Q(y) is unit-norm on the kernel sphere; c=P(e) and B(y)=0.
theorem rank_one_kernel_contradiction (s R C : K)
    (hs : 0 < s) (hR : 0 < R)
    (hcoeff : 2*C = (2-s)*R) (hcauchy : C*C ≤ (1-s)*R*R) : False := by
  have hD : 0 < s*R := OrderedRing.mul_pos hs hR
  apply zero_mixed_contradiction R (s*R) C hD
  · grind
  · grind

structure V2 (K : Type) where
  x : K
  y : K
structure V3 (K : Type) where
  x : K
  y : K
  z : K
structure M2 (K : Type) where
  a : K
  b : K
  c : K
  d : K

@[ext] theorem V2.ext' {u v : V2 K} (h1 : u.x = v.x) (h2 : u.y = v.y) : u=v := by
  cases u; cases v; simp_all
@[ext] theorem V3.ext' {u v : V3 K} (h1 : u.x = v.x) (h2 : u.y = v.y) (h3 : u.z = v.z) : u=v := by
  cases u; cases v; simp_all
@[ext] theorem M2.ext' {u v : M2 K} (h1 : u.a = v.a) (h2 : u.b = v.b) (h3 : u.c = v.c) (h4 : u.d = v.d) : u=v := by
  cases u; cases v; simp_all

def zero2 : V2 K := ⟨0,0⟩
def zero3 : V3 K := ⟨0,0,0⟩
def norm2 (u : V2 K) : K := u.x*u.x + u.y*u.y
def norm3 (u : V3 K) : K := u.x*u.x + u.y*u.y + u.z*u.z
def dot2 (u v : V2 K) : K := u.x*v.x+u.y*v.y
def dot3 (u v : V3 K) : K := u.x*v.x+u.y*v.y+u.z*v.z
def add2 (u v : V2 K) : V2 K := ⟨u.x+v.x,u.y+v.y⟩
def scale2 (a : K) (u : V2 K) : V2 K := ⟨a*u.x,a*u.y⟩
def neg2 (u : V2 K) : V2 K := scale2 (-1) u
def perp (u : V2 K) : V2 K := ⟨-u.y,u.x⟩
def tr (A : M2 K) : M2 K := ⟨A.a,A.c,A.b,A.d⟩
def mv (A : M2 K) (u : V2 K) : V2 K := ⟨A.a*u.x+A.b*u.y,A.c*u.x+A.d*u.y⟩
def mm (A B : M2 K) : M2 K := ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def diag (c : K) : M2 K := ⟨c,0,0,c⟩
def det (A : M2 K) : K := A.a*A.d-A.b*A.c

theorem norm2_nonneg (u : V2 K) : 0 ≤ norm2 u := by
  unfold norm2
  have h₁ := square_nonneg u.x
  have h₂ := square_nonneg u.y
  grind

theorem norm2_pos (u : V2 K) (hu : u ≠ zero2) : 0 < norm2 u := by
  by_cases hx : u.x=0
  · have hy : u.y ≠ 0 := by
      intro hy
      apply hu
      ext <;> simp_all [zero2]
    have hp := square_pos u.y hy
    unfold norm2
    grind
  · have hp := square_pos u.x hx
    have hn := square_nonneg u.y
    unfold norm2
    grind

theorem norm2_zero (u : V2 K) (h : norm2 u = 0) : u=zero2 := by
  by_cases hn : u = zero2
  · exact hn
  · have hp := norm2_pos u hn
    grind

theorem norm3_nonneg (u : V3 K) : 0 ≤ norm3 u := by
  unfold norm3
  have h₁ := square_nonneg u.x
  have h₂ := square_nonneg u.y
  have h₃ := square_nonneg u.z
  grind

theorem norm2_cauchy (u v : V2 K) : dot2 u v * dot2 u v ≤ norm2 u * norm2 v := by
  have h := square_nonneg (u.x*v.y-u.y*v.x)
  simp [dot2,norm2]
  grind

theorem norm3_cauchy (u v : V3 K) : dot3 u v * dot3 u v ≤ norm3 u * norm3 v := by
  have h1 := square_nonneg (u.x*v.y-u.y*v.x)
  have h2 := square_nonneg (u.x*v.z-u.z*v.x)
  have h3 := square_nonneg (u.y*v.z-u.z*v.y)
  simp [dot3,norm3]
  grind

theorem perp_norm (u : V2 K) : norm2 (perp u)=norm2 u := by
  simp [norm2,perp]; grind

theorem perp_dot (u : V2 K) : dot2 u (perp u)=0 := by
  simp [dot2,perp]; grind

theorem norm2_scale (u : V2 K) (s : K) : norm2 (scale2 s u) = s*s*norm2 u := by
  simp [scale2,norm2]; grind

theorem mv_perp_zero (u : V2 K) (hu : u ≠ zero2) : perp u ≠ zero2 := by
  intro h
  have h1 := congrArg V2.x h
  have h2 := congrArg V2.y h
  simp [perp,zero2] at h1 h2
  apply hu
  ext <;> simp [zero2] <;> grind

-- Coefficient classification of a homogeneous quadratic map of R² into
-- R² after normalizing Q(1,0)=(1,0). The hypotheses are exactly the four
-- remaining coefficients of |Q|²=(u²+v²)².
theorem circle_quadratic_normal_form (b c d : K)
    (h1 : b*b+d*d=1) (h2 : c*d=0) (h3 : 2*b+c*c=2) :
    (b=1 ∧ c=0 ∧ d=0) ∨ (b= -1 ∧ (c=2 ∨ c= -2) ∧ d=0) := by
  rcases Field.of_mul_eq_zero h2 with hc | hd
  · left
    have hb : b=1 := by grind
    have hdd : d*d=0 := by grind
    have hd' : d=0 := by
      rcases Field.of_mul_eq_zero hdd with h | h <;> exact h
    exact ⟨hb,hc,hd'⟩
  · have hb : (b-1)*(b+1)=0 := by grind
    rcases Field.of_mul_eq_zero hb with h | h
    · left
      have hb' : b=1 := by grind
      have hc : c*c=0 := by grind
      have hc' : c=0 := by
        rcases Field.of_mul_eq_zero hc with h | h <;> exact h
      exact ⟨hb',hc',hd⟩
    · right
      have hb' : b= -1 := by grind
      have hc : (c-2)*(c+2)=0 := by grind
      refine ⟨hb',?_,hd⟩
      rcases Field.of_mul_eq_zero hc with h | h
      · left; grind
      · right; grind

-- In the nonradial circle case, the cubic cross coefficient with a
-- linear mixed term is zero only when all four mixed coefficients vanish.
-- This handles both orientations by changing the sign of the second output.
theorem complex_square_cross_zero (a b c d : K)
    (h : ∀ u v : K, (u*u-v*v)*(a*u+b*v) + 2*u*v*(c*u+d*v)=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have h1 := h 1 0
  have h2 := h 0 1
  have h3 := h 1 1
  have h4 := h 1 (-1)
  grind

-- A two-by-two matrix with M^T M=tI also has MM^T=tI.
-- We derive this over the field using the explicit adjugate and nonzero
-- determinant (or the zero matrix when t=0), rather than invoking SVD.
theorem gram_columns (A : M2 K) (t : K) (h : mm (tr A) A = diag t) :
    A.a*A.a+A.c*A.c=t ∧ A.b*A.b+A.d*A.d=t ∧ A.a*A.b+A.c*A.d=0 := by
  have h1 := congrArg M2.a h
  have h2 := congrArg M2.d h
  have h3 := congrArg M2.b h
  simp [mm,tr,diag] at h1 h2 h3
  grind

theorem det_sq_gram (A : M2 K) (t : K) (h : mm (tr A) A = diag t) :
    det A * det A=t*t := by
  obtain ⟨h1,h2,h3⟩ := gram_columns A t h
  simp [det]
  have h4 : (A.a*A.a+A.c*A.c)*(A.b*A.b+A.d*A.d) - (A.a*A.b+A.c*A.d)*(A.a*A.b+A.c*A.d) = (A.a*A.d-A.b*A.c)*(A.a*A.d-A.b*A.c) := by grind
  grind

theorem gram_rows (A : M2 K) (t : K) (h : mm (tr A) A = diag t) :
    mm A (tr A)=diag t := by
  obtain ⟨h1,h2,h3⟩ := gram_columns A t h
  by_cases ht : t=0
  · have ha := square_nonneg A.a
    have hb := square_nonneg A.b
    have hc := square_nonneg A.c
    have hd := square_nonneg A.d
    have ha' : A.a*A.a=0 := by grind
    have hb' : A.b*A.b=0 := by grind
    have hc' : A.c*A.c=0 := by grind
    have hd' : A.d*A.d=0 := by grind
    have ha0 : A.a=0 := by rcases Field.of_mul_eq_zero ha' with q|q <;> exact q
    have hb0 : A.b=0 := by rcases Field.of_mul_eq_zero hb' with q|q <;> exact q
    have hc0 : A.c=0 := by rcases Field.of_mul_eq_zero hc' with q|q <;> exact q
    have hd0 : A.d=0 := by rcases Field.of_mul_eq_zero hd' with q|q <;> exact q
    ext <;> simp [mm,tr,diag,ha0,hb0,hc0,hd0,ht] <;> grind
  · have hd := det_sq_gram A t h
    have hdet : det A ≠ 0 := by
      intro hz
      have hzero : t*t=0 := by grind
      rcases Field.of_mul_eq_zero hzero with h|h <;> exact ht h
    let a := A.a; let b := A.b; let c := A.c; let d := A.d
    have hr1 : (a*a+b*b-t)*det A=0 := by
      dsimp [a,b,c,d,det]; grind
    have hr2 : (c*c+d*d-t)*det A=0 := by
      dsimp [a,b,c,d,det]; grind
    have hr3 : (a*c+b*d)*det A=0 := by
      dsimp [a,b,c,d,det]; grind
    have e1 : a*a+b*b=t := by
      rcases Field.of_mul_eq_zero hr1 with h|h
      · grind
      · exact False.elim (hdet h)
    have e2 : c*c+d*d=t := by
      rcases Field.of_mul_eq_zero hr2 with h|h
      · grind
      · exact False.elim (hdet h)
    have e3 : a*c+b*d=0 := by
      rcases Field.of_mul_eq_zero hr3 with h|h
      · exact h
      · exact False.elim (hdet h)
    ext <;> simp [mm,tr,diag] <;> dsimp [a,b,c,d] at e1 e2 e3 <;> grind

theorem gram_norm (A : M2 K) (t : K) (u : V2 K) (h : mm (tr A) A = diag t) :
    norm2 (mv A u)=t*norm2 u := by
  obtain ⟨h1,h2,h3⟩ := gram_columns A t h
  simp [norm2,mv]
  grind

theorem tr_tr (A : M2 K) : tr (tr A)=A := by ext <;> rfl

theorem gram_norm_tr (A : M2 K) (t : K) (u : V2 K) (h : mm (tr A) A = diag t) :
    norm2 (mv (tr A) u)=t*norm2 u := by
  have hr := gram_rows A t h
  apply gram_norm (tr A) t u
  rwa [tr_tr]

-- Rank-two radial circle case: for each active z, the two squared linear
-- forms in the kernel coordinates have a positive scalar Gram matrix.
-- Consequently their coefficient rows are nonzero and orthogonal.
theorem positive_gram_rows (A : M2 K) (t : K) (_ht : 0<t) (h : mm (tr A) A=diag t) :
    A.a*A.a+A.b*A.b=t ∧ A.c*A.c+A.d*A.d=t ∧ A.a*A.c+A.b*A.d=0 := by
  have hr := gram_rows A t h
  have h1 := congrArg M2.a hr
  have h2 := congrArg M2.d hr
  have h3 := congrArg M2.b hr
  simp [mm,tr,diag] at h1 h2 h3
  grind

-- A linear family of covectors in a fixed perpendicular line must have
-- a nonzero kernel. The input coordinates of the resulting witness are
-- constructed explicitly; no finite numerical search.
theorem linear_perp_family_kernel (l : V2 K) (A : M2 K) (hl : l ≠ zero2)
    (hperp : ∀ u : V2 K, dot2 l (mv A u)=0) :
    ∃ u : V2 K, u ≠ zero2 ∧ mv A u=zero2 := by
  have h1 := hperp ⟨1,0⟩
  have h2 := hperp ⟨0,1⟩
  simp [dot2,mv] at h1 h2
  by_cases hx : l.x=0
  · have hy : l.y ≠ 0 := by
      intro hy
      apply hl
      ext <;> simp_all [zero2]
    have h_c : l.y*A.c=0 := by grind
    have h_d : l.y*A.d=0 := by grind
    have hc : A.c=0 := by rcases Field.of_mul_eq_zero h_c with h|h; exact False.elim (hy h); exact h
    have hd : A.d=0 := by rcases Field.of_mul_eq_zero h_d with h|h; exact False.elim (hy h); exact h
    by_cases hr : (⟨A.a,A.b⟩ : V2 K)=zero2
    · have ha := congrArg V2.x hr
      have hb := congrArg V2.y hr
      simp [zero2] at ha hb
      refine ⟨⟨1,0⟩,?_,?_⟩
      · intro hh; have := congrArg V2.x hh; simp [zero2] at this; exact (Field.zero_ne_one this.symm)
      · ext <;> simp [zero2,mv,ha,hb,hc,hd] <;> grind
    · refine ⟨perp ⟨A.a,A.b⟩,mv_perp_zero _ hr,?_⟩
      ext <;> simp [perp,mv,zero2,hc,hd] <;> grind
  · by_cases hr : (⟨A.c,A.d⟩ : V2 K)=zero2
    · have hc := congrArg V2.x hr
      have hd := congrArg V2.y hr
      simp [zero2] at hc hd
      have h_a : l.x*A.a=0 := by grind
      have h_b : l.x*A.b=0 := by grind
      have ha : A.a=0 := by rcases Field.of_mul_eq_zero h_a with h|h; exact False.elim (hx h); exact h
      have hb : A.b=0 := by rcases Field.of_mul_eq_zero h_b with h|h; exact False.elim (hx h); exact h
      refine ⟨⟨1,0⟩,?_,?_⟩
      · intro hh; have := congrArg V2.x hh; simp [zero2] at this; exact (Field.zero_ne_one this.symm)
      · ext <;> simp [zero2,mv,ha,hb,hc,hd] <;> grind
    · refine ⟨perp ⟨A.c,A.d⟩,mv_perp_zero _ hr,?_⟩
      have hcross : l.x*(-A.a*A.d+A.b*A.c)=0 := by grind
      have he : -A.a*A.d+A.b*A.c=0 := by
        rcases Field.of_mul_eq_zero hcross with h|h
        · exact False.elim (hx h)
        · exact h
      ext <;> simp [perp,mv,zero2] <;> grind

-- Full rank with two nonsaturated singular directions. For fixed y let
-- M=B_y^V, t=E-l², a=A_V y, c_U and c_V the two components of C(y).
-- Coefficient comparison gives exactly the two vector identities below.
-- If t>0, the resulting norm of C is E*|a|², contradicting its required
-- norm E*|y|² when E>0 and |a|²<|y|².
theorem two_saturated_norm (M : M2 K) (t l : K) (a cU cV : V2 K)
    (ht : 0<t) (hgram : mm (tr M) M=diag t)
    (hU : cU=neg2 (mv (tr M) a))
    (hV : mv (tr M) cV=scale2 l (perp cU)) :
    norm2 cU+norm2 cV=(t+l*l)*norm2 a := by
  have hnu := gram_norm_tr M t a hgram
  have hnv := gram_norm_tr M t cV hgram
  have hcu := norm2_scale (mv (tr M) a) (-1)
  unfold neg2 at hU
  rw [← hU] at hcu
  have h1 : norm2 cU=t*norm2 a := by grind
  have hcv := congrArg norm2 hV
  rw [hnv,norm2_scale,perp_norm,h1] at hcv
  have hp : t*(norm2 cV-l*l*norm2 a)=0 := by grind
  rcases Field.of_mul_eq_zero hp with hh|hh
  · grind
  · grind

theorem two_saturated_contradiction (M : M2 K) (t l R : K) (a cU cV : V2 K)
    (ht : 0<t) (hgram : mm (tr M) M=diag t)
    (hU : cU=neg2 (mv (tr M) a))
    (hV : mv (tr M) cV=scale2 l (perp cU))
    (hR : norm2 a<R) (hC : norm2 cU+norm2 cV=(t+l*l)*R) : False := by
  have h := two_saturated_norm M t l a cU cV ht hgram hU hV
  have hl := square_nonneg l
  have he : 0<t+l*l := by grind
  have hp := OrderedRing.mul_lt_mul_of_pos_left hR he
  grind

-- Full rank with one saturated direction. The projected even component D
-- satisfies |D|²=R E-(B·A y)² and |B|²=E, |A y|²=R-E.
-- Cauchy's inequality gives |D|²≥E²>0, as required for the topological
-- even-tangent-field obstruction on the three-dimensional complement.
theorem one_saturated_positive (R E C N : K) (hE : 0<E)
    (hN : N=R*E-C*C) (hc : C*C≤E*(R-E)) : 0<N := by
  have h := OrderedRing.mul_pos hE hE
  grind

-- Coefficients of an identity of degree at most four are uniquely
-- determined by the five explicit evaluations used below. The ordered
-- field assumption rules out positive characteristic.
theorem quartic_coefficients (a b c d e : K)
    (h : ∀ t : K, a+b*t+c*t*t+d*t*t*t+e*t*t*t*t=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 := by
  have h0 := h 0
  have h1 := h 1
  have h2 := h (-1)
  have h3 := h 2
  have h4 := h (-2)
  grind

-- Explicit kernel of an odd-dimensional skew operator in dimension 3.
def skew3 (a b c : K) (u : V3 K) : V3 K :=
  ⟨a*u.y+b*u.z,-a*u.x+c*u.z,-b*u.x-c*u.y⟩

theorem skew3_kernel (a b c : K) :
    ∃ u : V3 K, u≠zero3 ∧ skew3 a b c u=zero3 := by
  by_cases h : (⟨c,-b,a⟩ : V3 K)=zero3
  · have hc := congrArg V3.x h
    have hb := congrArg V3.y h
    have ha := congrArg V3.z h
    simp [zero3] at hc hb ha
    refine ⟨⟨1,0,0⟩,?_,?_⟩
    · intro hz
      have h := congrArg V3.x hz
      simp [zero3] at h
      exact Field.zero_ne_one h.symm
    · ext <;> simp [skew3,zero3,ha,hc] <;> grind
  · refine ⟨⟨c,-b,a⟩,h,?_⟩
    ext <;> simp [skew3,zero3] <;> grind

-- No real skew operator on R⁴ has three equal squared singular values t
-- and a fourth nonzero value u different from t. This checks the algebra
-- of S(S Sᵀ)=(S Sᵀ)S directly, without invoking spectral classification.
theorem skew4_no_three_equal (a b c d e f t u : K)
    (h11 : a*a+b*b+c*c=t) (h22 : a*a+d*d+e*e=t)
    (h33 : b*b+d*d+f*f=t) (h44 : c*c+e*e+f*f=u)
    (h12 : b*d+c*e=0) (h13 : -a*d+c*f=0)
    (h14 : -a*e-b*f=0) (h23 : a*b+e*f=0)
    (h24 : a*c-d*f=0) (h34 : b*c+d*e=0)
    (ht : t≠u) (hu : u≠0) : False := by
  have i1 : ((a*a+b*b+c*c)-(c*c+e*e+f*f))*c =
      a*(a*c-d*f)+b*(b*c+d*e)-(b*d+c*e)*e-(-a*d+c*f)*f := by grind
  have i2 : ((a*a+d*d+e*e)-(c*c+e*e+f*f))*e =
      -a*(-a*e-b*f)+d*(b*c+d*e)-(b*d+c*e)*c-(a*b+e*f)*f := by grind
  have i3 : ((b*b+d*d+f*f)-(c*c+e*e+f*f))*f =
      -b*(-a*e-b*f)-d*(a*c-d*f)-(-a*d+c*f)*c-(a*b+e*f)*e := by grind
  have hc : (t-u)*c=0 := by grind
  have he : (t-u)*e=0 := by grind
  have hf : (t-u)*f=0 := by grind
  have hd : t-u≠0 := by grind
  have hc0 : c=0 := by
    rcases Field.of_mul_eq_zero hc with h|h
    · exact False.elim (hd h)
    · exact h
  have he0 : e=0 := by
    rcases Field.of_mul_eq_zero he with h|h
    · exact False.elim (hd h)
    · exact h
  have hf0 : f=0 := by
    rcases Field.of_mul_eq_zero hf with h|h
    · exact False.elim (hd h)
    · exact h
  grind

#print axioms strict_gap
#print axioms zero_mixed_contradiction
#print axioms rank_one_kernel_contradiction
#print axioms norm2_cauchy
#print axioms norm3_cauchy
#print axioms circle_quadratic_normal_form
#print axioms complex_square_cross_zero
#print axioms gram_rows
#print axioms positive_gram_rows
#print axioms linear_perp_family_kernel
#print axioms two_saturated_norm
#print axioms two_saturated_contradiction
#print axioms one_saturated_positive
#print axioms quartic_coefficients
#print axioms skew3_kernel
#print axioms skew4_no_three_equal
end QuadraticParity115
