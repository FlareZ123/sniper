import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace RankThreeSwapUniform41
variable {R : Type} [CommRing R]
abbrev V3 (R : Type) := R × R × R

def S (a b c : V3 R) : R :=
  2*a.1*b.1*c.1 + a.1*b.1*c.2.1 + a.1*b.2.1*c.1 + a.2.1*b.1*c.1 +
  a.2.1*b.2.1*c.2.1 - a.2.1*b.2.2*c.2.2 - a.2.2*b.2.1*c.2.2 - a.2.2*b.2.2*c.2.1

def add (a b : V3 R) : V3 R := (a.1+b.1,a.2.1+b.2.1,a.2.2+b.2.2)
def sub (a b : V3 R) : V3 R := (a.1-b.1,a.2.1-b.2.1,a.2.2-b.2.2)

def det (a b c d e f g h i : R) : R := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
def contractionDet (v : V3 R) : R :=
  det (2*v.1+v.2.1) v.1 0 v.1 v.2.1 (-v.2.2) 0 (-v.2.2) (-v.2.1)

def singletons (R : Type) [CommRing R] : List (V3 R) :=
  [(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(0,1,-1),(0,1,1)]

theorem singletonDeterminants : (singletons R).map contractionDet = [-2,-2,-2,-2,-2,-2] := by
  simp [singletons, contractionDet, det]; grind

theorem sharedFactor (H x y z : R) :
    (H*(y+z))*(x+z) = (H*(x+z))*(y+z) := by grind

theorem swapDifference (x y z w t : V3 R) :
    S (add x z) (sub y w) t - S (add x y) (sub z w) t =
      S (add x w) (sub y z) t := by simp [S, add, sub]; grind

theorem doubleSingleton (x y z t : V3 R) :
    S (add x x) (sub y z) t = 2*S x (sub y z) t := by simp [S, add, sub]; grind

theorem cancelTwo (u x : R) (hu : 2*u=1) (hx : 2*x=0) : x=0 := by
  calc
    x = (2*u)*x := by rw [hu]; grind
    _ = u*(2*x) := by grind
    _ = 0 := by rw [hx]; grind

theorem triangleContradiction (a b l m n u : R) (hu : 2*u=1) (h01 : (1:R) ≠ 0)
    (_h1 : -a=l) (h2 : 1-b=0) (h3 : 1-a=0) (_h4 : -b=m)
    (h5 : 1=n*a) (h6 : -1=n*b) : False := by
  have hA : a=1 := by grind
  have hB : b=1 := by grind
  have hN : n=1 := by grind
  have htwo : 2*(1:R)=0 := by grind
  have hz := cancelTwo u 1 hu htwo
  grind
#print axioms singletonDeterminants
#print axioms sharedFactor
#print axioms swapDifference
#print axioms doubleSingleton
#print axioms cancelTwo
#print axioms triangleContradiction
end RankThreeSwapUniform41
