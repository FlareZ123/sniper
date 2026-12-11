import Std
namespace EnColContinuant4

def p (a z : Int) : Nat -> Int
  | 0 => 1
  | 1 => a
  | n+2 => a * p a z (n+1) - z * p a z n

theorem wronskian_step (a z u v : Int) :
    (a*v-z*u)^2 - v*(a*(a*v-z*u)-z*v) = z*(v^2-u*(a*v-z*u)) := by
  grind

theorem wronskian (a z : Int) (n : Nat) :
    p a z (n+1)^2 - p a z n * p a z (n+2) = z^(n+1) := by
  induction n with
  | zero => simp [p]; grind
  | succ n ih =>
    change p a z (n+2)^2 - p a z (n+1) * p a z (n+3) = z^(n+2)
    rw [show p a z (n+3) = a*p a z (n+2)-z*p a z (n+1) by rfl]
    rw [show p a z (n+2) = a*p a z (n+1)-z*p a z n by rfl]
    rw [wronskian_step]
    rw [← show p a z (n+2) = a*p a z (n+1)-z*p a z n by rfl]
    rw [ih]
    simp [Int.pow_succ, Int.mul_comm]

/-- The determinant's scalar zero identity, independent of matrix machinery. -/
theorem root_algebra (q z t u v : Int)
    (hr : z*v=(1+z-q*t*z^2)*v-z*u)
    (hw : v^2-u*(z*v)=t) : t*(q*z^2*v^2)=t := by
  have h : v-z*u=q*t*z^2*v := by grind
  calc
    t*(q*z^2*v^2) = v*(q*t*z^2*v) := by grind
    _ = v*(v-z*u) := by rw [← h]
    _ = t := by grind

def aa (q z : Int) (n : Nat) : Int := 1+z-q*z^(n+2)
def dd (q z : Int) (n : Nat) : Int := p (aa q z n) z (n+1)-z*p (aa q z n) z n

/-- n=k-1. Every nonzero determinant root obeys q z^2 p_(k-1)^2=1. -/
theorem determinant_root (q z : Int) (n : Nat) (hz : z ≠ 0)
    (hd : dd q z n=0) : q*z^2*(p (aa q z n) z n)^2=1 := by
  cases n with
  | zero => simp [dd, aa, p] at hd ⊢; grind
  | succ n =>
    let a := aa q z (n+1)
    let u := p a z n
    let v := p a z (n+1)
    have he : p a z (n+2)=z*v := by
      change p a z (n+2)-z*v=0 at hd
      omega
    have ha : a = 1+z-q*z^(n+1)*z^2 := by
      unfold a aa
      rw [show n+1+2=n+1+2 by rfl, Int.pow_add]
      grind
    have hr : z*v=(1+z-q*z^(n+1)*z^2)*v-z*u := by
      rw [← he, ← ha]
      rfl
    have hw := wronskian a z n
    change v^2-u*p a z (n+2)=z^(n+1) at hw
    rw [he] at hw
    have h := root_algebra q z (z^(n+1)) u v hr hw
    change q*z^2*v^2=1
    apply Int.eq_of_mul_eq_mul_left (Int.pow_ne_zero hz)
    simpa using h

/-- The cancellation obstruction for all integer evaluations. The underlying
    identity is polynomial; the manuscript treats arbitrary complex weights. -/
theorem unequal_no_common_root (x y z : Int) (n : Nat) (hz : z ≠ 0)
    (hd : dd (x*y) z n=0)
    (hb : x+y+2*(x*y)*z*p (aa (x*y) z n) z n=0) : x=y := by
  let v := p (aa (x*y) z n) z n
  have hq := determinant_root (x*y) z n hz hd
  change (x*y)*z^2*v^2=1 at hq
  change x+y+2*(x*y)*z*v=0 at hb
  have he : x+y= -2*(x*y)*z*v := by grind
  have hs : (x+y)^2=4*x*y := by
    calc
      (x+y)^2 = (-2*(x*y)*z*v)^2 := by rw [he]
      _ = 4*x*y*((x*y)*z^2*v^2) := by grind
      _ = 4*x*y := by rw [hq]; simp
  have hzero : (x-y)*(x-y)=0 := by grind
  rcases Int.mul_eq_zero.mp hzero with h | h <;> omega

#print axioms wronskian_step
#print axioms wronskian
#print axioms root_algebra
#print axioms determinant_root
#print axioms unequal_no_common_root
end EnColContinuant4
