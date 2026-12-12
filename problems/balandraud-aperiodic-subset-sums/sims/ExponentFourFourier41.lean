import Std

namespace ExponentFourFourier41

set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Integer ceiling of (m(m+2)+4)/4. -/
def need (m : Nat) : Nat := (m*(m+2)+7)/4

def kmin (m : Nat) : Nat := (m+1)/2+1

def groupSize (r d : Nat) : Nat := 2^(r+d)

def charBound (r d : Nat) : Nat :=
  min (groupSize r d - 2^d) (3^(r-1)*(1+2^(d-r+1))-1)

def candidate (m r d : Nat) : Prop :=
  0 < m ∧ 2 ≤ r ∧ r ≤ d ∧ d ≤ m ∧
  2^d < need m ∧ m ≤ groupSize r d - 2^d ∧
  2^(kmin m) ≤ charBound r d * charBound r d ∧
  groupSize r d * 2^(kmin m) ≤ (need m-1)*(2^(kmin m)+charBound r d)

instance (m r d : Nat) : Decidable (candidate m r d) := by
  unfold candidate; infer_instance

def residual (m r d : Nat) : Prop :=
  (r=2 ∧ d=2 ∧ 6≤m ∧ m≤10) ∨
  (r=2 ∧ d=3 ∧ 10≤m ∧ m≤12) ∨
  (((r=2 ∧ d=4) ∨ (r=3 ∧ d=3)) ∧ 15≤m ∧ m≤16)

instance (m r d : Nat) : Decidable (residual m r d) := by
  unfold residual; infer_instance

theorem finite_sieve : ∀ (m : Fin 25) (r d : Fin 8),
    candidate m.val r.val d.val → residual m.val r.val d.val := by decide

/-- A nonempty character-kernel part has size less than half the set,
    or the disjoint-quotient induction already proves the desired bound.
    These are the small numerical instances of the quotient inequality. -/
theorem small_cut : ∀ (m a : Fin 25), a.val < m.val →
    m.val-a.val ≤ (m.val+1)/2 →
    min 4 (m.val-a.val+1) * need a.val ≥ need m.val := by decide

/-- Rank-one exceptional small dimensions.  The integer bound from
    Cauchy-Schwarz excludes each candidate. -/
theorem rank_one_small : ∀ (d : Fin 5) (m : Fin 9),
    0 < d.val → 0 < m.val → m.val ≤ 2*d.val →
    2^d.val < need m.val →
    2^(d.val+1) * 2^m.val > (need m.val-1)*(2^m.val+2^d.val) := by decide

/-- In a surviving character-square class with a>0, aperiodicity and
    induction require the generated subgroup to have order > need(a).
    The following lower bound on its projection rank is written by
    exact powers rather than logarithms. -/
def rankOK (a r d l : Nat) : Prop :=
  l ≤ d-1 ∧ (a=0 → l=0) ∧
  (0<a → 0<l ∧ need a < 2^(l+r-1))

instance (a r d l : Nat) : Decidable (rankOK a r d l) := by
  unfold rankOK; infer_instance

/-- For dimensions (2,3) and m>=10 every nonzero square-class contributes
    at most 1/4 to the absolute Fourier sum. -/
theorem dim23 : ∀ (a l : Fin 5), rankOK a.val 2 3 l.val →
    (2^(3-l.val))^2 * 16 ≤ 2^(10-a.val) := by decide

/-- For dimensions (2,4) and (3,3), m>=15, every nonzero square-class
    contributes strictly less than 1/8. -/
theorem dim24 : ∀ (a : Fin 7) (l : Fin 5), rankOK a.val 2 4 l.val →
    (2^(4-l.val))^2 * 128 ≤ 2^(15-a.val) := by decide

theorem dim33 : ∀ (a : Fin 7) (l : Fin 4), rankOK a.val 3 3 l.val →
    (2^(3-l.val))^2 * 128 ≤ 2^(15-a.val) := by decide

/-- The order-16 cases: bounds for m>=7 in squared absolute sum, and
    m=6 in the sum of squared Fourier coefficients. -/
theorem dim22_large : ∀ (a : Fin 3) (l : Fin 3), rankOK a.val 2 2 l.val →
    (2^(2-l.val))^2 * 8 ≤ 2^(7-a.val) := by decide

theorem dim22_six : ∀ (a : Fin 3) (l : Fin 3), rankOK a.val 2 2 l.val →
    2^(2-l.val)*8 ≤ 2^(6-a.val) := by decide

/-- The subgroup size limits in the three residual group orders. -/
theorem small_subgroups : ∀ (a : Fin 25),
    (need a.val < 4 → a.val ≤ 2) ∧
    (need a.val < 8 → a.val ≤ 4) ∧
    (need a.val < 16 → a.val ≤ 6) := by decide

/-- Numerical start for the large-m induction: the missing-support
    Fourier bound and the group order being a power of two give
    |Sigma| >= 64/65 * 2^(floor(kmin(m)/2)+1). -/
theorem large_start : ∀ (t : Fin 4),
    65*need (25+t.val) ≤ 64*2^(kmin (25+t.val)/2+1) := by decide

/-- In the order-16 six-element residual, two active square-classes
    give |Sigma| >= 16/(1+1/4) > 12. -/
theorem order16_integer : 16*4 > (need 6-1)*5 := by decide

#print axioms finite_sieve
#print axioms small_cut
#print axioms rank_one_small
#print axioms dim23
#print axioms dim24
#print axioms dim33
#print axioms dim22_large
#print axioms dim22_six
#print axioms small_subgroups
#print axioms large_start
#print axioms order16_integer

end ExponentFourFourier41
