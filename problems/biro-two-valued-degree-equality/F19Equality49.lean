import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace F19Equality49

def mod19 (x : Nat) : Nat := x % 19
abbrev Row := Nat × Nat × Nat × Nat × Nat
-- (mask, first, second, third, fourth power sums)
def extend (i : Nat) (r : Row) : Row :=
  let a := 2^i % 19
  (r.1+2^i, mod19 (r.2.1+a), mod19 (r.2.2.1+a^2),
    mod19 (r.2.2.2.1+a^3), mod19 (r.2.2.2.2+a^4))
def rows (start : Nat) : Nat → List Row
  | 0 => [(0,0,0,0,0)]
  | n+1 => let r := rows start n; r ++ r.map (extend (start+n))
def hit (a b : Row) : Bool :=
  mod19 (a.2.1+b.2.1)==0 && mod19 (a.2.2.1+b.2.2.1)==0 &&
  mod19 (a.2.2.2.1+b.2.2.2.1)==0 && mod19 (a.2.2.2.2+b.2.2.2.2)!=0

def rotate (a i : Nat) : Nat := (a*2^i)%2^18 + a/2^(18-i)
def orbit (a : Nat) : List Nat := (List.range 18).map (rotate a)
def allowedMasks : List Nat := orbit 3477 ++ orbit 39615 ++ orbit 20007 ++ orbit 30267
-- Exact grouped Cartesian product of the two nine-bit subset lists.
-- The first moment selects the opposite residue bucket; covers_pairs
-- proves every qualifying pair is included.
def accepted : List Nat :=
  (List.range 19).flatMap (fun j =>
    let left := (rows 0 9).filter (fun a => mod19 a.2.1 == j)
    let right := (rows 9 9).filter (fun b => mod19 (j+b.2.1)==0)
    left.flatMap (fun a => right.filterMap (fun b => if hit a b then some (a.1+b.1) else none)))

theorem covers_pairs (a b : Row) (ha : a ∈ rows 0 9) (hb : b ∈ rows 9 9)
    (hh : hit a b = true) : a.1+b.1 ∈ accepted := by
  have hm : mod19 (a.2.1+b.2.1)=0 := by
    simp only [hit, Bool.and_eq_true, beq_iff_eq, bne_iff_ne] at hh
    exact hh.1.1.1
  have hr : mod19 (mod19 a.2.1 + b.2.1)=0 := by
    unfold mod19 at *
    rw [Nat.mod_add_mod]
    exact hm
  unfold accepted
  apply List.mem_flatMap.mpr
  refine ⟨mod19 a.2.1, List.mem_range.mpr (Nat.mod_lt _ (by decide)), ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨a, List.mem_filter.mpr ⟨ha, by simp⟩, ?_⟩
  apply List.mem_filterMap.mpr
  refine ⟨b, List.mem_filter.mpr ⟨hb, by simpa using hr⟩, ?_⟩
  simp [hh]

theorem group_order : (List.range 18).all (fun i => (i==0 || 2^i%19 != 1)) = true ∧ 2^18%19=1 := by decide

theorem halves : (rows 0 9).length=512 ∧ (rows 9 9).length=512 := by decide

theorem census : accepted.length=54 := by decide

theorem exactly_orbits : accepted.all (fun m => allowedMasks.contains m) = true ∧ allowedMasks.all (fun m => accepted.contains m) = true := by decide

-- The masks of both lists are the complete respective nine-bit ranges.
theorem left_masks : (rows 0 9).map Prod.fst = List.range 512 := by decide
theorem right_masks : (rows 9 9).map Prod.fst = (List.range 512).map (fun m => 512*m) := by decide

theorem split_mask (m : Nat) (hm : m < 262144) :
    ∃ a ∈ rows 0 9, ∃ b ∈ rows 9 9, m = a.1+b.1 := by
  have hl : m%512 ∈ (rows 0 9).map Prod.fst := by
    rw [left_masks]
    exact List.mem_range.mpr (by omega)
  have hr : 512*(m/512) ∈ (rows 9 9).map Prod.fst := by
    rw [right_masks]
    exact List.mem_map.mpr ⟨m/512, List.mem_range.mpr (by omega), rfl⟩
  obtain ⟨a,ha,ha'⟩ := List.mem_map.mp hl
  obtain ⟨b,hb,hb'⟩ := List.mem_map.mp hr
  exact ⟨a,ha,b,hb,by omega⟩

end F19Equality49
#print axioms F19Equality49.group_order
#print axioms F19Equality49.halves
#print axioms F19Equality49.census
#print axioms F19Equality49.exactly_orbits

#print axioms F19Equality49.covers_pairs

#print axioms F19Equality49.left_masks
#print axioms F19Equality49.right_masks
#print axioms F19Equality49.split_mask
