import Std

namespace NewtonianChebyshev42

-- Algebraic Chebyshev polynomials evaluated over the rationals. The
-- harmonic/spectral norm estimates are analytic and not claimed in Lean.
def chebU : Nat -> Rat -> Rat
  | 0, _ => 1
  | 1, x => 2*x
  | n+2, x => 2*x*chebU (n+1) x - chebU n x

def chebT : Nat -> Rat -> Rat
  | 0, _ => 1
  | 1, x => x
  | n+2, x => 2*x*chebT (n+1) x - chebT n x

theorem chebDifferencePair (m : Nat) (x : Rat) :
    chebU (m+2) x - chebU m x = 2*chebT (m+2) x ∧
    chebU (m+3) x - chebU (m+1) x = 2*chebT (m+3) x := by
  induction m with
  | zero =>
    constructor <;> simp [chebU, chebT] <;> grind
  | succ m ih =>
    constructor
    · exact ih.2
    · change chebU (m+4) x - chebU (m+2) x = 2*chebT (m+4) x
      rw [show chebU (m+4) x = 2*x*chebU (m+3) x - chebU (m+2) x from rfl]
      rw [show chebT (m+4) x = 2*x*chebT (m+3) x - chebT (m+2) x from rfl]
      have h := show chebU (m+2) x = 2*x*chebU (m+1) x - chebU m x from rfl
      grind

theorem chebDifference (m : Nat) (x : Rat) :
    chebU (m+2) x - chebU m x = 2*chebT (m+2) x := (chebDifferencePair m x).1

theorem poleDenominator (R a u : Rat) (h : 2*R*a = R*R+1) :
    R*R+1-2*R*u = 2*R*(a-u) := by grind

theorem splitNumerator (a b u : Rat) : (b-u)-(a-u)=b-a := by grind

theorem exponentGap (s a k : Rat) (hs : 0 < s) (hk : 1 < k)
    (ha : k*a=s) : a < s := by
  have hkp : 0 < k := by grind
  have hap : 0 < a := by
    by_cases hna : a ≤ 0
    · have hma := Rat.mul_nonneg (show 0 ≤ k by grind) (show 0 ≤ -a by grind)
      grind
    · grind
  have hp := Rat.mul_pos (show 0 < k-1 by grind) hap
  grind

#print axioms chebDifferencePair
#print axioms chebDifference
#print axioms poleDenominator
#print axioms splitNumerator
#print axioms exponentGap
end NewtonianChebyshev42
