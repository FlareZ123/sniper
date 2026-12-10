import Std

namespace AdjacentPairSpine

theorem tail_debit (e a tail second D : Nat)
    (ht : e + 2*a <= tail + 1)
    (hd : D = e + tail + second) :
    2*(e+a)+second <= D+1 := by omega

theorem earlier_below_endpoint (e a r K second D Dold Dmax : Nat)
    (ha : r <= a)
    (ht : 2*(e+a)+second <= D+1)
    (hold : D + 2*K <= Dold + 2*r + second)
    (hmax : Dold <= Dmax) :
    2*(e+K) <= Dmax+1 := by omega

theorem all_above_endpoint (e K second D Dmax : Nat)
    (ht : 2*(e+K)+second <= D+1) (hm : D <= Dmax) :
    2*(e+K) <= Dmax+1 := by omega

theorem mixed_charge (e K0 K ef z : Nat)
    (ha : 2*(e+K0) <= 2*z)
    (hb : K+ef <= K0+e) : K+ef <= z := by omega

theorem exterior_only_charge (K ef z : Nat)
    (h : 2*K+ef+1 <= 2*z) : K <= z := by omega

theorem exterior_only_final_side (K ef z : Nat)
    (h : 2*K+ef+1 <= 2*z) (he : 1 <= ef) : K+1 <= z := by omega

theorem exterior_only_terminal_slack (K z : Nat)
    (h : 2*K+1 <= 2*z) : K+1 <= z := by omega

theorem terminal_split_slack (p h f S : Nat)
    (hp : p <= 2*h) (hs : 1 <= S) (hf : p = 2*f+S) : f+1 <= h := by omega

def fact : Nat → Nat
  | 0 => 1
  | k+1 => (k+1) * fact k

theorem fact_mono (a b : Nat) (hab : a <= b) : fact a <= fact b := by
  induction b with
  | zero =>
    have ha : a=0 := by omega
    simp [ha]
  | succ b ih =>
    by_cases h : a=b+1
    · simp [h]
    · have h' : a<=b := by omega
      have h'' := ih h'
      simp only [fact]
      calc
        fact a <= fact b := h''
        _ = 1 * fact b := by simp
        _ <= (b+1)*fact b := Nat.mul_le_mul_right _ (by omega)

theorem terminal_split_assembly (h f K : Nat)
    (hf : f <= h) (hk : K <= f) :
    K * fact h + fact f <= fact (h+1) := by
  have hK : K*fact h <= h*fact h := Nat.mul_le_mul_right _ (Nat.le_trans hk hf)
  have hF := fact_mono f h hf
  calc
    K*fact h+fact f <= h*fact h+fact h := Nat.add_le_add hK hF
    _ = fact (h+1) := by simp [fact, Nat.add_mul]

theorem terminal_no_split_assembly (h K B : Nat)
    (hb : K+B <= h+1) : K*fact h+B*fact h <= fact (h+1) := by
  simp only [fact, ← Nat.add_mul]
  exact Nat.mul_le_mul_right _ hb

theorem nonterminal_assembly (h K : Nat) (hk : K <= h+1) :
    K*fact h <= fact (h+1) := by
  simp only [fact]
  exact Nat.mul_le_mul_right _ hk

#print axioms tail_debit
#print axioms earlier_below_endpoint
#print axioms all_above_endpoint
#print axioms mixed_charge
#print axioms exterior_only_charge
#print axioms exterior_only_final_side
#print axioms exterior_only_terminal_slack
#print axioms terminal_split_slack
#print axioms fact_mono
#print axioms terminal_split_assembly
#print axioms terminal_no_split_assembly
#print axioms nonterminal_assembly

end AdjacentPairSpine
