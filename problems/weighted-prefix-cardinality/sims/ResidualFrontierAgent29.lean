import Std

namespace ResidualFrontierAgent29

-- Local arithmetic for the analytic residual-frontier charging proof.
-- All combinatorial hypotheses are explicit; this is not a full UD formalization.

def Mono (k : Nat → Nat) : Prop := ∀ a b, a ≤ b → k a ≤ k b

theorem charge_gap (k : Nat → Nat) (hk : Mono k)
    (p i j e u h : Nat) (he : i + e ≤ p) (hu : u < e)
    (hh : j + (i + e - 1) + k (i + e - 1) ≤ h) :
    i + u < p ∧ i + j + k (i + u) ≤ h - u := by
  have hidx : i + u ≤ i + e - 1 := by omega
  have hmono := hk (i + u) (i + e - 1) hidx
  constructor <;> omega

theorem clipped_charge (p q i e u h : Nat) (hp : 0 < p) (hq : 0 < q)
    (he : i + e ≤ p) (hu : u < e) (hh : u ≤ h) :
    let x := min h (p + q - 1) - u
    x < p + q ∧ x ≤ h ∧
    (p + q - 1 ≤ h → q + i ≤ x) ∧
    (h < p + q - 1 → x = h - u) := by
  dsimp
  omega

theorem low_charge_identity (p q i e u h : Nat) (he : i + e ≤ p)
    (hu : u < e) (hx : min h (p + q - 1) - u < q) :
    h < p + q - 1 := by
  omega

theorem outside_frontier (k : Nat → Nat) (p i s u h : Nat)
    (hp : 0 < p) (hiu : i + u < p) (hs : s ≤ k i + p - 1)
    (hh : h = s + u)
    (hexcl : ¬ (k i ≤ h ∧ h ≤ k i + 2*p - 2)) : h < k i := by
  omega

theorem leading_credit (k : Nat → Nat) (hk : Mono k)
    (p i u ix x : Nat) (hiu : i + u < p)
    (hx : k (i + u) ≤ x)
    (hix : p ≤ ix ∨ x < k ix) : i + u < ix := by
  rcases hix with h | h
  · omega
  · by_cases hl : ix ≤ i + u
    · have hm := hk ix (i + u) hl
      omega
    · omega

theorem boundary_credit (k : Nat → Nat)
    (i b h j : Nat) (hh : h < k i)
    (hb : ∀ v, v < b → j + v + k v ≤ h) : b ≤ i := by
  by_cases ha : i < b
  · have hc := hb i ha
    omega
  · omega

theorem pay_charge_indices (i u ix b j n m : Nat)
    (hix : i + u < ix) (hb : b ≤ i)
    (hn : n ≤ j+b) (hm : m ≤ ix-b) :
    u < ix-b ∧ n + m ≤ ix+j := by
  omega

theorem high_row_unpaid (p i j n mmark mres : Nat)
    (hrow : n + mmark ≤ j+p+(i-p)) (hr : mres ≤ p) :
    mmark + mres - ((i+j)-n) ≤ 2*p := by
  omega

theorem charge_conservation (over slack charges paid loss : Nat)
    (hc : charges = over) (hp : paid ≤ slack)
    (hl : charges ≤ paid + loss) : over - slack ≤ loss := by
  omega

theorem cubic_budget (p xrows hrows highrows : Nat)
    (hx : xrows ≤ p*p) (hh : hrows ≤ p*(2*p-1)) (hhi : highrows ≤ p) :
    (xrows+hrows)*p + highrows*(2*p) ≤ 3*p*p*p+p*p := by
  have h1 : xrows*p ≤ (p*p)*p := Nat.mul_le_mul_right p hx
  have h2 : hrows*p ≤ (p*(2*p-1))*p := Nat.mul_le_mul_right p hh
  have h3 : highrows*(2*p) ≤ p*(2*p) := Nat.mul_le_mul_right (2*p) hhi
  have h4 : p*(2*p-1)*p ≤ 2*(p*p*p) - p*p := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_sub_right_distrib]
    simp only [Nat.mul_one, Nat.mul_assoc]
    have h : p * (2 * (p * p)) = 2 * (p * (p * p)) := by ac_rfl
    rw [h]
    exact Nat.le_refl _
  rw [Nat.add_mul]
  have heq : p*(2*p) = 2*(p*p) := by ac_rfl
  have hge : p*p ≤ 2*(p*p*p) := by
    cases p with
    | zero => simp
    | succ p =>
      have h : 1 ≤ 2*(p+1) := by omega
      have hh := Nat.mul_le_mul_right ((p+1)*(p+1)) h
      simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hh
  have h5 : 3*p*p*p = 3*(p*p*p) := by ac_rfl
  omega

theorem delete_earliest (A N B : Nat) (h : N ≤ A+B) : N-B ≤ A := by omega

#print axioms charge_gap
#print axioms clipped_charge
#print axioms low_charge_identity
#print axioms outside_frontier
#print axioms leading_credit
#print axioms boundary_credit
#print axioms pay_charge_indices
#print axioms high_row_unpaid
#print axioms charge_conservation
#print axioms cubic_budget
#print axioms delete_earliest

end ResidualFrontierAgent29
