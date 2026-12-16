import Std

namespace PaletteReserve86

/-- One incidence group of size at least three supplies either mod-four
    residue compatible with its prescribed parity. -/
theorem buffered_group (m p other r : Nat)
    (hm : 3 ≤ m) (hp : p < 2) (hr : r < 4)
    (hpar : (other + p) % 2 = r % 2) :
    ∃ k : Nat, k ≤ m ∧ k % 2 = p ∧ (other+k) % 4 = r := by
  let k := (r + 4 - other % 4) % 4
  refine ⟨k, ?_, ?_, ?_⟩ <;> dsimp [k] <;> omega

/-- A size-two anchor with even parity is also a full mod-four buffer. -/
theorem even_double_group (other r : Nat) (hr : r < 4)
    (hpar : other % 2 = r % 2) :
    ∃ k : Nat, k ≤ 2 ∧ k % 2 = 0 ∧ (other+k) % 4 = r := by
  let k := (r + 4 - other % 4) % 4
  refine ⟨k, ?_, ?_, ?_⟩ <;> dsimp [k] <;> omega

/-- With capacity one the parity fixes the count. -/
theorem singleton_rigid (m : Nat) (hm : m ≤ 1) (k : Nat) (hk : k ≤ m) :
    k = k % 2 := by omega

/-- A size-two group with odd parity is rigid. -/
theorem odd_double_rigid (k : Nat) (hk : k ≤ 2) (hp : k % 2 = 1) : k = 1 := by
  omega

/-- For a nonconstant XOR target on at least five coordinates, two rows
    with any prescribed weight residues of the compatible parity can realize
    it: i is the number of red entries of the first row on its support, and
    j the number outside the support. -/
theorem two_row_counts (q d r s : Nat)
    (hq : 5 ≤ q) (hd : 1 ≤ d) (hdq : d < q)
    (hr : r < 4) (hs : s < 4) (hpar : d % 2 = (r+s) % 2) :
    ∃ i j : Nat, i ≤ d ∧ j ≤ q-d ∧
      (i+j) % 4 = r ∧ (d-i+j) % 4 = s := by
  let e := ((d+r+4-s) % 4) / 2
  have he : e < 2 := by dsimp [e]; omega
  have hx : (d+r+4-s) % 4 = 2*e := by dsimp [e]; omega
  by_cases h : 3 ≤ q-d
  · let i := e
    let j := (r+4-i) % 4
    refine ⟨i,j,?_,?_,?_,?_⟩ <;> dsimp [i,j] <;> omega
  · have hd3 : 3 ≤ d := by omega
    let j := (r+2-e) % 2
    let i := (r+4-j) % 4
    refine ⟨i,j,?_,?_,?_,?_⟩ <;> dsimp [i,j] <;> omega

/-- The nonconstant XOR restriction is genuinely necessary for two rows. -/
theorem equal_rows_same_residue (r s : Nat) (h : r % 4 ≠ s % 4) :
    ¬ r = s := by omega

/-- At four coordinates a row of weight divisible by four is constant. -/
theorem four_coordinate_obstruction (k : Nat) (hk : k ≤ 4) (hr : k % 4 = 0) :
    k = 0 ∨ k = 4 := by omega

#print axioms buffered_group
#print axioms even_double_group
#print axioms singleton_rigid
#print axioms odd_double_rigid
#print axioms two_row_counts
#print axioms equal_rows_same_residue
#print axioms four_coordinate_obstruction

end PaletteReserve86
