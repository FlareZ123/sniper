import Std
namespace FractionCore2

theorem quarter_offset (hx hy dx dy R : Int)
    (hc : dx-4*hx = dy-4*hy) (hs : dx+4*hx <= R+2)
    (ht : R <= dy+4*hy) : hx<=hy := by omega

theorem quarter_exit (a b : Int) : 4*a+1 ≠ 4*b+3 := by omega

theorem near_tight (d H h ell R : Int)
    (htri : h-H<=d) (hq : R<=4*h+ell)
    (hs : 4*d+ell+4*H<=R+2) : d=h-H := by omega

theorem merge_preference (H hv du dv : Int)
    (hu : du=hv-1-H) (hd : dv=hv-H) :
    min (4*du+3) (4*dv+1)=4*(hv-H)-1 := by
  have h : 4*du+3<=4*dv+1 := by omega
  rw [Int.min_eq_left h]; omega

theorem other_merge_preference (H hv du dv : Int)
    (hu : hv-H<=du) (hd : dv=hv-H) :
    min (4*du+3) (4*dv+1)=4*(hv-H)+1 := by
  have h : 4*dv+1<=4*du+3 := by omega
  rw [Int.min_eq_right h]; omega

theorem tail_overlap (A B L M : Int) (hL : 0<=L) (hM : 0<=M) :
    (∃ i j : Int, 0<=i ∧ i<=L ∧ 0<=j ∧ j<=M ∧ A+i=B+j) ↔
    (-L<=A-B ∧ A-B<=M) := by
  constructor
  · rintro ⟨i,j,hi,hi',hj,hj',he⟩; omega
  · intro h
    by_cases hab : A<=B
    · exact ⟨B-A,0,by omega,by omega,by omega,by omega,by omega⟩
    · exact ⟨0,A-B,by omega,by omega,by omega,by omega,by omega⟩

theorem interval_gap_midpoint (a b L : Int)
    (ha : 0<=a) (hb : b<=L) (hg : L<2*(b-a)) : 2*a<L ∧ L<2*b := by omega

theorem adjacent_interval (a b c L : Int) (h' : b<=c)
    (hL : a+L<b) : a+L<c := by omega

end FractionCore2
#print axioms FractionCore2.quarter_offset
#print axioms FractionCore2.quarter_exit
#print axioms FractionCore2.near_tight
#print axioms FractionCore2.merge_preference
#print axioms FractionCore2.other_merge_preference
#print axioms FractionCore2.tail_overlap
#print axioms FractionCore2.interval_gap_midpoint
#print axioms FractionCore2.adjacent_interval
