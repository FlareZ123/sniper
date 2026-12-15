import Std

namespace BoundaryFour

-- Six exact pair masses, scaled to natural counts. Each of four ports
-- has the same marginal H.  This is the finite algebra, not Edmonds.
theorem pair_complements (x12 x13 x14 x23 x24 x34 H : Nat)
    (h1 : x12+x13+x14 = H) (h2 : x12+x23+x24 = H)
    (h3 : x13+x23+x34 = H) (h4 : x14+x24+x34 = H) :
    x12=x34 ∧ x13=x24 ∧ x14=x23 := by omega

theorem bad_mass_at_most_half (x12 x13 x14 x23 x24 x34 H : Nat)
    (h1 : x12+x13+x14 = H) (h2 : x12+x23+x24 = H)
    (h3 : x13+x23+x34 = H) (h4 : x14+x24+x34 = H) :
    2*x14 ≤ x12+x13+x14+x23+x24+x34 := by omega

theorem remaining_pair_support (x12 x13 x14 x23 x24 x34 H : Nat)
    (h1 : x12+x13+x14 = H) (h2 : x12+x23+x24 = H)
    (h3 : x13+x23+x34 = H) (h4 : x14+x24+x34 = H)
    (_hH : H > 0) (h13 : x13=0) (_h24 : x24=0) (h14 : x14=0) :
    x23=0 ∧ x12=H ∧ x34=H := by omega

-- G and B are the total good/bad mass; M is the maximum optional-active
-- count among good states, T=t2+t3. W is the weighted sum of optional-
-- active counts. The proof checks the exact averaging inequality.
theorem good_optional_max (G B M t2 t3 W : Nat)
    (hGB : B ≤ G) (hpos : 0 < G+B)
    (hM : M ≤ t2+t3)
    (hW : W ≤ G*M+B*(t2+t3))
    (hMean : 4*W = (G+B)*(2*t2+3*t3)) :
    t3 ≤ 2*M := by
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hM
  have hB : 2*B ≤ G+B := by omega
  have hmul := Nat.mul_le_mul_right d hB
  have hW2 := Nat.mul_le_mul_left 2 hW
  have hWbound : 2*W ≤ (G+B)*(M+(t2+t3)) := by
    rw [hd] at hW2 ⊢
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc] at hW2 hmul ⊢
    omega
  have hW4 := Nat.mul_le_mul_left 2 hWbound
  rw [← Nat.mul_assoc, hMean] at hW4
  have hcancel : (G+B)*(2*t2+3*t3) ≤ (G+B)*(2*(M+(t2+t3))) := by
    calc
      _ ≤ 2*((G+B)*(M+(t2+t3))) := hW4
      _ = _ := by ac_rfl
  have h := Nat.le_of_mul_le_mul_left hcancel hpos
  omega

-- Main weighted forest repair: z_i are deleted inactive tiles; w is the
-- weight of the larger bipartition class of the remaining forest.
theorem weighted_forest_repair (t4 a2 b2 a3 b3 c z2 z3 w : Nat)
    (hActive : b3 ≤ 2*a2+a3)
    (hRemoved : z2+z3 ≤ c) (h2 : z2 ≤ b2) (h3 : z3 ≤ b3)
    (hWeight : 2*w ≥ 2*(b2-z2)+3*(b3-z3)) :
    2*(2*t4+2*a2+2*a3+c+w) ≥ 4*t4+2*(a2+b2)+3*(a3+b3) := by omega

theorem heavier_bipartition (a b : Nat) : 2*max a b ≥ a+b := by omega

-- A path of n crossing tiles has n+1 resources in order. All rows
-- choose left, or all choose right. Either orientation is injective,
-- avoids the terminal at the opposite end, and can meet one forced row.
def pathChoice (n : Nat) (right : Bool) (i : Fin n) : Fin (n+1) :=
  ⟨i.val + (if right then 1 else 0), by cases right <;> simp <;> omega⟩

theorem path_injective (n : Nat) (right : Bool) (i j : Fin n)
    (h : pathChoice n right i = pathChoice n right j) : i=j := by
  apply Fin.ext
  have h' := congrArg Fin.val h
  cases right <;> simp [pathChoice] at h' <;> omega

theorem path_left_avoids_right (n : Nat) (i : Fin n) :
    (pathChoice n false i).val < n := by simp [pathChoice]

theorem path_right_avoids_left (n : Nat) (i : Fin n) :
    0 < (pathChoice n true i).val := by simp [pathChoice]

-- A cyclic component, including a one-row loop, has one resource per row.
def cycleChoice (n : Nat) (right : Bool) (i : Fin n) : Fin n :=
  if right then
    ⟨if i.val+1<n then i.val+1 else 0, by split <;> omega⟩
  else i

theorem cycle_injective (n : Nat) (right : Bool) (i j : Fin n)
    (h : cycleChoice n right i = cycleChoice n right j) : i=j := by
  apply Fin.ext
  have h' := congrArg Fin.val h
  cases right
  · simpa [cycleChoice] using h'
  · simp [cycleChoice] at h'
    split at h' <;> split at h' <;> omega

-- For four selected matching endpoints in cyclic order, the four gaps
-- are represented by whether they contain boundary vertices. Each kept
-- gap means its entire interior is selected. Endpoint cycle degree is
-- one exactly when precisely one of the two neighboring gaps connects.
def bval (b : Bool) : Nat := if b then 1 else 0

def connection (gap kept : Bool) : Nat := bval (!gap || kept)

def fourDegreeOne (g12 g23 g34 g41 k12 k23 k34 k41 : Bool) : Prop :=
  connection g41 k41 + connection g12 k12 = 1 ∧
  connection g12 k12 + connection g23 k23 = 1 ∧
  connection g23 k23 + connection g34 k34 = 1 ∧
  connection g34 k34 + connection g41 k41 = 1

-- If the gaps 23 and 41 can be omitted, keep 12 and 34 (avoid p in 41).
theorem four_ports_exclusion (g12 g34 : Bool) :
    fourDegreeOne g12 true g34 true true false true false := by
  cases g12 <;> cases g34 <;> simp [fourDegreeOne, connection, bval]

-- If the two matching chords are 12 and 34, both gaps 12 and 34 are
-- nonempty. Keep 23 and 41; in particular this includes p in gap 41.
theorem four_ports_two_loops (g23 g41 : Bool) :
    fourDegreeOne true g23 true g41 false true false true := by
  cases g23 <;> cases g41 <;> simp [fourDegreeOne, connection, bval]

-- All-r4 tight block: replace two active endpoints at one tile by the
-- whole induced four-port tile, retaining two at every other tile.
theorem replace_whole_tile (t : Nat) (ht : t>0) :
    2*(t-1)+4 = 2*t+2 := by omega

#print axioms pair_complements
#print axioms bad_mass_at_most_half
#print axioms remaining_pair_support
#print axioms good_optional_max
#print axioms weighted_forest_repair
#print axioms heavier_bipartition
#print axioms path_injective
#print axioms path_left_avoids_right
#print axioms path_right_avoids_left
#print axioms cycle_injective
#print axioms four_ports_exclusion
#print axioms four_ports_two_loops
#print axioms replace_whole_tile

end BoundaryFour
