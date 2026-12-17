import Std

/-! A finite algebra and witness certificate; no external solver or sorry.
The general rank identity is proved in the accompanying note. -/
namespace A40

def gmul (a b : Bool) : Bool := a && b
def gadd (a b : Bool) : Bool := xor a b

-- Inverse of the legal adjacent-block exchange with reversal flags.
theorem swap_inverse (a b : Bool) (h : gmul a b = false) :
    gadd (gmul a b) true = true ∧
    gadd a a = false ∧ gadd b b = false ∧
    gadd true (gmul b a) = true := by
  cases a <;> cases b <;> simp [gmul, gadd] at *

-- Bilinear shear cancels both copies of the off-diagonal term in char. 2.
theorem diag_shear (v x hx : Bool) (h : x = hx) :
    xor (xor (xor v x) x) hx = xor v hx := by
  cases v <;> cases x <;> cases hx <;> simp at *

def B : List Nat := [112,9804,51002,55670,31437,17101,48571,14448,9804,63798,63814,5848,11992,55250,9788,9804]
def Bp : List Nat := [112,9804,50998,55674,31485,17149,48635,14448,9804,65334,65350,11992,5848,53202,9788,9804]
def gens : List Nat := [112,9804,50998,55674,31485,48635,11992]
def coeff : List Nat := [1,2,4,8,16,30,32,15,2,10,11,64,78,71,3,2]

def row (xs : List Nat) (m : Nat) : Nat :=
  ((xs.zipIdx).filter (fun (_, i) => m.testBit i)).foldl (fun x (y, _) => Nat.xor x y) 0

-- Exact seven-generator certificate of the backward matrix after the order change.
theorem rank_upper_certificate : coeff.map (row gens) = Bp := by decide

def pos : List Nat := [0,1,3,2,5,4,6,7,8,10,9,13,12,11,14,15]
def diagMask : Nat := 12 ||| 48 ||| 64 ||| 1536 ||| 6144

def orderDelta (i j : Nat) : Bool :=
  if i == j then diagMask.testBit i else xor (i < j) (pos[i]! < pos[j]!)
def deltaRow (i : Nat) : Nat := (List.range 16).foldl (fun a j => if orderDelta i j then a + 2^j else a) 0

-- The literal matrix really is obtained by a permitted permutation and diagonals.
theorem order_certificate : (List.range 16).map (fun i => Nat.xor B[i]! (deltaRow i)) = Bp := by decide

end A40
