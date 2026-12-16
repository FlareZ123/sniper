import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace FullereneCusp113

structure R8 where
  a : Int
  b : Int
  c : Int
  d : Int
  e : Int
  f : Int
  g : Int
  h : Int
  deriving DecidableEq, Repr

def zero : R8 := ⟨0,0,0,0,0,0,0,0⟩
def sub (x y : R8) : R8 := ⟨x.a-y.a,x.b-y.b,x.c-y.c,x.d-y.d,x.e-y.e,x.f-y.f,x.g-y.g,x.h-y.h⟩
def add (x y : R8) : R8 := ⟨x.a+y.a,x.b+y.b,x.c+y.c,x.d+y.d,x.e+y.e,x.f+y.f,x.g+y.g,x.h+y.h⟩
def dot (x y : R8) : Int := x.a*y.a+x.b*y.b+x.c*y.c+x.d*y.d+x.e*y.e+x.f*y.f+x.g*y.g+x.h*y.h

def gram (x : R8) : R8 := ⟨2*x.a+x.b-x.c-x.d, x.a+2*x.b-x.d,
  -x.a+2*x.c+x.d-x.e-x.f, -x.a-x.b+x.c+2*x.d-x.f,
  -x.c+2*x.e+x.f-x.g-x.h, -x.c-x.d+x.e+2*x.f-x.h,
  -x.e+2*x.g+x.h, -x.e-x.f+x.g+2*x.h⟩

def invgram (x : R8) : R8 := ⟨
  2*x.a-x.b+2*x.c+x.e+x.f+x.h,
  -x.a+2*x.b-2*x.c+2*x.d-2*x.e+x.f-x.g,
  2*x.a-2*x.b+4*x.c-2*x.d+3*x.e+x.g+x.h,
  2*x.b-2*x.c+4*x.d-3*x.e+3*x.f-2*x.g+x.h,
  x.a-2*x.b+3*x.c-3*x.d+4*x.e-2*x.f+2*x.g,
  x.a+x.b+3*x.d-2*x.e+4*x.f-2*x.g+2*x.h,
  -x.b+x.c-2*x.d+2*x.e-2*x.f+2*x.g-x.h,
  x.a+x.c+x.d+2*x.f-x.g+2*x.h⟩

def quad (x : R8) : Int :=
  x.a*x.a+x.a*x.b+x.b*x.b+x.c*x.c+x.c*x.d+x.d*x.d+
  x.e*x.e+x.e*x.f+x.f*x.f+x.g*x.g+x.g*x.h+x.h*x.h-
  (x.a*x.c+x.a*x.d+x.b*x.d+x.c*x.e+x.c*x.f+x.d*x.f+x.e*x.g+x.e*x.h+x.f*x.h)

def zeta (x : R8) : R8 := ⟨-x.b,x.a+x.b,-x.d,x.c+x.d,-x.f,x.e+x.f,-x.h,x.g+x.h⟩

theorem inverse_left (x : R8) : gram (invgram x) = x := by
  cases x
  simp [gram, invgram, R8.mk.injEq]
  omega

theorem inverse_right (x : R8) : invgram (gram x) = x := by
  cases x
  simp [gram, invgram, R8.mk.injEq]
  omega

theorem quad_gram (x : R8) : dot x (gram x) = 2*quad x := by
  grind [dot, gram, quad]

theorem quad_zeta (x : R8) : quad (zeta x) = quad x := by
  grind [quad, zeta]

theorem quad_sub (x y : R8) : quad (sub x y) = quad x + quad y - dot x (gram y) := by
  simp only [quad, sub, dot, gram]
  grind

theorem quad_add (x y : R8) : quad (add x y) = quad x + quad y + dot x (gram y) := by
  simp only [quad, add, dot, gram]
  grind

def sq (x : Int) : Int := x*x

theorem quad_sos (x : R8) : 24 * quad x =
  6*sq (2*x.a+x.b-x.c-x.d) + 2*sq (3*x.b+x.c-x.d) +
  sq (4*x.c+2*x.d-3*x.e-3*x.f) + 3*sq (2*x.d+x.e-x.f) +
  3*sq (2*x.e+x.f-2*x.g-2*x.h) + sq (3*x.f+2*x.g-2*x.h) +
  2*sq (2*x.g+x.h) + 6*sq x.h := by
  grind [quad, sq]

theorem sq_nonneg (x : Int) : 0 <= sq x := by
  unfold sq
  by_cases h : 0 <= x
  · exact Int.mul_nonneg h h
  · have hh : x <= 0 := by omega
    exact Int.mul_nonneg_of_nonpos_of_nonpos hh hh

theorem sq_zero (x : Int) (h : sq x = 0) : x = 0 := by
  unfold sq at h
  rcases Int.mul_eq_zero.mp h with h | h <;> exact h

theorem quad_nonneg (x : R8) : 0 <= quad x := by
  have h := quad_sos x
  have h1 := sq_nonneg (2*x.a+x.b-x.c-x.d)
  have h2 := sq_nonneg (3*x.b+x.c-x.d)
  have h3 := sq_nonneg (4*x.c+2*x.d-3*x.e-3*x.f)
  have h4 := sq_nonneg (2*x.d+x.e-x.f)
  have h5 := sq_nonneg (2*x.e+x.f-2*x.g-2*x.h)
  have h6 := sq_nonneg (3*x.f+2*x.g-2*x.h)
  have h7 := sq_nonneg (2*x.g+x.h)
  have h8 := sq_nonneg x.h
  omega

theorem quad_zero (x : R8) (hx : quad x = 0) : x = zero := by
  have h := quad_sos x
  have h1 := sq_nonneg (2*x.a+x.b-x.c-x.d)
  have h2 := sq_nonneg (3*x.b+x.c-x.d)
  have h3 := sq_nonneg (4*x.c+2*x.d-3*x.e-3*x.f)
  have h4 := sq_nonneg (2*x.d+x.e-x.f)
  have h5 := sq_nonneg (2*x.e+x.f-2*x.g-2*x.h)
  have h6 := sq_nonneg (3*x.f+2*x.g-2*x.h)
  have h7 := sq_nonneg (2*x.g+x.h)
  have h8 := sq_nonneg x.h
  have z1 := sq_zero _ (show sq (2*x.a+x.b-x.c-x.d)=0 by omega)
  have z2 := sq_zero _ (show sq (3*x.b+x.c-x.d)=0 by omega)
  have z3 := sq_zero _ (show sq (4*x.c+2*x.d-3*x.e-3*x.f)=0 by omega)
  have z4 := sq_zero _ (show sq (2*x.d+x.e-x.f)=0 by omega)
  have z5 := sq_zero _ (show sq (2*x.e+x.f-2*x.g-2*x.h)=0 by omega)
  have z6 := sq_zero _ (show sq (3*x.f+2*x.g-2*x.h)=0 by omega)
  have z7 := sq_zero _ (show sq (2*x.g+x.h)=0 by omega)
  have z8 := sq_zero _ (show sq x.h=0 by omega)
  have ha : x.a=0 := by omega
  have hb : x.b=0 := by omega
  have hc : x.c=0 := by omega
  have hd : x.d=0 := by omega
  have he : x.e=0 := by omega
  have hf : x.f=0 := by omega
  have hg : x.g=0 := by omega
  cases x
  simp only [zero, R8.mk.injEq]
  exact ⟨ha,hb,hc,hd,he,hf,hg,z8⟩

inductive Idx where | a | b | c | d | e | f | g | h
  deriving DecidableEq, Repr

def coord (x : R8) : Idx → Int
  | .a => x.a | .b => x.b | .c => x.c | .d => x.d
  | .e => x.e | .f => x.f | .g => x.g | .h => x.h

def unit : Idx → R8
  | .a => ⟨1,0,0,0,0,0,0,0⟩ | .b => ⟨0,1,0,0,0,0,0,0⟩
  | .c => ⟨0,0,1,0,0,0,0,0⟩ | .d => ⟨0,0,0,1,0,0,0,0⟩
  | .e => ⟨0,0,0,0,1,0,0,0⟩ | .f => ⟨0,0,0,0,0,1,0,0⟩
  | .g => ⟨0,0,0,0,0,0,1,0⟩ | .h => ⟨0,0,0,0,0,0,0,1⟩

theorem dot_unit (x : R8) (i : Idx) : dot x (unit i) = coord x i := by
  cases i <;> simp [dot, unit, coord]

theorem inv_unit_small (i : Idx) : quad (invgram (unit i)) <= 2 := by
  cases i <;> decide

theorem sub_eq_zero (x y : R8) (h : sub x y = zero) : x = y := by
  cases x; cases y
  simp only [sub, zero, R8.mk.injEq] at h
  simp only [R8.mk.injEq]
  omega

def neg (x : R8) : R8 := ⟨-x.a,-x.b,-x.c,-x.d,-x.e,-x.f,-x.g,-x.h⟩

theorem quad_neg (x : R8) : quad (neg x) = quad x := by
  simp only [quad, neg]
  grind

theorem coord_neg (x : R8) (i : Idx) : coord (neg x) i = -coord x i := by
  cases i <;> rfl

/-- The box bound is universal over all integer vectors, not a census assumption. -/
theorem root_upper (x : R8) (hx : quad x = 1) (i : Idx) : coord x i <= 2 := by
  let y := invgram (unit i)
  have hy : quad y <= 2 := inv_unit_small i
  have hxy := quad_sub x y
  have hg : gram y = unit i := inverse_left (unit i)
  rw [hg, dot_unit, hx] at hxy
  by_cases h : coord x i <= 2
  · exact h
  · have hn := quad_nonneg (sub x y)
    have hz : quad (sub x y) = 0 := by omega
    have he : x = y := sub_eq_zero _ _ (quad_zero _ hz)
    have hqy : quad y = 1 := he ▸ hx
    omega

theorem root_box (x : R8) (hx : quad x = 1) (i : Idx) : -2 <= coord x i ∧ coord x i <= 2 := by
  have h := root_upper x hx i
  have hn := root_upper (neg x) (by rwa [quad_neg]) i
  rw [coord_neg] at hn
  omega

-- Exact rational simplification via positive integer cross-products.
def angularDen : Nat := 558242685
def angularTerms : List (Nat × Nat) := [(1,1),(8,9),(28,45),(56,189),(70,729),(56,2673),(28,9477),(8,32805),(1,111537)]
def angularNumer : Nat := (angularTerms.map (fun x => x.1*(angularDen/x.2))).sum

theorem common_denominator : angularTerms.all (fun x => angularDen % x.2 == 0) = true := by decide

theorem angular_sum : angularNumer * 5316597 = 15564800 * angularDen := by decide

def cuspAut : Nat := 2*155520^2

theorem cusp_aut_value : cuspAut = 48372940800 := by decide

def diameterNumer : Nat := 2*3^6*angularNumer*2^15*3^13*25
def diameterDen : Nat := angularDen*cuspAut*809

theorem diameter_coeff : diameterNumer*1966679 = 280166400*diameterDen := by decide

theorem pair_coeff : diameterNumer*1966679 = 1474560*190*diameterDen := by decide

#print axioms inverse_left
#print axioms inverse_right
#print axioms quad_gram
#print axioms quad_zeta
#print axioms quad_sub
#print axioms quad_add
#print axioms quad_sos
#print axioms quad_nonneg
#print axioms quad_zero
#print axioms root_box
#print axioms common_denominator
#print axioms angular_sum
#print axioms cusp_aut_value
#print axioms diameter_coeff
#print axioms pair_coeff

end FullereneCusp113
