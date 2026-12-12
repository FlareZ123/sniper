import Std

namespace CrossingGolomb86

/-- The two adjoining classical run groups give an exact drifting run law. -/
theorem crossing_floor (r g m s j alpha x : Int)
    (hg : 0 < g) (hr : r = g*m+s) (hx : x=(g+1)*j+alpha)
    (ha : 0 <= alpha) (ha' : alpha < g+1) :
    x/(g+1)-(x-r)/g=m-(j+alpha-s)/g := by
  have h1 : x=alpha+(g+1)*j := by omega
  have h2 : x-r=(j+alpha-s)+g*(j-m) := by
    rw [hx,hr,Int.add_mul,Int.one_mul,Int.mul_sub]
    omega
  rw [h1, Int.add_mul_ediv_left _ _ (by omega : g+1 ≠ 0)]
  have he : alpha/(g+1)=0 := Int.ediv_eq_zero_of_lt ha ha'
  have h3 : alpha + (g+1)*j-r=(j+alpha-s)+g*(j-m) := by omega
  rw [he,h3,Int.add_mul_ediv_left _ _ (by omega : g ≠ 0)]
  omega

theorem crossing_high (g m z : Int) (hg : 0<g) (hz : -g<=z) (hz' : z<g) :
    m-z/g = if z<0 then m+1 else m := by
  by_cases hn : z<0
  · have hh : z+g>=0 := by omega
    have hh' : z+g<g := by omega
    have hq : (z+g)/g=0 := Int.ediv_eq_zero_of_lt hh hh'
    have he : z+g=z+g*1 := by omega
    rw [he, Int.add_mul_ediv_left _ _ (by omega : g ≠ 0)] at hq
    simp [hn]; omega
  · have hq : z/g=0 := Int.ediv_eq_zero_of_lt (by omega) hz'
    simp [hn,hq]

/-- A suffix and the following prefix contain h or h-1 high terms. -/
theorem high_count (h alpha : Int) (_hh : 1<=h) (_ha : 0<=alpha) :
    max (h-alpha) 0 + min alpha (h-1)=h ∨
    max (h-alpha) 0 + min alpha (h-1)=h-1 := by
  omega

theorem excess (g m s j h c r : Int)
    (hr : r=g*m+s) (hh : h=s-j) (hc : c=h ∨ c=h-1) :
    (g+1)*m+c-r=m-j ∨ (g+1)*m+c-r=m-j-1 := by
  rw [Int.add_mul,Int.one_mul,hr]
  omega

/-- All potential positions are between the g and g+2 boundaries. -/
theorem run_dichotomy (r m delta A B0 B1 B2 : Int)
    (_hm : 0<m) (hd : 0<delta) (hd' : delta<m)
    (hA : 0<=A) (hA' : A<=m)
    (h0 : B0<=r+delta-m) (h1 : B1=r+delta) (h2 : B2>=r+delta+m) :
    B0<=A+r ∧ A+r<B2 ∧ (B1<=A+r ↔ delta<=A) := by omega

/-- The two adjacent gap types force the child block count. -/
theorem child_count (g m k r : Int) (hg : 0<g)
    (hmin : m*(g+1)<=r) (hmax : r<(m+1)*g)
    (hlo : (k-1)*g<=r) (hhi : r< (k+1)*(g+1)) :
    k=m ∨ k=m+1 := by
  have h1 : m<=k := by
    by_cases hn : m<=k
    · exact hn
    · have hle : k+1<=m := by omega
      have hp := Int.mul_le_mul_of_nonneg_right hle (by omega : 0<=g+1)
      omega
  have h2 : k<=m+1 := by
    by_cases hn : k<=m+1
    · exact hn
    · have hle : m+1<=k-1 := by omega
      have hp := Int.mul_le_mul_of_nonneg_right hle (by omega : 0<=g)
      omega
  omega

/-- Count error when a short interval crosses a run boundary. -/
theorem gap_count (d d1 d2 A H2 : Int)
    (_hd : 0<=d) (_hA : 0<=A)
    (h1 : d-4<=d1 ∧ d1<=d+4) (h2 : d-4<=d2 ∧ d2<=d+4)
    (h3 : A-3<=H2 ∧ H2<=A+3) :
    d-11<=max (d1-A) 0+min d2 H2 ∧ max (d1-A) 0+min d2 H2<=d+11 := by
  omega

/-- Cleared-denominator bound for the offset drop. -/
theorem offset_drop (g m s r h count : Int)
    (hr : r=g*m+s) (hc : g*count<=r*h+g) :
    g*(count-h*(m+1))<=g-h*(g-s) := by
  have he : g*(h*(m+1))=h*(g*m)+h*g := by
    calc
      g*(h*(m+1)) = h*(g*(m+1)) := by rw [← Int.mul_assoc, Int.mul_comm g h, Int.mul_assoc]
      _ = h*(g*m)+h*g := by rw [Int.mul_add,Int.mul_one,Int.mul_add]
  rw [Int.mul_sub,he,Int.mul_sub]
  rw [hr,Int.add_mul,Int.mul_comm (g*m) h,Int.mul_comm s h] at hc
  omega

#print axioms crossing_floor
#print axioms crossing_high
#print axioms high_count
#print axioms excess
#print axioms run_dichotomy
#print axioms child_count
#print axioms gap_count
#print axioms offset_drop

end CrossingGolomb86
