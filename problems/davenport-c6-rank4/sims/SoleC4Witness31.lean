import Std

/-! Literal five-coefficient witnesses for the exceptional C10^4 rank-four third
row, with source labels, binary-zero masks and polynomial moment rows generated
from the actual twelve labels rather than an imported numerical matrix.
The general linear-combination implication is proved mathematically in the
companion review. The kernel checks these exact scalar certificates. -/

private abbrev F := Fin 5
private def y : Array Nat := #[1,1,5,5,25,25,46,46,125,26,550,45]
private def pw : Array Nat := #[1,5,25,125]
private def coord (i j : Nat) : F := Fin.ofNat 5 ((y[i]! / pw[j]!) % 5)
private def point (m j : Nat) : F :=
  3 * ((List.range 12).foldl (fun s i =>
    s + (if Nat.testBit m i then (4 : F) else (1 : F)) * coord i j) 0)

private def triple : Array (Nat × Nat × Nat) := #[(0,0,0), (0,0,1), (0,0,2), (0,0,3),
 (0,1,1),(0,1,2),(0,1,3),(0,2,2),(0,2,3),(0,3,3),
 (1,1,1),(1,1,2),(1,1,3),(1,2,2),(1,2,3),(1,3,3),
 (2,2,2),(2,2,3),(2,3,3),(3,3,3)]
private def row (m k : Nat) : F :=
  if k < 20 then
    let (a,b,c) := triple[k]!
    let mult : F := if a == c then 1 else if a == b || b == c then 3 else 1
    mult * point m a * point m b * point m c
  else point m (k-20)
private def rhs (m : Nat) : F :=
  if m == 0 then 1 else if m == 4095 then 4 else 0
private def maskXor (m : Nat) : Nat :=
  (List.range 12).foldl (fun a i => if Nat.testBit m i then Nat.xor a (i+4) else a) 0

private def ws (j : Fin 5) : List (Nat × Nat) :=
match j.val with
| 0 => [(51,4),(60,3),(195,3),(240,4),(255,3),(273,3),(331,2),(375,2),
        (466,3),(541,2),(583,1),(628,2),(721,1),(975,3),(1011,2),
        (1051,2),(1647,3),(1918,3)]
| 1 => [(0,1),(15,4),(51,4),(60,3),(195,3),(255,3),(273,3),(331,2),
        (375,2),(466,3),(541,2),(628,2),(721,4),(975,3),(1011,2),
        (1051,2),(1647,3),(1918,2)]
| 2 => [(0,4),(15,1),(51,1),(60,2),(195,3),(240,1),(255,2),(541,3),
        (628,3),(1918,4)]
| 3 => [(0,1),(15,4),(51,4),(60,3),(195,3),(240,3),(255,1),(273,3),
        (331,2),(375,2),(466,3),(541,2),(628,4),(721,1),(975,3),
        (1011,2),(1051,2),(1647,3),(1918,2)]
| _ => [(51,3),(195,3),(240,3),(255,3),(583,2),(628,2),(721,2),(1918,3)]
private def wantedIndex (j : Fin 5) : Fin 24 :=
  Fin.ofNat 24 ((#[0,1,2,4,5] : Array Nat)[j.val]!)
private def wantedValue (j : Fin 5) : F :=
  Fin.ofNat 5 ((#[0,1,4,1,0] : Array Nat)[j.val]!)
private def lhsWitness (j : Fin 5) (k : Fin 24) : F :=
  (ws j).foldl (fun s (m,w) => s + Fin.ofNat 5 w * row m k.val) 0
private def rhsWitness (j : Fin 5) : F :=
  (ws j).foldl (fun s (m,w) => s + Fin.ofNat 5 w * rhs m) 0

-- Every selected mask is genuinely binary-XOR-zero in original positions 4..15.
theorem c4_witness_masks31 :
    ∀ j : Fin 5, ((ws j).all (fun p => maskXor p.1 == 0)) = true := by decide

-- Each witness combination equals one original tensor coordinate unit vector.
theorem c4_witness_rows31 :
    ∀ j : Fin 5, ∀ k : Fin 24,
      lhsWitness j k = if k = wantedIndex j then 1 else 0 := by decide

-- The same combination of the original source right-hand sides is the value.
theorem c4_witness_values31 :
    ∀ j : Fin 5, rhsWitness j = wantedValue j := by decide

#print axioms c4_witness_masks31
#print axioms c4_witness_rows31
#print axioms c4_witness_values31
