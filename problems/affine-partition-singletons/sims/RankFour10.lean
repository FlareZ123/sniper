import Std

def repeatDeficit (e : Nat) : Nat := (24-e+7)/8
def exceptions (e h : Nat) : Nat :=
  if e == 4 && h <= 9 then 4 else if e == 5 && h == 9 then 3 else 0
def necessary (e h r : Nat) : Bool :=
  let d := 13-e
  let m := 17-h
  let s := h-r-exceptions e h
  let d0 := max 1 (min s 16-e-3)
  decide (4 <= e ∧ e <= 13 ∧ e+4 <= h ∧ h <= 17 ∧
          r <= min h m ∧ (m > 0 ∨ d = 0) ∧
          r*(repeatDeficit e-1) <= h-e-4 ∧
          m*d0+r*(repeatDeficit e-d0) <= d)
def expected (e h r : Nat) : Bool :=
  ([(4,8,0),(4,9,0),(4,16,0),(4,16,1),
    (5,9,0),(5,16,0),(5,16,1),
    (6,10,0),(6,16,0),(6,16,1),
    (7,11,0),(7,15,2),(7,16,0),(7,16,1),
    (8,12,0),(8,13,1),(8,14,2),(8,15,2),(8,16,0),(8,16,1),
    (9,13,0),(9,14,1),(9,15,1),(9,15,2),(9,16,0),(9,16,1),
    (10,14,0),(10,15,1),(10,16,0),(10,16,1),
    (11,15,0),(11,16,0),(11,16,1),(12,16,0),(13,17,0)] : List (Nat × Nat × Nat)).contains (e,h,r)
def checkE (e : Nat) : Bool :=
  (List.range (14-e)).all fun i =>
    let h := e+4+i
    (List.range (min h (17-h)+1)).all fun r => necessary e h r == expected e h r
theorem rank_four_e4 : checkE 4 = true := by decide +kernel
theorem rank_four_e5 : checkE 5 = true := by decide +kernel
theorem rank_four_e6 : checkE 6 = true := by decide +kernel
theorem rank_four_e7 : checkE 7 = true := by decide +kernel
theorem rank_four_e8 : checkE 8 = true := by decide +kernel
theorem rank_four_e9 : checkE 9 = true := by decide +kernel
theorem rank_four_e10 : checkE 10 = true := by decide +kernel
theorem rank_four_e11 : checkE 11 = true := by decide +kernel
theorem rank_four_e12 : checkE 12 = true := by decide +kernel
theorem rank_four_e13 : checkE 13 = true := by decide +kernel
#print axioms rank_four_e4
#print axioms rank_four_e5
#print axioms rank_four_e6
#print axioms rank_four_e7
#print axioms rank_four_e8
#print axioms rank_four_e9
#print axioms rank_four_e10
#print axioms rank_four_e11
#print axioms rank_four_e12
#print axioms rank_four_e13
