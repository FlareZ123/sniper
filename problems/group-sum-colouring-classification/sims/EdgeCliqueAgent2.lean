import Lean

/-! Cleared-denominator identities and residue bounds used in the
edge-clique-sum noncancellation proof. Graph decomposition and p-local
ratio induction are in the analytic companion note. -/
namespace EdgeCliqueAgent2

def triA (t e x y : Int) := (t-1)*y + e*(t+1)*x
def triBt (e x y : Int) := y+e*x

theorem triangle_plus (t e x y : Int) :
    triA t e x y + (t+1)*triBt e x y = 2*(t*y+e*(t+1)*x) := by
  simp [triA,triBt]; grind

theorem triangle_minus (t e x y : Int) :
    triA t e x y - (t+1)*triBt e x y = -2*y := by
  simp [triA,triBt]; grind

def internalA (t e x y : Int) := ((t-1)*(t-2)+t*(t+1))*y + 2*e*(t*t-1)*x
def internalBt (t e x y : Int) := 2*(t-1)*y + 2*e*t*x

theorem internal_plus (t e x y : Int) :
    internalA t e x y + (t+1)*internalBt t e x y =
      2*(2*t-1)*(t*y+e*(t+1)*x) := by
  simp [internalA,internalBt]; grind

theorem internal_minus (t e x y : Int) :
    internalA t e x y - (t+1)*internalBt t e x y =
      2*((2-t)*y-e*(t+1)*x) := by
  simp [internalA,internalBt]; grind

def rootNegA (t e x y : Int) := -3*(t-1)*y-e*(t+1)*x
def rootNegBt (e x y : Int) := -y+e*x

theorem root_neg_minus (t e x y : Int) :
    rootNegA t e x y - (t+1)*rootNegBt e x y =
      2*((2-t)*y-e*(t+1)*x) := by
  simp [rootNegA,rootNegBt]; grind

theorem root_neg_plus (t e x y : Int) :
    rootNegA t e x y + (t+1)*rootNegBt e x y = (2-4*t)*y := by
  simp [rootNegA,rootNegBt]; grind

def rawA (t e f x y : Int) :=
  ((t-1)*(t-2)+(t*t-1)*f)*y + e*((t*t-1)+t*(t+1)*f)*x
def rawBt (t e f x y : Int) := ((t-1)+t*f)*y + e*((t-1)*f+t)*x

theorem root_pos_reduce (t e x y : Int) :
    rawA t e 1 x y = (2*t-1)*triA t e x y ∧
    rawBt t e 1 x y = (2*t-1)*triBt e x y := by
  simp [rawA,rawBt,triA,triBt]; grind

theorem root_neg_reduce (t e x y : Int) :
    rawA t e (-1) x y = rootNegA t e x y ∧
    rawBt t e (-1) x y = rootNegBt e x y := by
  simp [rawA,rawBt,rootNegA,rootNegBt]; grind

theorem residue_one (p k d a : Int) (hp : 2*k+1 ≤ p) (hd : 1 ≤ d)
    (ha : d ≤ a) (hb : a ≤ 2*k-d)
    (h : a=1 ∨ a=p-1) : a=1 ∧ d=1 := by omega

theorem residue_two (p k d a : Int) (hp : 2*k+1 ≤ p) (hd : 2 ≤ d)
    (ha : d ≤ a) (hb : a ≤ 2*k-d)
    (h : a=2 ∨ a=p-2) : a=2 ∧ d=2 := by omega

theorem product_val (a : Int) (h : 3 ≤ a) : 2*(a-1)>a := by omega
theorem odd_scaled_root_exclusion (u v w : Int) :
    (2-8*u)*(2*v+1) ≠ 4*w := by
  intro h
  have h2 : (2-8*u)*(2*v+1) = 4*(v-2*u*(2*v+1))+2 := by grind
  omega

theorem internalA_half_residue (u e x v : Int) :
    (((8*u-1)*(4*u-1)+4*u*(8*u+1))*(2*v+1) + e*((8*u)*(8*u)-1)*(4*x)) % 4 =
      (2*v+1) % 4 := by
  have h : ((8*u-1)*(4*u-1)+4*u*(8*u+1))*(2*v+1) + e*((8*u)*(8*u)-1)*(4*x) =
    (2*v+1) + 4*((16*u*u-2*u)*(2*v+1)+e*((8*u)*(8*u)-1)*x) := by grind
  rw [h,Int.add_mul_emod_self_left]

theorem internalBt_half_residue (u e x v : Int) :
    ((8*u-1)*(2*v+1)+e*(8*u)*(4*x)) % 4 = (-(2*v+1)) % 4 := by
  have h : (8*u-1)*(2*v+1)+e*(8*u)*(4*x) = -(2*v+1)+4*(2*u*(2*v+1)+8*e*u*x) := by grind
  rw [h,Int.add_mul_emod_self_left]

#print axioms triangle_plus
#print axioms triangle_minus
#print axioms internal_plus
#print axioms internal_minus
#print axioms root_neg_minus
#print axioms root_neg_plus
#print axioms root_pos_reduce
#print axioms root_neg_reduce
#print axioms residue_one
#print axioms residue_two
#print axioms product_val
#print axioms odd_scaled_root_exclusion
#print axioms internalA_half_residue
#print axioms internalBt_half_residue
end EdgeCliqueAgent2
