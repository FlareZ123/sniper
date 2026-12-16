import Std

/-! Finite disjoint-language occupancy. A factorization is an ordered list of
literal word identifiers (including the singleton marker). The analytic
normalized-core UD lemma supplies injectivity on the finite lists in question.
No bound on occurrences of the candidate is assumed. -/
namespace RepeatedOccupancy26

def UsesBase (base : List Nat) (xs : List Nat) : Prop :=
  ∀ x ∈ xs, x ∈ base

def UsesOne (base : List Nat) (w : Nat) (xs : List Nat) : Prop :=
  w ∈ xs ∧ ∀ x ∈ xs, x ∈ base ∨ x = w

theorem base_one_disjoint {base xs : List Nat} {w : Nat}
    (fresh : w ∉ base) (h0 : UsesBase base xs) (h1 : UsesOne base w xs) : False :=
  fresh (h0 w h1.1)

theorem distinct_one_disjoint {base xs : List Nat} {w v : Nat}
    (fresh : w ∉ base) (different : w ≠ v)
    (hw : UsesOne base w xs) (hv : UsesOne base v xs) : False := by
  rcases hv.2 w hw.1 with h | h
  · exact fresh h
  · exact different h

theorem map_nodup_of_injective {α β : Type} (f : α → β)
    (l : List α) (h : l.Nodup)
    (inj : ∀ x ∈ l, ∀ y ∈ l, f x = f y → x = y) : (l.map f).Nodup := by
  rw [List.Nodup, List.pairwise_map]
  apply List.Pairwise.imp_of_mem _ h
  intro a b ha hb hne heq
  exact hne (inj a ha b hb heq)

theorem flatMap_nodup {α β : Type} (ws : List α) (G : α → List β)
    (hG : ∀ w ∈ ws, (G w).Nodup)
    (hdis : ws.Pairwise (fun w v => ∀ x ∈ G w, ∀ y ∈ G v, x ≠ y)) :
    (ws.flatMap G).Nodup := by
  induction ws with
  | nil => simp
  | cons w tail ih =>
    rw [List.pairwise_cons] at hdis
    simp only [List.flatMap_cons, List.nodup_append]
    refine ⟨hG w (by simp), ih (fun v hv => hG v (by simp [hv])) hdis.2, ?_⟩
    intro x hx y hy
    rcases List.mem_flatMap.mp hy with ⟨v, hv, hy'⟩
    exact hdis.1 v hv x hx y hy'

theorem disjoint_occupancy {α β : Type} (ws : List α) (G : α → List β)
    (base cap : List β)
    (hbase : base.Nodup)
    (hG : ∀ w ∈ ws, (G w).Nodup)
    (hdis : ws.Pairwise (fun w v => ∀ x ∈ G w, ∀ y ∈ G v, x ≠ y))
    (h0 : ∀ x ∈ base, ∀ w ∈ ws, ∀ y ∈ G w, x ≠ y)
    (hb : base ⊆ cap) (hc : ∀ w ∈ ws, G w ⊆ cap) :
    base.length + (ws.map fun w => (G w).length).sum ≤ cap.length := by
  have hn : (base ++ ws.flatMap G).Nodup := by
    rw [List.nodup_append]
    refine ⟨hbase, flatMap_nodup ws G hG hdis, ?_⟩
    intro x hx y hy
    rcases List.mem_flatMap.mp hy with ⟨w, hw, hy'⟩
    exact h0 x hx w hw y hy'
  have hs : base ++ ws.flatMap G ⊆ cap := by
    intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hb hx
    · rcases List.mem_flatMap.mp hx with ⟨w, hw, hx'⟩
      exact hc w hw hx'
  simpa only [List.length_append, List.length_flatMap] using hn.length_le_of_subset hs

/-- The extra candidate can appear any positive number of times. The theorem
only assumes the factorization enumeration and injective encoding, not any
linear approximation to the language. -/
theorem repeated_occupancy {β : Type} (base ws : List Nat)
    (F0 : List (List Nat)) (F : Nat → List (List Nat)) (enc : List Nat → β)
    (cap : List β)
    (hws : ws.Nodup) (fresh : ∀ w ∈ ws, w ∉ base)
    (hF0 : F0.Nodup) (hF : ∀ w ∈ ws, (F w).Nodup)
    (p0 : ∀ s ∈ F0, UsesBase base s)
    (p1 : ∀ w ∈ ws, ∀ s ∈ F w, UsesOne base w s)
    (Valid : List Nat → Prop)
    (v0 : ∀ s ∈ F0, Valid s)
    (v1 : ∀ w ∈ ws, ∀ s ∈ F w, Valid s)
    (inj : ∀ s t : List Nat, Valid s → Valid t → enc s = enc t → s = t)
    (c0 : ∀ s ∈ F0, enc s ∈ cap)
    (c1 : ∀ w ∈ ws, ∀ s ∈ F w, enc s ∈ cap) :
    F0.length + (ws.map fun w => (F w).length).sum ≤ cap.length := by
  have h0 : (F0.map enc).Nodup := map_nodup_of_injective enc F0 hF0 (fun s hs t ht h => inj s t (v0 s hs) (v0 t ht) h)
  have hg : ∀ w ∈ ws, ((F w).map enc).Nodup := fun w hw =>
    map_nodup_of_injective enc (F w) (hF w hw) (fun s hs t ht h => inj s t (v1 w hw s hs) (v1 w hw t ht) h)
  have hdis : ws.Pairwise (fun w v => ∀ x ∈ (F w).map enc, ∀ y ∈ (F v).map enc, x ≠ y) := by
    apply List.Pairwise.imp_of_mem _ hws
    intro w v hw hv hne x hx y hy he
    rcases List.mem_map.mp hx with ⟨s, hs, rfl⟩
    rcases List.mem_map.mp hy with ⟨t, ht, rfl⟩
    have st := inj s t (v1 w hw s hs) (v1 v hv t ht) he
    subst t
    exact distinct_one_disjoint (fresh w hw) hne (p1 w hw s hs) (p1 v hv s ht)
  have hb : ∀ x ∈ F0.map enc, ∀ w ∈ ws, ∀ y ∈ (F w).map enc, x ≠ y := by
    intro x hx w hw y hy he
    rcases List.mem_map.mp hx with ⟨s, hs, rfl⟩
    rcases List.mem_map.mp hy with ⟨t, ht, rfl⟩
    have st := inj s t (v0 s hs) (v1 w hw t ht) he
    subst t
    exact base_one_disjoint (fresh w hw) (p0 s hs) (p1 w hw s ht)
  have hbc : F0.map enc ⊆ cap := by
    intro x hx
    rcases List.mem_map.mp hx with ⟨s, hs, rfl⟩
    exact c0 s hs
  have hgc : ∀ w ∈ ws, (F w).map enc ⊆ cap := by
    intro w hw x hx
    rcases List.mem_map.mp hx with ⟨s, hs, rfl⟩
    exact c1 w hw s hs
  simpa only [List.length_map] using
    disjoint_occupancy ws (fun w => (F w).map enc) (F0.map enc) cap h0 hg hdis hb hbc hgc

#print axioms base_one_disjoint
#print axioms distinct_one_disjoint
#print axioms map_nodup_of_injective
#print axioms flatMap_nodup
#print axioms disjoint_occupancy
#print axioms repeated_occupancy
end RepeatedOccupancy26
