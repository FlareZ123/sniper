import Std

namespace OffRaySecondA2

-- The exact valuation test after dividing the hom count by 2^(3*d).
def offTwo (n : Int) : Prop := n % 8 = 4

theorem residue_linear (x a b : Int) (hx : x % 8 = 0) :
    (a*x + b) % 8 = b % 8 := by
  rw [Int.add_emod, Int.mul_emod, hx]
  simp

theorem residue_square (x : Int) (hx : x % 8 = 0) :
    (x*x) % 8 = 0 := by
  rw [Int.mul_emod, hx]
  simp

-- Good-tuple polynomial divided by X, X=2^d. The index k counts
-- permitted cyclic order-four subgroups in the proper-subgroup case.
theorem cyclic_quotient (x : Int) (hx : x % 8 = 0) :
    ¬offTwo 1 ∧ ¬offTwo x ∧ ¬offTwo (x*x) := by
  simp [offTwo, hx, residue_square x hx]

theorem abelian_42_quotient (x k : Int) (hx : x % 8 = 0)
    (hk0 : 0 ≤ k) (hk2 : k ≤ 2) :
    ¬offTwo ((1+k)*x-k) := by
  unfold offTwo
  have h : ((1+k)*x-k) % 8 = (-k) % 8 := by
    rw [show (1+k)*x-k = (1+k)*x+(-k) by omega]
    exact residue_linear x (1+k) (-k) hx
  rw [h]
  omega

theorem dihedral_quotient (x k : Int) (hx : x % 8 = 0)
    (hk0 : 0 ≤ k) (hk1 : k ≤ 1) :
    ¬offTwo ((2+k)*x-(1+k)) := by
  unfold offTwo
  have h : ((2+k)*x-(1+k)) % 8 = (-(1+k)) % 8 := by
    rw [show (2+k)*x-(1+k) = (2+k)*x+(-(1+k)) by omega]
    exact residue_linear x (2+k) (-(1+k)) hx
  rw [h]
  omega

theorem quaternion_quotient (x k : Int) (hx : x % 8 = 0)
    (hk0 : 0 ≤ k) (hk3 : k ≤ 3) :
    ¬offTwo (k*x+1-k) := by
  unfold offTwo
  have h : (k*x+1-k) % 8 = (1-k) % 8 := by
    rw [show k*x+1-k = k*x+(1-k) by omega]
    exact residue_linear x k (1-k) hx
  rw [h]
  omega

-- Gaussian a=4 has zero/even fibres totaling X^5, and surjective
-- fibres 4*X^3*(X-1); after dividing X^3 it is X^2+4*(X-1).
theorem gaussian_attains (x : Int) (hx : x % 8 = 0) :
    offTwo (x*x+4*(x-1)) := by
  unfold offTwo
  have h : (x*x+4*(x-1)) % 8 = 4 := by
    rw [Int.add_emod, residue_square x hx, Int.mul_emod]
    have hx1 : (x-1) % 8 = 7 := by omega
    rw [hx1]
    decide
  exact h

#print axioms residue_linear
#print axioms residue_square
#print axioms cyclic_quotient
#print axioms abelian_42_quotient
#print axioms dihedral_quotient
#print axioms quaternion_quotient
#print axioms gaussian_attains
end OffRaySecondA2
