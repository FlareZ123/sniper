import Std

namespace RankBandBarrierAgent14

-- A positive contact sufficiently far from the lower band boundary survives.
theorem retained_contact (lo hi k r B : Nat)
    (hrk : r ≤ k) (hgap : k ≤ r + B)
    (hlo : lo + B < k) (hhi : k < hi) :
    lo < r ∧ r ≤ hi := by omega

-- A rank within B of either endpoint cannot remain in the band after
-- a displacement of more than B in the corresponding direction.
theorem exit_lower (lo hi r r' B : Nat)
    (hlo : lo < r) (hhi : r ≤ hi)
    (hnear : r ≤ lo + B) (hmove : r' + B < r) :
    ¬ (lo < r' ∧ r' ≤ hi) := by omega

theorem exit_upper (lo hi r r' B : Nat)
    (hlo : lo < r) (hhi : r ≤ hi)
    (hnear : hi ≤ r + B) (hmove : r + B < r') :
    ¬ (lo < r' ∧ r' ≤ hi) := by omega

-- A common rank band and two bounded errors constrain the potential change.
theorem potential_span (lo hi r s u v E : Int)
    (hr : lo < r ∧ r ≤ hi) (hs : lo < s ∧ s ≤ hi)
    (hu : u - E ≤ r ∧ r ≤ u + E)
    (hv : v - E ≤ s ∧ s ≤ v + E) :
    u - v ≤ hi - lo + 2 * E ∧ v - u ≤ hi - lo + 2 * E := by omega

-- A potential displacement exceeding the errors forces a true rank exit.
theorem rank_displacement (r s u v E B : Int)
    (hu : u - E ≤ r ∧ r ≤ u + E)
    (hv : v - E ≤ s ∧ s ≤ v + E)
    (hm : v - u > B + 2 * E) : r + B < s := by omega

-- Integer strip-cell uniqueness: local intercepts in one interval shorter
-- than the vertical grid step can belong to at most one cell in a strip.
theorem strip_cell_unique (step a j k u v : Int)
    (hp : 0 < step) (hu : 0 ≤ u ∧ u < step)
    (hv : 0 ≤ v ∧ v < step)
    (e1 : a = step * j + u) (e2 : a = step * k + v) : j = k := by
  by_cases he : j = k
  · exact he
  · have hlt : j < k ∨ k < j := by omega
    rcases hlt with h | h
    · have hj : j + 1 ≤ k := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hj (by omega : 0 ≤ step)
      rw [Int.mul_add, Int.mul_one] at hm
      omega
    · have hk : k + 1 ≤ j := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hk (by omega : 0 ≤ step)
      rw [Int.mul_add, Int.mul_one] at hm
      omega

-- Exact start/end/endpoint counts for finite sampled membership histories.
def starts (prev : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => (if b && !prev then 1 else 0) + starts b bs

def ends : List Bool → Nat
  | [] => 0
  | b :: bs => (if b && !(bs.headD false) then 1 else 0) + ends bs

def endpoints (prev : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs => (if b && (!prev || !(bs.headD false)) then 1 else 0) + endpoints b bs

theorem endpoints_le_starts_ends (prev : Bool) (xs : List Bool) :
    endpoints prev xs ≤ starts prev xs + ends xs := by
  induction xs generalizing prev with
  | nil => simp [endpoints, starts, ends]
  | cons b bs ih =>
    have hb := ih b
    cases prev <;> cases b <;> cases h : bs.headD false <;>
      simp [endpoints, starts, ends, h] at * <;> omega

theorem ends_eq_starts (prev : Bool) (xs : List Bool) :
    ends xs = starts prev xs + (if prev && xs.headD false then 1 else 0) := by
  induction xs generalizing prev with
  | nil => cases prev <;> simp [ends, starts]
  | cons b bs ih =>
    cases bs with
    | nil => cases prev <;> cases b <;> simp [ends, starts]
    | cons c cs =>
      have hb := ih b
      cases prev <;> cases b <;> cases c <;>
        simp [ends, starts] at * <;> omega

theorem endpoints_le_twice_runs (xs : List Bool) :
    endpoints false xs ≤ 2 * starts false xs := by
  have h := endpoints_le_starts_ends false xs
  have he := ends_eq_starts false xs
  simp at he
  omega

#print axioms retained_contact
#print axioms exit_lower
#print axioms exit_upper
#print axioms potential_span
#print axioms rank_displacement
#print axioms strip_cell_unique
#print axioms endpoints_le_starts_ends
#print axioms ends_eq_starts
#print axioms endpoints_le_twice_runs

end RankBandBarrierAgent14
