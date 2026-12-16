import Lean

namespace TwoPointDice16

-- A horizontal row has three vertices. Each endpoint row has two horizontal
-- and two cross-row neighbors; each interior row has four cross-row neighbors.
def rowDegree (last r : Nat) : Nat :=
  2 + (if 0 < r then 2 else 0) + (if r < last then 2 else 0)

theorem row_boundary (last : Nat) (h : 0 < last) :
    rowDegree last 0 = 4 ∧ rowDegree last last = 4 := by
  simp [rowDegree, h]

theorem row_interior (last r : Nat) (h1 : 0 < r) (h2 : r < last) :
    rowDegree last r = 6 := by simp [rowDegree, h1, h2]

-- Selected horizontal rows have residue 2 or 3 modulo four. Their opposite
-- corners, not their endpoints, receive t additional neighbors.
def selected (r : Nat) : Nat := if r % 4 = 2 ∨ r % 4 = 3 then 1 else 0

theorem neighbor_selection (r : Nat) (hr : 0 < r) :
    selected (r-1) + selected (r+1) = 1 := by
  unfold selected
  split <;> split <;> omega

theorem boundary_selection (k : Nat) :
    selected 1 = 0 ∧ selected (4*k) = 0 := by
  simp [selected]

theorem selected_pair (k : Nat) :
    selected (4*k+1) = 0 ∧ selected (4*k+2) = 1 ∧
    selected (4*k+3) = 1 ∧ selected (4*k+4) = 0 := by
  simp [selected, Nat.add_mod]

-- The degree-4 insertion occurs on each of 6k edges, with t new vertices
-- on each. There are 12k high vertices and exactly six boundary lows.
theorem four_profile (k t : Nat) :
    2*(6+6*k*t) = t*(12*k)+12 := by
  simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm, Nat.add_comm]

-- Each of the 6k high vertices receives t leaves plus two additional leaves
-- at each of the six boundary vertices. For degree-2 insertions one new
-- vertex pays for two high incidences, hence the analogous halved formula.
theorem one_profile (k t : Nat) : 6*k*t+12 = t*(6*k)+12 := by
  simp [Nat.mul_comm, Nat.mul_left_comm]

theorem two_profile (k t : Nat) : 2*(3*k*t+6) = t*(6*k)+12 := by
  simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm]

-- A matching between rows 2j and 2j+1 covers each row exactly once.
theorem paired_row (r k : Nat) (hr : r < 2*k) :
    r/2 < k ∧ (r = 2*(r/2) ∨ r = 2*(r/2)+1) := by omega

-- Residue reduction for 4-regular fillers. The constructive proof is
-- 6,8,12,14,16 plus shifts by 6; odd values use an extra block of 9.
theorem even_residue (n : Nat) (hn : 12 ≤ n) (hp : n % 2 = 0) :
    ∃ a b : Nat, n = 6*a + 8*b := by
  have h : n % 6 = 0 ∨ n % 6 = 2 ∨ n % 6 = 4 := by omega
  rcases h with h | h | h
  · exact ⟨n/6, 0, by omega⟩
  · exact ⟨(n-8)/6, 1, by omega⟩
  · exact ⟨(n-16)/6, 2, by omega⟩

theorem all_regular4_fillers (n : Nat) (hn : 21 ≤ n) :
    ∃ a b c : Nat, n = 6*a + 8*b + 9*c := by
  by_cases hp : n % 2 = 0
  · obtain ⟨a,b,h⟩ := even_residue n (by omega) hp
    exact ⟨a,b,0,by omega⟩
  · obtain ⟨a,b,h⟩ := even_residue (n-9) (by omega) (by omega)
    exact ⟨a,b,1,by omega⟩

-- Parity permits all residue fillers for odd d: when the low degree is
-- even, the high count and its residue modulo 6 or 12 must be even.
theorem odd_high_residue (d h m : Nat) (hd : d%2 = 1)
    (hh : (d*h)%2 = 0) (hm : m%2 = 0) (_hm0 : 0 < m) : h%m%2 = 0 := by
  have h1 : (d*h)%2 = h%2 := by simp [Nat.mul_mod, hd]
  have h2 : (m*(h/m) + h%m)%2 = h%2 := by rw [Nat.div_add_mod]
  rw [Nat.add_mod, Nat.mul_mod, hm] at h2
  simp at h2
  omega

-- The three margin constants: qL >= tH+C suffices for all residues.
-- These are scalar exact implications for the graph constructions in prose.
theorem one_margin (h k r t l u : Nat) (hr : r < 6)
    (hh : h = 6*k+r) (hu : u ≤ t*(6*k)+12+(t+6)*r)
    (hl : t*h+42 ≤ l) : u ≤ l := by
  rw [hh, Nat.mul_add] at hl
  rw [Nat.add_mul] at hu
  have h : 6*r ≤ 30 := by omega
  omega

theorem two_margin (h k r t l u : Nat) (hr : r < 6)
    (hh : h = 6*k+r) (hu : 2*u ≤ t*(6*k)+12+2*(t+6)*r)
    (hl : t*h+5*(t+6)+48 ≤ 2*l) : u+3 ≤ l := by
  rw [hh, Nat.mul_add] at hl
  have hr5 : r ≤ 5 := by omega
  have ht := Nat.mul_le_mul_left t hr5
  have h2 : 2*(t+6)*r = 2*(t*r)+12*r := by
    rw [Nat.mul_add, Nat.add_mul]
    simp [Nat.mul_assoc]
  rw [h2] at hu
  simp [Nat.mul_add] at hl
  omega

theorem four_margin (h k r t l u : Nat) (hr : r < 12)
    (hh : h = 12*k+r) (hu : 2*u ≤ t*(12*k)+12+6*(t+6)*r)
    (hl : t*h+55*(t+6)+120 ≤ 2*l) : u+21 ≤ l := by
  rw [hh, Nat.mul_add] at hl
  have hr11 : r ≤ 11 := by omega
  have ht := Nat.mul_le_mul_left t hr11
  have h2 : 6*(t+6)*r = 6*(t*r)+36*r := by
    rw [Nat.mul_add, Nat.add_mul]
    simp [Nat.mul_assoc]
  rw [h2] at hu
  simp [Nat.mul_add] at hl
  omega

#print axioms row_boundary
#print axioms row_interior
#print axioms neighbor_selection
#print axioms boundary_selection
#print axioms selected_pair
#print axioms four_profile
#print axioms one_profile
#print axioms two_profile
#print axioms paired_row
#print axioms even_residue
#print axioms all_regular4_fillers
#print axioms odd_high_residue
#print axioms one_margin
#print axioms two_margin
#print axioms four_margin

end TwoPointDice16
