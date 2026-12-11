import Std

/-! Rational/integer arithmetic of the weighted disk-filler construction.
The analytic square modulus, nested intervals, Banach algebra and power
estimates are proved in the accompanying note, not formalized here. -/
set_option linter.unusedSimpArgs false

namespace WeightedWiener49

def q : Rat := 5/8
def lam : Rat := 3/8
def delta : Rat := 3/25
def epsBound : Rat := 11/224
def nearBound : Rat := (22/7)*(99/70)/40
def lossBound : Rat := (99/70)*epsBound

theorem parameters : 0 < q ∧ q < 1 ∧ 0 < lam ∧ q + lam = 1 ∧
    0 < delta ∧ delta < 1/2 ∧ delta < q/2 := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind

theorem variation_bound : lam*(22/7)/(q*40-1) = epsBound := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind

theorem safe_margin : 1/2 + epsBound < q*(1-delta) := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind

theorem vertex_margin : nearBound < delta := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind

theorem release_margin : delta/q < 1-delta := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind

theorem initialization_margin : q/2 - lossBound > delta := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind

theorem geometric_weight : 1601 * 5^16 < (8:Nat)^16 := by decide

theorem base_arithmetic : 1601 % 4 = 1 ∧ 40^2 < 1601 ∧ 16 ≤ 1601 := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind

theorem safe_update (x h y : Rat) (hx : delta ≤ x)
    (hu : x ≤ 1/2+epsBound) (hh : 0 ≤ h ∧ h ≤ delta)
    (hy : q*y = x-lam*h) : delta ≤ y ∧ y ≤ 1-delta := by
  have hq : 0 < q := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  have hl : 0 ≤ lam := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  have hm := Rat.mul_le_mul_of_nonneg_left hh.2 hl
  have hm0 := Rat.mul_nonneg hl hh.1
  have hs : q*delta + lam*delta = delta := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  have hb : (1:Rat)/2+epsBound ≤ q*(1-delta) := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  constructor
  · apply Rat.le_of_mul_le_mul_left (c := q) _ hq
    grind
  · apply Rat.le_of_mul_le_mul_left (c := q) _ hq
    grind

theorem unreleased_update (x y : Rat) (hx : 0 ≤ x ∧ x < delta)
    (hy : q*y = x) : 0 ≤ y ∧ y < 1-delta := by
  have hq : 0 < q := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  have hb : delta < q*(1-delta) := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  constructor
  · apply Rat.le_of_mul_le_mul_left (c := q) _ hq
    grind
  · apply Rat.lt_of_mul_lt_mul_left (c := q) _ (by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind : 0 ≤ q)
    grind

theorem initialize_bounds (big small loss : Rat)
    (hb : q/2 ≤ big ∧ big < 1/2)
    (hs : 0 ≤ small ∧ small ≤ big)
    (hl : 0 ≤ loss ∧ loss ≤ lossBound) :
    delta ≤ big-loss ∧ big-loss ≤ 1-delta ∧ 0 ≤ small ∧ small ≤ 1-delta := by
  have h1 : delta < q/2-lossBound := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  have h2 : (1:Rat)/2 ≤ 1-delta := by try simp only [q, lam, delta, epsBound, nearBound, lossBound]; grind
  grind

#print axioms parameters
#print axioms variation_bound
#print axioms safe_margin
#print axioms vertex_margin
#print axioms release_margin
#print axioms initialization_margin
#print axioms geometric_weight
#print axioms base_arithmetic
#print axioms safe_update
#print axioms unreleased_update
#print axioms initialize_bounds
end WeightedWiener49
