import Lean

namespace BinaryOrthogonalAgent41

-- Exact integral inequalities used to justify the fixed-cutoff proof.
-- These are arithmetic lemmas, not a formalization of the analytic theorem.
theorem sieveCRT (N m : Nat) (hm : 4*m ≤ N) :
    m + 2*((N-2*m)/2) ≤ N-m := by omega

theorem sieveDenominator (N m D : Nat) (hm : 4*m ≤ N)
    (hD : D ≤ N) :
    D ≤ 4 * min ((N-2*m)/2+1) D := by omega

theorem regularBalance (R a b : Nat)
    (h : R ≤ a+b) (ha : R ≤ 4*a) (hb : R ≤ 4*b) :
    4*(R-a)+R ≤ 8*b ∧ R ≤ 4*min a R := by
  constructor
  · omega
  · omega

theorem typeIIBalance (R a b : Nat)
    (h : 3*R ≤ 4*(a+b)) (ha : R < 16*a)
    (hb : R < 16*b) (hab : a ≤ b) :
    16*(R-a)+R ≤ 32*b ∧ R ≤ 16*min a R := by
  constructor
  · omega
  · omega

theorem typeISaving (R v d : Nat) (hv : 5*R ≤ 8*v)
    (hd : 16*d ≤ R) :
    16*v ≥ 16*d+9*R := by omega

theorem unbalancedSaving (N R s : Nat)
    (h : R+s=N) (hR : 3*R ≤ N) :
    N ≤ 3*(s-R) := by omega

theorem balancedFourierSaving (n m R d : Nat)
    (hm : 1000*m ≤ n) (hR : n ≤ m+3*R) (hd : d ≤ m+2) :
    8000*d+64*n ≤ 250*R+16000 := by omega

#print axioms sieveCRT
#print axioms sieveDenominator
#print axioms regularBalance
#print axioms typeIIBalance
#print axioms typeISaving
#print axioms unbalancedSaving
#print axioms balancedFourierSaving

end BinaryOrthogonalAgent41
