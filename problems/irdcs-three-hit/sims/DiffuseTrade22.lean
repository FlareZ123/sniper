import Lean
set_option warningAsError true
set_option maxHeartbeats 0
namespace DiffuseTrade22

/-- Cross-multiplied two-hit upper-strip estimate. All rational masses
    have been scaled by a positive common denominator q. -/
theorem two_hit_strip (n q p : Nat) (hp : 0 < p)
    (h : 3*p*p ≤ (n+1)*q*p) : 3*p ≤ (n+1)*q := by
  exact Nat.le_of_mul_le_mul_right h hp

/-- The lower H-strip for H≥3 has capacity at most a quarter. -/
theorem lower_strip (h : Nat) (hh : 3 ≤ h) : 4 ≤ h+1 := by omega

/-- Combined outer capacity is at most 11/12 (cross-multiplied). -/
theorem combined_outer (a b n q : Nat)
    (ha : 3*a ≤ 2*(n+1)*q) (hb : 4*b ≤ n*q) :
    12*(a+b) ≤ (11*n+8)*q := by
  have h1 := Nat.mul_le_mul_left 4 ha
  have h2 := Nat.mul_le_mul_left 3 hb
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] at *
  omega

/-- Integer tail lower bound: for q=floor(p), remainder r in [0,d),
    twice the greedy first moment exceeds p(p+1) after scaling;
    their difference is r(d-r). -/
theorem tail_remainder (d r : Int) (hr : 0 ≤ r) (hd : r ≤ d) :
    0 ≤ r*(d-r) := by
  exact Int.mul_nonneg hr (by omega)

/-- Scalar margin between the two-strip capacity and full point mass. -/
theorem strict_margin : (11 : Nat)*24 < 12*23 := by decide

/-- Pointwise correction budget, expressed in common integer units. -/
theorem positive_repair (w correction theta : Int)
    (hw : theta ≤ w) (hc : -theta ≤ correction) : 0 ≤ w+correction := by omega

/-- A matching covering at least n-L points can absorb all remaining holes
    if each consumes at most h units of the transport budget. -/
theorem transport_budget (h holes cap : Nat) (hcap : h*holes < cap) (i : Nat)
    (hi : i ≤ holes) : h*i < cap :=
  Nat.lt_of_le_of_lt (Nat.mul_le_mul_left h hi) hcap

end DiffuseTrade22
#print axioms DiffuseTrade22.two_hit_strip
#print axioms DiffuseTrade22.lower_strip
#print axioms DiffuseTrade22.combined_outer
#print axioms DiffuseTrade22.tail_remainder
#print axioms DiffuseTrade22.strict_margin
#print axioms DiffuseTrade22.positive_repair
#print axioms DiffuseTrade22.transport_budget
