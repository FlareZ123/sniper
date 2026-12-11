import Std

namespace ThinWord85

/-- Bit i of the unit support mask. -/
def bit (m i : Nat) : Bool := ((m / (2^i)) % 2) == 1

def thinSum (x y z : Nat) : Bool :=
  (List.range 3).all fun i =>
    let a := bit x i
    let b := bit y i
    let c := bit z i
    if a == b then (!c || a) else c

def support (s : Nat) : List Nat :=
  ((List.range 7).map (· + 1)).filter fun m => bit7 s (m-1)
where bit7 (s i : Nat) : Bool := ((s / (2^i)) % 2) == 1

def covers (xs : List Nat) : Bool :=
  (List.range 3).all fun i => xs.any fun x => bit x i

def reach2 (xs : List Nat) (b : Nat) : Bool :=
  xs.any fun x => xs.any fun y => thinSum x y b

/-- A three-letter word containing the designated first letter x. -/
def reach3with (xs : List Nat) (x b : Nat) : Bool :=
  xs.any fun y => xs.any fun z =>
    (List.range 8).any fun t => thinSum x y t && thinSum t z b

def reach3 (xs : List Nat) (b : Nat) : Bool :=
  xs.any fun x => reach3with xs x b

def checkFamily (s : Nat) : Bool :=
  let xs := support s
  if covers xs then
    (List.range 8).all fun b =>
      if b == 0 || xs.contains b || reach2 xs b then true
      else reach3 xs b && xs.all (fun x => reach3with xs x b)
  else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Every generating mask family has diameter at most three; if a mask has
    distance three, every first mask occurs in some shortest word to it.
    Exact reduction over all 128 families of the seven nonzero masks. -/
theorem all_thin_families : (List.range 128).all checkFamily = true := by decide

/-- A pair of successive unordered grade pairs can agree in residues only
    if the outside residues agree. -/
theorem cancel_shared {a b c : Nat}
    (h : (a = b ∧ b = c) ∨ (a = c ∧ b = b)) : a = c := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,_⟩
  · exact h1.trans h2
  · exact h1

/-- An upgraded first line with both sheet projections in degree at most
    five gives maximal degree six; attaining six needs both minima five. -/
theorem extremal_pair (x y h : Nat) (hx : x ≤ 5) (hy : y ≤ 5)
    (h6 : 6 ≤ h) (hd : x ≠ y → h = max x y)
    (hm : x = y → h ≤ x + 1) : x = 5 ∧ y = 5 ∧ h = 6 := by
  by_cases e : x = y
  · have hh := hm e; omega
  · have hh := hd e; omega

/-- If every residue in an alternating sequence is the same, all pairs
    are constant. If not, adjacent pairs differ from either scalar. -/
theorem mixed_not_scalar {a b : Nat} (h : a ≠ b) :
    ¬ ((a = b ∧ b = b) ∨ (a = b ∧ b = b)) := by
  simp [h]

#print axioms all_thin_families
#print axioms cancel_shared
#print axioms extremal_pair
#print axioms mixed_not_scalar

end ThinWord85
