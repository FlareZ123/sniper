import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RainbowBipartite57

def shifts : List (Fin 44) := [1,3,4,5,8,11,14,15,16,21,24,26,28,29,30,35,37,38,39,42,43]
def translate (t x : Fin 44) : Fin 44 := ⟨(x.val+t.val)%44, Nat.mod_lt _ (by decide)⟩
def reflect (x : Fin 44) : Fin 44 := ⟨(44-x.val)%44, Nat.mod_lt _ (by decide)⟩
def overlap (t : Fin 44) : Nat := (shifts.filter (fun x => shifts.contains (translate t x))).length
def block (t : Fin 44) (sgn : Bool) : Nat :=
  (shifts.filter (fun x => (translate t (if sgn then x else reflect x)).val < 22)).length

theorem shift_card : shifts.length = 21 ∧ shifts.Nodup := by decide
theorem overlap_nine : ∀ t : Fin 44, t = 0 ∨ 9 ≤ overlap t := by decide
theorem block_bounds : ∀ t : Fin 44, ∀ b : Bool, 8 ≤ block t b ∧ block t b ≤ 13 := by decide

-- A color class of at most four vertices must cover all uncolored
-- vertices in its closed neighborhood. A pair with intersection >=9
-- makes this impossible at total weight <=12.
theorem three_pair_obstruction (r u v w : Nat)
  (h : r+u+v ≤ 12) (hu : 92 ≤ 22*u+r+u+v) (hv : 92 ≤ 22*v+r+u+v)
  (hr : 92 ≤ 22*r+r+u+v) (hc : 92 ≤ 23*r-w+u+v) (hw : 9 ≤ w) : False := by omega

-- Four vertices are necessary for each of the two colors at weight <=9.
-- An intersection of eight already rules out a four-vertex class.
theorem two_pair_obstruction (r u w : Nat)
  (h : r+u ≤ 9) (hr : r = 4) (hc : 92 ≤ 23*r-w+u) (hw : 8 ≤ w) : False := by omega

theorem double_roman_lower (a b c : Nat)
  (h : 92 ≤ 23*a+12*b+c) : 12 ≤ 3*a+2*b+c := by omega

-- Binary dot product construction: a dominating set of size <=15
-- in dimension 11 violates the annihilator-size lower bound.
theorem dimension_eleven_fin : ∀ a b : Fin 16,
    2^(11-a.val) ≤ b.val+1 → 2^(11-b.val) ≤ a.val+1 → 16 ≤ a.val+b.val := by decide

theorem dimension_eleven (a b : Nat)
  (ha : 2^(11-a) ≤ b+1) (hb : 2^(11-b) ≤ a+1) : 16 ≤ a+b := by
  by_cases h : 16 ≤ a+b
  · exact h
  · have ha16 : a < 16 := by omega
    have hb16 : b < 16 := by omega
    exact dimension_eleven_fin ⟨a,ha16⟩ ⟨b,hb16⟩ ha hb

theorem lift_gap : 2 * (2 * 4094) < 1026 * 16 := by decide

#print axioms shift_card
#print axioms overlap_nine
#print axioms block_bounds
#print axioms three_pair_obstruction
#print axioms two_pair_obstruction
#print axioms double_roman_lower
#print axioms dimension_eleven
#print axioms lift_gap
end RainbowBipartite57
