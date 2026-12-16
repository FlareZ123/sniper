import Std.Tactic

namespace PrivateBox14

set_option maxHeartbeats 4000000

-- A tensor difference with one, two, or three free primary coordinates.
theorem diff1 (a b : Int) (ha : -16 <= a ∧ a <= 16)
    (hb : -16 <= b ∧ b <= 16) : -32 <= a-b ∧ a-b <= 32 := by omega

theorem diff2 (a b c d : Int) (ha : -8 <= a ∧ a <= 8)
    (hb : -8 <= b ∧ b <= 8) (hc : -8 <= c ∧ c <= 8)
    (hd : -8 <= d ∧ d <= 8) : -32 <= a-b-c+d ∧ a-b-c+d <= 32 := by omega

theorem diff3 (a b c d e f g h : Int) (ha : -4 <= a ∧ a <= 4)
    (hb : -4 <= b ∧ b <= 4) (hc : -4 <= c ∧ c <= 4)
    (hd : -4 <= d ∧ d <= 4) (he : -4 <= e ∧ e <= 4)
    (hf : -4 <= f ∧ f <= 4) (hg : -4 <= g ∧ g <= 4)
    (hh : -4 <= h ∧ h <= 4) :
    -32 <= a-b-c+d-e+f+g-h ∧ a-b-c+d-e+f+g-h <= 32 := by omega

theorem boundedMultiple (q z : Int) (hq : 32 < q)
    (hz : -32 <= z ∧ z <= 32) (hdiv : q ∣ z) : z = 0 := by
  apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdiv
  omega

theorem largeProduct (p q m : Nat) (hprod : 32 < p*q)
    (hscaled : q*m <= 16) : 2*m < p := by
  by_cases hp : p <= 2*m
  · have h := Nat.mul_le_mul_right q hp
    rw [Nat.mul_assoc, Nat.mul_comm m q] at h
    omega
  · omega

-- A first nonzero trace digit cannot have any further factor of p.
theorem lockedEntry (p m u v x : Int) (s : Nat) (_hm : 0 <= m)
    (hp : 2*m < p) (hu : -m <= u ∧ u <= m)
    (hv : -m <= v ∧ v <= m) (hx : x ≠ 0)
    (he : x = p^s*(u-v)) : ¬ p^(s+1) ∣ x := by
  intro hdiv
  obtain ⟨k, hk⟩ := hdiv
  have hpn : p^s ≠ 0 := Int.pow_ne_zero (by omega)
  rw [he, Int.pow_succ, Int.mul_assoc] at hk
  have hk' : u-v = p*k := Int.eq_of_mul_eq_mul_left hpn hk
  have hz : u-v = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs
    (show p ∣ u-v from ⟨k,hk'⟩) (by omega)
  rw [he,hz,Int.mul_zero] at hx
  exact hx rfl

-- Exact candidate gaps when both singleton primes are separated.
def powers : List (Nat × Nat) := [(3,3),(3,9),(5,5),(7,7),(11,11),(13,13)]
def gaps : List Nat := powers.flatMap fun (p,a) => powers.flatMap fun (q,b) =>
  (List.range' 1 16).filterMap fun f =>
    if p < q ∧ 32 < p*q ∧ a*f <= 16 ∧ b*f <= 16 ∧ Nat.gcd (p*q) f = 1
    then some (a*b*f) else none

#eval gaps

theorem gapList : gaps = [33,39,99,117,35,70,55,65,77,91,143] := by decide

#print axioms diff1
#print axioms diff2
#print axioms diff3
#print axioms boundedMultiple
#print axioms largeProduct
#print axioms lockedEntry
#print axioms gapList
end PrivateBox14
