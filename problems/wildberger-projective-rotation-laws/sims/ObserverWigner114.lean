import Std
namespace ObserverWigner114
open Lean.Grind
structure V (F : Type) where
  t : F
  r : F
  s : F

theorem ext {u v : V F} (ht : u.t=v.t) (hr : u.r=v.r) (hs : u.s=v.s) : u=v := by
  cases u; cases v; simp_all

def dot [CommRing F] (u v : V F) := u.t*v.t-u.r*v.r-u.s*v.s
def cross [CommRing F] (u v : V F) : V F :=
  ⟨u.r*v.s-u.s*v.r,u.t*v.s-u.s*v.t,u.r*v.t-u.t*v.r⟩
def smul [CommRing F] (a : F) (v : V F) : V F := ⟨a*v.t,a*v.r,a*v.s⟩
def add [CommRing F] (u v : V F) : V F := ⟨u.t+v.t,u.r+v.r,u.s+v.s⟩

theorem cross_norm [CommRing F] (u v : V F) :
  dot (cross u v) (cross u v)=dot u u*dot v v-dot u v*dot u v := by simp [dot,cross]; grind

theorem cross_orth [CommRing F] (u v : V F) :
  dot (cross u v) u=0 ∧ dot (cross u v) v=0 := by simp [dot,cross]; grind

theorem plane_basis [CommRing F] (w v : V F) (h : dot w v=0) :
  let e := smul (-1) (cross w v)
  dot w e=0 ∧ dot v e=0 ∧ dot e e=dot w w*dot v v ∧
  cross v e=smul (-dot v v) w ∧ cross w e=smul (dot w w) v := by
  dsimp
  constructor
  · simp [dot,smul,cross]; grind
  constructor
  · simp [dot,smul,cross]; grind
  constructor
  · simp [dot,smul,cross] at *; grind
  constructor
  · apply ext <;> simp [cross,smul,dot] at * <;> grind
  · apply ext <;> simp [cross,smul,dot] at * <;> grind

-- All identities are over the literal unnormalized observer coordinates.
def qnorm [CommRing F] (D a x t r s : F) := x*x+D*t*t-a*r*r-D*a*s*s

theorem plane_pair [CommRing F] (w v : V F) (h : dot w v=0) (r s : F) :
  let e := smul (-1) (cross w v)
  let u := add (smul r v) (smul s e)
  dot w u=0 ∧ dot v u=r*dot v v ∧
    dot u u=dot v v*(r*r+dot w w*s*s) ∧
    cross v u=smul (-dot v v*s) w := by
  dsimp
  constructor
  · simp [dot,smul,add,cross] at *; grind
  constructor
  · simp [dot,smul,add,cross] at *; grind
  constructor
  · simp [dot,smul,add,cross] at *; grind
  · apply ext <;> simp [dot,smul,add,cross] at * <;> grind

theorem realize_observer [Field F] (D a k : F) (ha : a≠0) (hD : 1+D*k*k≠0) :
  let r := (-D*k*k)*(a*(1+D*k*k))⁻¹
  let s := k*(a*(1+D*k*k))⁻¹
  1+a*r=(1+D*k*k)⁻¹ ∧ a*s=k*(1+D*k*k)⁻¹ ∧
  (a*(r*r+D*s*s))*a*(1+D*k*k)=D*k*k := by
  have hprod : a*(1+D*k*k)≠0 := by
    intro h; exact (Field.of_mul_eq_zero h).elim ha hD
  have hi := Field.mul_inv_cancel hprod
  have hi2 := Field.mul_inv_cancel hD
  dsimp
  constructor
  · grind
  constructor
  · grind
  · grind

theorem observer_gap [CommRing F] (D d c m : F) (h : d*d+D*c*c=m) :
  m*(1+2*d+m)-D*c*c=(d+m)*(d+m) := by grind

theorem observer_discriminant [CommRing F] (D k d c m : F)
    (h : d*d+D*c*c=m) (hk : c=k*(1+d)) :
  ((1+D*k*k)*d+D*k*k)*((1+D*k*k)*d+D*k*k)=m-(1-m)*D*k*k := by grind

theorem norm_one_param [CommRing F] (D z : F) :
  (1-D*z*z)*(1-D*z*z)+D*(2*z)*(2*z)=(1+D*z*z)*(1+D*z*z) := by grind

theorem norm_mul [CommRing F] (D x y u v : F) :
  (x*u-D*y*v)*(x*u-D*y*v)+D*(x*v+y*u)*(x*v+y*u) =
  (x*x+D*y*y)*(u*u+D*v*v) := by grind

#print axioms cross_norm
#print axioms plane_basis
#print axioms plane_pair
#print axioms realize_observer
#print axioms observer_gap
#print axioms observer_discriminant
#print axioms norm_one_param
#print axioms norm_mul
end ObserverWigner114
