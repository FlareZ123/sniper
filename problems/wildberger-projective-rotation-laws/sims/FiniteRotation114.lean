import Std
namespace FiniteRotation114
open Lean.Grind
set_option linter.unusedSimpArgs false
structure M (F : Type) where
  a : F
  b : F
  c : F
  d : F

theorem ext {A B : M F} (ha : A.a=B.a) (hb : A.b=B.b) (hc : A.c=B.c) (hd : A.d=B.d) : A=B := by
  cases A; cases B; simp_all

def mul [CommRing F] (A B : M F) : M F :=
  ⟨A.a*B.a+A.b*B.c,A.a*B.b+A.b*B.d,A.c*B.a+A.d*B.c,A.c*B.b+A.d*B.d⟩
def one [CommRing F] : M F := ⟨1,0,0,1⟩
def tr [CommRing F] (A : M F) := A.a+A.d
def det [CommRing F] (A : M F) := A.a*A.d-A.b*A.c
def adj [CommRing F] (A : M F) : M F := ⟨A.d,-A.b,-A.c,A.a⟩
def scale [CommRing F] (k : F) (A : M F) : M F := ⟨k*A.a,k*A.b,k*A.c,k*A.d⟩
def add [CommRing F] (A B : M F) : M F := ⟨A.a+B.a,A.b+B.b,A.c+B.c,A.d+B.d⟩
def inv [Field F] (A : M F) := scale (det A)⁻¹ (adj A)
def nonscalar [CommRing F] (A : M F) : Prop := A.b≠0 ∨ A.c≠0 ∨ A.a≠A.d

theorem mul_assoc [CommRing F] (A B C : M F) : mul (mul A B) C=mul A (mul B C) := by
  apply ext <;> simp [mul] <;> grind

theorem mul_one [CommRing F] (A : M F) : mul A one=A := by apply ext <;> simp [mul,one] <;> grind

theorem one_mul [CommRing F] (A : M F) : mul one A=A := by apply ext <;> simp [mul,one] <;> grind

theorem det_mul [CommRing F] (A B : M F) : det (mul A B)=det A*det B := by simp [mul,det]; grind

theorem det_adj [CommRing F] (A : M F) : det (adj A)=det A := by simp [det,adj]; grind

theorem det_scale [CommRing F] (k : F) (A : M F) : det (scale k A)=k*k*det A := by simp [scale,det]; grind

theorem inv_left [Field F] (A : M F) (h : det A≠0) : mul (inv A) A=one := by
  have hi := Field.mul_inv_cancel h
  apply ext <;> simp [mul,inv,scale,adj,det,one] at * <;> grind

theorem inv_right [Field F] (A : M F) (h : det A≠0) : mul A (inv A)=one := by
  have hi := Field.mul_inv_cancel h
  apply ext <;> simp [mul,inv,scale,adj,det,one] at * <;> grind

theorem inv_det [Field F] (A : M F) (h : det A≠0) : det (inv A)≠0 := by
  have hd := det_mul (inv A) A
  rw [inv_left A h] at hd
  have hOne : det (one : M F)=1 := by simp [one,det]; grind
  rw [hOne] at hd
  intro hh; rw [hh] at hd; grind [Field.zero_ne_one]

-- A nonscalar matrix has precisely the two-dimensional commuting algebra.
theorem centralizer [Field F] (A B : M F) (hA : nonscalar A) (h : mul A B=mul B A) :
  ∃ x y : F, B=add (scale x one) (scale y A) := by
  have ha := congrArg M.a h; have hb := congrArg M.b h
  have hc := congrArg M.c h; have hd := congrArg M.d h
  simp [mul] at ha hb hc hd
  by_cases hAb : A.b≠0
  · let y := B.b*A.b⁻¹
    let x := B.a-y*A.a
    have hi := Field.mul_inv_cancel hAb
    refine ⟨x,y,?_⟩
    apply ext <;> simp [add,scale,one,x,y] <;> grind
  · by_cases hAc : A.c≠0
    · let y := B.c*A.c⁻¹
      let x := B.a-y*A.a
      have hi := Field.mul_inv_cancel hAc
      refine ⟨x,y,?_⟩
      apply ext <;> simp [add,scale,one,x,y] <;> grind
    · have hAd : A.a-A.d≠0 := by simp [nonscalar] at hA; grind
      let y := (B.a-B.d)*(A.a-A.d)⁻¹
      let x := B.a-y*A.a
      have hi := Field.mul_inv_cancel hAd
      refine ⟨x,y,?_⟩
      apply ext <;> simp [add,scale,one,x,y] <;> grind

theorem centralizer_unique [Field F] (A : M F) (hA : nonscalar A) (x y u v : F)
    (h : add (scale x one) (scale y A)=add (scale u one) (scale v A)) : x=u ∧ y=v := by
  have ha := congrArg M.a h; have hb := congrArg M.b h
  have hc := congrArg M.c h; have hd := congrArg M.d h
  simp [add,scale,one] at ha hb hc hd
  rcases hA with hAb|hAc|hAd
  · have hh := Field.mul_inv_cancel hAb; grind
  · have hh := Field.mul_inv_cancel hAc; grind
  · have hh := Field.mul_inv_cancel (a:=A.a-A.d) (by grind); grind

-- The literal fixed pure line for every nonidentity projective rotation,
-- including a nonsemisimple (Jordan) representative.
theorem pure_centralizer [Field F] (A B : M F) (h2 : (2:F)≠0)
    (hA : nonscalar A) (hB : tr B=0) (h : mul A B=mul B A) :
  ∃ y : F, B=scale y (add A (scale (-(tr A)*(2:F)⁻¹) one)) := by
  rcases centralizer A B hA h with ⟨x,y,hxy⟩
  have ht := hB
  rw [hxy] at ht
  have h2i := Field.mul_inv_cancel h2
  simp [tr,add,scale,one] at ht
  refine ⟨y,?_⟩
  rw [hxy]
  apply ext <;> simp [scale,add,one,tr] <;> grind

-- Characteristic polynomial determines the conjugacy of any nonscalar
-- matrix over the original field, not just over an algebraic closure.
def companion [CommRing F] (A : M F) : M F := ⟨0,-det A,1,tr A⟩
def cyclic [CommRing F] (A : M F) (x y : F) : M F :=
  ⟨x,A.a*x+A.b*y,y,A.c*x+A.d*y⟩

theorem cyclic_relation [CommRing F] (A : M F) (x y : F) :
    mul A (cyclic A x y)=mul (cyclic A x y) (companion A) := by
  apply ext <;> simp [mul,cyclic,companion,det,tr] <;> grind

theorem cyclic_exists [Field F] (A : M F) (hA : nonscalar A) :
  ∃ x y : F, det (cyclic A x y)≠0 := by
  rcases hA with hAb|hAc|hAd
  · refine ⟨0,1,?_⟩; simp [cyclic,det]; grind
  · refine ⟨1,0,?_⟩; simp [cyclic,det]; grind
  · by_cases hAb : A.b≠0
    · refine ⟨0,1,?_⟩; simp [cyclic,det]; grind
    · by_cases hAc : A.c≠0
      · refine ⟨1,0,?_⟩; simp [cyclic,det]; grind
      · refine ⟨1,1,?_⟩; simp [cyclic,det]; grind

theorem canonical_conjugacy [Field F] (A B : M F) (hA : nonscalar A) (hB : nonscalar B)
    (ht : tr A=tr B) (hd : det A=det B) :
  ∃ P : M F, det P≠0 ∧ mul B P=mul P A := by
  rcases cyclic_exists A hA with ⟨x,y,hx⟩
  rcases cyclic_exists B hB with ⟨u,v,hu⟩
  let C := cyclic A x y
  let D := cyclic B u v
  have hC : det C≠0 := hx
  have hD : det D≠0 := hu
  have hca : mul A C=mul C (companion A) := cyclic_relation A x y
  have hcb : mul B D=mul D (companion B) := cyclic_relation B u v
  have hc : companion A=companion B := by simp [companion,ht,hd]
  have hc' : mul (companion A) (inv C)=mul (inv C) A := by
    have h := congrArg (fun Z => mul (inv C) Z) hca
    simp only [← mul_assoc,inv_left C hC,one_mul] at h
    have hh := congrArg (fun Z => mul Z (inv C)) h
    rw [mul_assoc,inv_right C hC,mul_one] at hh
    exact hh.symm
  refine ⟨mul D (inv C),?_,?_⟩
  · rw [det_mul]; intro hz; exact (Field.of_mul_eq_zero hz).elim hD (inv_det C hC)
  · rw [← mul_assoc,hcb,← hc,mul_assoc,hc',← mul_assoc]

-- Trace of conjugation on the trace-zero basis H,E12,E21.  This verifies
-- the source's half-spread/trace identification on the actual matrix model.
def H [CommRing F] : M F := ⟨1,0,0,-1⟩
def E12 [CommRing F] : M F := ⟨0,1,0,0⟩
def E21 [CommRing F] : M F := ⟨0,0,1,0⟩
def conjNum [CommRing F] (A B : M F) := mul (mul A B) (adj A)
def tracePureNumerator [CommRing F] (A : M F) :=
  (conjNum A H).a+(conjNum A E12).b+(conjNum A E21).c

theorem trace_pure_numerator [CommRing F] (A : M F) :
    tracePureNumerator A=tr A*tr A-det A := by
  simp [tracePureNumerator,conjNum,mul,adj,H,E12,E21,tr,det]; grind

def halfSpread [Field F] (A : M F) := (3-tracePureNumerator A*(det A)⁻¹)*(4:F)⁻¹

theorem half_spread_trace [Field F] (A : M F) (h4 : (4:F)≠0) (hd : det A≠0) :
    halfSpread A=1-(tr A*tr A)*(4*det A)⁻¹ := by
  have hdet := Field.mul_inv_cancel hd
  have h4i := Field.mul_inv_cancel h4
  have hn : 4*det A≠0 := by intro h; exact (Field.of_mul_eq_zero h).elim h4 hd
  have hni := Field.mul_inv_cancel hn
  simp [halfSpread,trace_pure_numerator]
  grind

-- Rank-one counting ingredient: all solutions of z^2-y^2=c, c nonzero,
-- correspond to one nonzero parameter and the other factor c/u.
theorem factorization_bijection [Field F] (h2 : (2:F)≠0) (c u : F) (hc : c≠0) (hu : u≠0) :
  let z := (u+c*u⁻¹)*(2:F)⁻¹
  let y := (c*u⁻¹-u)*(2:F)⁻¹
  z-y=u ∧ z+y=c*u⁻¹ ∧ z*z-y*y=c := by
  have hi := Field.mul_inv_cancel hu
  have h2i := Field.mul_inv_cancel h2
  dsimp
  constructor
  · grind
  constructor <;> grind

theorem factorization_inverse [Field F] (h2 : (2:F)≠0) (c z y : F) (hc : c≠0) (h : z*z-y*y=c) :
  z-y≠0 ∧
  z=((z-y)+c*(z-y)⁻¹)*(2:F)⁻¹ ∧
  y=(c*(z-y)⁻¹-(z-y))*(2:F)⁻¹ := by
  have hn : z-y≠0 := by intro hh; apply hc; grind
  have hi := Field.mul_inv_cancel hn
  have h2i := Field.mul_inv_cancel h2
  exact ⟨hn,by grind,by grind⟩

#print axioms centralizer
#print axioms centralizer_unique
#print axioms pure_centralizer
#print axioms canonical_conjugacy
#print axioms trace_pure_numerator
#print axioms half_spread_trace
#print axioms factorization_bijection
#print axioms factorization_inverse
end FiniteRotation114
