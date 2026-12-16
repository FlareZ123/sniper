import Std

abbrev V := Nat × Nat × Nat × Nat × Nat

def allVectors : List V :=
  (List.range 5).flatMap fun a =>
  (List.range 2).flatMap fun b =>
  (List.range 2).flatMap fun c =>
  (List.range 2).flatMap fun d =>
  (List.range 2).filterMap fun e =>
    let x : V := (a,b,c,d,e)
    if x = (0,0,0,0,0) || x = (4,1,1,1,1) ||
       x = (2,1,1,1,1) || x = (3,1,1,1,1) then none else some x

def conflict (x y : V) : Bool :=
  decide (x.1 + y.1 ≥ 4) &&
  decide (x.2.1 + y.2.1 ≥ 1) &&
  decide (x.2.2.1 + y.2.2.1 ≥ 1) &&
  decide (x.2.2.2.1 + y.2.2.2.1 ≥ 1) &&
  decide (x.2.2.2.2 + y.2.2.2.2 ≥ 1)

def colors : List (List V) := [
  [(1,0,0,0,0)],
  [(2,0,0,0,0)],
  [(0,1,0,0,0),(4,0,1,1,1)],
  [(0,0,1,0,0),(4,1,0,1,1)],
  [(0,0,0,1,0),(4,1,1,0,1)],
  [(0,0,0,0,1),(4,1,1,1,0)],
  [(3,0,0,0,0),(1,1,1,1,1)],
  [(1,1,0,0,0),(3,0,1,1,1)],
  [(1,0,1,0,0),(3,1,0,1,1)],
  [(1,0,0,1,0),(3,1,1,0,1)],
  [(1,0,0,0,1),(3,1,1,1,0)],
  [(4,0,0,0,0),(0,1,1,1,1)],
  [(0,1,1,0,0),(4,0,0,1,1)],
  [(0,1,0,1,0),(4,0,1,0,1)],
  [(0,0,1,1,0),(4,1,0,0,1)],
  [(0,1,0,0,1),(4,0,1,1,0)],
  [(0,0,1,0,1),(4,1,0,1,0)],
  [(0,0,0,1,1),(4,1,1,0,0)],
  [(2,1,0,0,0),(2,0,1,1,1)],
  [(2,0,1,0,0),(2,1,0,1,1)],
  [(2,0,0,1,0),(2,1,1,0,1)],
  [(2,0,0,0,1),(2,1,1,1,0)],
  [(3,1,0,0,0),(1,0,1,1,1)],
  [(3,0,1,0,0),(1,1,0,1,1)],
  [(3,0,0,1,0),(1,1,1,0,1)],
  [(3,0,0,0,1),(1,1,1,1,0)],
  [(1,1,1,0,0),(3,0,0,1,1)],
  [(1,1,0,1,0),(3,0,1,0,1)],
  [(1,0,1,1,0),(3,1,0,0,1)],
  [(1,1,0,0,1),(3,0,1,1,0)],
  [(1,0,1,0,1),(3,1,0,1,0)],
  [(1,0,0,1,1),(3,1,1,0,0)],
  [(0,1,1,1,0),(4,0,0,0,1)],
  [(0,1,1,0,1),(4,0,0,1,0)],
  [(0,1,0,1,1),(4,0,1,0,0)],
  [(0,0,1,1,1),(4,1,0,0,0)],
  [(2,1,1,0,0),(2,0,0,1,1)],
  [(2,1,0,1,0),(2,0,1,0,1)],
  [(2,0,1,1,0),(2,1,0,0,1)]
]

def colorOf (x : V) : Fin 39 :=
  Fin.ofNat 39 (colors.findIdx (fun g => g.contains x))

theorem coloring_partition : colors.flatten.Perm allVectors := by
  classical
  decide

def pairCheck (x y : V) : Bool :=
  if decide (colorOf x = colorOf y ∧ x ≠ y) then decide (conflict x y) else true

def colorCheck : Bool :=
  allVectors.all fun x => allVectors.all fun y => pairCheck x y

theorem colorCheck_ok : colorCheck = true := by decide

theorem same_color_conflict (x : V) (hx : x ∈ allVectors)
    (y : V) (hy : y ∈ allVectors) (hcol : colorOf x = colorOf y)
    (hne : x ≠ y) : conflict x y = true := by
  have houter := (List.all_eq_true.mp colorCheck_ok) x hx
  have hinner := (List.all_eq_true.mp houter) y hy
  unfold pairCheck at hinner
  simp [hcol, hne] at hinner
  exact of_decide_eq_true hinner

theorem independent_card_le_39 (s : List V)
    (hnodup : s.Nodup)
    (hsub : ∀ x ∈ s, x ∈ allVectors)
    (hind : ∀ x ∈ s, ∀ y ∈ s, x ≠ y → conflict x y = false) :
    s.length ≤ 39 := by
  have hmap : (s.map (fun x => (colorOf x).val)).Nodup := by
    induction s with
    | nil => simp
    | cons a t ih =>
      rw [List.nodup_cons] at hnodup
      apply List.nodup_cons.mpr
      constructor
      · intro hm
        rcases List.mem_map.mp hm with ⟨b, hb, hab⟩
        have hba : a = b := by
          by_cases hEq : a = b
          · exact hEq
          · have ha : a ∈ allVectors := hsub a (by simp)
            have hbv : b ∈ allVectors := hsub b (by simp [hb])
            have hc := same_color_conflict a ha b hbv (Fin.ext hab.symm) hEq
            simp [hind a (by simp) b (by simp [hb]) hEq] at hc
        exact hnodup.1 (hba ▸ hb)
      · exact ih hnodup.2
          (by intro x hx; exact hsub x (by simp [hx]))
          (by intro x hx y hy hne; exact hind x (by simp [hx]) y (by simp [hy]) hne)
  have hsubset : s.map (fun x => (colorOf x).val) ⊆ List.range 39 := by
    intro n hn
    rcases List.mem_map.mp hn with ⟨x, hx, rfl⟩
    exact List.mem_range.mpr (colorOf x).isLt
  have hlen := List.Nodup.length_le_of_subset hmap hsubset
  simpa [List.length_range] using hlen

theorem ordinary_class_count : allVectors.length = 76 := by decide

theorem color_class_count : colors.length = 39 := by decide

theorem color_classes_have_size_one_or_two :
    ∀ g ∈ colors, g.length = 1 ∨ g.length = 2 := by decide

#print axioms coloring_partition
#print axioms colorCheck_ok
#print axioms independent_card_le_39

def compatibleWitness : List V := [
  (1,0,0,0,0), (2,0,0,0,0), (0,1,0,0,0), (0,0,1,0,0),
  (4,0,0,1,1), (0,0,0,1,0), (0,0,0,0,1), (0,0,0,1,1),
  (1,0,0,1,0), (1,0,0,0,1), (1,0,0,1,1), (2,0,0,1,0),
  (2,0,0,0,1), (2,0,0,1,1), (3,0,0,0,0), (3,0,0,1,0),
  (3,0,0,0,1), (3,0,0,1,1), (4,0,0,0,0), (4,0,0,1,0),
  (4,0,0,0,1), (0,1,0,1,0), (0,0,1,1,0), (0,1,0,0,1),
  (0,0,1,0,1), (0,1,0,1,1), (0,0,1,1,1), (1,1,0,0,0),
  (1,0,1,0,0), (3,0,1,0,1), (2,0,1,0,0), (2,0,1,0,1),
  (3,0,1,0,0), (1,0,1,0,1), (2,1,0,0,0), (1,0,1,1,1),
  (1,0,1,1,0), (1,1,0,0,1), (2,1,0,0,1)
]

theorem compatible_witness_nodup : compatibleWitness.Nodup := by decide

theorem compatible_witness_subset :
    ∀ x ∈ compatibleWitness, x ∈ allVectors := by decide

theorem compatible_witness_pairwise :
    ∀ x ∈ compatibleWitness, ∀ y ∈ compatibleWitness,
      x ≠ y → conflict x y = false := by decide

theorem compatible_witness_count : compatibleWitness.length = 39 := by decide
