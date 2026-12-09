import Std

/-! Scalar certificates for the odd order-three pair obstruction.
The Fourier expansions, finite abelian groups and coefficient estimates
are proved in the accompanying manuscript, not formalized here. -/
namespace OddThreePair18

-- The exact three-cycle comparison forcing H to be constant on an affine line.
theorem affineLineConstant (p0 p1 p2 h0 h1 h2 c d : Rat)
    (a0 : p0 + c + h1 = 0) (a1 : p1 + c + h2 = 0)
    (a2 : p2 + c + h0 = 0) (b0 : p0 + d + h2 = 0)
    (b1 : p1 + d + h0 = 0) (b2 : p2 + d + h1 = 0) :
    h0 = h1 ∧ h1 = h2 := by grind

-- With a constant sum-term, the three off-diagonal zeroes imply all diagonal zeroes.
theorem triangleDiagonal (u0 u1 u2 h : Rat)
    (a : u0 + u1 + h = 0) (b : u1 + u2 + h = 0)
    (c : u2 + u0 + h = 0) :
    u0 + u0 + h = 0 ∧ u1 + u1 + h = 0 ∧ u2 + u2 + h = 0 := by grind

-- Universal floor gaps in the Vandermonde estimates.
theorem pairFloorShort (k : Nat) (h1 : 12 ≤ k) (h2 : k ≤ 16) :
    3 ≤ (k-2)/3 - (k-6)/9 := by omega
theorem pairFloorLong (k : Nat) (h : 17 ≤ k) :
    4 ≤ (k-2)/3 - (k-6)/9 := by omega
theorem singletonFloorLong (k : Nat) (h : 17 ≤ k) :
    4 ≤ (k-1)/3 - (k-1)/9 := by omega
theorem upperBinomialIndices (N k : Nat) (hN : 81 ≤ N)
    (h3 : N % 3 = 0) (hodd : N % 2 = 1) (hk : 2*k ≤ 3*N-3) :
    (k-6)/9 ≤ (N/3-3)/2 ∧
    (k-1)/9 ≤ (N/3-1)/2 ∧
    (k-2)/3 + 4 ≤ 2*N/3-1 ∧
    (k-1)/3 + 4 ≤ 2*N/3-1 := by omega

-- The optimized geometric-coefficient bounds, without asymptotic constants.
theorem pairGeom (h k u : Nat) (a : u ≤ 3*h) (b : u ≤ k-2*h+1)
    (c : 2*h ≤ k) : 5*u ≤ 3*(k+1) := by omega
theorem singletonGeom (h k u : Nat) (a : u ≤ 3*h) (b : u ≤ k-h+1)
    (c : h ≤ k) : 4*u ≤ 3*(k+1) := by omega
theorem longErrorBound (N k : Nat) (hk : 2*k ≤ 3*N-3) :
    4*(9*N*(k+1)) ≥ (9*N+8*k)*(k+1) := by
  have h : 9*N+8*k ≤ 36*N := by omega
  simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_right (k+1) h

-- For the short cases k=6 and 7, all three leading-moment types beat the order-9 roots.
theorem shortMargins (N : Nat) (h : 81 ≤ N) :
    N < 3*(N-3) ∧ 2*N < 3*(N-3) ∧
    5*N < 12*(N-4) ∧ 10*N < 12*(N-4) ∧
    N < 3*(2*(N-4)-4) ∧ 2*N < 3*(4*(N-4)-2) := by omega

-- Rational arithmetic for the low-order complex-root lower bounds.
theorem realCyclotomicSquare (a b : Rat) :
    4*(a*a+b*b-a*b) - 3*a*a = (a-2*b)*(a-2*b) := by grind
theorem realCyclotomicSquare' (a b : Rat) :
    4*(a*a+b*b-a*b) - 3*b*b = (b-2*a)*(b-2*a) := by grind

-- The resonance-avoiding singleton ratio, using only linear integer arithmetic.
theorem centralSingletonRatio (N l : Nat) (hN : 81 ≤ N) (hl : 3*l ≤ N) :
    3*l ≤ 2*(N-2-l) := by omega

-- Binomial margin factors: the last factor in the products for choose(R,3/4).
theorem lastFactors (N : Nat) (hN : 81 ≤ N) (h3 : N % 3 = 0) :
    3*N ≤ 5*(2*N/3-3) ∧ 3*N ≤ 5*(2*N/3-4) := by omega

theorem baseMargins : (81:Nat)^2*9 > 153*250 ∧ (81:Nat)^2*81*2 > 27*15000 := by decide

#print axioms affineLineConstant
#print axioms triangleDiagonal
#print axioms pairFloorShort
#print axioms pairFloorLong
#print axioms singletonFloorLong
#print axioms upperBinomialIndices
#print axioms pairGeom
#print axioms singletonGeom
#print axioms longErrorBound
#print axioms shortMargins
#print axioms realCyclotomicSquare
#print axioms realCyclotomicSquare'
#print axioms centralSingletonRatio
#print axioms lastFactors
#print axioms baseMargins
end OddThreePair18
