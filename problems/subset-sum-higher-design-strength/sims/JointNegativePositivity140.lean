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


 
theorem positive_joint_polynomial_large_s
    (s l m h : Int)
    (hs : 0 < s) (hl : 0 < l) (hm : 0 < m) (hh : 0 < h)
    (hlh : h < l) (hsl : 100*l ≤ s) (hml : m ≤ 132*l) :
    0 < (15744*s*l*l*m - 11008*s*l*h + 2640*s*m*h
      + 3264*l^4 - 4416*l^3*m - 7680*l^2*m^2
      + 21024*l*l*h - 10368*h*h + 43288*l*m*h + 9600*m*m*h) := by
  let A : Int := 15744*l*l*m - 11008*l*h + 2640*m*h
  let B : Int := 3264*l^4 - 4416*l^3*m - 7680*l^2*m^2
  let C : Int := 21024*l*l*h - 10368*h*h + 43288*l*m*h + 9600*m*m*h
  have hpoly :
      15744*s*l*l*m - 11008*s*l*h + 2640*s*m*h
        + 3264*l^4 - 4416*l^3*m - 7680*l^2*m^2
        + 21024*l*l*h - 10368*h*h + 43288*l*m*h + 9600*m*m*h
        = s*A + B + C := by
    dsimp [A, B, C]
    grind
  rw [hpoly]
  have hAeq : A = (15744*m-11008)*(l*l) + 11008*l*(l-h) + 2640*m*h := by
    dsimp [A]
    grind
  have hApos : 0 < A := by
    rw [hAeq]
    have ht1 : 0 < (15744*m-11008)*(l*l) :=
      Int.mul_pos (by omega) (Int.mul_pos hl hl)
    have ht2 : 0 < 11008*l*(l-h) :=
      Int.mul_pos (Int.mul_pos (by omega) hl) (by omega)
    have ht3 : 0 < 2640*m*h :=
      Int.mul_pos (Int.mul_pos (by omega) hm) hh
    omega
  have hCeq : C = h*(10656*h + 21024*(l*l-h) + 43288*l*m + 9600*m*m) := by
    dsimp [C]
    grind
  have hl1 : 0 < l-1 := by omega
  have hbaseEq : l*l-h = l*(l-h)+(l-1)*h := by grind
  have hbase : 0 < l*l-h := by
    rw [hbaseEq]
    have ht1 : 0 < l*(l-h) := Int.mul_pos hl (by omega)
    have ht2 : 0 ≤ (l-1)*h := Int.mul_nonneg (by omega) (by omega)
    omega
  have hCpos : 0 < C := by
    rw [hCeq]
    have ht1 : 0 < 10656*h := Int.mul_pos (by omega) hh
    have ht2 : 0 < 21024*(l*l-h) := Int.mul_pos (by omega) hbase
    have ht3 : 0 < 43288*l*m := Int.mul_pos (Int.mul_pos (by omega) hl) hm
    have ht4 : 0 < 9600*m*m := Int.mul_pos (by omega) (Int.mul_pos hm hm)
    have hin : 0 < 10656*h + 21024*(l*l-h) + 43288*l*m + 9600*m*m := by omega
    exact Int.mul_pos hh hin
  have hBeq : B = 192*l*l*(l+m)*(17*l-40*m) := by
    dsimp [B]
    grind
  have hmain : 0 < s*A+B := by
    by_cases hm1 : m = 1
    · subst m
      by_cases hl3 : 3 ≤ l
      · have hbound : 0 < 17*l-40 := by omega
        rw [hBeq]
        have hBpos : 0 < 192*l*l*(l+1)*(17*l-40) := by
          exact Int.mul_pos (Int.mul_pos (Int.mul_pos (Int.mul_pos (by omega) hl) hl) (by omega)) hbound
        have hsA : 0 < s*A := Int.mul_pos hs hApos
        omega
      · have hl2eq : l = 2 := by omega
        subst l
        have hh1 : h = 1 := by omega
        subst h
        have hAval : A = 43600 := by dsimp [A]; grind
        have hBval : B = -13824 := by dsimp [B]; grind
        rw [hAval, hBval]
        have hs1 : 1 ≤ s := by omega
        omega
    · have hm2 : 2 ≤ m := by omega
      have hAeq2 : A = 10240*l*l*m + 5504*l*(l*m-2*h) + 2640*m*h := by
        dsimp [A]
        grind
      have hbase2Eq : l*m-2*h = l*(m-2)+2*(l-h) := by grind
      have hbase2 : 0 < l*m-2*h := by
        rw [hbase2Eq]
        have ht1 : 0 ≤ l*(m-2) := Int.mul_nonneg (le_of_lt hl) (by omega)
        have ht2 : 0 < 2*(l-h) := Int.mul_pos (by omega) (by omega)
        omega
      have hA10240 : 10240*l*l*m < A := by
        rw [hAeq2]
        have ht1 : 0 < 5504*l*(l*m-2*h) := Int.mul_pos (Int.mul_pos (by omega) hl) hbase2
        have ht2 : 0 < 2640*m*h := Int.mul_pos (Int.mul_pos (by omega) hm) hh
        omega
      have hscaled : 0 < 10240*l^2*m :=
        Int.mul_pos (Int.mul_pos (by omega) (Int.pow_pos hl)) hm
      have hmainLower : 1024000*l^3*m < s*A := by
        calc
          1024000*l^3*m = (100*l)*(10240*l^2*m) := by grind
          _ ≤ s*(10240*l^2*m) := Int.mul_le_mul_of_nonneg_right hsl (le_of_lt hscaled)
          _ < s*A := Int.mul_lt_mul_of_pos_left hA10240 hs
      have hprod : 0 ≤ 7680*l^2*m := by
        exact le_of_lt (Int.mul_pos (Int.mul_pos (by omega) (Int.pow_pos hl)) hm)
      have hquad : 7680*l^2*m^2 ≤ 1013760*l^3*m := by
        have hmul := Int.mul_le_mul_of_nonneg_left hml hprod
        calc
          7680*l^2*m^2 = 7680*l^2*m*m := by grind
          _ ≤ 7680*l^2*m*(132*l) := hmul
          _ = 1013760*l^3*m := by grind
      have hL3 : 0 < l^3*m := Int.mul_pos (Int.pow_pos hl) hm
      have hL4 : 0 < l^4 := Int.pow_pos hl
      dsimp [B]
      omega
  omega
