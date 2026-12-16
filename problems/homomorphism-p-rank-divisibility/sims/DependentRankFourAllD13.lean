import Std
import Std.Tactic

namespace DependentRankFourAllD13

-- Use m = 2^(d-2), n=4*m. The product n*(z-b) is abstracted by T.
theorem critical_surplus_budget (m T D s H h z b : Int)
    (hl : T+4*m-s+b+H <= D)
    (hu : D <= h+m+T-2*(z-b)) : 3*m+(H-h)+2*z-b <= s := by omega

theorem nonpermuting_early_excluded (p s z g : Int)
    (hp : 4 <= p) (hz : 1 <= z) (hg : 0 <= g)
    (hs : s <= 6*p+2) (hlo : 7*p-2 <= s-z-g) : False := by omega

theorem early_surplus_count (m s z g : Int)
    (hz : 1 <= z) (hg : 0 <= g) (hs : s <= 3*m+2)
    (hlo : 3*m <= s-z-g) : z+g <= 2 := by omega

theorem two_surplus_free (m s H h b : Int) (hs : s <= 3*m+2) (hh : h <= H)
    (hb : b <= 2) (hg : 3*m+(H-h)+4-b <= s) : b=2 ∧ H=h := by omega

theorem extra_permutation_free (m s H h b : Int) (hs : s <= 3*m+2) (hh : h < H)
    (hb : b <= 1) (hg : 3*m+(H-h)+2-b <= s) : b=1 ∧ H=h+1 ∧ s=3*m+2 := by omega

theorem exceptional_free_equalities (m D DA s H h : Int)
    (hs : s <= 3*m+2) (he : H = h)
    (hl : 8*m-s+H <= D) (hu : D <= DA+4*m-2)
    (ha : DA <= m+h) : s=3*m+2 ∧ DA=m+h ∧ D=5*m+h-2 := by omega

theorem two_generator_rank_two_excluded (m D h s : Int)
    (hh : 1 <= h) (hs : s <= 3*m+1)
    (hlo : 8*m+h-s <= D) (hhi : D <= 5*m-2) : False := by omega

theorem two_generator_free_row_excluded (m D h s K : Int)
    (hh : 1 <= h) (hs : s <= 3*m+1) (hm : 4 <= m)
    (hlo : 8*m+h-s <= D) (hK : K <= 6*m-3-D) : K < 2*m-2 := by omega

theorem extra_permutation_excluded (m D h w : Int)
    (hl : m <= D-h) (hu : D-h <= w+h+m-4) (hw : w+h <= 3) : False := by omega

theorem witness_rank_and_fiber (n m L r z : Int)
    (hr : r=(L-1)*n+(n-m+2)+(n-1)+2)
    (hz : z=(L-1)*(n-1)+(n-m)+(n-2)) :
    r=(L+1)*n-m+3 ∧ z=r-L-4 := by
  have h1 : (L-1)*n=L*n-n := by simp [Int.sub_mul]
  have h3 : (L+1)*n=L*n+n := by simp [Int.add_mul]
  have h2 : (L-1)*(n-1)=L*n-n-L+1 := by
    simp [Int.sub_mul, Int.mul_sub]
    omega
  omega

theorem witness_valuation (r L c z : Int) (hz : z=r-L-4) :
    z+(c-6)+9=r-L+c-1 := by omega

theorem first_saving (n m c : Int) : c*n+3*m+3=(c+1)*n-(m-3) ↔ n=4*m := by
  simp [Int.add_mul]
  omega

#print axioms critical_surplus_budget
#print axioms nonpermuting_early_excluded
#print axioms early_surplus_count
#print axioms two_surplus_free
#print axioms extra_permutation_free
#print axioms exceptional_free_equalities
#print axioms two_generator_rank_two_excluded
#print axioms two_generator_free_row_excluded
#print axioms extra_permutation_excluded
#print axioms witness_rank_and_fiber
#print axioms witness_valuation
#print axioms first_saving
end DependentRankFourAllD13
