import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace RigidCovariance47
variable {K : Type} [Field K]

theorem rigid0 (a b x y z : K) (hTwo : (2 : K) ≠ 0)
  (h0 : a*x+a*y+b*z+2*x+y-6 = 0)
  (h1 : a*x+a*y+b*z+x-2 = 0)
  (h2 : a*z+b*x+b*y = 0)
  (h3 : a*x+a*y+b*z+y-2 = 0)
  (h4 : a*z+b*x+b*y-z = 0)
  (h5 : a*x+a*y+b*z-y+2 = 0)
  : x = 2 ∧ y = 2 ∧ z = 0 := by
  have hl0 : 4-2*x = 0 := by grind
  have hl1 : 4-x-y = 0 := by grind
  have hl2 : -z = 0 := by grind
  grind

theorem rigid1 (a b x y z : K) (hTwo : (2 : K) ≠ 0)
  (h0 : -a*x+a*y+b*z+2*x+y-2 = 0)
  (h1 : a*x-a*y-b*z+x-2 = 0)
  (h2 : -a*z+b*x-b*y = 0)
  (h3 : -a*x+a*y+b*z+y+2 = 0)
  (h4 : a*z-b*x+b*y-z = 0)
  (h5 : -a*x+a*y+b*z-y-2 = 0)
  : x = 2 ∧ y = -2 ∧ z = 0 := by
  have hl0 : 4-2*x = 0 := by grind
  have hl1 : 3*x+y-4 = 0 := by grind
  have hl2 : -z = 0 := by grind
  grind

theorem rigid2 (a b x y z : K) (hTwo : (2 : K) ≠ 0)
  (h0 : a*y+b*x+b*z+2*x+y-4 = 0)
  (h1 : a*x+a*z+b*y+x-2 = 0)
  (h2 : a*y+b*x+b*z = 0)
  (h3 : a*y+b*x+b*z+y = 0)
  (h4 : a*x+a*z+b*y-z+2 = 0)
  (h5 : a*y+b*x+b*z-y = 0)
  : x = 2 ∧ y = 0 ∧ z = 2 := by
  have hl0 : 4-2*x = 0 := by grind
  have hl1 : 4-2*x-y = 0 := by grind
  have hl2 : 4-x-z = 0 := by grind
  grind

theorem rigid3 (a b x y z : K) (hTwo : (2 : K) ≠ 0)
  (h0 : a*y-b*x+b*z+2*x+y-4 = 0)
  (h1 : a*x-a*z-b*y+x-2 = 0)
  (h2 : -a*y+b*x-b*z = 0)
  (h3 : a*y-b*x+b*z+y = 0)
  (h4 : -a*x+a*z+b*y-z-2 = 0)
  (h5 : a*y-b*x+b*z-y = 0)
  : x = 2 ∧ y = 0 ∧ z = -2 := by
  have hl0 : 4-2*x = 0 := by grind
  have hl1 : 2*x+y-4 = 0 := by grind
  have hl2 : x-z-4 = 0 := by grind
  grind

theorem rigid4 (a b x y z : K) (hTwo : (2 : K) ≠ 0)
  (h0 : a*x-b*y+b*z+2*x+y-2 = 0)
  (h1 : a*y-a*z-b*x+x = 0)
  (h2 : -a*y+a*z+b*x = 0)
  (h3 : a*x-b*y+b*z+y-2 = 0)
  (h4 : -a*x+b*y-b*z-z-2 = 0)
  (h5 : a*x-b*y+b*z-y+2 = 0)
  : x = 0 ∧ y = 2 ∧ z = -2 := by
  have hl0 : x = 0 := by grind
  have hl1 : 4-2*x-2*y = 0 := by grind
  have hl2 : 2*x+y-z-4 = 0 := by grind
  grind

theorem rigid5 (a b x y z : K) (hTwo : (2 : K) ≠ 0)
  (h0 : a*x+b*y+b*z+2*x+y-2 = 0)
  (h1 : a*y+a*z+b*x+x = 0)
  (h2 : a*y+a*z+b*x = 0)
  (h3 : a*x+b*y+b*z+y-2 = 0)
  (h4 : a*x+b*y+b*z-z+2 = 0)
  (h5 : a*x+b*y+b*z-y+2 = 0)
  : x = 0 ∧ y = 2 ∧ z = 2 := by
  have hl0 : -x = 0 := by grind
  have hl1 : 4-2*x-2*y = 0 := by grind
  have hl2 : 4-2*x-y-z = 0 := by grind
  grind

def Ca (x y z : K) := 2*x*x + 2*x*y
def Cx (x y z : K) := x*x+y*y-z*z
def Cy (x y z : K) := -2*y*z
def cube (x y z : K) := x*Ca x y z + y*Cx x y z + z*Cy x y z
def covariance (x y z : K) := 8-8*x-4*y+Ca x y z
theorem covTable : covariance (K:=K) 2 2 0 = 0 ∧ covariance (K:=K) 2 (-2) 0 = 0 ∧ covariance (K:=K) 2 0 2 = 0 ∧ covariance (K:=K) 2 0 (-2) = 0 ∧ covariance (K:=K) 0 2 (-2) = 0 ∧ covariance (K:=K) 0 2 2 = 0 := by
  unfold covariance Ca
  grind
theorem sumContr : 2*(Ca (K:=K) 1 1 0 + Ca (K:=K) 1 (-1) 0 + Ca (K:=K) 1 0 1 + Ca (K:=K) 1 0 (-1) + Ca (K:=K) 0 1 (-1) + Ca (K:=K) 0 1 1) = 16 ∧ 2*(Cx (K:=K) 1 1 0 + Cx (K:=K) 1 (-1) 0 + Cx (K:=K) 1 0 1 + Cx (K:=K) 1 0 (-1) + Cx (K:=K) 0 1 (-1) + Cx (K:=K) 0 1 1) = 8 ∧ 2*(Cy (K:=K) 1 1 0 + Cy (K:=K) 1 (-1) 0 + Cy (K:=K) 1 0 1 + Cy (K:=K) 1 0 (-1) + Cy (K:=K) 0 1 (-1) + Cy (K:=K) 0 1 1) = 0 := by
  unfold Ca Cx Cy
  grind
theorem covMoment (ra rx ry : K) (h2 : (2:K) ≠ 0) (h1 : ra+ry = -32) (h2a : ra-ry = -32) (h3 : rx-ry = -16) : ra = -32 ∧ rx = -16 ∧ ry = 0 := by
  grind
theorem covImpossible (h2 : (2 : K) ≠ 0) (h : 8*(-7:K)-8*(-8)-4*(-4)-32=0) : False := by
  have h8 : (8:K) = 0 := by grind
  have h4 : (2:K)*(2:K)*(2:K) = 0 := by grind
  have hn : ∀ a b : K, a ≠ 0 → b ≠ 0 → a*b ≠ 0 := by grind
  exact (hn _ _ (hn _ _ h2 h2) h2) h4
#print axioms rigid0
#print axioms rigid1
#print axioms rigid2
#print axioms rigid3
#print axioms rigid4
#print axioms rigid5
#print axioms covTable
#print axioms sumContr
#print axioms covMoment
#print axioms covImpossible
end RigidCovariance47
