import Std
open Lean.Grind Std
namespace SymmetricLiteral71
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
set_option maxHeartbeats 2000000
set_option linter.unusedSectionVars false

structure V5 (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R
  deriving Repr

def zero : V5 R := ⟨0,0,0,0,0⟩
def add (u v : V5 R) : V5 R := ⟨u.a+v.a,u.b+v.b,u.c+v.c,u.d+v.d,u.e+v.e⟩
def scale (s : R) (u : V5 R) : V5 R := ⟨s*u.a,s*u.b,s*u.c,s*u.d,s*u.e⟩
def sub (u v : V5 R) : V5 R := add u (scale (-1) v)
def dot (u v : V5 R) : R := u.a*v.a+u.b*v.b+u.c*v.c+u.d*v.d+u.e*v.e
def norm (u : V5 R) : R := dot u u

theorem sq_nonneg (x : R) : 0 ≤ x*x := by
  rcases Std.le_total (a := (0:R)) (b := x) with h | h
  · exact OrderedRing.mul_nonneg h h
  · exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos h h

theorem norm_nonneg (u : V5 R) : 0 ≤ norm u := by
  unfold norm dot
  have := sq_nonneg u.a; have := sq_nonneg u.b; have := sq_nonneg u.c
  have := sq_nonneg u.d; have := sq_nonneg u.e
  grind

theorem norm_zero (u : V5 R) (h : norm u = 0) : u = zero := by
  rcases u with ⟨a,b,c,d,e⟩
  simp [norm,dot] at h
  have ha := sq_nonneg a; have hb := sq_nonneg b; have hc := sq_nonneg c
  have hd := sq_nonneg d; have he := sq_nonneg e
  have h1 : a*a=0 := by grind
  have h2 : b*b=0 := by grind
  have h3 : c*c=0 := by grind
  have h4 : d*d=0 := by grind
  have h5 : e*e=0 := by grind
  have za : a=0 := by grind
  have zb : b=0 := by grind
  have zc : c=0 := by grind
  have zd : d=0 := by grind
  have ze : e=0 := by grind
  simp [zero,za,zb,zc,zd,ze]

theorem dot_sym (u v : V5 R) : dot u v = dot v u := by unfold dot; grind
theorem dot_add (u v w : V5 R) : dot (add u v) w = dot u w + dot v w := by simp [dot,add]; grind
theorem dot_scale (s : R) (u v : V5 R) : dot (scale s u) v = s*dot u v := by simp [dot,scale]; grind
theorem dot_add_r (u v w : V5 R) : dot u (add v w) = dot u v + dot u w := by
  rw [dot_sym u (add v w),dot_add,dot_sym v u,dot_sym w u]
theorem dot_scale_r (s : R) (u v : V5 R) : dot u (scale s v) = s*dot u v := by
  rw [dot_sym u (scale s v),dot_scale,dot_sym v u]
theorem dot_zero (u : V5 R) : dot u zero=0 := by simp [dot,zero]; grind

def combo (a b c d e : V5 R) (u : V5 R) :=
  add (add (add (add (scale (dot u a) a) (scale (dot u b) b)) (scale (dot u c) c)) (scale (dot u d) d)) (scale (dot u e) e)

structure ON5 (a b c d e : V5 R) : Prop where
  aa : dot a a=1
  bb : dot b b=1
  cc : dot c c=1
  dd : dot d d=1
  ee : dot e e=1
  ab : dot a b=0
  ac : dot a c=0
  ad : dot a d=0
  ae : dot a e=0
  bc : dot b c=0
  bd : dot b d=0
  be : dot b e=0
  cd : dot c d=0
  ce : dot c e=0
  de : dot d e=0

theorem combo_dot (a b c d e u v : V5 R) :
  dot (combo a b c d e u) v = dot u a * dot a v + dot u b * dot b v + dot u c * dot c v + dot u d * dot d v + dot u e * dot e v := by
  simp only [combo,dot_add,dot_scale]

theorem residual_norm (a b c d e u : V5 R) (h : ON5 a b c d e) :
  norm (sub u (combo a b c d e u)) = norm u - (dot u a*dot u a + dot u b*dot u b + dot u c*dot u c + dot u d*dot u d + dot u e*dot u e) := by
  have ha : dot (combo a b c d e u) a = dot u a := by
    rw [combo_dot, h.aa, dot_sym b a,h.ab,dot_sym c a,h.ac,dot_sym d a,h.ad,dot_sym e a,h.ae]; grind
  have hb : dot (combo a b c d e u) b = dot u b := by
    rw [combo_dot,h.ab,h.bb,dot_sym c b,h.bc,dot_sym d b,h.bd,dot_sym e b,h.be]; grind
  have hc : dot (combo a b c d e u) c = dot u c := by
    rw [combo_dot,h.ac,h.bc,h.cc,dot_sym d c,h.cd,dot_sym e c,h.ce]; grind
  have hd : dot (combo a b c d e u) d = dot u d := by
    rw [combo_dot,h.ad,h.bd,h.cd,h.dd,dot_sym e d,h.de]; grind
  have he : dot (combo a b c d e u) e = dot u e := by
    rw [combo_dot,h.ae,h.be,h.ce,h.de,h.ee]; grind
  have hc2 : dot (combo a b c d e u) (combo a b c d e u) = dot u a*dot u a+dot u b*dot u b+dot u c*dot u c+dot u d*dot u d+dot u e*dot u e := by
    rw [combo_dot, dot_sym a (combo a b c d e u),ha,dot_sym b (combo a b c d e u),hb,dot_sym c (combo a b c d e u),hc,dot_sym d (combo a b c d e u),hd,dot_sym e (combo a b c d e u),he]
  have hcu : dot (combo a b c d e u) u = dot u a*dot u a+dot u b*dot u b+dot u c*dot u c+dot u d*dot u d+dot u e*dot u e := by
    rw [combo_dot,dot_sym a u,dot_sym b u,dot_sym c u,dot_sym d u,dot_sym e u]
  simp only [norm,sub,dot_add,dot_add_r,dot_scale,dot_scale_r]
  rw [dot_sym u (combo a b c d e u),hcu,hc2]
  grind

-- A square orthonormal system spans, via the trace identity and five
-- nonnegative residual norms; no determinant, choice of complement, or
-- dimension assertion is assumed.
def basis1 : V5 R := ⟨1,0,0,0,0⟩
def basis2 : V5 R := ⟨0,1,0,0,0⟩
def basis3 : V5 R := ⟨0,0,1,0,0⟩
def basis4 : V5 R := ⟨0,0,0,1,0⟩
def basis5 : V5 R := ⟨0,0,0,0,1⟩

theorem basis_residuals (a b c d e : V5 R) (h : ON5 a b c d e) :
  sub basis1 (combo a b c d e basis1) = zero ∧
  sub basis2 (combo a b c d e basis2) = zero ∧
  sub basis3 (combo a b c d e basis3) = zero ∧
  sub basis4 (combo a b c d e basis4) = zero ∧
  sub basis5 (combo a b c d e basis5) = zero := by
  let r1 := sub basis1 (combo a b c d e basis1)
  let r2 := sub basis2 (combo a b c d e basis2)
  let r3 := sub basis3 (combo a b c d e basis3)
  let r4 := sub basis4 (combo a b c d e basis4)
  let r5 := sub basis5 (combo a b c d e basis5)
  have q1 : norm r1 = 1-(a.a*a.a+b.a*b.a+c.a*c.a+d.a*d.a+e.a*e.a) := by
    dsimp [r1]; rw [residual_norm _ _ _ _ _ _ h]; simp [norm,dot,basis1]; grind
  have q2 : norm r2 = 1-(a.b*a.b+b.b*b.b+c.b*c.b+d.b*d.b+e.b*e.b) := by
    dsimp [r2]; rw [residual_norm _ _ _ _ _ _ h]; simp [norm,dot,basis2]; grind
  have q3 : norm r3 = 1-(a.c*a.c+b.c*b.c+c.c*c.c+d.c*d.c+e.c*e.c) := by
    dsimp [r3]; rw [residual_norm _ _ _ _ _ _ h]; simp [norm,dot,basis3]; grind
  have q4 : norm r4 = 1-(a.d*a.d+b.d*b.d+c.d*c.d+d.d*d.d+e.d*e.d) := by
    dsimp [r4]; rw [residual_norm _ _ _ _ _ _ h]; simp [norm,dot,basis4]; grind
  have q5 : norm r5 = 1-(a.e*a.e+b.e*b.e+c.e*c.e+d.e*d.e+e.e*e.e) := by
    dsimp [r5]; rw [residual_norm _ _ _ _ _ _ h]; simp [norm,dot,basis5]; grind
  have aa := h.aa; have bb := h.bb; have cc := h.cc; have dd := h.dd; have ee := h.ee
  unfold dot at aa bb cc dd ee
  have n1 := norm_nonneg r1; have n2 := norm_nonneg r2; have n3 := norm_nonneg r3
  have n4 := norm_nonneg r4; have n5 := norm_nonneg r5
  have z1 : norm r1 = 0 := by grind
  have z2 : norm r2 = 0 := by grind
  have z3 : norm r3 = 0 := by grind
  have z4 : norm r4 = 0 := by grind
  have z5 : norm r5 = 0 := by grind
  exact ⟨norm_zero r1 z1,norm_zero r2 z2,norm_zero r3 z3,norm_zero r4 z4,norm_zero r5 z5⟩

theorem orthogonal_zero (a b c d e u : V5 R) (h : ON5 a b c d e)
  (ha : dot u a=0) (hb : dot u b=0) (hc : dot u c=0) (hd : dot u d=0) (he : dot u e=0) : u = zero := by
  obtain ⟨r1,r2,r3,r4,r5⟩ := basis_residuals a b c d e h
  have eq (v : V5 R) (hr : sub v (combo a b c d e v) = zero) : dot u v = 0 := by
    have h1 : dot u (sub v (combo a b c d e v)) = 0 := by rw [hr,dot_zero]
    simp only [sub,dot_add_r,dot_scale_r] at h1
    rw [dot_sym u (combo a b c d e v),combo_dot,dot_sym a u,ha,dot_sym b u,hb,dot_sym c u,hc,dot_sym d u,hd,dot_sym e u,he] at h1
    grind
  have h1 := eq basis1 r1; have h2 := eq basis2 r2; have h3 := eq basis3 r3
  have h4 := eq basis4 r4; have h5 := eq basis5 r5
  simp [dot,basis1,basis2,basis3,basis4,basis5] at h1 h2 h3 h4 h5
  rcases u with ⟨ua,ub,uc,ud,ue⟩
  simp only at h1 h2 h3 h4 h5
  have za : ua=0 := by grind
  have zb : ub=0 := by grind
  have zc : uc=0 := by grind
  have zd : ud=0 := by grind
  have ze : ue=0 := by grind
  simp [zero,za,zb,zc,zd,ze]

theorem parseval (a b c d e u : V5 R) (h : ON5 a b c d e) :
  norm u = dot u a*dot u a + dot u b*dot u b + dot u c*dot u c + dot u d*dot u d + dot u e*dot u e := by
  have ha : dot (sub u (combo a b c d e u)) a=0 := by
    simp only [sub,dot_add,dot_scale,combo_dot]; rw [h.aa,dot_sym b a,h.ab,dot_sym c a,h.ac,dot_sym d a,h.ad,dot_sym e a,h.ae]; grind
  have hb : dot (sub u (combo a b c d e u)) b=0 := by
    simp only [sub,dot_add,dot_scale,combo_dot]; rw [h.ab,h.bb,dot_sym c b,h.bc,dot_sym d b,h.bd,dot_sym e b,h.be]; grind
  have hc : dot (sub u (combo a b c d e u)) c=0 := by
    simp only [sub,dot_add,dot_scale,combo_dot]; rw [h.ac,h.bc,h.cc,dot_sym d c,h.cd,dot_sym e c,h.ce]; grind
  have hd : dot (sub u (combo a b c d e u)) d=0 := by
    simp only [sub,dot_add,dot_scale,combo_dot]; rw [h.ad,h.bd,h.cd,h.dd,dot_sym e d,h.de]; grind
  have he : dot (sub u (combo a b c d e u)) e=0 := by
    simp only [sub,dot_add,dot_scale,combo_dot]; rw [h.ae,h.be,h.ce,h.de,h.ee]; grind
  have hz := orthogonal_zero a b c d e _ h ha hb hc hd he
  have hr := residual_norm a b c d e u h
  rw [hz] at hr
  have zn : norm (zero : V5 R) = 0 := by simp [norm,dot,zero]; grind
  rw [zn] at hr
  grind


theorem norm_add (u v : V5 R) : norm (add u v) = norm u + norm v + 2*dot u v := by
  simp only [norm,dot_add,dot_add_r]; rw [dot_sym v u]; grind
theorem norm_scale (s : R) (u : V5 R) : norm (scale s u) = s*s*norm u := by
  simp only [norm,dot_scale,dot_scale_r]; grind

theorem add_zero_l (u : V5 R) : add zero u=u := by
  cases u; simp [add,zero]; congr <;> grind
theorem add_zero_r (u : V5 R) : add u zero=u := by
  cases u; simp [add,zero]; congr <;> grind
theorem scale_zero (u : V5 R) : scale 0 u=zero := by
  cases u; simp [scale,zero]; congr <;> grind
theorem scale_one (u : V5 R) : scale 1 u=u := by
  cases u; simp [scale]; congr <;> grind
theorem scale_zero_vec (s : R) : scale s (zero : V5 R)=zero := by
  simp [scale,zero]; congr <;> grind

def V2 (R : Type) := R × R
def zero2 : V2 R := (0,0)
def first2 : V2 R := (1,0)
def second2 : V2 R := (0,1)
def add2 (x y : V2 R) : V2 R := (x.1+y.1,x.2+y.2)
def turn2 (x : V2 R) : V2 R := (-x.2,x.1)
def dot2 (x y : V2 R) : R := x.1*y.1+x.2*y.2
def norm2 (x : V2 R) : R := dot2 x x

theorem dot2_self_turn (x : V2 R) : dot2 x (turn2 x)=0 := by simp [dot2,turn2]; grind
theorem dot2_turn_self (x : V2 R) : dot2 (turn2 x) x=0 := by simp [dot2,turn2]; grind
theorem norm2_turn (x : V2 R) : norm2 (turn2 x)=norm2 x := by simp [norm2,dot2,turn2]; grind
theorem norm2_add (x y : V2 R) : norm2 (add2 x y)=norm2 x+norm2 y+2*dot2 x y := by simp [norm2,dot2,add2]; grind
theorem norm2_first : norm2 (first2 : V2 R)=1 := by simp [norm2,dot2,first2]; grind
theorem norm2_second : norm2 (second2 : V2 R)=1 := by simp [norm2,dot2,second2]; grind
theorem norm2_zero : norm2 (zero2 : V2 R)=0 := by simp [norm2,dot2,zero2]; grind

theorem unit_kernel (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) (a b : R) :
  ∃ x : V2 R, norm2 x=1 ∧ a*x.1+b*x.2=0 := by
  by_cases hab : a=0 ∧ b=0
  · exact ⟨first2,norm2_first,by simp [first2,hab.1,hab.2]; grind⟩
  have na := sq_nonneg a; have nb := sq_nonneg b
  have hp : 0 < a*a+b*b := by
    by_cases hn : 0 < a*a+b*b
    · exact hn
    · have ha : a*a=0 := by grind
      have hb : b*b=0 := by grind
      have za : a=0 := by grind
      have zb : b=0 := by grind
      exact False.elim (hab ⟨za,zb⟩)
  obtain ⟨k,hk⟩ := root _ hp
  have hkn : k ≠ 0 := by grind
  have hki : k * k⁻¹ = 1 := by grind
  refine ⟨(-b*k⁻¹,a*k⁻¹),?_,?_⟩
  · simp [norm2,dot2]; grind
  · simp; grind

structure Lin2 (R : Type) where
  a : V5 R
  b : V5 R

def lin (L : Lin2 R) (x : V2 R) : V5 R := add (scale x.1 L.a) (scale x.2 L.b)

def bil (W : Lin2 R × Lin2 R) (x y : V2 R) : V5 R := add (scale x.1 (lin W.1 y)) (scale x.2 (lin W.2 y))

theorem lin_first (L : Lin2 R) : lin L first2=L.a := by simp [lin,first2,scale_one,scale_zero,add_zero_r]
theorem lin_second (L : Lin2 R) : lin L second2=L.b := by simp [lin,second2,scale_one,scale_zero,add_zero_l]
theorem lin_zero (L : Lin2 R) : lin L zero2=zero := by simp [lin,zero2,scale_zero,add_zero_l]
theorem lin_add (L : Lin2 R) (x y : V2 R) : lin L (add2 x y)=add (lin L x) (lin L y) := by
  rcases L with ⟨⟨a,b,c,d,e⟩,⟨f,g,h,i,j⟩⟩
  simp [lin,add2,add,scale]; congr <;> grind
theorem bil_first (W : Lin2 R × Lin2 R) (y : V2 R) : bil W first2 y=lin W.1 y := by simp [bil,first2,scale_one,scale_zero,add_zero_r]
theorem bil_second (W : Lin2 R × Lin2 R) (y : V2 R) : bil W second2 y=lin W.2 y := by simp [bil,second2,scale_one,scale_zero,add_zero_l]
theorem bil_zero_l (W : Lin2 R × Lin2 R) (y : V2 R) : bil W zero2 y=zero := by simp [bil,zero2,scale_zero,add_zero_l]
theorem bil_zero_r (W : Lin2 R × Lin2 R) (x : V2 R) : bil W x zero2=zero := by simp [bil,lin_zero,scale_zero_vec,add_zero_l]
theorem bil_add_l (W : Lin2 R × Lin2 R) (x z y : V2 R) : bil W (add2 x z) y=add (bil W x y) (bil W z y) := by
  simp [bil,add2,add,scale]; congr <;> grind
theorem bil_add_r (W : Lin2 R × Lin2 R) (x y z : V2 R) : bil W x (add2 y z)=add (bil W x y) (bil W x z) := by
  simp [bil,lin_add,add,scale]; congr <;> grind

-- Literal sum of five arbitrary bilinear squares, encoded by nine
-- coefficient vectors, one coefficient per square in each vector.
def eval (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R)
  (u v : R) (x y : V2 R) : V5 R :=
  add (add (add (scale (u*v) H) (scale u (lin E y))) (scale v (lin F x))) (bil W x y)

def target (u v : R) (x y : V2 R) : R :=
  u*u*norm2 y+v*v*norm2 x+norm2 x*norm2 y

-- Basic coefficient identities, derived by point evaluation instead of
-- assuming a geometric coordinate reduction.
structure Coeff (E F : Lin2 R) (W : Lin2 R × Lin2 R) : Prop where
  eIso : ∀ y, norm (lin E y)=norm2 y
  fIso : ∀ x, norm (lin F x)=norm2 x
  wIso : ∀ x y, norm (bil W x y)=norm2 x*norm2 y
  ef : ∀ x y, dot (lin E y) (lin F x)=0
  ew : ∀ x y, dot (lin E y) (bil W x y)=0
  fw : ∀ x y, dot (lin F x) (bil W x y)=0

theorem coefficient_extract (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R)
  (h : ∀ u v x y, norm (eval H E F W u v x y)=target u v x y) : Coeff E F W := by
  have hh : norm H=0 := by
    have q := h 1 1 zero2 zero2
    simp [eval,lin_zero,bil_zero_l,scale_zero_vec,add_zero_r, target,norm2_zero] at q
    have q1 : (1:R)*1=1 := by grind
    rw [q1,scale_one] at q
    grind
  have hz := norm_zero H hh
  subst H
  have reduce (u v : R) (x y : V2 R) : eval zero E F W u v x y = add (add (scale u (lin E y)) (scale v (lin F x))) (bil W x y) := by
    simp [eval,scale_zero_vec,add_zero_l]
  have he (y : V2 R) : norm (lin E y)=norm2 y := by
    have q := h 1 0 zero2 y
    rw [reduce] at q
    simp [scale_one,scale_zero,add_zero_r,bil_zero_l,target,norm2_zero] at q
    grind
  have hf (x : V2 R) : norm (lin F x)=norm2 x := by
    have q := h 0 1 x zero2
    rw [reduce] at q
    simp [scale_one,scale_zero,add_zero_l,add_zero_r,bil_zero_r,target,norm2_zero] at q
    grind
  have hw (x y : V2 R) : norm (bil W x y)=norm2 x*norm2 y := by
    have q := h 0 0 x y
    rw [reduce] at q
    simp [scale_zero,add_zero_l,target] at q
    grind
  have hew (x y : V2 R) : dot (lin E y) (bil W x y)=0 := by
    have q := h 1 0 x y
    rw [reduce] at q
    simp [scale_one,scale_zero,add_zero_r,norm_add,he,hw,target] at q
    grind
  have hfw (x y : V2 R) : dot (lin F x) (bil W x y)=0 := by
    have q := h 0 1 x y
    rw [reduce] at q
    simp [scale_one,scale_zero,add_zero_l,norm_add,hf,hw,target] at q
    grind
  have hef (x y : V2 R) : dot (lin E y) (lin F x)=0 := by
    have q := h 1 1 x y
    rw [reduce] at q
    simp [scale_one,norm_add,dot_add,he,hf,hw,hew,hfw,target] at q
    grind
  exact ⟨he,hf,hw,hef,hew,hfw⟩


theorem lin_dot_of_iso (L : Lin2 R) (h : ∀ x, norm (lin L x)=norm2 x) (x y : V2 R) :
  dot (lin L x) (lin L y)=dot2 x y := by
  have q := h (add2 x y)
  rw [lin_add,norm_add,h,h,norm2_add] at q
  grind

theorem bil_dot_l (W : Lin2 R × Lin2 R) (h : ∀ x y, norm (bil W x y)=norm2 x*norm2 y) (x z y : V2 R) :
  dot (bil W x y) (bil W z y)=dot2 x z*norm2 y := by
  have q := h (add2 x z) y
  rw [bil_add_l,norm_add,h,h,norm2_add] at q
  grind

theorem bil_dot_r (W : Lin2 R × Lin2 R) (h : ∀ x y, norm (bil W x y)=norm2 x*norm2 y) (x y z : V2 R) :
  dot (bil W x y) (bil W x z)=norm2 x*dot2 y z := by
  have q := h x (add2 y z)
  rw [bil_add_r,norm_add,h,h,norm2_add] at q
  grind

theorem e_skew (E F : Lin2 R) (W : Lin2 R × Lin2 R) (h : Coeff E F W) (x y z : V2 R) :
  dot (lin E y) (bil W x z)+dot (lin E z) (bil W x y)=0 := by
  have q := h.ew x (add2 y z)
  rw [lin_add,bil_add_r,dot_add,dot_add_r,dot_add_r,h.ew,h.ew] at q
  grind

theorem f_skew (E F : Lin2 R) (W : Lin2 R × Lin2 R) (h : Coeff E F W) (x z y : V2 R) :
  dot (lin F x) (bil W z y)+dot (lin F z) (bil W x y)=0 := by
  have q := h.fw (add2 x z) y
  rw [lin_add,bil_add_l,dot_add,dot_add_r,dot_add_r,h.fw,h.fw] at q
  grind

theorem bil_expand_r (W : Lin2 R × Lin2 R) (x y : V2 R) :
  bil W x y=add (scale y.1 (bil W x first2)) (scale y.2 (bil W x second2)) := by
  simp [bil,lin,first2,second2,scale,add]; congr <;> grind

theorem bil_expand_l (W : Lin2 R × Lin2 R) (x y : V2 R) :
  bil W x y=add (scale x.1 (bil W first2 y)) (scale x.2 (bil W second2 y)) := by
  rw [bil_first,bil_second]; rfl

theorem lin_expand (L : Lin2 R) (x : V2 R) :
  lin L x=add (scale x.1 (lin L first2)) (scale x.2 (lin L second2)) := by
  rw [lin_first,lin_second]; rfl

theorem dot_expanded (L : Lin2 R) (y : V2 R) (a b : V5 R) (s t : R) :
  dot (lin L y) (add (scale s a) (scale t b)) =
  y.1*s*dot (lin L first2) a+y.1*t*dot (lin L first2) b+
  y.2*s*dot (lin L second2) a+y.2*t*dot (lin L second2) b := by
  rw [lin_expand L y]
  simp only [dot_add,dot_scale,dot_add_r,dot_scale_r]
  grind

theorem e_kernel (E F : Lin2 R) (W : Lin2 R × Lin2 R) (h : Coeff E F W)
  (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) :
  ∃ x : V2 R, norm2 x=1 ∧ ∀ y z : V2 R, dot (lin E y) (bil W x z)=0 := by
  let a := dot (lin E first2) (bil W first2 second2)
  let b := dot (lin E first2) (bil W second2 second2)
  obtain ⟨x,hx,hk⟩ := unit_kernel root a b
  refine ⟨x,hx,?_⟩
  have h12 : dot (lin E first2) (bil W x second2)=0 := by
    rw [bil_expand_l W x second2,dot_add_r,dot_scale_r,dot_scale_r]
    dsimp [a,b] at hk
    grind
  have h21 : dot (lin E second2) (bil W x first2)=0 := by
    have q := e_skew E F W h x first2 second2
    rw [h12] at q; grind
  have h11 := h.ew x first2
  have h22 := h.ew x second2
  intro y z
  rw [bil_expand_r W x z,dot_expanded,h11,h12,h21,h22]
  grind

theorem f_kernel (E F : Lin2 R) (W : Lin2 R × Lin2 R) (h : Coeff E F W)
  (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) :
  ∃ y : V2 R, norm2 y=1 ∧ ∀ x z : V2 R, dot (lin F x) (bil W z y)=0 := by
  let a := dot (lin F first2) (bil W second2 first2)
  let b := dot (lin F first2) (bil W second2 second2)
  obtain ⟨y,hy,hk⟩ := unit_kernel root a b
  refine ⟨y,hy,?_⟩
  have h12 : dot (lin F first2) (bil W second2 y)=0 := by
    rw [bil_expand_r W second2 y,dot_add_r,dot_scale_r,dot_scale_r]
    dsimp [a,b] at hk
    grind
  have h21 : dot (lin F second2) (bil W first2 y)=0 := by
    have q := f_skew E F W h first2 second2 y
    rw [h12] at q; grind
  have h11 := h.fw first2 y
  have h22 := h.fw second2 y
  intro x z
  rw [bil_expand_l W z y,dot_expanded,h11,h12,h21,h22]
  grind

theorem no_coeff (E F : Lin2 R) (W : Lin2 R × Lin2 R) (h : Coeff E F W)
  (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) : False := by
  obtain ⟨x2,nx2,kx⟩ := e_kernel E F W h root
  obtain ⟨y2,ny2,ky⟩ := f_kernel E F W h root
  let x1 := turn2 x2
  let y1 := turn2 y2
  have nx1 : norm2 x1=1 := by rw [norm2_turn,nx2]
  have ny1 : norm2 y1=1 := by rw [norm2_turn,ny2]
  have dx : dot2 x1 x2=0 := dot2_turn_self x2
  have dy : dot2 y1 y2=0 := dot2_turn_self y2
  let e1 := lin E y1
  let e2 := lin E y2
  let f1 := lin F x1
  let f2 := lin F x2
  let w22 := bil W x2 y2
  let w12 := bil W x1 y2
  let w21 := bil W x2 y1
  let w11 := bil W x1 y1
  have h1 : dot e1 e1=1 := by exact (h.eIso y1).trans ny1
  have h2 : dot e2 e2=1 := by exact (h.eIso y2).trans ny2
  have h3 : dot f1 f1=1 := by exact (h.fIso x1).trans nx1
  have h4 : dot f2 f2=1 := by exact (h.fIso x2).trans nx2
  have h5 : dot w22 w22=1 := by
    change norm (bil W x2 y2)=1
    rw [h.wIso,nx2,ny2]; grind
  have on : ON5 e1 e2 f1 f2 w22 := ⟨h1,h2,h3,h4,h5,
    (lin_dot_of_iso E h.eIso y1 y2).trans dy,
    h.ef x1 y1,h.ef x2 y1,kx y1 y2,
    h.ef x1 y2,h.ef x2 y2,kx y2 y2,
    (lin_dot_of_iso F h.fIso x1 x2).trans dx,
    ky x1 x2,ky x2 x2⟩
  have n12 : norm w12=1 := by
    change norm (bil W x1 y2)=1
    rw [h.wIso,nx1,ny2]; grind
  have n21 : norm w21=1 := by
    change norm (bil W x2 y1)=1
    rw [h.wIso,nx2,ny1]; grind
  have n11 : norm w11=1 := by
    change norm (bil W x1 y1)=1
    rw [h.wIso,nx1,ny1]; grind
  have q12e2 : dot w12 e2=0 := by rw [dot_sym]; exact h.ew x1 y2
  have q12f1 : dot w12 f1=0 := by rw [dot_sym]; exact h.fw x1 y2
  have q12f2 : dot w12 f2=0 := by rw [dot_sym]; exact ky x2 x1
  have q12w : dot w12 w22=0 := by
    change dot (bil W x1 y2) (bil W x2 y2)=0
    rw [bil_dot_l W h.wIso,dx]; grind
  have q21e1 : dot w21 e1=0 := by rw [dot_sym]; exact h.ew x2 y1
  have q21e2 : dot w21 e2=0 := by rw [dot_sym]; exact kx y2 y1
  have q21f2 : dot w21 f2=0 := by rw [dot_sym]; exact h.fw x2 y1
  have q21w : dot w21 w22=0 := by
    change dot (bil W x2 y1) (bil W x2 y2)=0
    rw [bil_dot_r W h.wIso,dy]; grind
  have pa := parseval e1 e2 f1 f2 w22 w12 on
  rw [n12,q12e2,q12f1,q12f2,q12w] at pa
  have a : dot w12 e1*dot w12 e1=1 := by grind
  have pb := parseval e1 e2 f1 f2 w22 w21 on
  rw [n21,q21e1,q21e2,q21f2,q21w] at pb
  have b : dot w21 f1*dot w21 f1=1 := by grind
  have se : dot w12 e1+dot w11 e2=0 := by
    rw [dot_sym w12 e1,dot_sym w11 e2]
    exact e_skew E F W h x1 y1 y2
  have sf : dot w21 f1+dot w11 f2=0 := by
    rw [dot_sym w21 f1,dot_sym w11 f2]
    exact f_skew E F W h x1 x2 y1
  have a' : dot w11 e2*dot w11 e2=1 := by grind
  have b' : dot w11 f2*dot w11 f2=1 := by grind
  have pc := parseval e1 e2 f1 f2 w22 w11 on
  rw [n11,a',b'] at pc
  have ge := sq_nonneg (dot w11 e1)
  have gf := sq_nonneg (dot w11 f1)
  have gw := sq_nonneg (dot w11 w22)
  grind

-- End-to-end normalized statement: arbitrary five bilinear coefficient
-- vectors cannot have the stated squared norm on every real input.
theorem no_five_normalized (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) :
  ¬ ∃ (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R),
    ∀ u v x y, norm (eval H E F W u v x y)=target u v x y := by
  intro h
  obtain ⟨H,E,F,W,hh⟩ := h
  exact no_coeff E F W (coefficient_extract H E F W hh) root


-- The literal original-variable witness P_* from the frozen manuscript.
def V3 (R : Type) := R × V2 R
def norm3 (X : V3 R) : R := X.1*X.1+norm2 X.2
def sum3 (X : V3 R) : R := X.1+X.2.1+X.2.2
def witness (X Y : V3 R) : R := (9*norm3 X*norm3 Y-sum3 X*sum3 X*sum3 Y*sum3 Y)/8

def swap01 (X : V3 R) : V3 R := (X.2.1,(X.1,X.2.2))
def swap12 (X : V3 R) : V3 R := (X.1,(X.2.2,X.2.1))

theorem witness_symmetric (X Y : V3 R) :
  witness (swap01 X) Y=witness X Y ∧ witness (swap12 X) Y=witness X Y ∧
  witness X (swap01 Y)=witness X Y ∧ witness X (swap12 Y)=witness X Y := by
  simp [witness,swap01,swap12,sum3,norm3,norm2,dot2]; grind

theorem norm3_nonneg (X : V3 R) : 0 ≤ norm3 X := by
  have h1 := sq_nonneg X.1; have h2 := sq_nonneg X.2.1; have h3 := sq_nonneg X.2.2
  simp [norm3,norm2,dot2]; grind

theorem defect_nonneg (X : V3 R) : 0 ≤ 3*norm3 X-sum3 X*sum3 X := by
  have q : 3*norm3 X-sum3 X*sum3 X = (X.1-X.2.1)*(X.1-X.2.1)+(X.1-X.2.2)*(X.1-X.2.2)+(X.2.1-X.2.2)*(X.2.1-X.2.2) := by
    simp [norm3,norm2,dot2,sum3]; grind
  rw [q]
  have h1 := sq_nonneg (X.1-X.2.1); have h2 := sq_nonneg (X.1-X.2.2); have h3 := sq_nonneg (X.2.1-X.2.2)
  grind

theorem witness_psd (X Y : V3 R) : 0 ≤ witness X Y := by
  have q : 9*norm3 X*norm3 Y-sum3 X*sum3 X*sum3 Y*sum3 Y =
      (3*norm3 X-sum3 X*sum3 X)*(3*norm3 Y)+(sum3 X*sum3 X)*(3*norm3 Y-sum3 Y*sum3 Y) := by grind
  have h1 := defect_nonneg X; have h2 := defect_nonneg Y
  have h3 := norm3_nonneg Y
  have h4 : 0 ≤ 3*norm3 Y := by grind
  have h5 := OrderedRing.mul_nonneg h1 h4
  have h6 := OrderedRing.mul_nonneg (sq_nonneg (sum3 X)) h2
  have h7 : 0 ≤ (9*norm3 X*norm3 Y-sum3 X*sum3 X*sum3 Y*sum3 Y) := by rw [q]; grind
  have h8 : 0 ≤ ((8:R)⁻¹) := by grind
  have hp := OrderedRing.mul_nonneg h7 h8
  unfold witness
  grind

-- Orthogonal basis with all-ones first column and rationally specified
-- squares of the three normalization constants.
def forward (a b c : R) (X : V3 R) : V3 R :=
  (a*X.1+b*X.2.1+c*X.2.2,(a*X.1-b*X.2.1+c*X.2.2,a*X.1-2*c*X.2.2))
def backward (a b c : R) (X : V3 R) : V3 R :=
  (a*(X.1+X.2.1+X.2.2),(b*(X.1-X.2.1),c*(X.1+X.2.1-2*X.2.2)))

theorem forward_norm (a b c : R) (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) (X : V3 R) : norm3 (forward a b c X)=norm3 X := by
  simp [norm3,norm2,dot2,forward]; grind

theorem forward_sum (a b c : R) (X : V3 R) : sum3 (forward a b c X)=3*a*X.1 := by
  simp [forward,sum3]; grind

theorem backward_forward (a b c : R) (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) (X : V3 R) : backward a b c (forward a b c X)=X := by
  rcases X with ⟨u,x,z⟩
  simp [backward,forward]; congr <;> grind

theorem backward_norm (a b c : R) (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) (X : V3 R) : norm3 (backward a b c X)=norm3 X := by
  simp [norm3,norm2,dot2,backward]; grind

theorem forward_witness (a b c : R) (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) (X Y : V3 R) :
  8*witness (forward a b c X) (forward a b c Y)=9*target X.1 Y.1 X.2 Y.2 := by
  unfold witness
  rw [forward_norm a b c ha hb hc,forward_norm a b c ha hb hc,forward_sum,forward_sum]
  simp [norm3,target]; grind

-- A vector-valued arbitrary 3-by-3 bilinear map is exactly eval3 with its
-- nine vector coefficients. This supplies a formal closure under the
-- invertible input changes and scalar output changes used in the proof.
def eval3 (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R) (X Y : V3 R) : V5 R := eval H E F W X.1 Y.1 X.2 Y.2
def add3 (X Y : V3 R) : V3 R := (X.1+Y.1,add2 X.2 Y.2)
def scale3 (s : R) (X : V3 R) : V3 R := (s*X.1,(s*X.2.1,s*X.2.2))
def first3 : V3 R := (1,(0,0))
def second3 : V3 R := (0,(1,0))
def third3 : V3 R := (0,(0,1))

theorem eval3_add_l (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R) (X Z Y : V3 R) :
  eval3 H E F W (add3 X Z) Y=add (eval3 H E F W X Y) (eval3 H E F W Z Y) := by
  simp [eval3,eval,lin,bil,add3,add2,add,scale]; congr <;> grind

theorem eval3_add_r (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R) (X Y Z : V3 R) :
  eval3 H E F W X (add3 Y Z)=add (eval3 H E F W X Y) (eval3 H E F W X Z) := by
  simp [eval3,eval,lin,bil,add3,add2,add,scale]; congr <;> grind

theorem eval3_scale_l (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R) (s : R) (X Y : V3 R) :
  eval3 H E F W (scale3 s X) Y=scale s (eval3 H E F W X Y) := by
  simp [eval3,eval,lin,bil,scale3,add,scale]; congr <;> grind

theorem eval3_scale_r (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R) (s : R) (X Y : V3 R) :
  eval3 H E F W X (scale3 s Y)=scale s (eval3 H E F W X Y) := by
  simp [eval3,eval,lin,bil,scale3,add,scale]; congr <;> grind

theorem forward_add (a b c : R) (X Z : V3 R) : forward a b c (add3 X Z)=add3 (forward a b c X) (forward a b c Z) := by
  apply Prod.ext
  · simp [forward,add3,add2]; grind
  · apply Prod.ext <;> simp [forward,add3,add2] <;> grind

theorem forward_scale (a b c s : R) (X : V3 R) : forward a b c (scale3 s X)=scale3 s (forward a b c X) := by
  simp [forward,scale3]; congr <;> grind

theorem v3_expand (X : V3 R) : add3 (add3 (scale3 X.1 first3) (scale3 X.2.1 second3)) (scale3 X.2.2 third3)=X := by
  rcases X with ⟨u,x,z⟩
  simp [add3,add2,scale3,first3,second3,third3]; congr <;> grind

theorem scale_add (s : R) (u v : V5 R) : scale s (add u v)=add (scale s u) (scale s v) := by
  simp [scale,add]; congr <;> grind

theorem scale_comm (s t : R) (u : V5 R) : scale s (scale t u)=scale t (scale s u) := by
  simp [scale]; congr <;> grind

theorem eval3_reconstruct (T : V3 R → V3 R → V5 R)
  (al : ∀ X Z Y, T (add3 X Z) Y=add (T X Y) (T Z Y))
  (ar : ∀ X Y Z, T X (add3 Y Z)=add (T X Y) (T X Z))
  (sl : ∀ s X Y, T (scale3 s X) Y=scale s (T X Y))
  (sr : ∀ s X Y, T X (scale3 s Y)=scale s (T X Y)) (X Y : V3 R) :
  T X Y=eval3 (T first3 first3) ⟨T first3 second3,T first3 third3⟩ ⟨T second3 first3,T third3 first3⟩
    (⟨T second3 second3,T second3 third3⟩,⟨T third3 second3,T third3 third3⟩) X Y := by
  have left (Z : V3 R) : T X Z=add (add (scale X.1 (T first3 Z)) (scale X.2.1 (T second3 Z))) (scale X.2.2 (T third3 Z)) := by
    have q := congrArg (fun x => T x Z) (v3_expand X)
    simp only [al,sl] at q
    exact q.symm
  have right (Z : V3 R) : T Z Y=add (add (scale Y.1 (T Z first3)) (scale Y.2.1 (T Z second3))) (scale Y.2.2 (T Z third3)) := by
    have q := congrArg (fun y => T Z y) (v3_expand Y)
    simp only [ar,sr] at q
    exact q.symm
  rw [left Y,right first3,right second3,right third3]
  simp [eval3,eval,bil,lin,scale,add]; congr <;> grind

theorem root_constants (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) :
  ∃ a b c s : R, 3*a*a=1 ∧ 2*b*b=1 ∧ 6*c*c=1 ∧ 9*s*s=8 := by
  have h3 : 0 < (1:R)/3 := by grind
  have h2 : 0 < (1:R)/2 := by grind
  have h6 : 0 < (1:R)/6 := by grind
  have h8 : 0 < (8:R)/9 := by grind
  obtain ⟨a,ha⟩ := root _ h3
  obtain ⟨b,hb⟩ := root _ h2
  obtain ⟨c,hc⟩ := root _ h6
  obtain ⟨s,hs⟩ := root _ h8
  exact ⟨a,b,c,s,by grind,by grind,by grind,by grind⟩

-- Exact original-variable lower bound. No assumed orthonormal basis or
-- coefficient identity appears in the hypotheses; the sole extra field
-- property is existence of square roots of positive elements (true in R).
theorem no_five_literal (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) :
  ¬ ∃ (H : V5 R) (E F : Lin2 R) (W : Lin2 R × Lin2 R),
    ∀ X Y : V3 R, norm (eval3 H E F W X Y)=witness X Y := by
  intro h
  obtain ⟨H,E,F,W,hw⟩ := h
  obtain ⟨a,b,c,s,ha,hb,hc,hs⟩ := root_constants root
  let T (X Y : V3 R) := scale s (eval3 H E F W (forward a b c X) (forward a b c Y))
  have al (X Z Y : V3 R) : T (add3 X Z) Y=add (T X Y) (T Z Y) := by
    simp [T,forward_add,eval3_add_l,scale_add]
  have ar (X Y Z : V3 R) : T X (add3 Y Z)=add (T X Y) (T X Z) := by
    simp [T,forward_add,eval3_add_r,scale_add]
  have sl (t : R) (X Y : V3 R) : T (scale3 t X) Y=scale t (T X Y) := by
    simp only [T,forward_scale,eval3_scale_l]; exact scale_comm s t _
  have sr (t : R) (X Y : V3 R) : T X (scale3 t Y)=scale t (T X Y) := by
    simp only [T,forward_scale,eval3_scale_r]; exact scale_comm s t _
  apply no_five_normalized root
  refine ⟨T first3 first3,⟨T first3 second3,T first3 third3⟩,⟨T second3 first3,T third3 first3⟩,
    (⟨T second3 second3,T second3 third3⟩,⟨T third3 second3,T third3 third3⟩),?_⟩
  intro u v x y
  have eq := eval3_reconstruct T al ar sl sr (u,x) (v,y)
  change norm (eval3 (T first3 first3) ⟨T first3 second3,T first3 third3⟩ ⟨T second3 first3,T third3 first3⟩
    (⟨T second3 second3,T second3 third3⟩,⟨T third3 second3,T third3 third3⟩) (u,x) (v,y))=target u v x y
  rw [← eq]
  simp only [T,norm_scale,hw]
  have q := forward_witness a b c ha hb hc (u,x) (v,y)
  simp at q
  grind

-- Literal six-square upper bound (the six real bilinear expressions in
-- backward line/complement coordinates, multiplied by one scalar).
def six (a b c k : R) (X Y : V3 R) : R :=
  let U := backward a b c X
  let V := backward a b c Y
  let l1 := k*U.1*V.2.1
  let l2 := k*U.1*V.2.2
  let l3 := k*V.1*U.2.1
  let l4 := k*V.1*U.2.2
  let l5 := k*(U.2.1*V.2.1+U.2.2*V.2.2)
  let l6 := k*(U.2.2*V.2.1-U.2.1*V.2.2)
  l1*l1+l2*l2+l3*l3+l4*l4+l5*l5+l6*l6

theorem six_identity (a b c k : R) (ha : 3*a*a=1) (hb : 2*b*b=1) (hc : 6*c*c=1) (hk : 8*k*k=9) (X Y : V3 R) : six a b c k X Y=witness X Y := by
  have id (U V : V3 R) :
      (k*U.1*V.2.1)*(k*U.1*V.2.1)+(k*U.1*V.2.2)*(k*U.1*V.2.2)+
      (k*V.1*U.2.1)*(k*V.1*U.2.1)+(k*V.1*U.2.2)*(k*V.1*U.2.2)+
      (k*(U.2.1*V.2.1+U.2.2*V.2.2))*(k*(U.2.1*V.2.1+U.2.2*V.2.2))+
      (k*(U.2.2*V.2.1-U.2.1*V.2.2))*(k*(U.2.2*V.2.1-U.2.1*V.2.2))=
      k*k*(norm3 U*norm3 V-U.1*U.1*V.1*V.1) := by
    simp [norm3,norm2,dot2]; grind
  unfold six
  dsimp only
  rw [id,backward_norm a b c ha hb hc,backward_norm a b c ha hb hc]
  simp [backward,witness,sum3]; grind

theorem six_exists (root : ∀ t : R, 0<t → ∃ k : R, k*k=t) :
  ∃ a b c k : R, ∀ X Y : V3 R, six a b c k X Y=witness X Y := by
  obtain ⟨a,b,c,s,ha,hb,hc,hs⟩ := root_constants root
  obtain ⟨k,hk⟩ := root (9/8) (by grind)
  exact ⟨a,b,c,k,fun X Y => six_identity a b c k ha hb hc (by grind) X Y⟩

#print axioms parseval
#print axioms unit_kernel
#print axioms coefficient_extract
#print axioms no_coeff
#print axioms no_five_normalized
#print axioms witness_symmetric
#print axioms witness_psd
#print axioms no_five_literal
#print axioms six_exists
end SymmetricLiteral71
