import Std
namespace PairSumHeight68
set_option maxHeartbeats 0

structure V where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

def smul (k : Int) (a : V) : V := ⟨k*a.x,k*a.y,k*a.z⟩
def sub (a b : V) : V := ⟨a.x-b.x,a.y-b.y,a.z-b.z⟩
def B (c a b : V) : Int := c.x*a.x*b.x+c.y*a.y*b.y+c.z*a.z*b.z
def q (c a : V) : Int := B c a a
def F (c a z : V) : V := sub (smul (q c z) a) (smul (2*B c a z) z)

def param (c a : V) (r s : Int) : V := F c a ⟨0,r,s⟩
def det (a b c : V) : Int :=
  a.x*(b.y*c.z-b.z*c.y)-a.y*(b.x*c.z-b.z*c.x)+a.z*(b.x*c.y-b.y*c.x)

def row1 (c a : V) : V := ⟨a.x*c.y,0,a.x*c.z⟩
def row2 (c a : V) : V := ⟨-a.y*c.y,-2*a.z*c.z,a.y*c.z⟩
def row3 (c a : V) : V := ⟨a.z*c.y,-2*a.y*c.y,-a.z*c.z⟩
def dot (a b : V) : Int := a.x*b.x+a.y*b.y+a.z*b.z

theorem param_coeff (c a : V) (r s : Int) :
  param c a r s = ⟨dot (row1 c a) ⟨r*r,r*s,s*s⟩,
                    dot (row2 c a) ⟨r*r,r*s,s*s⟩,
                    dot (row3 c a) ⟨r*r,r*s,s*s⟩⟩ := by
  cases c; cases a
  simp [param,F,q,B,smul,sub,row1,row2,row3,dot]
  constructor <;> grind

theorem reflection_isotropic (c a z : V) : q c (F c a z)=q c a*(q c z)^2 := by
  cases c; cases a; cases z
  simp [q,F,B,smul,sub,Int.pow_succ]
  grind

theorem det_coeff (c a : V) :
  det (row1 c a) (row2 c a) (row3 c a) =
  4*a.x*c.y*c.z*q c a - 4*c.x*c.y*c.z*a.x^3 := by
  cases c; cases a
  simp [det,row1,row2,row3,q,B,Int.pow_succ]
  grind

theorem det_isotropic (c a : V) (h : q c a=0) :
  det (row1 c a) (row2 c a) (row3 c a) = -4*c.x*c.y*c.z*a.x^3 := by
  rw [det_coeff,h,Int.mul_zero,Int.zero_sub]
  grind

theorem det_nonzero (c a : V) (h : q c a=0)
    (hc1 : c.x≠0) (hc2 : c.y≠0) (hc3 : c.z≠0) (ha : a.x≠0) :
  det (row1 c a) (row2 c a) (row3 c a) ≠ 0 := by
  rw [det_isotropic c a h]
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]
  exact Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero (Int.mul_ne_zero (by decide) hc1) hc2) hc3) (Int.mul_ne_zero (Int.mul_ne_zero ha ha) ha)

theorem secant_preimage (c a b : V) (ha : q c a=0) (hb : q c b=0) :
  let z := sub (smul a.x b) (smul b.x a)
  F c a z = smul (-2*a.x*a.x*B c a b) b := by
  cases c; cases a; cases b
  simp [F,sub,smul,q,B] at *
  constructor <;> grind

theorem secant_plane (a b : V) : (sub (smul a.x b) (smul b.x a)).x=0 := by
  simp [sub,smul]
  grind

theorem tangent_preimage (c a z : V) (hz : B c a z=0) :
  F c a z=smul (q c z) a := by
  rw [F,hz]
  cases a; cases z
  simp [sub,smul]

#print axioms param_coeff
#print axioms reflection_isotropic
#print axioms det_coeff
#print axioms det_isotropic
#print axioms det_nonzero
#print axioms secant_preimage
#print axioms secant_plane
#print axioms tangent_preimage
end PairSumHeight68
