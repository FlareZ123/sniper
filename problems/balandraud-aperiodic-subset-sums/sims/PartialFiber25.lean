import Std

namespace PartialFiber25

-- All variables represent cardinalities or integral slack. The set-theoretic
-- Kneser/CD/Vosper arguments are not encoded here.
theorem clipping_violation (q m L e f : Int)
    (hf : f = q-L) (hm : e >= q-m) (hv : L > e+1) : m > f+1 := by omega

theorem graph_budget (q m L e f u : Int)
    (hf : f=q-L) (he : e=q-m+u) (hv : L>e+1) : f+u < m-1 := by omega

theorem coset_intersection_cost (r1 r2 a b k n : Int)
    (h1 : r1 >= 1) (h2 : r2 >= 1) (hk : k>=1) (hb : b>=k)
    (h : n <= (r1-1)*a+r2*k) :
    n-k <= (r1-1)*a+(r2-1)*b := by
  have hle : (r2-1)*k <= (r2-1)*b := Int.mul_le_mul_of_nonneg_left hb (by omega)
  simp only [Int.sub_mul, Int.one_mul] at hle h ⊢
  omega

theorem generating_coset_cost (m k s : Int)
    (hm : s>=m) (hs : s>=2*k) : 2*(s-k)>=m := by omega

theorem connectivity_cut (h f k x1 x2 y1 y2 b1 b2 m : Int)
    (hx : x1+x2=h-k) (hy : y1+y2=h-f)
    (hc1 : x1+y2 <= h-b1) (hc2 : x2+y1 <= h-b2)
    (hb1 : 2*b1>=m) (hb2 : 2*b2>=m) : f+k>=m := by omega

theorem global_gap_payment (m h gA gB budget : Int)
    (hh : h>=1) (ha : h>1 -> gA+gB>=h)
    (hnA : gA>=0) (hnB : gB>=0)
    (hb : budget>=m+gA+gB-h) : budget>=m-1 := by
  by_cases hh1 : h=1
  · omega
  · have := ha (by omega); omega

theorem max_step_uniqueness (q L e hA hB fA fB nA : Int)
    (hh : hA+hB=q-e+fA+fB) (hn : hA+nA>=q-fA)
    (hcross : hB+2*hA+nA <= 2*q-L) (hfB : fB>=0) : L<=e := by omega

theorem singleton_partner_dominant (q m k h f fA eA L e bad : Int)
    (hf : f=q-L) (he : e=eA+q-m-k) (hd : eA=q-h+fA)
    (hcross : h+k<=q) (hv : L>e+1) (hbad : bad<=fA) : m>f+bad := by omega

#print axioms clipping_violation
#print axioms graph_budget
#print axioms coset_intersection_cost
#print axioms generating_coset_cost
#print axioms connectivity_cut
#print axioms global_gap_payment
#print axioms max_step_uniqueness
#print axioms singleton_partner_dominant
end PartialFiber25
