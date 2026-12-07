import Std

namespace EvenMoments39Agent58
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Lucas coefficient: (1+z)^78=(1+z^11)^7(1+z) in F11.
def choose7 (k : Nat) : Nat := [1,7,21,35,35,21,7,1].getD k 0

def f0 (j : Nat) : Nat := if j%11 <= 1 then choose7 (j/11)%11 else 0

def h (k j : Nat) : Nat :=
  if j=0 then 0 else (if j%2=1 then 1 else 10)*(j%11)^(k-1)%11

def lin (k : Nat) : Nat :=
  ((List.range 40).map fun j => f0 (39-j)*h k j).sum%11

def bil (k l : Nat) : Nat :=
  ((List.range 40).map fun j =>
    ((List.range (40-j)).map fun i => f0 (39-j-i)*h k j*h l i).sum).sum%11

-- Raw derivative coefficients after M1=M2=M4=0. Multiplicities are
-- the numbers of set partitions of the corresponding block sizes.
theorem linearCoefficients :
  (List.range 10).map (fun i => lin (i+1)) = [0,2,0,6,0,7,0,10,0,8] := by decide +kernel

theorem nonlinearCoefficients :
  [10*bil 3 3%11,56*bil 3 5%11,120*bil 3 7%11,126*bil 5 5%11] = [2,1,10,7] := by decide +kernel

-- The indicator identity gives moment inversion for every field label.
theorem indicator :
  (List.range 11).all (fun x => (List.range 11).all (fun y =>
    (((List.range 11).map fun k => y^k*x^(10-k)).sum%11) ==
      (if x=y then 0 else 1))) = true := by decide +kernel

-- The displayed formulas solve the even equations for all raw odd moments.
theorem solveEven :
  (List.range 11).all (fun a => (List.range 11).all (fun b =>
    (List.range 11).all (fun c =>
      (2*a^2+7*(6*a^2%11))%11 == 0 &&
      (a*b+10*(a*b%11))%11 == 0 &&
      (10*a*c+7*b^2+8*((4+7*a*c+6*b^2)%11))%11 == 10))) = true := by decide +kernel

-- Exact high-digit response: diagonal coefficients before factorial division.
-- For m=7*11+1, the central binomial coefficient is C(6,3)=20.
def liftDiag (k : Nat) : Nat := 20*(10*6^(k-1)+5^(k-1))%11
-- Sign of the preceding expression can depend on the H convention; the
-- even-order values must be nonzero. Here j=6 contributes -6^(k-1), j=5 positive.
theorem liftDiagonalNonzero :
  (List.range 5).all (fun i => liftDiag (2*i+2) != 0) = true := by decide +kernel

#print axioms linearCoefficients
#print axioms nonlinearCoefficients
#print axioms indicator
#print axioms solveEven
#print axioms liftDiagonalNonzero
end EvenMoments39Agent58
