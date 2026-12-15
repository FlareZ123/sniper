import Lean

namespace BalancedOddSlices139

-- Inverse-closed support in the constant skew orientation, after clearing denominators.
theorem constant_skew_congruences (N r k e : Int)
    (h : k*(4*r-2*r*N+3*N)-e*r*N=2*r*r-r*N*(r-1)) :
    (N ∣ 2*r*(r-2*k)) ∧ (r ∣ 3*N*k) := by
  constructor
  · refine ⟨k*(-2*r+3)-e*r+r*(r-1), ?_⟩
    grind
  · refine ⟨2*r-N*(r-1)-k*(4-2*N)+e*N, ?_⟩
    grind

-- The delta orientation gives the same coprime-size contradiction.
theorem constant_delta_congruences (N r k e : Int)
    (h : 2*k*(3*N-r*N+r)-2*e*r*N=2*r*N-r*r*N+r*r) :
    (N ∣ r*(r-2*k)) ∧ (r ∣ 6*N*k) := by
  constructor
  · refine ⟨2*k*(3-r)-2*e*r-2*r+r*r, ?_⟩
    grind
  · refine ⟨2*N-r*N+r+2*k*N-2*k+2*e*N, ?_⟩
    grind

-- The only possible outer size after the delta congruence is r=3.
theorem delta_three_pell (N k : Int)
    (h : (2*N-3*N+3)*(2-3)*N=2*(N-3*k)*(2*N-3*k)) :
    3*(N-2*k)^2=N*(N-2) := by grind

-- Two odd squares cannot differ by twice one in this orientation.
theorem odd_square_mod8 (a : Int) (ha : a % 2 = 1) : a*a % 8 = 1 := by
  rw [Int.mul_emod]
  have hs : a%8 = 1 ∨ a%8 = 3 ∨ a%8 = 5 ∨ a%8 = 7 := by omega
  rcases hs with h|h|h|h <;> rw [h] <;> decide

theorem pell_square_obstruction (a b : Int) (ha : a%2=1) (hb : b%2=1)
    (h : a*a-3*b*b=2) : False := by
  have ha8 := odd_square_mod8 a ha
  have hb8 := odd_square_mod8 b hb
  have h' : a*a - 3*(b*b) = 2 := by grind
  have hh := congrArg (fun z : Int => z % 8) h'
  rw [Int.sub_emod, ha8, Int.mul_emod, hb8] at hh
  exact (by decide : ¬ (1 - 3 % 8 * 1 % 8) % 8 = (2 : Int) % 8) hh

-- The lambda=-1 case is impossible also at r=3.
theorem minus_one_all_odd (N r : Rat) (hN : 3≤N) (hr : r=3 ∨ 5≤r) :
    3/r+1/N ≠ 1 := by
  have hnp : 0<N := by grind
  rcases hr with h | h
  · subst r
    intro he
    grind
  · have hrp : 0<r := by grind
    intro he
    have heq : 3*N+r=N*r := by grind
    have hm := Rat.mul_le_mul_of_nonneg_right (show (2:Rat)≤N-1 by grind) (show 0≤r-3 by grind)
    have hp : (4:Rat)≤2*(r-3) := by grind
    grind

#print axioms constant_skew_congruences
#print axioms constant_delta_congruences
#print axioms delta_three_pell
#print axioms odd_square_mod8
#print axioms pell_square_obstruction
#print axioms minus_one_all_odd

end BalancedOddSlices139
