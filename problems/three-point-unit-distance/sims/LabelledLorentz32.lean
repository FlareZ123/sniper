import Std

open Lean.Grind

-- Algebraic kernels for labelled reciprocal conics. Topology, ordered-real
-- geometry, incidence theorems and Galois correspondence remain in prose.

def lorentzQ [CommRing R] (x y z t : R) : R := x*x+y*y+z*z-t*t

def lorentzB [CommRing R] (x y z t a b c s : R) : R := x*a+y*b+z*c-t*s

theorem lorentzShift [CommRing R] (x y z t a b c s : R) :
    lorentzQ (x+a) (y+b) (z+c) (t+s) =
      lorentzQ x y z t + 2*lorentzB x y z t a b c s + lorentzQ a b c s := by
  simp [lorentzQ, lorentzB]
  grind

theorem unitLorentzDifference [CommRing R] (x y z t a b c s : R)
    (hx : lorentzQ x y z t = 1) (ha : lorentzQ a b c s = 1)
    (h : lorentzB x y z t a b c s = 1) :
    lorentzQ (x-a) (y-b) (z-c) (t-s) = 0 := by
  simp [lorentzQ, lorentzB] at *
  grind

theorem orthogonalNullIdentity [CommRing R] (x y z t a b c s : R)
    (hx : lorentzQ x y z t = 0) (ha : lorentzQ a b c s = 0)
    (h : lorentzB x y z t a b c s = 0) :
    (s*x-t*a)^2+(s*y-t*b)^2+(s*z-t*c)^2 = 0 := by
  simp [lorentzQ, lorentzB] at *
  have he : x*x+y*y+z*z = t*t := by grind
  have hf : a*a+b*b+c*c = s*s := by grind
  have hg : x*a+y*b+z*c = t*s := by grind
  calc
    _ = s*s*(x*x+y*y+z*z)+t*t*(a*a+b*b+c*c)-2*s*t*(x*a+y*b+z*c) := by grind
    _ = 0 := by rw [he,hf,hg]; grind

theorem threeCollinearConjugates [Field R] (a b q t : R)
    (ha : a ≠ 0) (hb : b ≠ 0) (hab : a ≠ b)
    (h1 : a*t+a*a*q=0) (h2 : b*t+b*b*q=0) : q=0 ∧ t=0 := by
  have ha1 : a*(t+a*q)=0 := by grind
  have hb1 : b*(t+b*q)=0 := by grind
  have ha2 : t+a*q=0 := by grind
  have hb2 : t+b*q=0 := by grind
  have h3 : (a-b)*q=0 := by grind
  have h4 : a-b ≠ 0 := by grind
  have h5 : q=0 := by grind
  exact ⟨h5,by grind⟩

theorem tangentInverseIdentity [CommRing R] (r s d : R) :
    (r-1)*(s-1)-(d-1)^2 = r*s-d*d-(r+s-2*d) := by grind

theorem quadricNormalization [Field R] (r a : R) (ha : a ≠ 0)
    (h : a*a = r-1) : r/(a*a)-1/(a*a)=1 := by
  have h0 : a*a ≠ 0 := by grind
  have h1 : r=1+a*a := by grind
  rw [h1]
  grind

theorem nestedConicThreshold : (1:Rat) + (4:Rat)/9 * ((3:Rat)/4) = 4/3 := by grind

theorem nestedConicSlack : (1:Rat) + (4:Rat)/9 * ((2:Rat)/3) < 4/3 := by grind

theorem sameLiftThreshold : (1:Rat) + (1:Rat)/2 * ((2:Rat)/3) = 4/3 := by grind

#print axioms lorentzShift
#print axioms unitLorentzDifference
#print axioms orthogonalNullIdentity
#print axioms threeCollinearConjugates
#print axioms tangentInverseIdentity
#print axioms quadricNormalization
#print axioms nestedConicThreshold
#print axioms nestedConicSlack
#print axioms sameLiftThreshold
