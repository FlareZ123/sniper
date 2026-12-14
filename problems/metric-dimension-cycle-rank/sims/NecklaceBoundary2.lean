import Std
namespace NecklaceBoundary2
theorem lower_plateau (X Y S alpha : Int) (hy : Y <= alpha) :
    X+S-2*alpha <= X+S-2*Y ∧
    (Y<alpha → X+S-2*alpha < X+S-2*Y) := by omega
theorem chosen_left_port (m x j : Int) (h : x-j = 2*m-x+j) :
    j=x-m := by omega
theorem left_port_mixed (K d m x s j : Int) (hK : d<K) (hm : 0<=m)
    (hj : j=x-m) :
    2*d-x-s < 2*K+2*m-x-s ∧ 2*m-x+s+2*j=x+s := by omega
theorem right_port_mixed (K d m x j : Int) (hK : d<K) (hm : 0<=m) (hj : 0<j) :
    d-x < min (2*K+2*m-x-d) (2*m-x+d+2*j) := by
  simp only [Int.lt_min]; omega
theorem rotation_position (K d k t eps : Int) (h : 2*t=2*K-2*d-eps) :
    2*(d+k+t)=2*K+2*k-eps := by omega
theorem rotation_internal (d k eps : Int) (he : eps=0 ∨ eps=1)
    (hk : 1<=k) (hk2 : k<d+eps) : 0<2*k-eps ∧ 2*k-eps<2*d := by omega
def risingPlateau (x m : Int) : Int := if x <= m then x else 2*m-x
theorem two_ear_plateau (x m1 m2 : Int) (hm : m1<m2)
    (he : risingPlateau x m1 = risingPlateau x m2) : x<=m1 := by
  by_cases h1 : x<=m1
  · exact h1
  · by_cases h2 : x<=m2
    · simp [risingPlateau, h1, h2] at he; omega
    · simp [risingPlateau, h1, h2] at he; omega
theorem rotated_mixed (x s j delta : Int) (hj : 0<j) (h : delta=j+x) :
    x+s < j+s+delta := by omega
theorem complementary_range (K D l d t : Int) (hK : D<=K) (hl : 0<=l)
    (hd : l+d<=D) (ht : 0<=t) (htD : t<=D) :
    (t<=l → K+t-l>=d) ∧ (l+d<=t → t-l-K<=0) := by omega
end NecklaceBoundary2
#print axioms NecklaceBoundary2.lower_plateau
#print axioms NecklaceBoundary2.chosen_left_port
#print axioms NecklaceBoundary2.left_port_mixed
#print axioms NecklaceBoundary2.right_port_mixed
#print axioms NecklaceBoundary2.rotation_position
#print axioms NecklaceBoundary2.rotation_internal
#print axioms NecklaceBoundary2.two_ear_plateau
#print axioms NecklaceBoundary2.rotated_mixed
#print axioms NecklaceBoundary2.complementary_range
