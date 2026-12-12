import Std

namespace CoveredGap26

abbrev Gap (A T : Type) := T × List A

def Covered {A T : Type} (M : T → List A → Prop) (g : Gap A T) : Prop :=
  ∃ m x, M g.1 m ∧ g.2 = m ++ x

def extend {A T : Type} (g : Gap A T) (x : List A) : Gap A T := (g.1, g.2 ++ x)

def Incomparable {A : Type} (r m : List A) : Prop := ¬ (r <+: m) ∧ ¬ (m <+: r)

theorem covered_extension {A T : Type} {M : T → List A → Prop}
    {g : Gap A T} (h : Covered M g) (x : List A) : Covered M (extend g x) := by
  obtain ⟨m,y,hm,hy⟩ := h
  exact ⟨m,y++x,hm,by simp [extend,hy,List.append_assoc]⟩

theorem incomparable_all_extensions {A T : Type} {M : T → List A → Prop}
    {g : Gap A T} (h : ∀ m, M g.1 m → Incomparable g.2 m) (x : List A) :
    ¬ Covered M (extend g x) := by
  rintro ⟨m,y,hm,he⟩
  have he' : g.2 ++ x = m ++ y := he
  have p : g.2 <+: g.2 ++ x := ⟨x,rfl⟩
  have q : m <+: g.2 ++ x := ⟨y,he'.symm⟩
  rcases List.prefix_or_prefix_of_prefix p q with h'|h'
  · exact (h m hm).1 h'
  · exact (h m hm).2 h'

noncomputable def uncovered {A T : Type} (M : T → List A → Prop) (g : Gap A T) : Nat := by
  classical
  exact if Covered M g then 0 else 1

noncomputable def degree {A T : Type} (M : T → List A → Prop) (gs : List (Gap A T)) : Nat :=
  (gs.map (uncovered M)).sum

theorem uncovered_extension_le {A T : Type} (M : T → List A → Prop)
    (g : Gap A T) (x : List A) : uncovered M (extend g x) ≤ uncovered M g := by
  classical
  by_cases h : Covered M g
  · simp [uncovered,h,covered_extension h x]
  · by_cases h' : Covered M (extend g x) <;> simp [uncovered,h,h']

theorem degree_extension_le {A T : Type} (M : T → List A → Prop)
    (gs : List (Gap A T)) (g : Gap A T) (x : List A) :
    degree M (gs ++ [extend g x]) ≤ degree M (gs ++ [g]) := by
  simpa [degree] using Nat.add_le_add_left (uncovered_extension_le M g x) (degree M gs)

theorem degree_extension_eq {A T : Type} (M : T → List A → Prop)
    (gs : List (Gap A T)) (g : Gap A T) (x : List A)
    (h : Covered M g ∨ (∀ m, M g.1 m → Incomparable g.2 m)) :
    degree M (gs ++ [extend g x]) = degree M (gs ++ [g]) := by
  classical
  rcases h with h|h
  · simp [degree,uncovered,covered_extension h x,h]
  · have h' : ¬ Covered M g := by
      rintro ⟨m,y,hm,he⟩
      exact (h m hm).2 ⟨y,he.symm⟩
    simp [degree,uncovered,h',incomparable_all_extensions h x]

theorem rare_end_prefix_eq {A : Type} (rare : A → Bool) (x y : List A)
    (hy : ∃ t c, y = t ++ [c] ∧ rare c = true)
    (hdeg : (x.filter rare).length = (y.filter rare).length)
    (hp : x <+: y) : x = y := by
  obtain ⟨z,hz⟩ := hp
  cases z with
  | nil => simpa using hz
  | cons a z =>
    obtain ⟨t,c,ht,hc⟩ := hy
    have hl : (List.filter rare (a::z)).length = 0 := by
      rw [←hz,List.filter_append,List.length_append] at hdeg
      omega
    have hlast : (a::z).getLast (by simp) = c := by
      have he := congrArg (fun l : List A => l.getLast?) (hz.trans ht)
      simpa [List.getLast?_append,List.getLast?_eq_some_getLast] using he
    have hm : c ∈ a::z := hlast ▸ List.getLast_mem _
    have hf : c ∈ (a::z).filter rare := List.mem_filter.mpr ⟨hm,hc⟩
    have he : (a::z).filter rare = [] := List.length_eq_zero_iff.mp hl
    simp [he] at hf

#print axioms covered_extension
#print axioms incomparable_all_extensions
#print axioms degree_extension_le
#print axioms degree_extension_eq
#print axioms rare_end_prefix_eq

end CoveredGap26
