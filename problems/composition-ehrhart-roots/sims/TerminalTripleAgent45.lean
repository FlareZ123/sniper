import Std
theorem entropyQuarter : (9 : Nat)^4 * 256 < 27 * 16^4 := by decide
theorem entropySixth : (5 : Nat)^6 * 46656 < 3125 * 8^6 := by decide
theorem largeTwo : (64144244736 : Nat)*400 < 49*541474609375 := by decide
theorem smallTwo : (138080493296418816 : Nat)*400 < 49*2901965484619140625 := by decide
theorem largeThree : (219321693221421056 : Nat)*4 < 996741485595703125 := by decide
theorem smallThree : (365089892205592576 : Nat)*4 < 1538181304931640625 := by decide

def eval100 (a : List Int) (k : Int) : Int :=
  ((a.zipIdx).map fun (c,i) => c*k^i*100^(a.length-1-i)).sum

def alternating (a ks : List Int) : Bool :=
  (ks.zip (ks.drop 1)).all fun (x,y) => eval100 a x * eval100 a y < 0

theorem finiteOne : alternating [-6,77,-222,175] [0,11,43,74] = true := by decide
theorem finiteTwo : alternating [24,-360,1640,-2880,1696] [0,12,32,51,77] = true := by decide
theorem finiteThree : alternating [-120,2168,-13380,36710,-45900,21242] [0,12,26,43,57,80] = true := by decide
#print axioms entropyQuarter
#print axioms entropySixth
#print axioms largeTwo
#print axioms smallTwo
#print axioms largeThree
#print axioms smallThree
#print axioms finiteOne
#print axioms finiteTwo
#print axioms finiteThree
