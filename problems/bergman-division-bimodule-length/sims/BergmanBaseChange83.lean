import Std

/-! Concrete rational quaternion algebra and its splitting over Q(i).
All operations are explicit on rational coordinates; the source question
also allows extending further to an algebraic closure. -/
namespace BergmanBaseChange83

theorem sq_nonneg (a : Rat) : 0 ≤ a*a := by
  rcases (Rat.le_total : 0 ≤ a ∨ a ≤ 0) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -a := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem sumsq_zero (a b c d : Rat) (h : a*a+b*b+c*c+d*d=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have ha := sq_nonneg a
  have hb := sq_nonneg b
  have hc := sq_nonneg c
  have hd := sq_nonneg d
  have ha0 : a*a=0 := by grind
  have hb0 : b*b=0 := by grind
  have hc0 : c*c=0 := by grind
  have hd0 : d*d=0 := by grind
  exact ⟨(Rat.mul_eq_zero.mp ha0).elim id id, (Rat.mul_eq_zero.mp hb0).elim id id, (Rat.mul_eq_zero.mp hc0).elim id id, (Rat.mul_eq_zero.mp hd0).elim id id⟩

structure QH where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  deriving DecidableEq

theorem QH.ext83 {x y : QH} (ha : x.a=y.a) (hb : x.b=y.b) (hc : x.c=y.c) (hd : x.d=y.d) : x=y := by
  cases x; cases y; simp_all

def qzero : QH := ⟨0,0,0,0⟩
def qone : QH := ⟨1,0,0,0⟩
def qadd (x y : QH) : QH := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d⟩
def qneg (x : QH) : QH := ⟨-x.a,-x.b,-x.c,-x.d⟩
def qscale (s : Rat) (x : QH) : QH := ⟨s*x.a,s*x.b,s*x.c,s*x.d⟩
def qmul (x y : QH) : QH :=
  ⟨x.a*y.a-x.b*y.b-x.c*y.c-x.d*y.d,
   x.a*y.b+x.b*y.a+x.c*y.d-x.d*y.c,
   x.a*y.c-x.b*y.d+x.c*y.a+x.d*y.b,
   x.a*y.d+x.b*y.c-x.c*y.b+x.d*y.a⟩
def qconj (x : QH) : QH := ⟨x.a,-x.b,-x.c,-x.d⟩
def qnorm (x : QH) : Rat := x.a*x.a+x.b*x.b+x.c*x.c+x.d*x.d
def qinv (x : QH) : QH := qscale (qnorm x)⁻¹ (qconj x)

theorem qadd_assoc (x y z : QH) : qadd (qadd x y) z = qadd x (qadd y z) := by
  apply QH.ext83 <;> simp [qadd] <;> grind
theorem qadd_comm (x y : QH) : qadd x y = qadd y x := by
  apply QH.ext83 <;> simp [qadd] <;> grind
theorem qadd_zero (x : QH) : qadd x qzero = x := by
  apply QH.ext83 <;> simp [qadd,qzero] <;> grind
theorem qadd_neg (x : QH) : qadd x (qneg x) = qzero := by
  apply QH.ext83 <;> simp [qadd,qneg,qzero] <;> grind
theorem qmul_assoc (x y z : QH) : qmul (qmul x y) z = qmul x (qmul y z) := by
  apply QH.ext83 <;> simp [qmul] <;> grind
theorem qmul_left_distrib (x y z : QH) : qmul x (qadd y z) = qadd (qmul x y) (qmul x z) := by
  apply QH.ext83 <;> simp [qmul,qadd] <;> grind
theorem qmul_right_distrib (x y z : QH) : qmul (qadd x y) z = qadd (qmul x z) (qmul y z) := by
  apply QH.ext83 <;> simp [qmul,qadd] <;> grind
theorem qmul_one (x : QH) : qmul x qone = x := by
  apply QH.ext83 <;> simp [qmul,qone] <;> grind
theorem qone_mul (x : QH) : qmul qone x = x := by
  apply QH.ext83 <;> simp [qmul,qone] <;> grind
theorem qscale_right (s : Rat) (x y : QH) : qmul x (qscale s y) = qscale s (qmul x y) := by
  apply QH.ext83 <;> simp [qmul,qscale] <;> grind
theorem qscale_left (s : Rat) (x y : QH) : qmul (qscale s x) y = qscale s (qmul x y) := by
  apply QH.ext83 <;> simp [qmul,qscale] <;> grind
theorem qconj_mul (x : QH) : qmul (qconj x) x = qscale (qnorm x) qone := by
  apply QH.ext83 <;> simp [qconj,qmul,qnorm,qscale,qone] <;> grind
theorem qmul_conj (x : QH) : qmul x (qconj x) = qscale (qnorm x) qone := by
  apply QH.ext83 <;> simp [qconj,qmul,qnorm,qscale,qone] <;> grind

theorem qnorm_ne_zero (x : QH) (hx : x ≠ qzero) : qnorm x ≠ 0 := by
  intro h
  have ⟨ha,hb,hc,hd⟩ := sumsq_zero x.a x.b x.c x.d h
  exact hx (QH.ext83 ha hb hc hd)

theorem qinv_left (x : QH) (hx : x ≠ qzero) : qmul (qinv x) x = qone := by
  unfold qinv
  rw [qscale_left,qconj_mul]
  have h := Rat.inv_mul_cancel (qnorm x) (qnorm_ne_zero x hx)
  apply QH.ext83 <;> simp [qscale,qone] <;> grind

theorem qinv_right (x : QH) (hx : x ≠ qzero) : qmul x (qinv x) = qone := by
  unfold qinv
  rw [qscale_right,qmul_conj]
  have h := Rat.inv_mul_cancel (qnorm x) (qnorm_ne_zero x hx)
  apply QH.ext83 <;> simp [qscale,qone] <;> grind

-- This is the exact witness needed to show the regular left module simple.
theorem quaternion_nonzero_left_ideal (I : QH → Prop)
    (closed : ∀ a x, I x → I (qmul a x))
    (nonzero : ∃ x, x ≠ qzero ∧ I x) : ∀ y, I y := by
  obtain ⟨x,hx,hi⟩ := nonzero
  have h1 := closed (qinv x) x hi
  rw [qinv_left x hx] at h1
  intro y
  have h2 := closed y qone h1
  rwa [qmul_one] at h2

-- Gaussian rationals, a concrete splitting field of the quaternion algebra.
structure CQ where
  re : Rat
  im : Rat
  deriving DecidableEq

theorem CQ.ext83 {x y : CQ} (hr : x.re=y.re) (hi : x.im=y.im) : x=y := by
  cases x; cases y; simp_all

def czero : CQ := ⟨0,0⟩
def cone : CQ := ⟨1,0⟩
def ci : CQ := ⟨0,1⟩
def cadd (x y : CQ) : CQ := ⟨x.re+y.re,x.im+y.im⟩
def cneg (x : CQ) : CQ := ⟨-x.re,-x.im⟩
def csub (x y : CQ) : CQ := cadd x (cneg y)
def cmul (x y : CQ) : CQ := ⟨x.re*y.re-x.im*y.im,x.re*y.im+x.im*y.re⟩
def chalf (x : CQ) : CQ := ⟨x.re/2,x.im/2⟩
def cconj (x : CQ) : CQ := ⟨x.re,-x.im⟩
def cnorm (x : CQ) : Rat := x.re*x.re+x.im*x.im
def cinv (x : CQ) : CQ := ⟨x.re/cnorm x,-x.im/cnorm x⟩

theorem cnorm_ne_zero (x : CQ) (hx : x ≠ czero) : cnorm x ≠ 0 := by
  intro h
  have hz : x.re*x.re+x.im*x.im+(0:Rat)*0+0*0=0 := by unfold cnorm at h; grind
  have ⟨hr,hi,_,_⟩ := sumsq_zero x.re x.im 0 0 hz
  exact hx (CQ.ext83 hr hi)

theorem cinv_left (x : CQ) (hx : x ≠ czero) : cmul (cinv x) x = cone := by
  have h := Rat.inv_mul_cancel (cnorm x) (cnorm_ne_zero x hx)
  apply CQ.ext83 <;> simp [cmul,cinv,cone,Rat.div_def,cnorm] at * <;> grind

theorem ci_squared : cmul ci ci = cneg cone := by
  apply CQ.ext83 <;> simp [cmul,ci,cneg,cone] <;> grind

@[simp] theorem cadd_zero (x : CQ) : cadd x czero = x := by
  apply CQ.ext83 <;> simp [cadd,czero] <;> grind
@[simp] theorem czero_add (x : CQ) : cadd czero x = x := by
  apply CQ.ext83 <;> simp [cadd,czero] <;> grind
@[simp] theorem cmul_zero (x : CQ) : cmul x czero = czero := by
  apply CQ.ext83 <;> simp [cmul,czero] <;> grind
@[simp] theorem czero_mul (x : CQ) : cmul czero x = czero := by
  apply CQ.ext83 <;> simp [cmul,czero] <;> grind
@[simp] theorem cmul_one (x : CQ) : cmul x cone = x := by
  apply CQ.ext83 <;> simp [cmul,cone] <;> grind
@[simp] theorem cone_mul (x : CQ) : cmul cone x = x := by
  apply CQ.ext83 <;> simp [cmul,cone] <;> grind

theorem cadd_assoc (x y z : CQ) : cadd (cadd x y) z = cadd x (cadd y z) := by
  apply CQ.ext83 <;> simp [cadd] <;> grind
theorem cadd_comm (x y : CQ) : cadd x y = cadd y x := by
  apply CQ.ext83 <;> simp [cadd] <;> grind
theorem cadd_neg (x : CQ) : cadd x (cneg x) = czero := by
  apply CQ.ext83 <;> simp [cadd,cneg,czero] <;> grind
theorem cmul_assoc (x y z : CQ) : cmul (cmul x y) z = cmul x (cmul y z) := by
  apply CQ.ext83 <;> simp [cmul] <;> grind
theorem cmul_comm (x y : CQ) : cmul x y = cmul y x := by
  apply CQ.ext83 <;> simp [cmul] <;> grind
theorem cmul_distrib (x y z : CQ) : cmul x (cadd y z) = cadd (cmul x y) (cmul x z) := by
  apply CQ.ext83 <;> simp [cmul,cadd] <;> grind
theorem cinv_right (x : CQ) (hx : x ≠ czero) : cmul x (cinv x) = cone := by
  rw [cmul_comm]
  exact cinv_left x hx


-- Complexified quaternion coordinates and 2x2 matrices.
structure QHC where
  a : CQ
  b : CQ
  c : CQ
  d : CQ
  deriving DecidableEq
structure Mat where
  a : CQ
  b : CQ
  c : CQ
  d : CQ
  deriving DecidableEq

theorem QHC.ext83 {x y : QHC} (ha : x.a=y.a) (hb : x.b=y.b) (hc : x.c=y.c) (hd : x.d=y.d) : x=y := by
  cases x; cases y; simp_all

theorem Mat.ext83 {x y : Mat} (ha : x.a=y.a) (hb : x.b=y.b) (hc : x.c=y.c) (hd : x.d=y.d) : x=y := by
  cases x; cases y; simp_all

def qaadd (x y : QHC) : QHC := ⟨cadd x.a y.a,cadd x.b y.b,cadd x.c y.c,cadd x.d y.d⟩
def qascale (s : CQ) (x : QHC) : QHC := ⟨cmul s x.a,cmul s x.b,cmul s x.c,cmul s x.d⟩
def qamul (x y : QHC) : QHC :=
  ⟨csub (csub (csub (cmul x.a y.a) (cmul x.b y.b)) (cmul x.c y.c)) (cmul x.d y.d),
   csub (cadd (cadd (cmul x.a y.b) (cmul x.b y.a)) (cmul x.c y.d)) (cmul x.d y.c),
   cadd (cadd (csub (cmul x.a y.c) (cmul x.b y.d)) (cmul x.c y.a)) (cmul x.d y.b),
   cadd (csub (cadd (cmul x.a y.d) (cmul x.b y.c)) (cmul x.c y.b)) (cmul x.d y.a)⟩
def madd (x y : Mat) : Mat := ⟨cadd x.a y.a,cadd x.b y.b,cadd x.c y.c,cadd x.d y.d⟩
def mscale (s : CQ) (x : Mat) : Mat := ⟨cmul s x.a,cmul s x.b,cmul s x.c,cmul s x.d⟩
def mmul (x y : Mat) : Mat :=
  ⟨cadd (cmul x.a y.a) (cmul x.b y.c),cadd (cmul x.a y.b) (cmul x.b y.d),
   cadd (cmul x.c y.a) (cmul x.d y.c),cadd (cmul x.c y.b) (cmul x.d y.d)⟩

def split (x : QHC) : Mat :=
  ⟨cadd x.a (cmul ci x.b),cadd x.c (cmul ci x.d),
   cadd (cneg x.c) (cmul ci x.d),csub x.a (cmul ci x.b)⟩
def unsplit (x : Mat) : QHC :=
  ⟨chalf (cadd x.a x.d),chalf (cmul (cneg ci) (csub x.a x.d)),
   chalf (csub x.b x.c),chalf (cmul (cneg ci) (cadd x.b x.c))⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem split_mul (x y : QHC) : split (qamul x y) = mmul (split x) (split y) := by
  apply Mat.ext83 <;> apply CQ.ext83 <;> simp [split,qamul,mmul,cadd,csub,cneg,cmul,ci] <;> grind

theorem split_add (x y : QHC) : split (qaadd x y) = madd (split x) (split y) := by
  apply Mat.ext83 <;> apply CQ.ext83 <;> simp [split,qaadd,madd,cadd,csub,cneg,cmul,ci] <;> grind

theorem split_scale (s : CQ) (x : QHC) : split (qascale s x) = mscale s (split x) := by
  apply Mat.ext83 <;> apply CQ.ext83 <;> simp [split,qascale,mscale,cadd,csub,cneg,cmul,ci] <;> grind

theorem split_unsplit (x : Mat) : split (unsplit x) = x := by
  apply Mat.ext83 <;> apply CQ.ext83 <;> simp [split,unsplit,cadd,csub,cneg,cmul,ci,chalf,Rat.div_def] <;> grind

theorem unsplit_split (x : QHC) : unsplit (split x) = x := by
  apply QHC.ext83 <;> apply CQ.ext83 <;> simp [split,unsplit,cadd,csub,cneg,cmul,ci,chalf,Rat.div_def] <;> grind

def embed (x : QH) : QHC := ⟨⟨x.a,0⟩,⟨x.b,0⟩,⟨x.c,0⟩,⟨x.d,0⟩⟩

theorem embed_mul (x y : QH) : embed (qmul x y) = qamul (embed x) (embed y) := by
  apply QHC.ext83 <;> apply CQ.ext83 <;> simp [embed,qmul,qamul,cadd,csub,cneg,cmul] <;> grind

def mzero : Mat := ⟨czero,czero,czero,czero⟩
def e11 : Mat := ⟨cone,czero,czero,czero⟩
def e12 : Mat := ⟨czero,cone,czero,czero⟩
def e21 : Mat := ⟨czero,czero,cone,czero⟩
def e22 : Mat := ⟨czero,czero,czero,cone⟩
def col1 (x : Mat) : Prop := x.b=czero ∧ x.d=czero

theorem cone_ne_zero : cone ≠ czero := by
  intro h
  have hh := congrArg CQ.re h
  simp [cone,czero] at hh

theorem col1_nonzero : col1 e11 ∧ e11 ≠ mzero := by
  refine ⟨⟨rfl,rfl⟩,?_⟩
  intro h
  exact cone_ne_zero (congrArg Mat.a h)
theorem col1_proper : ¬ col1 e22 := by
  intro h
  exact cone_ne_zero h.2

theorem col1_closed_add (x y : Mat) (hx : col1 x) (hy : col1 y) : col1 (madd x y) := by
  obtain ⟨hb,hd⟩ := hx
  obtain ⟨hb',hd'⟩ := hy
  simp [col1,madd,hb,hd,hb',hd']

theorem col1_left_ideal (a x : Mat) (hx : col1 x) : col1 (mmul a x) := by
  obtain ⟨hb,hd⟩ := hx
  simp [col1,mmul,hb,hd]

-- Faithfulness of the proper column ideal and the proper quotient by it.
theorem col1_faithful (a : Mat) (h : ∀ x, col1 x → mmul a x = mzero) : a=mzero := by
  have h1 := h e11 ⟨rfl,rfl⟩
  have h2 := h e21 ⟨rfl,rfl⟩
  have ha : a.a=czero := by have hh := congrArg Mat.a h1; simpa [mmul,e11,mzero] using hh
  have hc : a.c=czero := by have hh := congrArg Mat.c h1; simpa [mmul,e11,mzero] using hh
  have hb : a.b=czero := by have hh := congrArg Mat.a h2; simpa [mmul,e21,mzero] using hh
  have hd : a.d=czero := by have hh := congrArg Mat.c h2; simpa [mmul,e21,mzero] using hh
  exact Mat.ext83 ha hb hc hd

theorem col1_quotient_faithful (a : Mat) (h : ∀ x, col1 (mmul a x)) : a=mzero := by
  have ⟨h1,h2⟩ := h e12
  have ⟨h3,h4⟩ := h e22
  have ha : a.a=czero := by simpa [mmul,e12] using h1
  have hc : a.c=czero := by simpa [mmul,e12] using h2
  have hb : a.b=czero := by simpa [mmul,e22] using h3
  have hd : a.d=czero := by simpa [mmul,e22] using h4
  exact Mat.ext83 ha hb hc hd

#print axioms qmul_assoc
#print axioms qmul_left_distrib
#print axioms qmul_right_distrib
#print axioms qinv_left
#print axioms qinv_right
#print axioms quaternion_nonzero_left_ideal
#print axioms cinv_left
#print axioms cinv_right
#print axioms cmul_assoc
#print axioms cmul_comm
#print axioms cmul_distrib
#print axioms ci_squared
#print axioms split_mul
#print axioms split_add
#print axioms split_scale
#print axioms split_unsplit
#print axioms unsplit_split
#print axioms embed_mul
#print axioms col1_nonzero
#print axioms col1_proper
#print axioms col1_left_ideal
#print axioms col1_faithful
#print axioms col1_quotient_faithful

end BergmanBaseChange83
