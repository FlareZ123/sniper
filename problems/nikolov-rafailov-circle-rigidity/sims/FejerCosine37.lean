import Std

/-! Exact finite arithmetic for the cosine-transform positivity lemma.
The analytic proof explains why these polynomial inequalities suffice. -/
namespace FejerCosine37

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose (n j : Nat) : Nat :=
  if j ≤ n then fact n / (fact j * fact (n-j)) else 0

def coeffA (m num e : Nat) : Int :=
  if e ≤ 2*m && e%2 == 0 then
    let j := m-e/2
    Int.ofNat (num * choose m j * fact (2*j+1))
  else 0

def coeffZ (m num den e : Nat) : Int × Int :=
  if e ≤ m+1 then
    let l := 2*m+1-e
    let j := l-m
    let a : Int := Int.ofNat ((den-num)*choose m j * 2^(m-j)) -
      (if j > 0 then Int.ofNat (num*choose m (j-1)*2^(m+1-j)) else 0)
    let v := (if (m+l)%2 == 0 then (1:Int) else -1) * Int.ofNat (fact l) * a
    match (4-(l+1)%4)%4 with
    | 0 => (v,0)
    | 1 => (0,v)
    | 2 => (-v,0)
    | _ => (0,-v)
  else (0,0)

def squareCoeff (a : Array Int) (k : Nat) : Int :=
  (List.range (k+1)).foldl (fun s i => s + a.getD i 0 * a.getD (k-i) 0) 0

def diffCoeffs (m num den : Nat) : Array Int := Id.run do
  let es := List.range (2*m+1)
  let a := (es.map (coeffA m num)).toArray
  let zs := es.map (coeffZ m num den)
  let r := (zs.map Prod.fst).toArray
  let i := (zs.map Prod.snd).toArray
  return ((List.range (4*m+1)).map (fun k =>
    squareCoeff a k - squareCoeff r k - squareCoeff i k)).toArray

def shifted (m : Nat) (s : Array Int) (i : Nat) : Int :=
  let p := if m == 2 then 169 else (m+2)^2
  let q := if m == 2 then 9 else 1
  (List.range (2*m+1-i)).foldl (fun acc h =>
    let j := i+h
    acc + s.getD (2*j) 0 * Int.ofNat (choose j i * p^h * q^(2*m-j))) 0

def test (m num den : Nat) : Bool :=
  let s := diffCoeffs m num den
  (List.range (2*m)).all (fun i => s.getD (2*i+1) 0 == 0) &&
  (List.range (2*m+1)).all (fun i => decide (shifted m s i > 0))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem endpoint_2_2_3 : test 2 2 3 = true := by decide
theorem endpoint_2_1_1 : test 2 1 1 = true := by decide
theorem endpoint_3_2_3 : test 3 2 3 = true := by decide
theorem endpoint_3_1_1 : test 3 1 1 = true := by decide
theorem endpoint_4_2_3 : test 4 2 3 = true := by decide
theorem endpoint_4_1_1 : test 4 1 1 = true := by decide
theorem endpoint_5_2_3 : test 5 2 3 = true := by decide
theorem endpoint_5_1_1 : test 5 1 1 = true := by decide
theorem endpoint_6_2_3 : test 6 2 3 = true := by decide
theorem endpoint_6_1_1 : test 6 1 1 = true := by decide
theorem endpoint_7_2_3 : test 7 2 3 = true := by decide
theorem endpoint_7_1_1 : test 7 1 1 = true := by decide
theorem endpoint_8_2_3 : test 8 2 3 = true := by decide
theorem endpoint_8_1_1 : test 8 1 1 = true := by decide
theorem endpoint_9_2_3 : test 9 2 3 = true := by decide
theorem endpoint_9_1_1 : test 9 1 1 = true := by decide
theorem endpoint_10_2_3 : test 10 2 3 = true := by decide
theorem endpoint_10_1_1 : test 10 1 1 = true := by decide
theorem endpoint_11_2_3 : test 11 2 3 = true := by decide
theorem endpoint_11_1_1 : test 11 1 1 = true := by decide
theorem endpoint_12_2_3 : test 12 2 3 = true := by decide
theorem endpoint_12_1_1 : test 12 1 1 = true := by decide
theorem endpoint_13_2_3 : test 13 2 3 = true := by decide
theorem endpoint_13_1_1 : test 13 1 1 = true := by decide
theorem endpoint_14_2_3 : test 14 2 3 = true := by decide
theorem endpoint_14_1_1 : test 14 1 1 = true := by decide
theorem endpoint_15_2_3 : test 15 2 3 = true := by decide
theorem endpoint_15_1_1 : test 15 1 1 = true := by decide
theorem endpoint_16_2_3 : test 16 2 3 = true := by decide
theorem endpoint_16_1_1 : test 16 1 1 = true := by decide

-- The integer check is the fourth-power version of the m=17 base estimate.
theorem largeBase : (5*2^17*fact 17)^4 < 2^4*19^63 := by decide

#print axioms endpoint_2_2_3
#print axioms endpoint_2_1_1
#print axioms endpoint_3_2_3
#print axioms endpoint_3_1_1
#print axioms endpoint_4_2_3
#print axioms endpoint_4_1_1
#print axioms endpoint_5_2_3
#print axioms endpoint_5_1_1
#print axioms endpoint_6_2_3
#print axioms endpoint_6_1_1
#print axioms endpoint_7_2_3
#print axioms endpoint_7_1_1
#print axioms endpoint_8_2_3
#print axioms endpoint_8_1_1
#print axioms endpoint_9_2_3
#print axioms endpoint_9_1_1
#print axioms endpoint_10_2_3
#print axioms endpoint_10_1_1
#print axioms endpoint_11_2_3
#print axioms endpoint_11_1_1
#print axioms endpoint_12_2_3
#print axioms endpoint_12_1_1
#print axioms endpoint_13_2_3
#print axioms endpoint_13_1_1
#print axioms endpoint_14_2_3
#print axioms endpoint_14_1_1
#print axioms endpoint_15_2_3
#print axioms endpoint_15_1_1
#print axioms endpoint_16_2_3
#print axioms endpoint_16_1_1
#print axioms largeBase
end FejerCosine37
