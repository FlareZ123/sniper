import Std
namespace ForcedPorts57
theorem hall_capacity (d L Y N cap : Nat) (hd : 0 < d)
    (h : d*Y ≤ d*(N+cap)+L) : Y ≤ N+cap+L/d := by
  by_cases hn : Y ≤ N+cap+L/d
  · exact hn
  · have hy : N+cap+L/d+1 ≤ Y := by omega
    have hm := Nat.mul_le_mul_left d hy
    have hr : L < d*(L/d+1) := by
      have hmod := Nat.mod_lt L hd
      have hdiv := Nat.mod_add_div L d
      rw [Nat.mul_add, Nat.mul_one]
      omega
    have hx : d*(N+cap+L/d+1) = d*(N+cap) + d*(L/d+1) := by
      rw [show N+cap+L/d+1 = (N+cap)+(L/d+1) by omega, Nat.mul_add]
    rw [hx] at hm
    omega
theorem barrier_slack (r k l a w extra even marker comps odd deficiency : Int)
    (hr : comps = (r-l-w)-(k-l-a)-extra)
    (ho : odd = comps-even) (hd : deficiency = odd-a-marker) :
    r-k-deficiency = w+extra+even+marker := by omega
theorem symmetric_parity (k b ell q qr nu nur : Int)
    (hq : q-qr = 2*(nu-nur)) (hm : nu-nur ≥ k-b-qr-ell)
    (_hmono : nu ≥ nur) : q+qr ≥ 2*(k-b-ell) := by omega
theorem tight_forcing (k q qr : Int) (hq : q ≤ k)
    (h : q+qr ≥ 2*k) : qr ≥ k := by omega
theorem extreme_alternative (k l q qr : Int) (h : q+qr ≥ 2*k)
    (hqr : qr = k-l) : q ≥ k+l := by omega
theorem forced_cost (B k n q qr m slack : Int)
    (hn : n=2*B+k) (hq : q≤k) (hs : q+qr≥2*(k-slack))
    (hm : 2*m≤n-qr) : m≤B+slack := by omega
#print axioms hall_capacity
#print axioms barrier_slack
#print axioms symmetric_parity
#print axioms tight_forcing
#print axioms extreme_alternative
#print axioms forced_cost
end ForcedPorts57
