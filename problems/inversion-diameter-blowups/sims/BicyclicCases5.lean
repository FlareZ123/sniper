import Std
namespace BicyclicCases5

-- Sorted lengths of three paths in a simple theta core. At most one
-- path has length one, and their sum minus one is the number of vertices.
theorem thetaLengths (a b c : Nat)
    (ha : 1 ≤ a) (hb : 2 ≤ b) (hab : a ≤ b) (hbc : b ≤ c)
    (hsize : a+b+c ≤ 8) :
    (a,b,c) = (1,2,2) ∨ (a,b,c) = (1,2,3) ∨ (a,b,c) = (1,2,4) ∨
    (a,b,c) = (1,2,5) ∨ (a,b,c) = (1,3,3) ∨ (a,b,c) = (1,3,4) ∨
    (a,b,c) = (2,2,2) ∨ (a,b,c) = (2,2,3) ∨ (a,b,c) = (2,2,4) ∨
    (a,b,c) = (2,3,3) := by
  simp only [Prod.mk.injEq]
  omega

-- Two simple cycles meeting at one vertex.
theorem figureLengths (p q : Nat) (hp : 3 ≤ p) (hpq : p ≤ q) (hsize : p+q ≤ 8) :
    (p,q) = (3,3) ∨ (p,q) = (3,4) ∨ (p,q) = (3,5) ∨ (p,q) = (4,4) := by
  simp only [Prod.mk.injEq]
  omega

-- Two disjoint simple cycles joined by a path of positive length.
theorem barbellLengths (p q l : Nat) (hp : 3 ≤ p) (hpq : p ≤ q) (hl : 1 ≤ l)
    (hsize : p+q+l ≤ 8) :
    (p,q,l) = (3,3,1) ∨ (p,q,l) = (3,3,2) ∨ (p,q,l) = (3,4,1) := by
  simp only [Prod.mk.injEq]
  omega

-- Suppression of degree-two chains in the connected two-branch kernel:
-- equal degree equations force equal loop counts (0 or 1).
theorem degreeThreeKernel (l₁ l₂ k : Nat) (hk : 1 ≤ k)
    (h₁ : 2*l₁+k = 3) (h₂ : 2*l₂+k = 3) :
    (l₁,l₂,k) = (0,0,3) ∨ (l₁,l₂,k) = (1,1,1) := by
  simp only [Prod.mk.injEq]
  omega

-- A connected nonforest, nonunicyclic component with at most eight
-- edges and at least seven vertices must have exactly seven vertices,
-- eight edges (cyclomatic number at least two).
theorem minimalBicyclic (n m : Nat) (hn : 7 ≤ n) (hm : m ≤ 8) (hcycle : n+1 ≤ m) :
    n = 7 ∧ m = 8 := by omega

#print axioms thetaLengths
#print axioms figureLengths
#print axioms barbellLengths
#print axioms degreeThreeKernel
#print axioms minimalBicyclic
end BicyclicCases5
