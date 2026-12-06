import Std

namespace HalfRadiusCone

-- Pure-type dual coefficient is at least one, in cross-multiplied form.
theorem ceil_bound (R w d q : Nat) (hw : 1 ≤ w) (hwr : w ≤ R)
    (hd : d ≤ R) (hq : 1 ≤ q) (hlo : (q-1)*w < d) : q ≤ R-w+1 := by
  have hp : R-w ≤ (R-w)*w := by
    simpa using Nat.mul_le_mul_left (R-w) hw
  have hprod : R ≤ (R-w+1)*w := by
    rw [Nat.add_mul, Nat.one_mul]
    omega
  by_cases hn : q ≤ R-w+1
  · exact hn
  · have hq' : R-w+1 ≤ q-1 := by omega
    have hmul := Nat.mul_le_mul_right w hq'
    omega

theorem pure_numerator (R w d q : Nat) (hw : 1 ≤ w) (hwr : w ≤ R)
    (hd : d ≤ R) (hq : 1 ≤ q) (hlo : (q-1)*w < d) :
    q*(w+1) ≤ R+d := by
  have hqbound := ceil_bound R w d q hw hwr hd hq hlo
  have he : q*w = (q-1)*w+w := by
    calc
      q*w = ((q-1)+1)*w := by congr 1; omega
      _ = (q-1)*w+w := by simp [Nat.add_mul]
  simp [Nat.mul_add]
  omega

theorem dual_coeff_scaled (R w d q Y D : Nat)
    (hprod : q*(w+1) ≤ R+d) (hy : D ≤ q*Y) :
    (w+1)*D ≤ (R+d)*Y := by
  calc
    (w+1)*D ≤ (w+1)*(q*Y) := Nat.mul_le_mul_left _ hy
    _ = (q*(w+1))*Y := by ac_rfl
    _ ≤ (R+d)*Y := Nat.mul_le_mul_right _ hprod

-- Exact head-arm budget with m extra maximal tails.
theorem hub_budget (R a t W S m : Int) (ha : 1 ≤ a) (ht : t ≤ R)
    (hm : 0 ≤ m)
    (h : (a-1)*(R+t)+S ≤ a*(2*R+1)+W-1) :
    S + m*(R+t) ≤ a*(R+1-t)+W+2*R*(m+1)-1 := by
  have he : (a-1)*(R+t)+a*(R+1-t)+(R+t) = a*(2*R+1) := by
    have htwo : 2*R = R+R := by omega
    rw [htwo]
    simp [Int.sub_mul, Int.mul_add, Int.mul_sub]
    omega
  have hmt : m*(R+t) ≤ m*(2*R) := Int.mul_le_mul_of_nonneg_left (by omega) hm
  have he2 : 2*R*(m+1) = m*(2*R)+2*R := by
    rw [Int.mul_add, Int.mul_one, Int.mul_comm (2*R) m]
  omega

-- The floor remainder for the balanced-spider test loses at most one L.
theorem balanced_budget (A L q r : Int) (h : A-1=L*q+r) (hr : 0 ≤ r)
    (hrl : r < L) : A-L ≤ L*q := by omega

-- If the sum of fractional remainders is integral in each group, the
-- positive-support excess bounds the total number of missing tails.
def sumSecond (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum
def sumFirst (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum

theorem round_deficit (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.2+1 ≤ p.1) :
    sumSecond xs + xs.length ≤ sumFirst xs := by
  induction xs with
  | nil => simp [sumFirst,sumSecond]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ p ∈ ps, p.2+1 ≤ p.1 := by
      intro q hq
      exact h q (by simp [hq])
    have hrec := ih hps
    simp only [sumFirst, sumSecond, List.map_cons, List.sum_cons, List.length_cons] at *
    omega

theorem spare_redistribution (m dt other : Nat) (h : dt+other ≤ m) :
    other ≤ m-dt := by omega

#print axioms ceil_bound
#print axioms pure_numerator
#print axioms dual_coeff_scaled
#print axioms hub_budget
#print axioms balanced_budget
#print axioms round_deficit
#print axioms spare_redistribution
end HalfRadiusCone
