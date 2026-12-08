import Std

namespace BalancedPath9

theorem product_bound (s k : Nat) (hk : k ≤ 4*s) : k * (4*s-k) ≤ 4*s*s := by
  have h : (0 : Int) ≤ ((k : Int) - 2*(s : Int)) * ((k : Int) - 2*(s : Int)) := by
    rcases Int.le_total 0 ((k : Int) - 2*(s : Int)) with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have hEq : (4 : Int)*(s : Int)*(s : Int) - (k : Int)*(4*(s : Int)-(k : Int)) = ((k : Int)-2*(s : Int))*((k : Int)-2*(s : Int)) := by grind
  have hh : (k : Int)*(4*(s : Int)-(k : Int)) ≤ 4*(s : Int)*(s : Int) := by omega
  have he : (↑(4*s-k) : Int) = 4*(s : Int)-(k : Int) := by omega
  have hg : ((↑(k*(4*s-k)) : Int)) ≤ (↑(4*s*s) : Int) := by
    simp [he]
    exact hh
  exact Int.ofNat_le.mp hg

theorem decrease (s k : Nat) (hs : 0 < s) (hk : s < k) (hkq : k < 4*s) :
  let q := 4*s
  let d := q*s/k
  let e := min (q-1) (q*s/(q-d))
  q-1-e < k := by
  dsimp
  have hb : (4*s-k)*k ≤ 4*s*s := by
    rw [Nat.mul_comm (4*s-k) k]
    exact product_bound s k (by omega)
  have hd : 4*s-k ≤ 4*s*s/k := (Nat.le_div_iff_mul_le (by omega)).2 hb
  have hdlt : 4*s*s/k < 4*s := (Nat.div_lt_iff_lt_mul (by omega)).2 (by
    have h := Nat.mul_lt_mul_of_pos_left hk (show 0 < 4*s by omega)
    exact h)
  have he : 4*s*s/k ≤ 4*s*s/(4*s-4*s*s/k) := Nat.div_le_div_left (by omega) (by omega)
  have hmin : 4*s-k ≤ min (4*s-1) (4*s*s/(4*s-4*s*s/k)) := Nat.le_min.mpr ⟨by omega, Nat.le_trans hd he⟩
  omega
theorem window_upper (q d t l s : Nat) (hq : 0 < q) (h : l*d ≤ q*s) :
    (t+l)*d/q ≤ t*d/q+s := by
  have h' : (t+l)*d ≤ t*d+q*s := by rw [Nat.add_mul]; omega
  have H := Nat.div_le_div_right (c := q) h'
  rw [Nat.add_mul_div_left _ _ hq] at H
  exact H

theorem window_lower (q d t l s : Nat) (hq : 0 < q) (hd : d ≤ q) (h : l*(q-d) ≤ q*s) :
    t*d/q+(l-s) ≤ (t+l)*d/q := by
  by_cases hs : l ≤ s
  · have H : t*d ≤ (t+l)*d := Nat.mul_le_mul_right d (by omega)
    simpa [Nat.sub_eq_zero_of_le hs] using Nat.div_le_div_right (c := q) H
  have hh : q*(l-s) ≤ l*d := by
    have H := Nat.mul_sub l q d
    have H' := Nat.mul_sub q l s
    have H'' := Nat.mul_le_mul_left l hd
    rw [H] at h
    rw [H']
    rw [Nat.mul_comm q l]
    omega
  have h' : t*d+q*(l-s) ≤ (t+l)*d := by rw [Nat.add_mul]; omega
  have H := Nat.div_le_div_right (c := q) h'
  rw [Nat.add_mul_div_left _ _ hq] at H
  exact H

-- A mechanical-word bit is zero or one; every window sum telescopes.
def bit (q d t : Nat) : Nat := (t+1)*d/q - t*d/q

theorem bit_cap (q d t : Nat) (hq : 0 < q) (hd : d ≤ q) : bit q d t ≤ 1 := by
  have h := window_upper q d t 1 1 hq (by simpa using hd)
  unfold bit
  omega

theorem bit_period (q d t : Nat) (hq : 0 < q) : bit q d (t+q) = bit q d t := by
  have H : (t+q+1)*d = (t+1)*d+q*d := by grind
  have H' : (t+q)*d = t*d+q*d := Nat.add_mul _ _ _
  unfold bit
  rw [H,H',Nat.add_mul_div_left _ _ hq,Nat.add_mul_div_left _ _ hq]
  omega

def countWindow (q d t : Nat) : Nat → Nat
  | 0 => 0
  | l+1 => countWindow q d t l + bit q d (t+l)

theorem count_telescopes (q d t l : Nat) : countWindow q d t l = (t+l)*d/q - t*d/q := by
  induction l with
  | zero => simp [countWindow]
  | succ l ih =>
    rw [countWindow,ih,bit]
    have h1 : t*d/q ≤ (t+l)*d/q := Nat.div_le_div_right (Nat.mul_le_mul_right d (by omega))
    have h2 : (t+l)*d/q ≤ (t+l+1)*d/q := Nat.div_le_div_right (Nat.mul_le_mul_right d (by omega))
    rw [show t+(l+1)=t+l+1 by omega]
    omega

theorem balanced_card (q d : Nat) (hq : 0 < q) : countWindow q d 0 q = d := by
  rw [count_telescopes]
  simp [Nat.mul_div_cancel_left _ hq]

theorem balanced_windows (q d t l s : Nat) (hq : 0 < q) (h : l*d ≤ q*s) : countWindow q d t l ≤ s := by
  rw [count_telescopes]
  have H := window_upper q d t l s hq h
  omega

theorem complement_windows (q d t l s : Nat) (hq : 0 < q) (hd : d ≤ q) (h : l*(q-d) ≤ q*s) :
    l-countWindow q d t l ≤ s := by
  rw [count_telescopes]
  have H := window_lower q d t l s hq hd h
  omega

#print axioms product_bound
#print axioms decrease
#print axioms bit_cap
#print axioms bit_period
#print axioms balanced_card
#print axioms balanced_windows
#print axioms complement_windows
end BalancedPath9
