import Lean
namespace ExactSymmetric18

-- The combinatorial inputs to these scalar lemmas are proved in the note.
-- c = r - 2*t, h = floor(d/2), k bounds the gap-only starts in a tag.
theorem no_straddling (t r c d k : Int)
    (hr : r = 2*t+c) (hc : 2<=c) (hdk : d+k<=t+2) :
    2*r+1-d > 3*t+k := by omega

theorem adjacent_good_count (c d u : Int)
    (hc : 2<=c) (hd : 3<=d) (hu : 1<=u) :
    2*c-d+4*(d-2)>2 := by omega

theorem largest_gap_half (c d h uP uQ : Int)
    (hc : 2<=c) (hh : 2*h<=d ∧ d<2*h+2)
    (hmax : uQ<=uP) (hcover : 2*uP-uQ<=h-c+2) :
    uP<=h := by omega

theorem residue_contradiction (c d h uQ : Int)
    (hc : 2<=c) (hh : 2*h<=d ∧ d<2*h+2)
    (hu : uQ<=h) : d-1+c-h>uQ := by omega

theorem empty_tag_residue_contradiction (c d h : Int)
    (hc : 2<=c) (hd : 3<=d) (hh : 2*h<=d ∧ d<2*h+2) :
    0<d-1+c-h := by omega

theorem small_component_isolation (t r c d : Int)
    (hc : 2<=c) (hr : r=2*t+c) (hd : d<=t+1) :
    2*r+1-d>3*t+2 ∧ 3*r-6*t+1>4 ∧ 2*r-4*t>2 := by omega

theorem two_gap_ap_tail (t r h : Int)
    (hr : r=2*t+2) (hh : 0<=h ∧ h<=2*(t-1)) :
    0<h+2 ∧ h+4<=r := by omega

theorem two_gap_ap_interior (h g : Int) (hh : 0<h) (hg : 5<=g) :
    h<h+1 ∧ h+1<h+2 ∧ h+2<h+3 ∧ h+3<h+4 ∧ h+4<h+g := by omega

theorem symmetric_tail_width (t c d x P v : Int)
    (hc : 2<=c) (hx : x>=t+2*c+1-d)
    (hP : 2*P<=t) (hv : v=t-2*(d-1)) : 2*x>2*P+v := by omega

theorem missing_zeros_merge (t r c d x p R v PB PC : Int)
    (hc : 2<=c) (hr : r=2*t+c) (hp : p=x+d) (hR : R=r-p)
    (hsmall : 2*R<=PB+PC) (hv : v=t-2*(d-1))
    (hbudget : PB+PC<=t-1) : 2*x>2*(PB+PC)+v+2 := by omega

theorem min_gap_size_bound (t d k : Int)
    (hd : 2<=d ∧ d<=t+1) (hk : 0<=k) (h : k*(d-1)<=t) : d+k<=t+2 := by
  by_cases hk0 : k=0
  · omega
  have ha : 0<=k-1 := by omega
  have hb : 0<=d-2 := by omega
  have hp := Int.mul_nonneg ha hb
  have he : (k-1)*(d-2)=k*(d-1)-k-d+2 := by
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_one, Int.one_mul]
    have he2 : k*2=k+k := by rw [Int.mul_comm k 2]; omega
    omega
  rw [he] at hp
  omega

#print axioms no_straddling
#print axioms adjacent_good_count
#print axioms largest_gap_half
#print axioms residue_contradiction
#print axioms empty_tag_residue_contradiction
#print axioms small_component_isolation
#print axioms two_gap_ap_tail
#print axioms two_gap_ap_interior
#print axioms symmetric_tail_width
#print axioms missing_zeros_merge
#print axioms min_gap_size_bound
end ExactSymmetric18
