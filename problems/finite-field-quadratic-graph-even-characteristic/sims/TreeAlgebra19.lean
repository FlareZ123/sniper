import Std
open Lean.Grind
namespace TreeAlgebra19

theorem mobius_AS {K : Type} [Field K] (h c : K)
    (h2 : (2 : K) = 0) (hd : 1+(1+c)*h ≠ 0) :
    let k := c*h/(1+(1+c)*h)
    k*k+k = c*(h*h+h)/(1+(1+c)*h)^2 := by
  dsimp
  grind

theorem AS_shift {K : Type} [Field K] (h k a s : K)
    (h2 : (2 : K) = 0) (hs : s*s=a) (he : h*h+h=a*(k*k+k)) :
    let v := h+s*k
    v*v+v = (a+s)*k := by
  dsimp
  grind

theorem shift_coefficient {K : Type} [Field K] (a s : K)
    (h2 : (2 : K) = 0) (hs : s*s=a) (ha : a ≠ 0) (ha1 : a ≠ 1) :
    a+s ≠ 0 := by grind

theorem quadratic_chord {K : Type} [Field K] (u c : K)
    (h2 : (2 : K) = 0) (hu : u ≠ 0) (hc : c ≠ 0) :
    let z := u+u⁻¹
    let w := c*u+c⁻¹*u⁻¹
    let b := c+c⁻¹
    z*z+b*z*w+w*w = b*b := by
  dsimp
  grind

theorem chord_roots {K : Type} [Field K] (u c y : K)
    (h2 : (2 : K) = 0) (hu : u ≠ 0) (hc : c ≠ 0)
    (he : (u+u⁻¹)*(u+u⁻¹)+(c+c⁻¹)*(u+u⁻¹)*y+y*y=(c+c⁻¹)*(c+c⁻¹)) :
    y=c*u+c⁻¹*u⁻¹ ∨ y=c⁻¹*u+c*u⁻¹ := by
  have h : (y+(c*u+c⁻¹*u⁻¹))*(y+(c⁻¹*u+c*u⁻¹))=0 := by grind
  grind

theorem simple_pole_not_even (v : Int) (_h : v < 0) : 2*v ≠ -1 := by omega

theorem tree_parity (h l v : Nat) (hl : l%2=1) (hv : v=(l-1)*h+1) (hp : v%2=h%2) : h%2=1 := by
  have hh : (l-1)%2=0 := by omega
  rw [hv, Nat.add_mod, Nat.mul_mod,hh] at hp
  simp at hp
  exact hp.symm

#print axioms mobius_AS
#print axioms AS_shift
#print axioms shift_coefficient
#print axioms quadratic_chord
#print axioms chord_roots
#print axioms simple_pole_not_even
#print axioms tree_parity
end TreeAlgebra19
namespace TreeAlgebra19

def twistedQ {K : Type} [Field K] (a x y : K) := x*x+a*x*y+a*a*y*y

theorem twistedQ_factor {K : Type} [Field K] (a x y : K)
    (h2 : (2 : K) = 0) (ha : a*a+a+1=0) :
    twistedQ a x y = (x+y)*(x+y)+a*y*(x+y) := by
  unfold twistedQ
  grind

theorem no_one_step {K : Type} [Field K] (a x : K)
    (h2 : (2 : K) = 0) (ha : a*a+a+1=0) : twistedQ a x x ≠ 1 := by
  unfold twistedQ
  grind

theorem no_two_same {K : Type} [Field K] (a x y : K)
    (h2 : (2 : K) = 0) (ha : a*a+a+1=0) :
    ¬ (twistedQ a x y=1 ∧ twistedQ a y x=1) := by
  intro h
  have ha0 : a ≠ 0 := by grind
  have hxy : a*(x+y)*(x+y)=0 := by unfold twistedQ at h; grind
  have he : x=y := by grind
  exact no_one_step a x h2 ha (by grind)

theorem no_two_mixed {K : Type} [Field K] (a x y : K)
    (h2 : (2 : K) = 0) (ha : a*a+a+1=0) :
    ¬ (twistedQ a x y=1 ∧ twistedQ (a*a) y x=1) := by
  intro h
  have ha1 : a ≠ 1 := by grind
  have hh : a*twistedQ a x y=twistedQ (a*a) y x := by unfold twistedQ; grind
  grind

theorem no_three_same {K : Type} [Field K] (a x y z : K)
    (h2 : (2 : K) = 0) (ha : a*a+a+1=0) :
    ¬ (twistedQ a x y=1 ∧ twistedQ a y z=1 ∧ twistedQ a z x=1) := by
  intro ⟨hxy,hyz,hzx⟩
  let s := x+y
  let t := y+z
  have ha0 : a ≠ 0 := by grind
  have hx : x=y+s := by dsimp [s]; grind
  have hz : z=y+t := by dsimp [t]; grind
  have h1 : s*s+a*y*s=1 := by rw [twistedQ_factor a x y h2 ha] at hxy; exact hxy
  have h2' : a*a*t*t+a*y*t=1 := by rw [twistedQ_factor a y z h2 ha] at hyz; grind
  have h3 : a*a*s*s+t*t+a*y*(s+t)+a*s*t=1 := by
    rw [twistedQ_factor a z x h2 ha] at hzx
    grind
  have hsum : (s+a*t)*(s+a*a*t)=a*a := by grind
  have he : s+t=s*t*(s+a*a*t) := by grind
  have hm : (s+t)*(s+a*t)=a*a*s*t := by grind
  have hsq : (s+a*a*t)*(s+a*a*t)=0 := by grind
  have hzero : s+a*a*t=0 := by grind
  grind

theorem no_three_mixed {K : Type} [Field K] (a x y z : K)
    (h2 : (2 : K) = 0) (ha : a*a+a+1=0) :
    ¬ (twistedQ a x y=1 ∧ twistedQ a y z=1 ∧ twistedQ (a*a) z x=1) := by
  intro ⟨hxy,hyz,hzx⟩
  let s := x+y
  let t := y+z
  have ha0 : a ≠ 0 := by grind
  have ha1 : a ≠ 1 := by grind
  have hx : x=y+s := by dsimp [s]; grind
  have hz : z=y+t := by dsimp [t]; grind
  have h1 : s*s+a*y*s=1 := by rw [twistedQ_factor a x y h2 ha] at hxy; exact hxy
  have h2' : a*a*t*t+a*y*t=1 := by rw [twistedQ_factor a y z h2 ha] at hyz; grind
  have ha' : (a*a)*(a*a)+(a*a)+1=0 := by grind
  have h3 : a*s*s+t*t+a*a*y*(s+t)+a*a*s*t=1 := by
    rw [twistedQ_factor (a*a) z x h2 ha'] at hzx
    grind
  have hst : s*t=a := by grind
  have he : s+t=s*t*(s+a*a*t) := by grind
  have hszero : (1+a)*s=0 := by grind
  grind

#print axioms twistedQ_factor
#print axioms no_one_step
#print axioms no_two_same
#print axioms no_two_mixed
#print axioms no_three_same
#print axioms no_three_mixed
end TreeAlgebra19
