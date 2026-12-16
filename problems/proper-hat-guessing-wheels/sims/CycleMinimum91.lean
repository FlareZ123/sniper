import Std

namespace CycleMinimum91

/-- Integer comparison used in the normalized-excess induction.
All polynomial values can be multiplied by a common denominator. -/
theorem normalized_step {k s ia ib iu da db du : Int}
    (hk : 0 < k) (hs : 0 <= s) (ha : 0 < ia)
    (hI : k * iu = k * ia - s * ib)
    (hD : k * da - s * db <= k * du)
    (hprev : db * ia <= da * ib) : da * iu <= du * ia := by
  have h1 := Int.mul_le_mul_of_nonneg_left hprev hs
  have h2 := Int.mul_le_mul_of_nonneg_right hD (Int.le_of_lt ha)
  have h3 : k * (da * iu) = k * da * ia - s * (da * ib) := by
    calc
      k * (da * iu) = da * (k * iu) := by ac_rfl
      _ = da * (k * ia - s * ib) := by rw [hI]
      _ = _ := by rw [Int.mul_sub]; congr 1 <;> ac_rfl
  have h4 : (k * da - s * db) * ia = k * da * ia - s * (db * ia) := by
    rw [Int.sub_mul]; congr 1 <;> ac_rfl
  have h5 : k * du * ia = k * (du * ia) := by ac_rfl
  rw [h4, h5] at h2
  have h6 : k * (da * iu) <= k * (du * ia) := by omega
  exact Int.le_of_mul_le_mul_left h6 hk

/-- Cross-product comparison is transitive with positive intermediate mass. -/
theorem normalized_trans {ia ib ic da db dc : Int}
    (hb : 0 < ib) (hab : da * ib <= db * ia)
    (hbc : db * ic <= dc * ib) (ha : 0 <= ia) (hc : 0 <= ic) :
    da * ic <= dc * ia := by
  have h1 := Int.mul_le_mul_of_nonneg_right hab hc
  have h2 := Int.mul_le_mul_of_nonneg_right hbc ha
  have e1 : da * ib * ic = ib * (da * ic) := by ac_rfl
  have e2 : db * ia * ic = db * ic * ia := by ac_rfl
  have e3 : dc * ib * ia = ib * (dc * ia) := by ac_rfl
  rw [e1,e2] at h1
  rw [e3] at h2
  exact Int.le_of_mul_le_mul_left (Int.le_trans h1 h2) hb

/-- Poset formulation of the monotone normalized excess argument.
The parent axiom corresponds to deleting one site outside a target subset.
The companion subset is the parent with the deleted site's neighbors removed. -/
theorem normalized_excess {A : Type} (rank : A → Nat) (sub : A → A → Prop)
    (I D : A → Int) (k s : Int)
    (hk : 0 < k) (hs : 0 <= s) (hpos : ∀ a, 0 < I a)
    (hparent : ∀ a u, sub a u → a ≠ u →
      ∃ v t, sub a v ∧ sub t v ∧ rank v < rank u ∧
        k * I u = k * I v - s * I t ∧
        k * D v - s * D t <= k * D u) :
    ∀ a u, sub a u → D a * I u <= D u * I a := by
  have h : ∀ n : Nat, ∀ u, rank u = n → ∀ a, sub a u →
      D a * I u <= D u * I a := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro u hu a hau
      by_cases he : a = u
      · subst a; exact Int.le_refl _
      · obtain ⟨v,t,hav,htv,hr,hi,hd⟩ := hparent a u hau he
        have hv : rank v < n := by omega
        have hav' := ih (rank v) hv v rfl a hav
        have htv' := ih (rank v) hv v rfl t htv
        have hvu := normalized_step hk hs (hpos v) hi hd htv'
        exact normalized_trans (hpos v) hav' hvu (Int.le_of_lt (hpos a)) (Int.le_of_lt (hpos u))
  exact fun a u ha => h (rank u) u rfl a ha

/-- Consequence at an initially zero excess: all larger excesses are nonnegative. -/
theorem nonnegative_excess {i0 iu du : Int} (hi : 0 < i0)
    (h : 0 * iu <= du * i0) : 0 <= du := by
  have h' : i0 * 0 <= i0 * du := by
    simpa [Int.mul_comm] using h
  exact Int.le_of_mul_le_mul_left h' hi

/-- Positive scaled path independence polynomials, with k>=4*s.
P_n is scaled by k^n. This inductive step keeps a strict half ratio. -/
theorem path_step {k s p q r : Int}
    (hk : 0 < k) (_hs : 0 <= s) (hks : 4*s <= k)
    (hp : 0 < p) (hq : 0 < q) (hhalf : k*p < 2*q)
    (hr : r = k*q - s*k*p) : k*q < 2*r ∧ 0 < r := by
  have h1 := Int.mul_lt_mul_of_pos_left hhalf hk
  have h2 := Int.mul_le_mul_of_nonneg_right hks (Int.le_of_lt hp)
  have h3 : 4*s*k*p <= k*k*p := by
    have h := Int.mul_le_mul_of_nonneg_right h2 (Int.le_of_lt hk)
    calc
      4*s*k*p = (4*s*p)*k := by ac_rfl
      _ <= (k*p)*k := h
      _ = k*k*p := by ac_rfl
  have h4 : k*k*p < 2*k*q := by
    simpa only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm] using h1
  have h5 : 4*(s*k*p) = 4*s*k*p := by ac_rfl
  have h6 : 2*(k*q) = 2*k*q := by ac_rfl
  have h7 : 2*(k*q - s*k*p) = 2*(k*q) - 2*(s*k*p) := by rw [Int.mul_sub]
  have h8 : 2*(s*k*p) = (s*k*p)+(s*k*p) := by omega
  have h9 : 0 < k*q := Int.mul_pos hk hq
  constructor <;> omega

/-- Exact independent-hit count on a cycle via the trace recurrence. -/
def trace (q s : Nat) : Nat → Int
  | 0 => 2
  | 1 => q - 1
  | n+2 => ((q : Int)-1) * trace q s (n+1) - (s*q : Nat) * trace q s n

def minimum (q s n : Nat) : Int := trace q s n + if n % 2 = 0 then (q : Int)-1 else 1-(q : Int)

/-- Strict counting obstruction for nine colours on a wheel with six rim sites. -/
theorem wheel6_upper_arithmetic : minimum 8 1 6 = 29608 ∧ 9 * minimum 8 1 6 > (8 : Int)^6 + 8 := by decide

end CycleMinimum91
#print axioms CycleMinimum91.normalized_step
#print axioms CycleMinimum91.normalized_trans
#print axioms CycleMinimum91.normalized_excess
#print axioms CycleMinimum91.nonnegative_excess
#print axioms CycleMinimum91.path_step
#print axioms CycleMinimum91.wheel6_upper_arithmetic
