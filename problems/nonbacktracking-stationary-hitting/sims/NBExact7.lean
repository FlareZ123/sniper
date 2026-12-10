import Lean

namespace NBExact7

def termNumer (m w : Rat) : Rat := 3*m*(w*w-9)-(2*w*w*w+w-57)

theorem terminal_transfer (m x y : Rat) :
    termNumer m (x+1)+termNumer m (y-1)-termNumer m x-termNumer m y =
      -6*(y-x-1)*(m-x-y) := by
  unfold termNumer; grind

theorem cut_transfer (M s eps : Rat) (h : eps*eps=1) :
    2*(s+eps)*(M-s-eps)-2*s*(M-s)=2*eps*(M-2*s)-2 := by grind

def exchange (m x y D S L : Rat) :=
    -(y-x-1)*(m-x-y)+(m+1)*D-2*S-L

theorem same_depth_transfer (m x y S L : Rat)
    (hq : 2<=y-x) (hm : 0<=m-x-y)
    (hs : -2*S<m-x-y) (hl : 0<=L) :
    exchange m x y 0 S L<0 := by
  have h := Rat.mul_nonneg (show 0<=y-x-2 by grind) hm
  unfold exchange; grind

theorem deeper_transfer (m x y S L : Rat)
    (hq : 2<=y-x) (hm : 0<=m-x-y)
    (hs : 2*x+1<=S) (hy : y<3*x+1) (hl : 0<=L) :
    exchange m x y 1 S L<0 := by
  have h := Rat.mul_nonneg (show 0<=y-x-2 by grind) hm
  unfold exchange; grind

theorem shallower_transfer (m x y S L : Rat)
    (hq : 2<=y-x) (hm : 0<=m-x-y) (hm' : 0<=m+1)
    (hs : -2*S<m-x-y) (hl : 0<=L) :
    exchange m x y (-1) S L<0 := by
  have h := Rat.mul_nonneg (show 0<=y-x-2 by grind) hm
  unfold exchange; grind

theorem centered_arm_lower (z b : Rat) (hb : -1/2<=b) (hb' : b<=1/2) :
    -1/4<=z*z+2*b*z := by
  have h := Rat.mul_nonneg (show 0<=1/2-b by grind) (show 0<=1/2+b by grind)
  have hs : 0<=(z+b)*(z+b) := by
    by_cases h : 0<=z+b
    · exact Rat.mul_nonneg h h
    · have h' : 0<= -(z+b) := by grind
      have := Rat.mul_nonneg h' h'
      grind
  grind

theorem balanced_random_upper (t : Rat) : t*(1-t)<=1/4 := by
  have hs : 0<=(t-1/2)*(t-1/2) := by
    by_cases h : 0<=t-1/2
    · exact Rat.mul_nonneg h h
    · have h' : 0<= -(t-1/2) := by grind
      have := Rat.mul_nonneg h' h'
      grind
  grind

theorem leaf_plus_margin (x : Rat) (hx : x<= -5) :
    4*x/3+227/36<= -13/36 := by grind

theorem leaf_minus_margin (x : Rat) (hx : 1/2<=x) :
    -4*x/3+19/36<= -5/36 := by grind

#print axioms terminal_transfer
#print axioms cut_transfer
#print axioms same_depth_transfer
#print axioms deeper_transfer
#print axioms shallower_transfer
#print axioms centered_arm_lower
#print axioms balanced_random_upper
#print axioms leaf_plus_margin
#print axioms leaf_minus_margin
end NBExact7
