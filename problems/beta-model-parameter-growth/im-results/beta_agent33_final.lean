-- Finite kernel-checked corroboration for Agent 33's strengthened parity families.
-- It verifies sorted degree lists, every strict Erdős–Gallai slack, and all
-- nested-cut support slacks for k=2,...,m at the listed finite m only.
-- The all-m combinatorial proofs and the analytic sigmoid argument are not
-- formalized by these finite computations.

def sumN (xs : List Nat) : Nat := xs.foldl (fun a b => a + b) 0

def aDegOdd (m i : Nat) : Nat :=
  if i = 1 then m else if i = m then 2*m-1 else m+i

def degreeListOdd (m : Nat) : List Nat :=
  ((List.range m).map (fun j => aDegOdd m (m-j))) ++
  [m] ++ ((List.range m).map (fun j => m-j))

def egSlack (ds : List Nat) (k : Nat) : Nat :=
  k*(k-1) + sumN ((ds.drop k).map (min k)) - sumN (ds.take k)

def cutSlackOdd (m k : Nat) : Nat :=
  let s := m-k+1
  let u := 2*k-1
  let sumS := sumN ((List.range (m-k+1)).map (fun j => aDegOdd m (k+j)))
  let sumT := s*(s+1)/2
  s*(s-1+u) + sumT - sumS

def checkOdd (m : Nat) : Bool :=
  let ds := degreeListOdd m
  (List.range ds.length).all (fun j => 0 < egSlack ds (j+1)) &&
  (List.range (m-1)).all (fun j => cutSlackOdd m (j+2) == 1)

theorem odd_two : checkOdd 2 = true := by native_decide
theorem odd_three : checkOdd 3 = true := by native_decide
theorem odd_four : checkOdd 4 = true := by native_decide
theorem odd_five : checkOdd 5 = true := by native_decide
theorem odd_six : checkOdd 6 = true := by native_decide
theorem odd_ten : checkOdd 10 = true := by native_decide
theorem odd_twenty : checkOdd 20 = true := by native_decide
theorem odd_forty : checkOdd 40 = true := by native_decide

-- Even-order companion: A degrees in increasing index order are
-- m, m+3, ..., 2m, 2m; the two buffers have degrees m and m-1.
def aDegEven (m i : Nat) : Nat :=
  if i = 1 then m else if i = m then 2*m else m+i+1

def degreeListEven (m : Nat) : List Nat :=
  ((List.range m).map (fun j => aDegEven m (m-j))) ++
  [m,m] ++ [m-1,m-1] ++ ((List.range (m-2)).map (fun j => m-j-2))

def cutSlackEven (m k : Nat) : Nat :=
  let s := m-k+1
  let u := 2*k
  let sumS := sumN ((List.range (m-k+1)).map (fun j => aDegEven m (k+j)))
  let sumT := s*(s+1)/2
  s*(s-1+u) + sumT - sumS

def checkEven (m : Nat) : Bool :=
  let ds := degreeListEven m
  (List.range ds.length).all (fun j => 0 < egSlack ds (j+1)) &&
  (List.range (m-1)).all (fun j => cutSlackEven m (j+2) == 1)

theorem even_two : checkEven 2 = true := by native_decide
theorem even_three : checkEven 3 = true := by native_decide
theorem even_four : checkEven 4 = true := by native_decide
theorem even_five : checkEven 5 = true := by native_decide
theorem even_six : checkEven 6 = true := by native_decide
theorem even_ten : checkEven 10 = true := by native_decide
theorem even_twenty : checkEven 20 = true := by native_decide
theorem even_forty : checkEven 40 = true := by native_decide
