import Std

namespace LongOddProjection29

-- The indicator identity which replaces a long odd interval by a unit
-- interval and a virtual positive-even interval.
def ind (P : Prop) [Decidable P] : Nat := if P then 1 else 0

theorem split_interval (j b x : Nat) (hb : j < b) :
    ind (j ≤ x ∧ x < b) = ind (x = j) + ind (j+1 ≤ x ∧ x < b) := by
  by_cases hx : x = j
  · subst x
    simp [ind, hb]
  · by_cases hi : j ≤ x ∧ x < b
    · have ht : j+1 ≤ x ∧ x < b := by omega
      simp [ind, hx, hi, ht]
    · have ht : ¬ (j+1 ≤ x ∧ x < b) := by omega
      simp [ind, hx, hi, ht]

-- A long odd event of carry one, with no pending higher singleton,
-- forces the next coordinate to be an untouched double.
theorem forced_successor (c q : Nat) (hc : c = 0 ∨ c = 2)
    (hq : q = 1+c-1) (hp : 0 < q) : c = 2 ∧ q = 2 ∧ q-1 = 1 := by
  omega

theorem projected_height_one (q Q : Nat) (hq : q = 2) (h : q = Q+1) : Q = 1 := by
  omega

-- Abstract ordinary-normal endpoint priority. A competing lower interval
-- covering the higher start cannot still be pending at the height-one event.
theorem normal_priority (i j b d ti tj : Nat)
    (hij : i < j) (hjb : j < b) (_hjd : j < d)
    (_ht : ti ≠ tj) (hd : b ≠ d)
    (height : ind (tj ≤ ti ∧ i ≤ j ∧ j < b) + 1 ≤ 1)
    (barrier : ti < tj → d ≤ b) : d < b := by
  have hnot : ¬ tj ≤ ti := by
    intro h
    have hcov : tj ≤ ti ∧ i ≤ j ∧ j < b := ⟨h,by omega,hjb⟩
    simp [ind,hcov] at height
  have htime : ti < tj := by omega
  have := barrier htime
  omega

-- Higher inherited singleton is deleted earlier (stack blocker).
theorem inherited_priority (b d ti tj : Nat) (ht : tj < ti)
    (hd : b ≠ d) (barrier : tj < ti → b ≤ d) : b < d := by
  have := barrier ht
  omega

-- Candidate exterior start levels uniformly separate, even when the actual
-- matching varies with the common word.
theorem exterior_ranges (Q : Nat → Nat) (a c b d i h : Nat)
    (hac : a < d) (hcd : c < d) (hbd : b < d)
    (hab : a < b) (hcb : c < b)
    (hlev : h < i) (ha : Q a = i) (hc : Q c = h)
    (hs : ∀ x, a ≤ x → x < b → i ≤ Q x) :
    c < a ∧ b-a < d-c := by
  have hlt : c < a := by
    by_cases hlt : c < a
    · exact hlt
    · have hp := hs c (by omega) hcb
      omega
  omega

-- Pure scalar payment of J replaced zero tokens.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [fac]; exact Nat.mul_pos (by omega) ih

theorem fac_mono {a b : Nat} (h : a ≤ b) : fac a ≤ fac b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases hab : a ≤ b
    · have h1 := ih hab
      have h2 : fac b ≤ (b+1)*fac b := by
        simpa using Nat.mul_le_mul_right (fac b) (show 1 ≤ b+1 by omega)
      exact Nat.le_trans h1 h2
    · have : a = b+1 := by omega
      subst a; exact Nat.le_refl _

theorem shifted_factorials (s k J : Nat) (h : s ≤ k) :
    fac (s+J) * fac k ≤ fac s * fac (k+J) := by
  induction J with
  | zero => simp
  | succ J ih =>
    simp only [Nat.add_succ, fac]
    calc
      (s+J+1)*fac (s+J)*fac k = (s+J+1)*(fac (s+J)*fac k) := by rw [Nat.mul_assoc]
      _ ≤ (k+J+1)*(fac s*fac (k+J)) := Nat.mul_le_mul (by omega) ih
      _ = fac s*((k+J+1)*fac (k+J)) := by ac_rfl

theorem replaced_zero_payment (z k J : Nat) (hj : J ≤ z) (hz : z ≤ k+J) :
    fac z * fac k ≤ fac (z-J) * fac (k+J) := by
  have h := shifted_factorials (z-J) k J (by omega)
  simpa [Nat.sub_add_cancel hj] using h

theorem factorial_gap (k d : Nat) : fac k * (k+1)^d ≤ fac (k+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    simp only [Nat.add_succ,fac,Nat.pow_succ]
    calc
      fac k * ((k+1)^d*(k+1)) = (k+1)*(fac k*(k+1)^d) := by ac_rfl
      _ ≤ (k+d+1)*fac (k+d) := Nat.mul_le_mul (by omega) ih

-- Virtual endpoints have at most one exterior unit; J replaced zeros are paid
-- by J missing factors whenever the parity occupancy leaves that reserve.
theorem parity_reserve (p h k l delta J : Nat)
    (hp : p ≤ 2*h) (hd : delta ≤ 1) (heq : k+l = p+delta)
    (hl : h+J+1 ≤ l) : k+J ≤ h := by omega

#print axioms split_interval
#print axioms forced_successor
#print axioms projected_height_one
#print axioms normal_priority
#print axioms inherited_priority
#print axioms exterior_ranges
#print axioms fac_pos
#print axioms fac_mono
#print axioms shifted_factorials
#print axioms replaced_zero_payment
#print axioms factorial_gap
#print axioms parity_reserve
end LongOddProjection29
