import Std

set_option warningAsError true

namespace ExtremeEta85

private theorem sq_nonneg (x : Int) : 0 <= x * x := by
  simpa [Int.pow_succ] using Int.sq_nonneg x

/-- The factor 25 makes the strict spectral-energy obstruction integral. -/
theorem completed_square (m r : Int) :
    25 * (13*r*r + 12*(m-r)*(m-r) - 10*m*r) =
      (25*r-17*m)*(25*r-17*m) + 11*m*m := by
  grind

theorem strict_energy (m r : Int) (hm : 0 < m) :
    10*m*r < 13*r*r + 12*(m-r)*(m-r) := by
  have h1 := completed_square m r
  have h2 := sq_nonneg (25*r-17*m)
  have h3 : 0 < m*m := Int.mul_pos hm hm
  have h4 : 11*m*m = 11*(m*m) := by grind
  omega

theorem negative_eigenvalue (m r xi : Int)
    (hr : r < m) (hg : xi <= r - m) :
    (m-r)*(m-r) <= xi*xi := by
  have h1 : 0 <= (r-m-xi) := by omega
  have h2 : 0 <= (m-r-xi) := by omega
  have h3 := Int.mul_nonneg h1 h2
  have h4 : (r-m-xi)*(m-r-xi) = xi*xi-(m-r)*(m-r) := by grind
  omega

theorem energy_impossible (m r xi E : Int)
    (hm : 0 < m) (hr : r < m) (hg : xi <= r-m)
    (hlo : 13*r*r + 12*xi*xi <= E)
    (hhi : E <= 10*m*r) : False := by
  have h1 := negative_eigenvalue m r xi hr hg
  have h2 := strict_energy m r hm
  have h3 : 12*xi*xi = 12*(xi*xi) := by grind
  have h4 : 12*(m-r)*(m-r) = 12*((m-r)*(m-r)) := by grind
  omega

/-- Distinct odd primes give factors at least 2 and 4; every additional
    primary factor retains the two-unit surplus over the sum. -/
theorem pair_surplus (a b : Int) (ha : 2 <= a) (hb : 4 <= b) :
    a+b+2 <= a*b := by
  have h := Int.mul_nonneg (show 0 <= a-2 by omega) (show 0 <= b-1 by omega)
  have h' : (a-2)*(b-1) = a*b-a-2*b+2 := by grind
  omega

theorem extend_surplus (prod sum c : Int)
    (hs : 2 <= sum) (hc : 2 <= c) (hp : sum+2 <= prod) :
    sum+c+2 <= prod*c := by
  have h1 := Int.mul_nonneg (show 0 <= prod-sum-2 by omega) (show 0 <= c by omega)
  have h2 := Int.mul_nonneg (show 0 <= sum by omega) (show 0 <= c-1 by omega)
  have h3 : (prod-sum-2)*c = prod*c-sum*c-2*c := by grind
  have h4 : sum*(c-1) = sum*c-sum := by grind
  omega

/-- If all lowest primary axes are scalar, the full product congruence
    forces one of the two extremal within-layer Fourier values. -/
theorem eta_extreme (n r eta q : Int) (hn : 0 < n)
    (hrn : r < n) (he : -r <= eta) (he' : eta <= r)
    (hq : r-eta = n*q) : eta = r ∨ eta = r-n := by
  have hpos : 0 <= q := by
    apply Int.le_of_not_gt
    intro h
    have h' := Int.mul_neg_of_pos_of_neg hn h
    omega
  have hlt : q < 2 := by
    apply Int.lt_of_not_ge
    intro h
    have h' := Int.mul_nonneg (show 0 <= q-2 by omega) (show 0 <= n by omega)
    have heq : (q-2)*n = n*q-2*n := by grind
    omega
  have hcases : q = 0 ∨ q = 1 := by omega
  rcases hcases with h | h <;> simp [h] at hq <;> omega

#print axioms completed_square
#print axioms strict_energy
#print axioms negative_eigenvalue
#print axioms energy_impossible
#print axioms pair_surplus
#print axioms extend_surplus
#print axioms eta_extreme
end ExtremeEta85
