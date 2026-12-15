import Lean
namespace JointNegativePositivity140

theorem positive_joint_polynomial (s l m h : Int)
    (hs : 0 < s) (hm : 0 < m) (hh : 0 < h)
    (hlh : h < l) (hml : 100*m < l) :
    0 < s*(15744*l*l*m-11008*l*h+2640*m*h)
       +3264*l^4-4416*l^3*m-7680*l*l*m*m
       +21024*l*l*h+43288*l*m*h+9600*m*m*h-10368*h*h := by
  have hl : 0 < l := by omega
  have hlm : 0 < l-h := by omega
  have hl2 : 0 < l*l := Int.mul_pos hl hl
  have hmterm : 0 < (15744*m-11008)*(l*l) :=
    Int.mul_pos (by omega) hl2
  have hdiff : 0 < l*(l-h) := Int.mul_pos hl hlm
  have hthird : 0 < 2640*m*h := Int.mul_pos (Int.mul_pos (by omega) hm) hh
  have hcoefEq :
      15744*l*l*m-11008*l*h+2640*m*h =
      (15744*m-11008)*(l*l)+11008*l*(l-h)+2640*m*h := by grind
  have hcoef : 0 < 15744*l*l*m-11008*l*h+2640*m*h := by
    rw [hcoefEq]
    have hdiff2 : 0 < 11008*l*(l-h) := Int.mul_pos (Int.mul_pos (by omega : 0 < (11008 : Int)) hl) hlm
    omega
  have hl3 : 0 < l*l*l := Int.mul_pos hl2 hl
  have hquartic1 : 100*l*l*l*m < l*l*l*l := by
    have ht := Int.mul_lt_mul_of_pos_left hml hl3
    have heq1 : 100*l*l*l*m = (l*l*l)*(100*m) := by grind
    have heq2 : l*l*l*l = (l*l*l)*l := by grind
    omega
  have hmlpos : 0 < 100*m := by omega
  have hsq1 := Int.mul_lt_mul_of_pos_left hml hmlpos
  have hsq2 := Int.mul_lt_mul_of_pos_right hml hl
  have hsq : 10000*m*m < l*l := by
    have heq1 : 10000*m*m = (100*m)*(100*m) := by grind
    have heq2 : l*(100*m) = (100*m)*l := by grind
    omega
  have hquartic2 : 10000*l*l*m*m < l*l*l*l := by
    have ht := Int.mul_lt_mul_of_pos_left hsq hl2
    have heq1 : 10000*l*l*m*m = (l*l)*(10000*m*m) := by grind
    have heq2 : l*l*l*l = (l*l)*(l*l) := by grind
    omega
  have hquartic1scaled := Int.mul_lt_mul_of_pos_left hquartic1 (by omega : 0 < (45 : Int))
  have hq1b : 4500*l*l*l*m < 45*l*l*l*l := by
    calc
      4500*l*l*l*m = 45*(100*l*l*l*m) := by grind
      _ < 45*(l*l*l*l) := hquartic1scaled
      _ = 45*l*l*l*l := by grind
  have hquartic1small : 4416*(l*l*l)*m < 45*(l*l*l*l) := by
    have hpos : 0 < l*l*l*m := by
      have heq : l*l*l*m = (l*l*l)*m := by grind
      rw [heq]
      exact Int.mul_pos hl3 hm
    calc
      4416*(l*l*l)*m = 4416*(l*l*l*m) := by grind
      _ < 4500*(l*l*l*m) := Int.mul_lt_mul_of_pos_right (by omega) hpos
      _ = 4500*l*l*l*m := by grind
      _ < 45*l*l*l*l := hq1b
      _ = 45*(l*l*l*l) := by grind
  have hquartic2small : 7680*(l*l)*(m*m) < l*l*l*l := by
    have hpos : 0 < l*l*m*m := by
      have heq : l*l*m*m = (l*l)*(m*m) := by grind
      rw [heq]
      exact Int.mul_pos hl2 (Int.mul_pos hm hm)
    calc
      7680*(l*l)*(m*m) = 7680*(l*l*m*m) := by grind
      _ < 10000*(l*l*m*m) := Int.mul_lt_mul_of_pos_right (by omega) hpos
      _ = 10000*l*l*m*m := by grind
      _ < l*l*l*l := hquartic2
  have hquarticProduct : 0 < 3264*(l*l*l*l)-4416*(l*l*l)*m-7680*(l*l)*(m*m) := by
    have hl4 : 0 < l*l*l*l := Int.mul_pos hl3 hl
    omega
  have hquartic : 0 < 3264*l^4-4416*l^3*m-7680*l*l*m*m := by
    simpa [Int.pow_succ, Int.mul_assoc] using hquarticProduct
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
