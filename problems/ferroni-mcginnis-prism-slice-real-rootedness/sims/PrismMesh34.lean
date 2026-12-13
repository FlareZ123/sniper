import Std

-- Use scaled variables B=2*k-C=2K, C=sum capacities and S=sum squares.
-- These are exactly the discriminant numerators in the manuscript.
theorem cubicDiscIdentity (B C S : Int) :
    (4*B+C)^2 - 12*(B^2+S) = 4*B^2+8*B*C+C^2-12*S := by
  grind

-- Correct common-denominator form of the q=2 discriminant:
-- 36*disc = 9*B^2+18*B*C+C^2-24*S.
theorem quadraticDiscIdentity (B C S : Int) :
    (9*B+C)^2 - 24*(3*B^2+S) = 9*B^2+18*B*C+C^2-24*S := by
  grind

-- K>=C/2 (B>=C), S<=C^2, hence discriminants are positive when C>0.
theorem quadraticDiscLower (B C S : Int) (hC : 0 < C) (hB : C <= B)
    (hS : S <= C^2) : 0 < 9*B^2+18*B*C+C^2-24*S := by
  have h1 : 0 <= B-C := by omega
  have h2 : 0 <= B+C := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 := Int.mul_nonneg h1 (Int.le_of_lt hC)
  have h5 : 0 < C*C := Int.mul_pos hC hC
  grind

theorem cubicDiscLower (B C S : Int) (hC : 0 < C) (hB : C <= B)
    (hS : S <= C^2) : 0 < 4*B^2+8*B*C+C^2-12*S := by
  have h1 : 0 <= B-C := by omega
  have h2 : 0 <= B+C := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 := Int.mul_nonneg h1 (Int.le_of_lt hC)
  have h5 : 0 < C*C := Int.mul_pos hC hC
  grind

-- The endpoint lower bound 4*((K-1)*(K-3)-C/4) is
-- (B-2)*(B-6)-C, where B=2K.
theorem endpointLargeC (B C : Int) (hC : 8 <= C) (hB : C <= B) :
    0 <= (B-2)*(B-6)-C := by
  have h1 : 0 <= B-C := by omega
  have h2 : 0 <= B+C-8 := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : 0 <= C-8 := by omega
  have h5 : 0 <= C-1 := by omega
  have h6 := Int.mul_nonneg h4 h5
  grind

theorem endpointSmallC (B C : Int) (hB : 8 <= B) (hC : C <= 7) :
    0 <= (B-2)*(B-6)-C := by
  have h1 : 0 <= B-8 := by omega
  have h2 : 0 <= B := by omega
  have h3 := Int.mul_nonneg h1 h2
  grind

#print axioms quadraticDiscIdentity
#print axioms cubicDiscIdentity
#print axioms quadraticDiscLower
#print axioms cubicDiscLower
#print axioms endpointLargeC
#print axioms endpointSmallC
