import Std
namespace StarNine9

abbrev C := Fin 9
abbrev D := Fin 3

def x (c : C) : D := ⟨c.val % 3, Nat.mod_lt _ (by decide)⟩
def y (c : C) : D := ⟨c.val / 3, by omega⟩
def part0 (c : C) : D := x c
def part1 (c : C) : D := y c
def part2 (c : C) : D := y c - x c
def part3 (c : C) : D := y c + x c

def distinct (a b c : D) : Prop := a ≠ b ∧ a ≠ c ∧ b ≠ c
instance (a b c : D) : Decidable (distinct a b c) := by unfold distinct; infer_instance

theorem transversal : ∀ a b c : C, a ≠ b → a ≠ c → b ≠ c →
  distinct (part0 a) (part0 b) (part0 c) ∨
  distinct (part1 a) (part1 b) (part1 c) ∨
  distinct (part2 a) (part2 b) (part2 c) ∨
  distinct (part3 a) (part3 b) (part3 c) := by decide

theorem exhaust3 : ∀ a b c d : D, distinct a b c → d = a ∨ d = b ∨ d = c := by decide

def leaf (p : C → D) (hub : C) : List C :=
  (List.finRange 9).filter (fun c => decide (c ≠ hub ∧ p c = p hub))

theorem leaf_caps : ∀ h : C, (leaf part0 h).length = 2 ∧
  (leaf part1 h).length = 2 ∧ (leaf part2 h).length = 2 ∧ (leaf part3 h).length = 2 := by decide

def Bad (a b c d h : C) : Prop :=
  h ≠ a ∧ h ≠ b ∧ h ≠ c ∧ h ≠ d ∧
  a ∉ leaf part0 h ∧ b ∉ leaf part1 h ∧ c ∉ leaf part2 h ∧ d ∉ leaf part3 h
instance (a b c d h : C) : Decidable (Bad a b c d h) := by unfold Bad; infer_instance

def hub (a b c d : C) : List C := (List.finRange 9).filter (fun h => decide (Bad a b c d h))

theorem hub_mem (a b c d h : C) : h ∈ hub a b c d ↔ Bad a b c d h := by
  simp [hub,List.mem_finRange]

theorem missed_label (p : C → D) (a h : C) (hne : h ≠ a) (hm : a ∉ leaf p h) : p a ≠ p h := by
  intro he
  exact hm (by simp [leaf,Ne.symm hne,he,List.mem_finRange])

theorem no_three_bad (a b c d h i j : C) (hi : h ≠ i) (hj : h ≠ j) (ij : i ≠ j)
    (H : Bad a b c d h) (I : Bad a b c d i) (J : Bad a b c d j) : False := by
  rcases H with ⟨h0,h1,h2,h3,H0,H1,H2,H3⟩
  rcases I with ⟨i0,i1,i2,i3,I0,I1,I2,I3⟩
  rcases J with ⟨j0,j1,j2,j3,J0,J1,J2,J3⟩
  rcases transversal h i j hi hj ij with e|e|e|e
  · rcases exhaust3 _ _ _ (part0 a) e with eq|eq|eq
    · exact missed_label part0 a h h0 H0 eq
    · exact missed_label part0 a i i0 I0 eq
    · exact missed_label part0 a j j0 J0 eq
  · rcases exhaust3 _ _ _ (part1 b) e with eq|eq|eq
    · exact missed_label part1 b h h1 H1 eq
    · exact missed_label part1 b i i1 I1 eq
    · exact missed_label part1 b j j1 J1 eq
  · rcases exhaust3 _ _ _ (part2 c) e with eq|eq|eq
    · exact missed_label part2 c h h2 H2 eq
    · exact missed_label part2 c i i2 I2 eq
    · exact missed_label part2 c j j2 J2 eq
  · rcases exhaust3 _ _ _ (part3 d) e with eq|eq|eq
    · exact missed_label part3 d h h3 H3 eq
    · exact missed_label part3 d i i3 I3 eq
    · exact missed_label part3 d j j3 J3 eq

theorem hub_cap (a b c d : C) : (hub a b c d).length ≤ 2 := by
  have hn : (hub a b c d).Nodup := List.filter_sublist.nodup (List.nodup_finRange _)
  cases e : hub a b c d with
  | nil => simp
  | cons h hs =>
    cases hs with
    | nil => simp
    | cons i is =>
      cases is with
      | nil => simp
      | cons j js =>
        have nh : (h::i::j::js).Nodup := by simpa [e] using hn
        have hh : h ∈ hub a b c d := by rw [e]; simp
        have ii : i ∈ hub a b c d := by rw [e]; simp
        have jj : j ∈ hub a b c d := by rw [e]; simp
        have hi : h ≠ i := fun eq => (List.nodup_cons.mp nh).1 (by simp [eq])
        have hj : h ≠ j := fun eq => (List.nodup_cons.mp nh).1 (by simp [eq])
        have ij : i ≠ j := fun eq => (List.nodup_cons.mp (List.nodup_cons.mp nh).2).1 (by simp [eq])
        exact False.elim (no_three_bad a b c d h i j hi hj ij ((hub_mem a b c d h).mp hh) ((hub_mem a b c d i).mp ii) ((hub_mem a b c d j).mp jj))

theorem star_winning (a b c d h : C) (p : h ≠ a ∧ h ≠ b ∧ h ≠ c ∧ h ≠ d) :
  h ∈ hub a b c d ∨ a ∈ leaf part0 h ∨ b ∈ leaf part1 h ∨ c ∈ leaf part2 h ∨ d ∈ leaf part3 h := by
  by_cases H0 : a ∈ leaf part0 h
  · exact Or.inr (Or.inl H0)
  by_cases H1 : b ∈ leaf part1 h
  · exact Or.inr (Or.inr (Or.inl H1))
  by_cases H2 : c ∈ leaf part2 h
  · exact Or.inr (Or.inr (Or.inr (Or.inl H2)))
  by_cases H3 : d ∈ leaf part3 h
  · exact Or.inr (Or.inr (Or.inr (Or.inr H3)))
  exact Or.inl ((hub_mem a b c d h).mpr ⟨p.1,p.2.1,p.2.2.1,p.2.2.2,H0,H1,H2,H3⟩)

#print axioms transversal
#print axioms leaf_caps
#print axioms no_three_bad
#print axioms hub_cap
#print axioms star_winning
end StarNine9
