import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option warningAsError true

namespace RankSixSigned52

-- Bit test over the ten non-antipodal orbitals (the eleventh is free).
def bit (m i : Nat) : Int := Int.ofNat ((m / 2^i) % 2)
def supportFourTest (m : Nat) : Bool :=
  let a := bit m 0; let b := bit m 1; let c := bit m 2
  let d := bit m 3; let e := bit m 4; let f := bit m 5
  let g := bit m 6; let i := bit m 7; let j := bit m 8; let k := bit m 9
  let h2 := -4*a-4*b-4*c-d+5*e+5*f-g+i+2*j+k == 0
  let h4a := 2*a+2*c-d-3*e-3*f-g+i+2*j+k == 0
  let h4b := a+2*b+c-d-3*e-3*f-g+2*i+2*k == 0
  let h3 := 4*a-4*c+d-7*e+7*f-g-2*i+2*k == 0
  let h5 := -2*a+2*c+d+5*e-5*f-g-2*i+2*k == 0
  !(h2 && h4a && h4b && h3 && h5) || m == 0 || m == 1023

theorem supportFour : (List.range 1024).all supportFourTest = true := by decide

theorem supportTwo (a b c d : Int)
    (_ha : 0 <= a ∧ a <= 1) (hb : 0 <= b ∧ b <= 1)
    (hc : 0 <= c ∧ c <= 1) (hd : 0 <= d ∧ d <= 1)
    (h : -3*a+b+c+d=0) : a=b ∧ a=c ∧ a=d := by omega

-- a,b are the absolute off-diagonal entries M02,M12.
-- These tests use necessary divisibility and bound conditions alone.
def admissible (w0 w1 w2 bound a b : Nat) : Bool :=
  a != 0 && b != 0 && a != b &&
  (w1*a*a) % (w2*b) == 0 &&
  (w0*a*a*a) % (w2*b*b) == 0 &&
  (b*b) % a == 0 && (w1*a) % w2 == 0 &&
  w1*a*a <= bound*w2*b

def diag0 (w0 w2 a b : Nat) := w0*a*a*a/(w2*b*b)
def diag1 (w1 w2 a : Nat) := w1*a/w2
def diag2 (a b : Nat) := b*b/a

def test42 (a b : Nat) : Bool :=
  !admissible 6 8 1 24 a b ||
    (diag0 6 1 a b + diag1 8 1 a + diag2 a b) % 4 != 0

def test33 (a b : Nat) : Bool :=
  !admissible 4 12 4 60 a b ||
    (diag0 4 4 a b) % 4 != (diag2 a b) % 4

theorem obstruction42 : (List.range 9).all (fun a => (List.range 9).all (test42 a)) = true := by decide

theorem obstruction33 : (List.range 31).all (fun a => (List.range 21).all (test33 a)) = true := by decide

#print axioms supportFour
#print axioms supportTwo
#print axioms obstruction42
#print axioms obstruction33

end RankSixSigned52
