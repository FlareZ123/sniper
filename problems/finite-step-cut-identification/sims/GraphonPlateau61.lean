import Std
namespace GraphonPlateau61

-- Rational arithmetic for the smooth plateau construction.
def aggregate (p h : Rat) : Rat := p + (1-p)*h

theorem aggregate_range (p h : Rat) (hp : 0 ≤ p ∧ p ≤ 1) (hh : 0 ≤ h ∧ h ≤ 1) :
    0 ≤ aggregate p h ∧ aggregate p h ≤ 1 := by
  have h1 : 0 ≤ 1-p := by grind
  have h2 : 0 ≤ (1-p)*h := Rat.mul_nonneg h1 hh.1
  have h3 : 0 ≤ (1-p)*(1-h) := Rat.mul_nonneg h1 (by grind)
  unfold aggregate
  grind

theorem aggregate_mono (p q h k : Rat) (hp : 0 ≤ p ∧ p ≤ q ∧ q ≤ 1)
    (hh : 0 ≤ h ∧ h ≤ k ∧ k ≤ 1) : aggregate p h ≤ aggregate q k := by
  have h1 := Rat.mul_nonneg (by grind : 0≤q-p) (by grind : 0≤1-h)
  have h2 := Rat.mul_nonneg (by grind : 0≤1-q) (by grind : 0≤k-h)
  have he : aggregate q k - aggregate p h = (q-p)*(1-h)+(1-q)*(k-h) := by
    unfold aggregate
    grind
  have hn := Rat.add_nonneg h1 h2
  rw [←he] at hn
  grind

theorem aggregate_strict_rank (p q k : Rat) (hp : 0 ≤ p ∧ p < q ∧ q ≤ 1)
    (hk : 0 ≤ k ∧ k ≤ 1) : aggregate p 0 < aggregate q k := by
  have h1 := Rat.mul_nonneg (by grind : 0≤1-q) hk.1
  unfold aggregate
  grind

theorem aggregate_plateau (p : Rat) : aggregate p 1 = 1 := by
  unfold aggregate
  grind

-- Explicit spectral witness mass, using a finite geometric sum.
def lambda (j : Nat) : Rat := (1/16 : Rat) * (1/2 : Rat)^j

def mass : Nat → Rat
  | 0 => 0
  | n+1 => mass n + lambda n

theorem mass_formula (n : Nat) : mass n = (1/8 : Rat) * (1-(1/2 : Rat)^n) := by
  induction n with
  | zero => simp [mass]; grind
  | succ n ih =>
    simp [mass,lambda,ih,Rat.pow_succ]
    grind

#print axioms aggregate_range
#print axioms aggregate_mono
#print axioms aggregate_strict_rank
#print axioms aggregate_plateau
#print axioms mass_formula
end GraphonPlateau61
