import Std
namespace ThreeParity28
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def bit (b x : Nat) (j : Int) : Nat := (x >>> ((Int.ofNat b - j).toNat)) &&& 1

def reward (a b x : Nat) : Nat := Id.run do
  let q := bit b x
  let c := q 0
  let z := q a = 0 && q b = 0
  let p := z || (q (-Int.ofNat a) == 0 && q (Int.ofNat b - Int.ofNat a) == 0) || (q (-Int.ofNat b) == 0 && q (Int.ofNat a - Int.ofNat b) == 0)
  return c + (if c == 0 && z then 1 else 0) + (if c == 1 && p then 1 else 0)

def trace (a b : Nat) (state : Nat) (w : List Char) : Nat × Nat :=
  match w with
  | [] => (state,0)
  | c::cs =>
    let x := 2*state + (if c == '1' then 1 else 0)
    let (t,v) := trace a b (x % (2^(2*b))) cs
    (t, reward a b x + v)

def cert (a b s n v : Nat) (w : String) : Prop := w.length = n ∧ trace a b s w.toList = (s,v)
instance (a b s n v : Nat) (w : String) : Decidable (cert a b s n v w) := inferInstanceAs (Decidable (_ ∧ _))

theorem period119 : cert 1 4 119 16 18 "0110010001110111" := by decide
theorem eight : cert 1 4 119 8 8 "01110111" := by decide
theorem twenty : cert 1 4 119 20 22 "01100100010001110111" := by decide
theorem twentyTwo : cert 1 4 119 22 24 "0110010010010001110111" := by decide
theorem twelve : cert 1 4 119 12 13 "010001110111" := by decide
theorem fourteen : cert 1 4 119 14 15 "01100001110111" := by decide
theorem period236 : cert 1 4 236 16 18 "1000111011101100" := by decide
theorem thirtyFour : cert 1 4 236 34 38 "1011011001011011001000111011101100" := by decide
theorem period37595 : cert 3 8 37595 32 36 "10111001101010011001001011011011" := by decide
theorem ninety : cert 3 8 37595 90 101 "101110011010100110010010110110010110110011110110101101001110111001101010011001001011011011" := by decide
theorem hundredSix : cert 3 8 37595 106 119 "1011100110101001100100101101100111101101011010010100110011110110101101001110111001101010011001001011011011" := by decide

#print axioms period119
#print axioms eight
#print axioms twenty
#print axioms twentyTwo
#print axioms twelve
#print axioms fourteen
#print axioms period236
#print axioms thirtyFour
#print axioms period37595
#print axioms ninety
#print axioms hundredSix
end ThreeParity28
