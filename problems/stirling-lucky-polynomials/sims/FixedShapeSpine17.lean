import Std

namespace FixedShapeSpine17

-- All natural-number statements deliberately avoid truncated subtraction.
theorem displacement_cap (q left right D z : Nat)
    (hl : 1 <= left) (hq : q <= left)
    (hz : z = left + right) (hd : D = q + 2*right) : D+1 <= 2*z := by omega

theorem nested_carry (q u : Nat)
    (h : q = 1 + (u+u)) : q = 1+2*u := by omega

theorem nested_tail_debit (e a u tail second D : Nat)
    (ht : e + 2*a <= tail + 1 + 2*u)
    (hd : D = e + tail + second) :
    2*(e+a)+second <= D+1+2*u := by omega

theorem earlier_below_endpoint (e a u r K second D Dold Dmax : Nat)
    (ha : r <= a)
    (ht : 2*(e+a)+second <= D+1+2*u)
    (hold : D + 2*K <= Dold + 2*r + second)
    (hmax : Dold <= Dmax) :
    2*(e+K) <= Dmax+1+2*u := by omega

theorem all_above_endpoint (e K u second D Dmax : Nat)
    (ht : 2*(e+K)+second <= D+1+2*u) (hm : D <= Dmax) :
    2*(e+K) <= Dmax+1+2*u := by omega

theorem descendants_repay (e K0 K ef z u : Nat)
    (ha : 2*(e+K0) <= 2*z+2*u)
    (hb : K+u+ef <= K0+e) : K+ef <= z := by omega

theorem unfinished_split (K0 K z : Nat)
    (hk : K = K0+1) (h : 2*K0+1 <= 2*z-1) : K <= z := by omega

theorem exterior_only_terminal_slack (K ef z : Nat)
    (hz : 1<=z) (h : 2*K+ef <= 2*z-1) : K+1 <= z := by omega

theorem final_internal_side (K ef z : Nat)
    (h : K+ef <= z) (he : 1 <= ef) : K+1 <= z := by omega

theorem terminal_split_slack (p h f S : Nat)
    (hp : p <= 2*h) (hs : 1 <= S) (hf : p = 2*f+S) : f+1 <= h := by omega

def fact : Nat -> Nat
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
  simp only [fact, <- Nat.add_mul]
  exact Nat.mul_le_mul_right _ hb

theorem nonterminal_assembly (h K : Nat) (hk : K <= h+1) :
    K*fact h <= fact (h+1) := by
  simp only [fact]
  exact Nat.mul_le_mul_right _ hk

#print axioms displacement_cap
#print axioms nested_carry
#print axioms nested_tail_debit
#print axioms earlier_below_endpoint
#print axioms all_above_endpoint
#print axioms descendants_repay
#print axioms unfinished_split
#print axioms exterior_only_terminal_slack
#print axioms final_internal_side
#print axioms terminal_split_slack
#print axioms fact_mono
#print axioms terminal_split_assembly
#print axioms terminal_no_split_assembly
#print axioms nonterminal_assembly
end FixedShapeSpine17
