import Std
open Lean.Grind
namespace YuS5TwoRatio53
attribute [local instance] Semiring.natCast
set_option warningAsError true
set_option maxHeartbeats 0

def geom {R : Type u} [CommRing R] (q : R) : Nat → R
| 0 => 1
| n+1 => 1+q*geom q n

theorem continuant_recurrence {R : Type u} [CommRing R] (q : R) (n : Nat) :
  geom q (n+2) = (1+q)*geom q (n+1)-q*geom q n := by
  simp [geom]; grind

theorem geom_identity {R : Type u} [CommRing R] (q : R) (n : Nat) :
  (q-1)*geom q n = q^(n+1)-1 := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih => simp only [geom,Semiring.pow_succ]; grind

theorem geom_at_one {R : Type u} [CommRing R] (n : Nat) :
  geom (1:R) n = Nat.cast (R := R) (n+1) := by
  induction n with
  | zero => simp [geom]; grind
  | succ n ih => simp only [geom,ih,Semiring.natCast_succ]; grind

theorem geometric_zero {R : Type u} [Field R] (q : R) (n : Nat) (hq : q ≠ 1) :
  geom q n = 0 ↔ q^(n+1)=1 := by
  have h := geom_identity q n
  constructor <;> intro hh <;> grind

-- Balanced length-six strings: total ten variables, old degree four.
theorem long_witness {R : Type u} [CommRing R] (x y q : R)
    (hx : x^6=0) (hy : y^6=0) (hq : q*q+q+1=0) :
    (x+y)*(q*x+y)*(y^4-(1+q)*x*y^3-x^3*y+(1+q)*x^4)=0 := by grind

-- Balanced length-three strings, plus disjoint pair differences.
theorem short_witness {R : Type u} [CommRing R] (x y q : R)
    (hx : x^3=0) (hy : y^3=0) (hq : q*q+q+1=0) :
    (x+y)*(q*x+y)*(y-(1+q)*x)=0 := by grind

theorem append_pair {R : Type u} [CommRing R] (u v f a b r s : R)
    (hf : u*v*f=0) (hr : r*r=0) (hs : s*s=0) :
    (u+a*(r+s))*(v+b*(r+s))*(f*(r-s))=0 := by grind

-- The exact n=11 witness when deleting from the odd group. Four retained
-- variables give the short witness; the remaining six are three pairs.
theorem short_three_pairs {R : Type u} [CommRing R]
    (x y q r s t w z h : R)
    (hx : x^3=0) (hy : y^3=0) (hq : q*q+q+1=0)
    (hr : r*r=0) (hs : s*s=0) (ht : t*t=0) (hw : w*w=0)
    (hz : z*z=0) (hh : h*h=0) :
    (x+y+(r+s)+(t+w)+(z+h))*(q*x+y+q*(r+s)+q*(t+w)+(z+h))*
      ((y-(1+q)*x)*(r-s)*(t-w)*(z-h))=0 := by
  have h0 := short_witness x y q hx hy hq
  have h1 := append_pair (x+y) (q*x+y) (y-(1+q)*x) 1 q r s h0 hr hs
  simp only [Semiring.one_mul] at h1
  have h2 := append_pair (x+y+(r+s)) (q*x+y+q*(r+s)) ((y-(1+q)*x)*(r-s)) 1 q t w h1 ht hw
  simp only [Semiring.one_mul] at h2
  have h3 := append_pair (x+y+(r+s)+(t+w)) (q*x+y+q*(r+s)+q*(t+w))
    ((y-(1+q)*x)*(r-s)*(t-w)) 1 1 z h h2 hz hh
  simpa only [Semiring.one_mul] using h3

#print axioms continuant_recurrence
#print axioms geom_identity
#print axioms geom_at_one
#print axioms geometric_zero
#print axioms long_witness
#print axioms short_witness
#print axioms append_pair
#print axioms short_three_pairs
end YuS5TwoRatio53
