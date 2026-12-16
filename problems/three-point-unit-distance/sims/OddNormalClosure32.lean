import Std

open Lean.Grind

-- The degree-tower filter used for odd-degree coordinates.
-- The Galois restriction/normal-closure facts remain in the manuscript.

theorem oddDivisorOfFour (d k : Nat) (hd : k ∣ d) (h4 : k ∣ 4)
    (ho : d % 2 = 1) : k = 1 := by
  have hk : k ≤ 4 := Nat.le_of_dvd (by decide) h4
  have hp : k ≠ 0 := by
    intro h
    subst k
    simp at h4
  have h : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 := by omega
  rcases h with h | h | h | h
  · exact h
  · subst k
    have hz := Nat.mod_eq_zero_of_dvd hd
    omega
  · subst k
    have hz := Nat.mod_eq_zero_of_dvd h4
    omega
  · subst k
    have h2 : 2 ∣ d := Nat.dvd_trans (by decide : 2 ∣ 4) hd
    have hz := Nat.mod_eq_zero_of_dvd h2
    omega

theorem twoStepLiftFilter (d k r s : Nat)
    (hr : r = 1 ∨ r = 2) (hs : s = 1 ∨ s = 2)
    (hdiv : k ∣ r*s) (hd : k ∣ d) (ho : d % 2 = 1) : k = 1 := by
  have h4 : r*s ∣ 4 := by
    rcases hr with hr | hr <;> rcases hs with hs | hs <;> simp [hr,hs] <;> decide
  exact oddDivisorOfFour d k hd (Nat.dvd_trans hdiv h4) ho

theorem oddDivisorOfTwo (d k : Nat) (hd : k ∣ d) (h2 : k ∣ 2)
    (ho : d % 2 = 1) : k = 1 :=
  oddDivisorOfFour d k hd (Nat.dvd_trans h2 (by decide)) ho

theorem stereoNumerator [CommRing R] (s t : R) :
    (2*s)^2 + (2*t)^2 + (1-s*s-t*t)^2 = (1+s*s+t*t)^2 := by grind

theorem stereoRecover [Field R] (s t x z : R)
    (h : x*(1+s*s+t*t)=2*s)
    (h' : z*(1+s*s+t*t)=1-s*s-t*t)
    (hn : 1+s*s+t*t ≠ 0) : x=s*(1+z) := by
  have h0 : (x-s*(1+z))*(1+s*s+t*t)=0 := by grind
  grind

theorem diameterBallIdentity [CommRing R] (x y z a b c : R) :
    (2*x-a)^2+(2*y-b)^2+(2*z-c)^2 - (a*a+b*b+c*c) =
      4*(x*(x-a)+y*(y-b)+z*(z-c)) := by grind

#print axioms oddDivisorOfFour
#print axioms twoStepLiftFilter
#print axioms oddDivisorOfTwo
#print axioms stereoNumerator
#print axioms stereoRecover
#print axioms diameterBallIdentity
