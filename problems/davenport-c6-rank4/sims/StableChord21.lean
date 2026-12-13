import Lean
open Lean.Grind
set_option maxHeartbeats 0
namespace StableChord21
variable {R : Type} [CommRing R]

-- These identities do not cancel a factor in the truncated ring.
theorem commonThird (f g e x y z : R)
    (hf : f = e*(y+z)) (hg : g = e*(x+z)) :
    (f-g)*z = g*y-f*x := by grind

theorem chordAnnihilator (f g x y z t : R)
    (h1 : (f-g)*z = g*y-f*x)
    (h2 : (f-g)*t = g*y-f*x) :
    (f-g)*(z-t)=0 := by grind

theorem chordSquare (f g e x y z w : R)
    (hf : f=e*(y+z)) (hg : g=e*(x+z))
    (h : (f-g)*w=0) : f*(y-x)*w=0 := by grind

theorem chordGood (f g e x y z w : R)
    (hf : f=e*(y+z)) (hg : g=e*(x+z))
    (h : (f-g)*(y-z)=0) :
    f*(y-x)*w = 2*((f-g)*z*w) := by grind

-- Symmetric finite differences of even quartics.
variable {K : Type} [Field K]
theorem evenQuarticDifference (a b c t h : K) :
    (a*(t+h)^4+b*(t+h)^2+c) -
      (a*(t-h)^4+b*(t-h)^2+c) =
    8*a*t^3*h + 8*a*t*h^3 + 4*b*t*h := by grind

theorem pairSumIndependent (x y z : K)
    (h2 : Not ((2 : K) = 0))
    (hxy : x+y=0) (hxz : x+z=0) (hyz : y+z=0) :
    x=0 /\ y=0 /\ z=0 := by grind

theorem commonProductLine (a b c d : K)
    (h1 : b*d=0) (h2 : a*d+b*c=0)
    (h3 : Not (a=0 /\ b=0)) (h4 : Not (c=0 /\ d=0)) :
    b=0 /\ d=0 := by grind

theorem independentPairLine (r s : K)
    (h1 : r=0) (h2 : s=0) : r=0 /\ s=0 := by grind

theorem spareMajority (n : Nat) (hn : 5 <= n) :
    1 <= n-4 /\ 2 <= n-3 := by omega

#print axioms commonThird
#print axioms chordAnnihilator
#print axioms chordSquare
#print axioms chordGood
#print axioms evenQuarticDifference
#print axioms pairSumIndependent
#print axioms commonProductLine
#print axioms independentPairLine
#print axioms spareMajority
end StableChord21
