import Std
namespace PrimitiveSingleton67

/-! Exact integer scalar margins for the primitive semiprime singleton proof.
The row-column, Bernoulli and interval-count arguments are analytic. -/

theorem positivity_margin (k : Int) (hk : 112 ≤ k) : 6*37 < 2*k := by omega

theorem sparse_margin (k : Int) (hk : 15 ≤ k) : 5*k-20 > 2*(k+1)+20 := by omega

theorem universal_first (q : Int) (hq : 2000 ≤ q) :
    40*q > 5*(q+5)+7920 := by omega

theorem universal_central (q : Int) (hq : 2000 ≤ q) :
    25*q > 14*(q+5)+21440 := by omega

theorem sparse_active_order (q p m b k : Int)
    (_hp : 5 ≤ p) (_hqb : p < q) (hb : 0 ≤ b ∧ b < p)
    (hk : k=p*m+b) (hkq : k<q) (hnd : k+1 ≠ q ∨ b+1 ≠ p) :
    k+b+2-p < q := by omega

#print axioms positivity_margin
#print axioms sparse_margin
#print axioms universal_first
#print axioms universal_central
#print axioms sparse_active_order
end PrimitiveSingleton67
