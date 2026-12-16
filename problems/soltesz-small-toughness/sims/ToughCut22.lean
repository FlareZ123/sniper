import Std

namespace ToughCut22

-- All quantities are integer counts. These lemmas are the scalar part of the
-- graph proof; the component identities and the orientation are analytic.
theorem localization (k n r c : Int)
    (hr : 1 <= r) (hc : c <= k*n - (r-1))
    (hcritical : k*n < c+1) : r = 1 := by omega

theorem localization_rational (p q n r c : Int)
    (hp : 1 <= p) (hr : 1 <= r)
    (hc : p*c <= q*n - p*(r-1))
    (hcritical : q*n < p*(c+1)) : r = 1 := by
  by_cases h : r = 1
  · exact h
  · have hr' : 2 <= r := by omega
    have hh : 0 <= p*(r-2) := Int.mul_nonneg (by omega) (by omega)
    simp only [Int.mul_sub, Int.mul_add, Int.mul_one] at *
    have hp2 : p*2 = p+p := by omega
    omega

theorem tight_pair (k a b common : Int)
    (ha : a+1 <= k) (hb : b+1 <= k)
    (hs : a+b+common = 2*k) : 2 <= common := by omega

theorem low_degree_peel (k n g delta : Int)
    (hg : g <= k*n) (hd : delta <= k) :
    g+delta <= k*(n+1) := by
  rw [Int.mul_add, Int.mul_one]
  omega

theorem disjoint_witness (k n r h p detached : Int)
    (ht : h+detached = k*n)
    (ha : detached <= k*n-r)
    (hp : p=h+1) (hr : p <= r) : False := by omega

theorem disjoint_witness_rational (p q n r h groups detached : Int)
    (hp : 1 <= p)
    (ht : q*n < p*(h+detached+1))
    (ha : p*detached <= q*n-p*r)
    (hg : groups=h+1) (hr : groups <= r) : False := by
  have hz : 0 <= p*(r-h-1) := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.mul_sub, Int.mul_add, Int.mul_one] at *
  omega

end ToughCut22
#print axioms ToughCut22.localization
#print axioms ToughCut22.localization_rational
#print axioms ToughCut22.tight_pair
#print axioms ToughCut22.low_degree_peel
#print axioms ToughCut22.disjoint_witness
#print axioms ToughCut22.disjoint_witness_rational
