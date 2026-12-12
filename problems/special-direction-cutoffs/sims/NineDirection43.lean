import Lean

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

namespace NineDirection43

-- The integer 43 encodes the projective form y, and 0..42 encode x+t*y.
def ell (t x y : Nat) : Nat :=
  if t = 43 then y % 43 else (x + t * y) % 43

def profile (a c u : Nat) : Nat := (a * u^7 + c) % 43

def w (x y : Nat) : Nat :=
  profile 33 0 (ell 43 x y) +
  profile 37 21 (ell 0 x y) +
  profile 29 21 (ell 1 x y) +
  profile 7 21 (ell 6 x y) +
  profile 36 21 (ell 7 x y) +
  profile 7 21 (ell 8 x y) +
  profile 36 21 (ell 9 x y) +
  profile 14 21 (ell 14 x y) +
  profile 6 21 (ell 15 x y)

def coords : List Nat := List.range 43

def pointIndices : List Nat := List.range (43 * 43)

def sFromFormula : List Nat :=
  pointIndices.filter (fun k => w (k / 43) (k % 43) == 211)

def twoLevel : Bool :=
  pointIndices.all (fun k => w (k / 43) (k % 43) == 168 || w (k / 43) (k % 43) == 211)

def packed : Nat := 18740426098777133195702379741164605046880559338424503628706524308866267196454183444824453059447718740372169278990920713605492233939940972537143634397234335643910687899800447793367337799442291470512011917920753753273883776412962236353777749187747052895346271862394754715108637495364926441579472411514265687562579150383430512294710413434942604418671135498204290089127775591093735182780200059505214663542995339329315408937837396829958419023203534888757832681912333015644303045251010456371345727636254735769290482939482383819779125108668928280912499862038308676

def contains (x y : Nat) : Bool := packed.testBit (43*x+y)

def formulaAgrees : Bool := pointIndices.all (fun k => contains (k / 43) (k % 43) == (w (k / 43) (k % 43) == 211))

def fiberCount (t r : Nat) : Nat :=
  if t = 43 then
    (coords.filter (fun x => contains x r)).length
  else
    (coords.filter (fun y => contains ((r + 43 - ((t*y) % 43)) % 43) y)).length

def special (t : Nat) : Bool := coords.any (fun r => fiberCount t r != 21)

def specialDirections : List Nat := (List.range 44).filter special

theorem two_level_exact : twoLevel = true := by decide

theorem cardinality_exact : sFromFormula.length = 903 := by decide

theorem formula_agrees : formulaAgrees = true := by decide

theorem exact_special_directions : specialDirections = [0,1,6,7,8,9,14,15,43] := by decide

-- Pointwise agreement over the actual affine-plane representatives.
theorem formula_agrees_point (x y : Nat) (hx : x < 43) (hy : y < 43) :
    contains x y = (w x y == 211) := by
  have hk : 43 * x + y ∈ pointIndices := by
    apply List.mem_range.mpr
    omega
  have h := List.all_eq_true.mp formula_agrees (43 * x + y) hk
  have hd : (43 * x + y) / 43 = x := by omega
  have hm : (43 * x + y) % 43 = y := by omega
  rw [hd, hm] at h
  exact beq_iff_eq.mp h

-- A quantified form of the exact direction classification, rather than a
-- test of only the named directions.
theorem special_iff (t : Nat) (ht : t < 44) :
    special t = true ↔ t ∈ [0,1,6,7,8,9,14,15,43] := by
  have h : t ∈ List.range 44 := List.mem_range.mpr ht
  rw [← exact_special_directions]
  change special t = true ↔ t ∈ (List.range 44).filter special
  rw [List.mem_filter]
  simp [h]

#print axioms formula_agrees_point
#print axioms special_iff
#print axioms two_level_exact
#print axioms cardinality_exact
#print axioms formula_agrees
#print axioms exact_special_directions
end NineDirection43
