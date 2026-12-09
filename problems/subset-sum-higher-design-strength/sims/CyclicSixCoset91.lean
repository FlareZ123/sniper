import Std

/-! Scalar certificates for the six-coset cyclic pair obstruction.
The Fourier expansions, norm estimates, cyclotomic sums, binomial estimates,
and modular recurrence interpretation are mathematical bridges. -/
namespace CyclicSixCoset91

-- A signed Laurent monomial multiplying R_{j,l}.
structure Term where
  c : Int
  h : Int
  j : Int
  l : Int
  deriving Repr

def terms : List Term :=
  [⟨1,1,1,-3⟩,
   ⟨-1,1,1,-1⟩,⟨-1,0,1,-1⟩,⟨-1,-1,1,-1⟩,
   ⟨-1,1,2,-3⟩,⟨-1,0,2,-3⟩,
   ⟨1,1,2,-2⟩,⟨1,0,2,-2⟩,⟨1,-1,2,-2⟩,
   ⟨1,0,3,-3⟩,
   ⟨-1,0,3,-2⟩,⟨-1,-1,3,-2⟩,
   ⟨1,-1,3,-1⟩]

-- Index 0 is the coefficient of K, index 1 the coefficient of B.
def coeff (T : Term) (b : Nat) (i h : Int) : Int :=
  let mon (j e : Int) := if i=j && h=e then T.c else 0
  if b=0 then mon (T.j+T.l) T.h-mon T.j T.h-mon T.l T.h
  else mon T.j (T.h+T.l)-mon T.j T.h+mon T.l (T.h+T.j)-mon T.l T.h

def sumCoeff (b : Nat) (i h : Int) : Int :=
  terms.foldl (fun z t => z+coeff t b i h) 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem laurentIdentity :
  ∀ (b : Fin 2) (i : Fin 7) (h : Fin 9),
    sumCoeff b.val ((i.val : Int)-3) ((h.val : Int)-4) =
      (if b.val=0 && i.val=3 && h.val=4 then 1 else 0) := by decide

theorem exponentSupport : terms.all (fun t =>
  [-4,-3,-2,-1,0,1,2,3,4].contains t.h &&
  [-4,-3,-2,-1,0,1,2,3,4].contains (t.h+t.j) &&
  [-4,-3,-2,-1,0,1,2,3,4].contains (t.h+t.l) &&
  [-3,-2,-1,0,1,2,3].contains t.j &&
  [-3,-2,-1,0,1,2,3].contains t.l &&
  [-3,-2,-1,0,1,2,3].contains (t.j+t.l)) = true := by decide

theorem thirteenTerms : terms.length=13 := by decide

-- The two additive defect identities for the first two Fourier modes.
theorem defectIdentity (K0 K1 K2 Km1 Km2 : Int) :
  (K0-K2-Km2)-(Km1-K1-Km2)-(K1-K2-Km1)=K0 := by omega

-- Cross-multiplied singleton rescue at the opposite-pair resonance.
-- q=p-1-r, and twice the triple-count coefficients are used.
theorem resonancePolynomial (q r : Int) :
  r*(r+1)*q*q-(q*q+4*q*r+3*q+r*r+r)*(r+1)*q+
    q*(q-1)*(r+1)*(r+1) = -(r+1)*(q+r+1)*(q+r+1)*q := by grind

-- Sparse opposite-pair ratio bound, including the integer endpoints.
theorem sparseRatio (p l N : Nat) (hp : 5 ≤ p) (hl : 1 ≤ l)
    (h : 3*p*l < N) : 2*p*l < N-2-l := by
  have hpl : 5*l ≤ p*l := Nat.mul_le_mul_right l hp
  simp only [Nat.mul_assoc] at h ⊢
  omega

-- Elementary index and row-size consequences; division bridges are analytic.
theorem rowMargin (N L J : Nat) (hN : 251 ≤ N) (hL : 5*L ≤ N+5)
    (hJ : 2*J ≤ N-3) : 4*(N-4-L-5) ≥ 3*N ∧ 6 ≤ N-4-L-J := by omega

theorem centralMargin (N p : Nat) (hN : 251 ≤ N) (hp : 15*p ≤ N) :
  81*N*N > 49152*(p+70) := by
  have h : 251*N ≤ N*N := Nat.mul_le_mul_right N hN
  simp only [Nat.mul_assoc]
  omega

theorem largeMargin (N : Nat) (hN : 251 ≤ N) :
  729*N*N > 3932160 := by
  have h : 251*251 ≤ N*N := Nat.mul_le_mul hN hN
  simp only [Nat.mul_assoc]
  omega

theorem sparseMargin (N k : Nat) (hN : 251 ≤ N) (hk : 3*k < N) :
  27*N > 15*384 ∧ 40*(k+1) ≤ 15*N := by omega

#print axioms laurentIdentity
#print axioms exponentSupport
#print axioms thirteenTerms
#print axioms defectIdentity
#print axioms resonancePolynomial
#print axioms sparseRatio
#print axioms rowMargin
#print axioms centralMargin
#print axioms largeMargin
#print axioms sparseMargin
end CyclicSixCoset91
