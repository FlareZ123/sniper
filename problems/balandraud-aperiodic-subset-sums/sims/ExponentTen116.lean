import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ExponentTen116

def F (m : Nat) : Nat := (m+1)^2/4+1

def cap (m q M : Nat) : Nat :=
  (List.range m).foldl (fun z a => if q*F a < F m && F a < M/q then max z a else z) 0

def prodN (n : Nat) (f : Nat → Nat) : Nat :=
  (List.range n).foldl (fun z i => z*f i) 1

def choose (n k : Nat) : Nat :=
  if k ≤ n then prodN k (fun i => n-i) / prodN k (fun i => i+1) else 0

def bad (m j w : Nat) : Nat :=
  (List.range (j+1)).foldl (fun z i => if w ≤ 2*i then z+choose w i*choose (m-w) (j-i) else z) 0

def bnd (m r d j : Nat) : Nat :=
  (2^r-1) * (List.range (m+1)).foldl
    (fun z w => if m-cap m 2 (2^r*5^d) ≤ w then max z (bad m j w) else z) 0

def B (L P s : Nat) : Nat := if s=0 then 0 else if s=1 then L else P

def lowN (m d j L P : Nat) : Nat :=
  if j=4*d then
    (prodN 4 (fun i => m-(i+1)) - prodN 4 (fun i => L-(i+1))) *
    prodN (j-5) (fun i => m-(i+5)-B L P ((i+5)/4))
  else prodN j (fun i => m-i-B L P ((4*d-j+i)/4))

def lowD (m d j : Nat) : Nat :=
  if j=4*d then prodN (j-1) (fun i => m-(i+1))
  else prodN j (fun i => m-i)

def test (m r d j L P : Nat) : Bool :=
  lowN m d j L P * choose m j > bnd m r d j * lowD m d j

def tests (m r d k L P : Nat) : Bool :=
  (List.range k).all (fun i => test m r d (i+1) L P)

-- Fixed numerical subgroup caps used by the mathematical argument.
theorem caps :
  cap 38 25 500 = 6 ∧ cap 38 5 500 = 16 ∧
  cap 39 25 500 = 6 ∧ cap 39 5 500 = 16 ∧
  cap 40 25 500 = 6 ∧ cap 40 5 500 = 17 ∧
  cap 41 25 500 = 7 ∧ cap 41 5 500 = 17 ∧
  cap 38 5 400 = 16 ∧ cap 39 5 400 = 16 ∧
  cap 62 25 1000 = 11 ∧ cap 62 5 1000 = 27 := by decide

theorem degree38_39 : tests 38 2 3 8 6 16 = true ∧ tests 39 2 3 8 6 16 = true := by decide

theorem degree40_41 : tests 40 2 3 9 6 17 = true ∧ tests 41 2 3 9 7 17 = true := by decide

theorem degree42_43 : tests 42 2 3 10 6 12 = true ∧ tests 43 2 3 11 7 13 = true := by decide

theorem topOther : test 38 4 2 8 16 0 = true ∧ test 39 4 2 8 16 0 = true ∧
  test 62 3 3 12 11 27 = true := by decide

-- The rank-two maximum is computed over binary label counts. The bad-count
-- vector is cached in a list; every nonzero label can be permuted.
def rankTwoBnd (m d j : Nat) : Nat := Id.run do
  let M := 4*5^d
  let Dmin := m-cap m 2 M
  let n0max := cap m 4 M
  let b := (List.range (m+1)).map (bad m j)
  let mut best := 0
  for n0 in List.range (n0max+1) do
    for n1 in List.range ((m-n0)/3+1) do
      for t in List.range ((m-n0-n1)/2+1-n1) do
        let n2 := n1+t
        let n3 := m-n0-n1-n2
        let w1 := n1+n2
        let w2 := n1+n3
        let w3 := n2+n3
        if Dmin ≤ w1 && Dmin ≤ w2 && Dmin ≤ w3 then
          best := max best (b[w1]!+b[w2]!+b[w3]!)
  return best

theorem top44 : lowN 44 3 12 7 14 * choose 44 12 >
    rankTwoBnd 44 3 12 * lowD 44 3 12 := by decide

def dim3 (k : Nat) : Nat :=
  (List.range 5).foldl (fun z a => z+(List.range 5).foldl
    (fun zz b => zz+(List.range 5).foldl (fun zzz c => zzz+if a+b+c≤k then 1 else 0) 0) 0) 0

theorem dimensions :
  dim3 8 = 105 ∧ dim3 9 = 115 ∧ dim3 10 = 121 ∧ dim3 11 = 124 ∧
  F 38 ≤ 4*dim3 8 ∧ F 39 ≤ 4*dim3 8 ∧
  F 40 ≤ 4*dim3 9 ∧ F 41 ≤ 4*dim3 9 ∧
  F 42 ≤ 4*dim3 10 ∧ F 43 ≤ 4*dim3 11 := by decide

#print axioms caps
#print axioms degree38_39
#print axioms degree40_41
#print axioms degree42_43
#print axioms topOther
#print axioms top44
#print axioms dimensions
end ExponentTen116
