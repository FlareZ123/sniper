import Init
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-!
Exact finite certificate for the binary points in the real row and column
spaces of the 26x22 rank-eight witness of rank-eight-obstruction-agent29.md.
The coefficient tables C satisfy C*P=B, where B is the selected basis and P
is its selected-coordinate matrix; their pivot rows are identity. Thus every
binary vector in either span is reconstructed from eight binary pivot bits.
This file checks those exact finite identities and all 256 pivot patterns in
both orientations by kernel reduction. The passage from an arbitrary real
linear combination to its pivot coordinates is explained in the manuscript.
-/

def bit (z i : Nat) : Int :=
  if (z / (2 ^ i)) % 2 = 0 then 0 else 1

def evalRow (c : List Int) (z : Nat) : Int :=
  (List.range 8).foldl (fun s i => s + c[i]! * bit z i) 0

def evalVec (C : List (List Int)) (z : Nat) : List Int :=
  C.map (fun c => evalRow c z)

def isBinary (v : List Int) : Bool :=
  v.all (fun x => x == 0 || x == 1)

def encode (v : List Int) : Nat :=
  (List.range v.length).foldl
    (fun s i => if v[i]! == 1 then s + 2 ^ i else s) 0

def noNewBinary (C : List (List Int)) (known : List Nat) (z : Nat) : Bool :=
  let v := evalVec C z
  !isBinary v || encode v ∈ (0 :: known)

def maskBit (mask i : Nat) : Int :=
  if (mask / (2 ^ i)) % 2 = 0 then 0 else 1

def coeffProductEntry (c : List Int) (basis : List Nat) (pivots : List Nat)
    (basisIndex : Nat) : Int :=
  (List.range 8).foldl
    (fun s k => s + c[k]! * maskBit basis[basisIndex]! pivots[k]!) 0

def coeffMatchesBasis (C : List (List Int)) (basis pivots : List Nat) : Bool :=
  (List.range C.length).all (fun i =>
    (List.range 8).all (fun j =>
      coeffProductEntry C[i]! basis pivots j == maskBit basis[j]! i))

def pivotRowsAreIdentity (C : List (List Int)) (pivots : List Nat) : Bool :=
  (List.range 8).all (fun i =>
    (List.range 8).all (fun j =>
      C[pivots[i]!]![j]! == if i == j then 1 else 0))

def colCoeff : List (List Int) := [
  [1, 0, 0, 0, 0, 0, 0, 0],
  [0, 1, 0, 0, 0, 0, 0, 0],
  [0, 0, 1, 0, 0, 0, 0, 0],
  [0, 0, 0, 1, 0, 0, 0, 0],
  [0, 0, 0, 0, 1, 0, 0, 0],
  [0, 0, 0, 0, 0, 1, 0, 0],
  [-1, 0, 1, -1, 1, 1, 0, 0],
  [0, 0, 0, 0, 0, 0, 1, 0],
  [0, -1, 0, 1, 0, 1, 0, 0],
  [0, -1, -1, 1, 0, 0, 1, 0],
  [0, -1, 0, 0, 1, 1, 0, 0],
  [-1, 0, 0, 1, 0, 0, 1, 0],
  [-1, 0, 0, 0, 1, 0, 1, 0],
  [0, 0, 0, 0, 0, 0, 0, 1],
  [0, 0, 0, -1, 1, 0, 0, 1],
  [-1, 0, 1, -1, 1, 0, 0, 1],
  [-1, 1, 0, 0, 0, -1, 1, 1],
  [-1, 1, 0, -1, 1, -1, 1, 1],
  [0, -1, -1, 1, 0, -1, 1, 1],
  [-1, 0, -1, 1, 0, -1, 1, 1],
  [-1, 0, 0, 0, 1, 0, 0, 1],
  [-1, 0, 0, 0, 1, -1, 1, 1],
  [-1, 0, 0, 0, 0, 0, 1, 1],
  [-1, 0, 0, -1, 1, 0, 1, 1],
  [-1, -1, 0, 0, 1, 0, 1, 1],
  [-2, 0, 0, 0, 1, 0, 1, 1]
]

def rowCoeff : List (List Int) := [
  [1, 0, 0, 0, 0, 0, 0, 0],
  [0, 1, 0, 0, 0, 0, 0, 0],
  [0, 0, 1, 0, 0, 0, 0, 0],
  [0, 0, 0, 1, 0, 0, 0, 0],
  [0, 0, 0, 0, 1, 0, 0, 0],
  [0, 0, 0, 0, 0, 1, 0, 0],
  [0, 0, -1, 1, 0, 1, 0, 0],
  [0, 0, 0, 0, 0, 0, 1, 0],
  [0, -1, -1, 1, 0, 1, 1, 0],
  [0, -1, -1, 0, 1, 1, 1, 0],
  [0, 0, 0, 0, 0, 0, 0, 1],
  [0, 0, 0, -1, 1, 0, 0, 1],
  [0, 0, -1, 0, 1, 0, 0, 1],
  [0, 0, -1, 0, 0, 1, 0, 1],
  [0, -1, -1, 0, 1, 1, 0, 1],
  [0, 0, -1, 0, 1, 1, 0, 1],
  [-1, 0, -1, 0, 1, 0, 1, 1],
  [0, -1, -2, 0, 1, 1, 1, 1],
  [-1, 0, -2, 1, 0, 1, 1, 1],
  [-1, 0, -2, 0, 1, 1, 1, 1],
  [0, -1, -1, 0, 1, 1, 1, 1],
  [-1, -1, -2, 1, 1, 1, 1, 1]
]

def rowMasks : List Nat := [3267612, 1109028, 3474828, 3466604, 3195772, 1244161, 1180545, 1154207, 3601737, 36955, 3330905, 1353199, 1082367, 4193280, 3922448, 4129664, 1944742, 1673910, 2986074, 827490, 4121440, 4031486, 2079875, 1809043, 4166619, 2008035]

def colMasks : List Nat := [62922720, 66001536, 2300063, 19144605, 27678353, 37427226, 54271768, 65247428, 53517660, 62051408, 4270511, 12804259, 29648801, 39397674, 1074491, 67076027, 31973509, 64021856, 58566924, 67100672, 66321919, 20243741]

def colBasis : List Nat := [colMasks[0]!, colMasks[1]!, colMasks[2]!, colMasks[3]!, colMasks[4]!, colMasks[5]!, colMasks[7]!, colMasks[10]!]
def rowBasis : List Nat := [rowMasks[0]!, rowMasks[1]!, rowMasks[2]!, rowMasks[3]!, rowMasks[4]!, rowMasks[5]!, rowMasks[7]!, rowMasks[13]!]
def colPivots : List Nat := [0, 1, 2, 3, 4, 5, 7, 13]
def rowPivots : List Nat := [0, 1, 2, 3, 4, 5, 7, 10]

theorem column_coefficients_reconstruct_basis :
    coeffMatchesBasis colCoeff colBasis colPivots = true := by decide

theorem row_coefficients_reconstruct_basis :
    coeffMatchesBasis rowCoeff rowBasis rowPivots = true := by decide

theorem column_pivot_rows_are_identity :
    pivotRowsAreIdentity colCoeff colPivots = true := by decide

theorem row_pivot_rows_are_identity :
    pivotRowsAreIdentity rowCoeff rowPivots = true := by decide

theorem columnSpan_binary_points_exact :
    ∀ z ∈ List.range 256, noNewBinary colCoeff colMasks z = true := by decide

theorem rowSpan_binary_points_exact :
    ∀ z ∈ List.range 256, noNewBinary rowCoeff rowMasks z = true := by decide

#print axioms column_coefficients_reconstruct_basis
#print axioms row_coefficients_reconstruct_basis
#print axioms column_pivot_rows_are_identity
#print axioms row_pivot_rows_are_identity
#print axioms columnSpan_binary_points_exact
#print axioms rowSpan_binary_points_exact
