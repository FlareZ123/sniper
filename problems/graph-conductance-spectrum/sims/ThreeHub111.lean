import Std
namespace ThreeHub111

def lower (a c z : Int) : Int := (2*c+2*z-5*a+2)/3
def upper (b c z : Int) : Int := (5*b+8*z-2*c)/12
def lowOne (a b c z q : Int) : Prop :=
  0 ≤ q ∧ q ≤ z ∧ 2*(c+z+q) ≤ 5*(a+q) ∧
  2*(c+z+q) ≤ 5*(b+2*(z-q))

theorem low_iff (a b c z : Int) :
    (∃ q, lowOne a b c z q) ↔
    lower a c z ≤ upper b c z ∧ lower a c z ≤ z ∧ 0 ≤ upper b c z ∧ 0 ≤ z := by
  constructor
  · rintro ⟨q,h⟩
    unfold lowOne lower upper at *
    omega
  · rintro ⟨h1,h2,h3,h4⟩
    refine ⟨max 0 (lower a c z), ?_⟩
    unfold lowOne lower upper at *
    omega

theorem lower_shift (a c z t : Int) : lower a c (z+3*t) = lower a c z+2*t := by
  unfold lower
  omega

theorem upper_shift (b c z t : Int) : upper b c (z+3*t) = upper b c z+2*t := by
  unfold upper
  omega

theorem onset (a b c z t : Int) (hz : 0 ≤ z) (ht : 0 ≤ t) :
    (∃ q, lowOne a b c (z+3*t) q) ↔
    lower a c z ≤ upper b c z ∧ lower a c z-z ≤ t ∧ -upper b c z ≤ 2*t := by
  rw [low_iff, lower_shift, upper_shift]
  omega

theorem low_persists (a b c z q : Int) (h : lowOne a b c z q) :
    lowOne a b c (z+3) (q+2) := by
  unfold lowOne at *
  omega

def lowZero (a b c z q : Int) : Prop :=
  0 ≤ q ∧ q ≤ z ∧ 2*(c+3*q) ≤ 5*a ∧
  2*(c+3*q) ≤ 5*(b+3*(z-q))

theorem zero_iff (a b c z : Int) (hz : 0 ≤ z) :
    (∃ q, lowZero a b c z q) ↔ 2*c ≤ 5*a ∧ 2*c ≤ 5*(b+3*z) := by
  constructor
  · rintro ⟨q,h⟩
    unfold lowZero at h
    omega
  · intro h
    refine ⟨0, ?_⟩
    unfold lowZero
    omega

theorem zero_onset (a b c z t : Int) (hz : 0 ≤ z) (ht : 0 ≤ t) :
    (∃ q, lowZero a b c (z+3*t) q) ↔
    2*c ≤ 5*a ∧ 2*c-5*b-15*z ≤ 45*t := by
  rw [zero_iff _ _ _ _ (by omega)]
  omega

#print axioms low_iff
#print axioms lower_shift
#print axioms upper_shift
#print axioms onset
#print axioms low_persists
#print axioms zero_iff
#print axioms zero_onset
end ThreeHub111
