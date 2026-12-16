import Init

/-!
Finite certificates for Desai 10.1, first two thresholds.
The unbounded reasoning and Legendre's theorem are in the companion proof.
All declarations below use kernel computation, not native_decide.
-/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def pairCount (n : Nat) : Nat := n * (n - 1) / 2

def cNum (t s : Nat) : Nat :=
  if t == 1 then 3 * (s - 1) else 3

def cDen (t s : Nat) : Nat :=
  if t == 1 then (s + 1) * (2*s + 1) else 2*s + 3

def compatible (t s n : Nat) : Bool :=
  (cNum t s * pairCount n) % cDen t s == 0

def targetM (t s n : Nat) : Nat :=
  cNum t s * pairCount n / cDen t s

def bal (s n : Nat) : Nat :=
  let q := n / s
  let r := n % s
  (s-r)*q*q + r*(q+1)*(q+1)

def finiteBound (t s : Nat) : Nat :=
  s * (cDen t s - cNum t s) / (cDen t s - s*cNum t s)

abbrev Cert := Nat × Nat × Nat × List Nat

def witnessOK (c : Cert) : Bool :=
  let (t,s,n,xs) := c
  xs.length <= s && xs.sum == n &&
    cDen t s * (xs.map pairCount).sum == cNum t s * pairCount n

def finiteCerts : List Cert := [
  (1, 4, 5, [0, 1, 2, 2]),
  (1, 4, 6, [0, 2, 2, 2]),
  (1, 4, 10, [1, 3, 3, 3]),
  (1, 4, 11, [2, 2, 3, 4]),
  (1, 4, 15, [3, 4, 4, 4]),
  (1, 4, 16, [4, 4, 4, 4]),
  (1, 5, 11, [0, 2, 3, 3, 3]),
  (1, 5, 12, [0, 3, 3, 3, 3]),
  (1, 5, 22, [2, 4, 5, 5, 6]),
  (1, 5, 23, [2, 5, 5, 5, 6]),
  (1, 5, 33, [5, 6, 6, 8, 8]),
  (1, 5, 34, [5, 6, 7, 8, 8]),
  (1, 5, 44, [8, 9, 9, 9, 9]),
  (1, 5, 45, [9, 9, 9, 9, 9]),
  (1, 6, 14, [0, 1, 3, 3, 3, 4]),
  (1, 6, 78, [7, 12, 13, 15, 15, 16]),
  (1, 6, 91, [9, 13, 17, 17, 17, 18]),
  (1, 6, 92, [9, 14, 16, 17, 17, 19]),
  (1, 6, 105, [10, 19, 19, 19, 19, 19]),
  (1, 6, 169, [20, 28, 29, 30, 30, 32]),
  (1, 6, 182, [22, 30, 31, 33, 33, 33]),
  (1, 6, 183, [22, 31, 31, 33, 33, 33]),
  (1, 6, 196, [24, 33, 34, 35, 35, 35]),
  (1, 6, 260, [35, 43, 44, 45, 46, 47]),
  (1, 6, 273, [37, 46, 46, 48, 48, 48]),
  (1, 6, 274, [37, 47, 47, 47, 48, 48]),
  (1, 6, 287, [40, 46, 50, 50, 50, 51]),
  (1, 6, 351, [51, 60, 60, 60, 60, 60]),
  (1, 6, 364, [54, 60, 61, 63, 63, 63]),
  (1, 6, 365, [54, 61, 61, 63, 63, 63]),
  (1, 6, 378, [57, 62, 63, 65, 65, 66]),
  (1, 6, 442, [71, 73, 74, 74, 75, 75]),
  (1, 6, 455, [75, 76, 76, 76, 76, 76]),
  (1, 6, 456, [76, 76, 76, 76, 76, 76]),
  (2, 2, 7, [3, 4]),
  (2, 2, 8, [4, 4])
]

def smallCerts : List Cert := [
  (2, 6, 5, [0, 0, 0, 1, 2, 2]),
  (2, 6, 6, [0, 0, 0, 2, 2, 2]),
  (2, 9, 7, [0, 0, 0, 0, 0, 1, 2, 2, 2]),
  (2, 9, 8, [0, 0, 0, 0, 0, 2, 2, 2, 2]),
  (2, 6, 10, [0, 0, 1, 3, 3, 3]),
  (2, 6, 11, [0, 0, 2, 2, 3, 4]),
  (2, 5, 13, [0, 1, 4, 4, 4]),
  (2, 5, 14, [1, 1, 2, 5, 5]),
  (2, 6, 15, [0, 0, 3, 4, 4, 4]),
  (2, 6, 16, [0, 0, 4, 4, 4, 4]),
  (2, 5, 26, [1, 3, 6, 7, 9]),
  (2, 5, 27, [0, 5, 6, 8, 8]),
  (2, 5, 39, [0, 9, 10, 10, 10]),
  (2, 5, 40, [0, 10, 10, 10, 10])
]

def indices (cs : List Cert) : List (Nat × Nat × Nat) :=
  cs.map fun c => let (t,s,n,_) := c; (t,s,n)

def finiteEnumeration : List (Nat × Nat × Nat) :=
  ([1,2] : List Nat).flatMap fun t =>
    (List.range (if t == 1 then 6 else 2)).flatMap fun s0 =>
      let s := s0+1
      ((List.range (finiteBound t s + 1)).filter
        fun n => n >= t+1 && compatible t s n).map fun n => (t,s,n)

def smallEnumeration (n : Nat) : List (Nat × Nat × Nat) :=
  if n < 2 then [] else
    let smax := (3*n*(n-1)-6)/4
    ([1,2] : List Nat).flatMap fun t =>
      if n < t+1 then [] else
      ((List.range (smax+1)).filter fun s =>
        s >= (if t == 1 then 7 else 5) && compatible t s n).map fun s => (t,s,n)

def outside (c : Nat × Nat × Nat) : Bool :=
  let (t,s,n) := c
  n+2*targetM t s n >= bal 4 n

def smallAll : List (Nat × Nat × Nat) :=
  (List.range 41).flatMap smallEnumeration

theorem finite_complete : finiteEnumeration = indices finiteCerts := by decide
theorem finite_witnesses_valid : finiteCerts.all witnessOK = true := by decide
theorem small_count : smallAll.length = 207 := by decide
theorem small_complete : smallAll.filter outside = indices smallCerts := by decide
theorem small_witnesses_valid : smallCerts.all witnessOK = true := by decide
theorem small_lower_bound : smallAll.all (fun c =>
  let (t,s,n) := c
  bal s n <= n+2*targetM t s n) = true := by decide
theorem norm_boundary : witnessOK (2,3,3,[0,1,2]) = true := by decide
theorem four_boundary : witnessOK (2,4,11,[0,3,4,4]) = true := by decide

#print axioms finite_complete
#print axioms finite_witnesses_valid
#print axioms small_count
#print axioms small_complete
#print axioms small_witnesses_valid
#print axioms small_lower_bound
#print axioms norm_boundary
#print axioms four_boundary
