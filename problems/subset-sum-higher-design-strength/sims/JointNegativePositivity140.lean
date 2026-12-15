import Lean
namespace JointNegativePositivity140

theorem positive_joint_polynomial (s l m h : Int)
    (hs : 0 < s) (hm : 0 < m) (hh : 0 < h)
    (hlh : h < l) (hml : 40*m < 17*l) :
    0 < s*(15744*l*l*m-11008*l*h+2640*m*h)
       +3264*l^4-4416*l^3*m-7680*l*l*m*m
       +21024*l*l*h+43288*l*m*h+9600*m*m*h-10368*h*h := by
  have hl : 0 < l := by omega
  have hlm : 0 < l-h := by omega
  have hl2 : 0 < l*l := Int.mul_pos hl hl
  have hmterm : 0 < (15744*m-11008)*(l*l) :=
    Int.mul_pos (by omega) hl2
  have hthird : 0 < 2640*m*h := Int.mul_pos (Int.mul_pos (by omega) hm) hh
  have hcoefEq :
      15744*l*l*m-11008*l*h+2640*m*h =
      (15744*m-11008)*(l*l)+11008*l*(l-h)+2640*m*h := by grind
  have hcoef : 0 < 15744*l*l*m-11008*l*h+2640*m*h := by
    rw [hcoefEq]
    have hdiff2 : 0 < 11008*l*(l-h) := Int.mul_pos (Int.mul_pos (by omega : 0 < (11008 : Int)) hl) hlm
    omega
  have hquarticEq :
      3264*l^4-4416*l^3*m-7680*l*l*m*m =
      192*(l*l)*(l+m)*(17*l-40*m) := by grind
  have hquartic : 0 < 3264*l^4-4416*l^3*m-7680*l*l*m*m := by
    rw [hquarticEq]
    have hlplus : 0 < l+m := by omega
    have hbound : 0 < 17*l-40*m := by omega
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos (by omega : 0 < (192 : Int)) hl2) hlplus) hbound
  have hl1 : 0 < l-1 := by omega
  have htailbaseEq : l*l-h = l*(l-h)+(l-1)*h := by grind
  have htailbase : 0 < l*l-h := by rw [htailbaseEq]; omega
  have htailEq : 21024*l*l*h-10368*h*h =
      h*((21024-10368)*h+21024*(l*l-h)) := by grind
  have htail : 0 < 21024*l*l*h-10368*h*h := by
    rw [htailEq]
    have hinner : 0 < (21024-10368)*h+21024*(l*l-h) := by omega
    exact Int.mul_pos hh hinner
  have hrest1 : 0 < 43288*l*m*h := Int.mul_pos (Int.mul_pos (Int.mul_pos (by omega : 0 < (43288 : Int)) hl) hm) hh
  have hrest2 : 0 < 9600*m*m*h := Int.mul_pos (Int.mul_pos (Int.mul_pos (by omega : 0 < (9600 : Int)) hm) hm) hh
  have hmain : 0 < s*(15744*l*l*m-11008*l*h+2640*m*h) := Int.mul_pos hs hcoef
  omega
#print axioms positive_joint_polynomial
end JointNegativePositivity140
