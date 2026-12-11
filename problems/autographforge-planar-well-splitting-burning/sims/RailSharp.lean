import Std

/- The exact pigeonhole and counting arguments in the uniform three-arm
construction. Geometry and the identification of the graph's diagonal rails
are established in the accompanying manuscript, with a construction script. -/
namespace RailSharp

theorem missing_of_short {α : Type} [DecidableEq α] (rails touched : List α)
    (hr : rails.Nodup) (h : touched.length < rails.length) :
    ∃ x ∈ rails, x ∉ touched := by
  by_cases hex : ∃ x ∈ rails, x ∉ touched
  · exact hex
  · have hsubset : ∀ x ∈ rails, x ∈ touched := by
      intro x hx
      by_cases hm : x ∈ touched
      · exact hm
      · exact False.elim (hex ⟨x,hx,hm⟩)
    have hle := hr.length_le_of_subset hsubset
    omega

theorem touched_by_vertices {V I : Type} [DecidableEq I]
    (S : List V) (label : V → I) (rails : List I) (hr : rails.Nodup)
    (h : S.length < rails.length) :
    ∃ i ∈ rails, ∀ v ∈ S, label v ≠ i := by
  have h' : (S.map label).length < rails.length := by simpa using h
  obtain ⟨i, hi, hmissing⟩ := missing_of_short rails (S.map label) hr h'
  exact ⟨i, hi, fun v hv heq => hmissing (List.mem_map.mpr ⟨v,hv,heq⟩)⟩

-- Good arms are those hit by fewer than 2r deletions.
theorem at_least_two_good (r a b c : Nat) (hr : r > 0) (h : a+b+c ≤ 3*r) :
    (a < 2*r ∧ b < 2*r) ∨ (a < 2*r ∧ c < 2*r) ∨ (b < 2*r ∧ c < 2*r) := by omega

theorem outside_bad_lt (r bad other : Nat) (hbad : bad ≥ 2*r)
    (h : bad+other < 3*r) : other < r := by omega

-- A clean row exists, since fewer than 2r deletions hit an arm of length 8r+1.
theorem clean_row_possible (r d : Nat) (hr : r > 0) (hd : d < 2*r) : d < 8*r+1 := by omega

-- Any two connected good-arm row unions contain a strict majority of all
-- vertices, even before counting their clean-column and rail vertices.
theorem majority (r a b : Nat) (hr : r > 0) (h : a+b ≤ 3*r) :
    let L := 8*r+1
    let n := r*(3*r+6*L)+1
    2*(2*r*(L-a)+2*r*(L-b)) > n+1 := by
  dsimp
  have hs : (8*r+1-a)+(8*r+1-b) ≥ 13*r+2 := by omega
  have ht : 4*((8*r+1-a)+(8*r+1-b)) ≥ (3*r+6*(8*r+1))+(r+2) := by omega
  have hm := Nat.mul_le_mul_left r ht
  rw [Nat.mul_add] at hm
  have hp : r*(r+2) > 2 := by
    have hh := Nat.mul_le_mul_left (r+2) (show 1 ≤ r by omega)
    rw [Nat.mul_comm (r+2) r, Nat.mul_one] at hh
    omega
  have he : 2*(2*r*(8*r+1-a)+2*r*(8*r+1-b)) = r*(4*((8*r+1-a)+(8*r+1-b))) := by
    have hh (x : Nat) : 2*(2*r*x) = r*(4*x) := by
      calc
        _ = (2*2)*(r*x) := by ac_rfl
        _ = r*(4*x) := by change 4*(r*x) = r*(4*x); ac_rfl
    rw [Nat.mul_add, hh, hh, ← Nat.mul_add, ← Nat.mul_add]
  rw [he]
  omega

-- Cutting all three radial paths and the apex leaves three equal sector
-- blocks. Their common size is r(r-1)+2rL.
theorem cut_balance (r L : Nat) (hr : r > 0) :
    let n := 3*r*(r+2*L)+1
    let cut := 3*r+1
    let block := r*(r-1+2*L)
    cut ≤ n ∧ 3*block = n-cut ∧ 2*block ≤ n-cut := by
  dsimp
  have he : (r-1+2*L)+1 = r+2*L := by omega
  have hmul := congrArg (fun x => 3*r*x) he
  rw [Nat.mul_add, Nat.mul_one] at hmul
  have hassoc : 3*r*(r-1+2*L) = 3*(r*(r-1+2*L)) := Nat.mul_assoc ..
  rw [hassoc] at hmul
  omega

#print axioms missing_of_short
#print axioms touched_by_vertices
#print axioms at_least_two_good
#print axioms outside_bad_lt
#print axioms clean_row_possible
#print axioms majority
#print axioms cut_balance
end RailSharp
