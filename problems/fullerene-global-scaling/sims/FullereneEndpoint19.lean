import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace FullereneEndpoint19

/-- Integer coordinates in E=Z[zeta], zeta^2=zeta-1. -/
structure E where
  x : Int
  y : Int
  deriving DecidableEq, Repr

def add (u v : E) : E := ⟨u.x+v.x,u.y+v.y⟩
def sub (u v : E) : E := ⟨u.x-v.x,u.y-v.y⟩
def scale (k : Int) (u : E) : E := ⟨k*u.x,k*u.y⟩
def neg (u : E) : E := scale (-1) u
def mul (u v : E) : E := ⟨u.x*v.x-u.y*v.y,u.x*v.y+u.y*v.x+u.y*v.y⟩
def conj (u : E) : E := ⟨u.x+u.y,-u.y⟩
def delta : E := ⟨1,-1⟩
def theta : E := ⟨1,1⟩
def normSq (u : E) : Int := u.x*u.x+u.x*u.y+u.y*u.y
/-- Cross term in Q=u e+beta f+z: Q(v)=level beta u-q(z). -/
def level (beta u : E) : Int := beta.x*u.x+(beta.x+beta.y)*u.y
/-- Diameter slope is 2/width; here width is the triangular lattice word norm. -/
def width (b : E) : Nat := max (max b.x.natAbs b.y.natAbs) (b.x+b.y).natAbs

def kappa (b : E) : E := mul delta b
/-- Reflection on beta differs from reflection on u by a unit delta. -/
def reflectBeta (b : E) : E := mul delta (conj b)

inductive Unit6 where | z0 | z1 | z2 | z3 | z4 | z5
  deriving DecidableEq

def rot (j : Unit6) (b : E) : E := match j with
  | .z0 => b
  | .z1 => ⟨-b.y,b.x+b.y⟩
  | .z2 => ⟨-b.x-b.y,b.x⟩
  | .z3 => ⟨-b.x,-b.y⟩
  | .z4 => ⟨b.y,-b.x-b.y⟩
  | .z5 => ⟨b.x+b.y,-b.x⟩

def antiU (j : Unit6) (u : E) : E := rot j (conj u)
def antiBeta (j : Unit6) (b : E) : E := rot j (reflectBeta b)

theorem level_add (b u v : E) : level b (add u v)=level b u+level b v := by
  grind [level,add]

theorem level_scale (b u : E) (k : Int) : level b (scale k u)=k*level b u := by
  grind [level,scale]

theorem level_scale_beta (b u : E) (k : Int) : level (scale k b) u=k*level b u := by
  grind [level,scale]

theorem level_sub (b u v : E) : level b (sub u v)=level b u-level b v := by
  grind [level,sub]

theorem level_rot (j : Unit6) (b u : E) : level (rot j b) (rot j u)=level b u := by
  cases j <;> simp only [rot,level] <;> grind

theorem level_reflect (b u : E) : level (reflectBeta b) (conj u)=level b u := by
  grind [reflectBeta,conj,mul,delta,level]

theorem level_anti (j : Unit6) (b u : E) : level (antiBeta j b) (antiU j u)=level b u := by
  rw [antiBeta,antiU,level_rot,level_reflect]

theorem antiU_involution (j : Unit6) (u : E) : antiU j (antiU j u)=u := by
  cases j <;> cases u <;> simp [antiU,rot,conj,E.mk.injEq] <;> omega

theorem antiU_add (j : Unit6) (u v : E) : antiU j (add u v)=add (antiU j u) (antiU j v) := by
  cases j <;> simp [antiU,rot,conj,add,E.mk.injEq] <;> omega

theorem rot_add (j : Unit6) (u v : E) : rot j (add u v)=add (rot j u) (rot j v) := by
  cases j <;> simp [rot,add,E.mk.injEq] <;> omega

theorem antiU_scale (j : Unit6) (u : E) (k : Int) : antiU j (scale k u)=scale k (antiU j u) := by
  cases j <;> simp [antiU,rot,conj,scale,E.mk.injEq] <;> grind

theorem central_kernel (b : E) : level b (kappa b)=0 := by
  grind [level,kappa,mul,delta]

theorem rot_central (j : Unit6) (b : E) : rot j (kappa b)=kappa (rot j b) := by
  cases j <;> simp [rot,kappa,mul,delta,E.mk.injEq] <;> omega

theorem anti_central (j : Unit6) (b : E) : antiU j (kappa b)=neg (kappa (antiBeta j b)) := by
  cases j <;> simp [antiU,antiBeta,reflectBeta,rot,kappa,mul,delta,conj,neg,scale,E.mk.injEq] <;> omega

/-- The pure axial period increment is integral and raises shell level by 2 norm(beta). -/
theorem pure_axial_level (b u : E) : level b (add u (mul theta b))=level b u+2*normSq b := by
  grind [level,add,mul,theta,normSq]

theorem pure_axial_reflection (j : Unit6) (b : E) : antiU j (mul theta b)=mul theta (antiBeta j b) := by
  cases j <;> simp [antiU,antiBeta,reflectBeta,rot,mul,theta,delta,conj,E.mk.injEq] <;> omega

theorem pure_axial_rotation (j : Unit6) (b : E) : rot j (mul theta b)=mul theta (rot j b) := by
  cases j <;> simp [rot,mul,theta,E.mk.injEq] <;> omega

/-- The real metric Gram matrix is [[2,1],[1,2]] (twice Euclidean pairing). -/
def dot2 (u v : E) : Int := 2*u.x*v.x+u.x*v.y+u.y*v.x+2*u.y*v.y
/-- The physical axial mesh shift is i*sqrt(3)*beta=(2*zeta-1)*beta. -/
def axialMesh (b : E) : E := mul ⟨-1,2⟩ b

theorem axial_orthogonal (b : E) : dot2 b (axialMesh b)=0 := by
  grind [dot2,axialMesh,mul]

theorem axial_norm (b : E) : normSq (axialMesh b)=3*normSq b := by
  grind [normSq,axialMesh,mul]

/-- At self-reflected beta, averaging an arbitrary Bezout increment with its
    reflected image yields an integral reflection-equivariant increment of level 2g. -/
theorem self_reflected_double_step (j : Unit6) (b v : E) (g : Int)
    (hb : antiBeta j b=b) (hv : level b v=g) :
    level b (add v (antiU j v))=2*g ∧
      antiU j (add v (antiU j v))=add v (antiU j v) := by
  have h := level_anti j b v
  rw [hb,hv] at h
  constructor
  · rw [level_add,hv,h]; omega
  · rw [antiU_add,antiU_involution]
    simp [add,Int.add_comm]

/-- Every kernel element at primitive beta is a multiple of its primitive central
    direction.  The integer witness r,s is supplied by the Bezout identity. -/
theorem primitive_kernel (b w : E) (r s : Int)
    (hbez : b.x*r+(b.x+b.y)*s=1) (hzero : level b w=0) :
    ∃ k : Int, w=scale k (kappa b) := by
  refine ⟨s*w.x-r*w.y,?_⟩
  cases b; cases w
  simp [level,kappa,mul,delta,scale,E.mk.injEq] at *
  constructor <;> grind

/-- A reflection defect h*kappa can be corrected modulo the full central shift
    whenever g is odd, without division or a finite bound. -/
theorem odd_correction (g h r : Int) (hg : g=2*r+1) :
    ∃ k l : Int, h-2*k=g*l := by
  refine ⟨h*(r+1),-h,?_⟩
  grind

/-- The correction above gives equality of the increments modulo a central period. -/
theorem odd_step_equivariance (j : Unit6) (v k : E) (g h r : Int)
    (hg : g=2*r+1) (hk : antiU j k=neg k)
    (hd : antiU j v=add v (scale h k)) :
    ∃ a l : Int, antiU j (add v (scale a k)) =
      add (add v (scale a k)) (scale (g*l) k) := by
  obtain ⟨a,l,hal⟩ := odd_correction g h r hg
  refine ⟨a,l,?_⟩
  rw [antiU_add,antiU_scale,hk,hd]
  simp [add,scale,neg,E.mk.injEq]
  constructor <;> grind

theorem antiBeta_scale (j : Unit6) (u : E) (k : Int) :
    antiBeta j (scale k u)=scale k (antiBeta j u) := by
  cases j <;> simp [antiBeta,reflectBeta,rot,conj,mul,delta,scale,E.mk.injEq] <;> grind

theorem scale_inj (g : Int) (u v : E) (hg : g≠0) (h : scale g u=scale g v) : u=v := by
  cases u; cases v
  simp [scale,E.mk.injEq] at h ⊢
  exact ⟨Int.eq_of_mul_eq_mul_left hg h.1, Int.eq_of_mul_eq_mul_left hg h.2⟩

theorem kappa_scale (g : Int) (b : E) : kappa (scale g b)=scale g (kappa b) := by
  simp [kappa,scale,mul,delta,E.mk.injEq]
  constructor <;> grind

theorem scale_scale (g l : Int) (b : E) : scale l (scale g b)=scale (g*l) b := by
  simp [scale,E.mk.injEq]
  constructor <;> grind

/-- Actual odd-g increment theorem with a primitive Bezout witness.  If beta
    is self-reflected, the step at level g descends to unoriented central classes. -/
theorem corrected_self_step (j : Unit6) (b v : E) (g r s t : Int)
    (hg : g≠0) (hodd : g=2*t+1)
    (hfix : antiBeta j (scale g b)=scale g b)
    (hbez : b.x*r+(b.x+b.y)*s=1)
    (hv : level (scale g b) v=g) :
    ∃ v' : E, ∃ l : Int, level (scale g b) v'=g ∧
      antiU j v'=add v' (scale l (kappa (scale g b))) := by
  have hfixb : antiBeta j b=b := by
    rw [antiBeta_scale] at hfix
    exact scale_inj g _ _ hg hfix
  have hneg : antiU j (kappa b)=neg (kappa b) := by
    rw [anti_central,hfixb]
  have href : level (scale g b) (antiU j v)=g := by
    rw [← hfix,level_anti,hv]
  have hlev : level b (sub (antiU j v) v)=0 := by
    have H : level (scale g b) (sub (antiU j v) v)=0 := by rw [level_sub,href,hv]; omega
    rw [level_scale_beta] at H
    exact (Int.mul_eq_zero.mp H).resolve_left hg
  obtain ⟨h,hh⟩ := primitive_kernel b (sub (antiU j v) v) r s hbez hlev
  have hd : antiU j v=add v (scale h (kappa b)) := by
    cases hv' : antiU j v
    cases v
    simp [hv',sub,add,scale,E.mk.injEq] at hh ⊢
    constructor <;> grind
  obtain ⟨a,l,hcorr⟩ := odd_step_equivariance j v (kappa b) g h t hodd hneg hd
  refine ⟨add v (scale a (kappa b)),l,?_,?_⟩
  · rw [level_add,hv,level_scale,level_scale_beta,central_kernel]
    omega
  · rw [hcorr,kappa_scale,scale_scale]

/-- The two quantities that enter the shortest transverse lattice loop. -/
def det (u v : E) : Int := u.x*v.y-u.y*v.x

theorem det_axes (b : E) : det b ⟨1,0⟩ = -b.y ∧ det b ⟨0,1⟩ = b.x ∧
    det b ⟨1,-1⟩ = -(b.x+b.y) := by
  simp [det]; omega

-- The exact lattice-width denominator is invariant under the unit and reflection actions.
theorem width_rot (j : Unit6) (b : E) : width (rot j b)=width b := by
  have h1 : -b.y + (b.x+b.y)=b.x := by omega
  have h2 : -(b.x+b.y)+b.x= -b.y := by omega
  have h3 : -b.x + -b.y = -(b.x+b.y) := by omega
  have h4 : b.y + -(b.x+b.y)= -b.x := by omega
  have h5 : b.x+b.y + -b.x=b.y := by omega
  have h6 : -b.x-b.y=-(b.x+b.y) := by omega
  cases j <;> simp only [rot,width] <;>
    simp only [h1,h2,h3,h4,h5,h6,Int.natAbs_neg,Nat.max_comm,Nat.max_left_comm]

theorem width_reflect (b : E) : width (reflectBeta b)=width b := by
  have h : reflectBeta b=⟨b.x,-(b.x+b.y)⟩ := by
    simp [reflectBeta,mul,delta,conj,E.mk.injEq]; omega
  rw [h]
  simp [width,show b.x + -(b.x+b.y) = -b.y by omega,Int.natAbs_neg,Nat.max_comm,Nat.max_left_comm]

#print axioms level_add
#print axioms level_scale
#print axioms level_scale_beta
#print axioms level_sub
#print axioms level_rot
#print axioms level_reflect
#print axioms level_anti
#print axioms antiU_involution
#print axioms antiU_add
#print axioms rot_add
#print axioms antiU_scale
#print axioms central_kernel
#print axioms rot_central
#print axioms anti_central
#print axioms pure_axial_level
#print axioms pure_axial_reflection
#print axioms pure_axial_rotation
#print axioms axial_orthogonal
#print axioms axial_norm
#print axioms self_reflected_double_step
#print axioms primitive_kernel
#print axioms odd_correction
#print axioms odd_step_equivariance
#print axioms antiBeta_scale
#print axioms scale_inj
#print axioms kappa_scale
#print axioms scale_scale
#print axioms corrected_self_step
#print axioms det_axes
#print axioms width_rot
#print axioms width_reflect

end FullereneEndpoint19
