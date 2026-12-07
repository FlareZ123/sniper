import Std
namespace ParityReconstruction100

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem pow_le_fac (n : Nat) : 2^n ≤ fac (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    change 2^n * 2 ≤ (n+2)*fac (n+1)
    calc
      2^n * 2 ≤ fac (n+1)*2 := Nat.mul_le_mul_right _ ih
      _ = 2 * fac (n+1) := Nat.mul_comm _ _
      _ ≤ (n+2)*fac (n+1) := Nat.mul_le_mul_right _ (by omega)

theorem succ_le_pow (n : Nat) : n+1 ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

-- A local move covering a still-unopened two would have d >= 3.
theorem cap_two_no_lower_cover (q T d : Nat) (hq : 0 < q)
    (ht : 0 < T) (he : d=q+2*T) : 3 ≤ d := by omega

theorem cap_two_fixed (q T d : Nat) (hq : 0 < q)
    (hd : d≤2) (he : d=q+2*T) : T=0 ∧ d=q := by omega

-- In a two-occurrence label whose two event times have fixed orientation,
-- at one differing hidden-event time the other history has an open label.
theorem hidden_open_obstruction (a b r : Nat) (hab : a<b)
    (ha : a<r) (hb : b<r) : a<b ∧ b<r := by omega

theorem hidden_close_obstruction (a b r : Nat) (hab : a<b)
    (ha : r<a) (hb : r<b) : r<a ∧ a<b := by omega

-- t+min(r_even,r_odd) is the recorded parity length. For e<=1,
-- or for e=2 with unequal parity counts, it is <= ceil(p/2).
theorem parity_budget (t r s e : Nat) (he : e≤1) :
    t+min r s ≤ (2*t+r+s-e+1)/2 := by omega

theorem unequal_external_budget (t r s : Nat) (hne : r≠s) :
    t+min r s ≤ (2*t+r+s-2+1)/2 := by omega

theorem external_pair_budget (t s : Nat) (ht : 0<t) :
    t-1+s = (2*t+2*s-2+1)/2 := by omega

-- Product of chain factorials, each chain has one root and k additional labels.
def extras : List Nat → Nat
  | [] => 0
  | k::ks => k+extras ks

def chainFactor : List Nat → Nat
  | [] => 1
  | k::ks => fac (k+1)*chainFactor ks

theorem chain_factor (ks : List Nat) : 2^extras ks ≤ chainFactor ks := by
  induction ks with
  | nil => decide
  | cons k ks ih =>
    simp only [extras,chainFactor,Nat.pow_add]
    exact Nat.mul_le_mul (pow_le_fac k) ih

theorem external_positions_pay (ks : List Nat) : extras ks + 1 ≤ chainFactor ks :=
  Nat.le_trans (succ_le_pow _) (chain_factor ks)

#print axioms pow_le_fac
#print axioms succ_le_pow
#print axioms cap_two_no_lower_cover
#print axioms cap_two_fixed
#print axioms hidden_open_obstruction
#print axioms hidden_close_obstruction
#print axioms parity_budget
#print axioms unequal_external_budget
#print axioms external_pair_budget
#print axioms chain_factor
#print axioms external_positions_pay
end ParityReconstruction100
