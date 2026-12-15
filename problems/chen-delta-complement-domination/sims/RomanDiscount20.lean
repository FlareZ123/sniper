import Std
set_option linter.unusedSectionVars false

namespace RomanDiscount20
variable {V : Type} [DecidableEq V]

abbrev Adj (V : Type) := V → V → Bool

def RDF (xs : List V) (A : Adj V) (f : V → Nat) : Prop :=
  ∀ v ∈ xs, f v ≤ 2 ∧ (f v = 0 → ∃ w ∈ xs, A v w = true ∧ f w = 2)

def wt (xs : List V) (f : V → Nat) : Nat := (xs.map f).sum

def discount (ts : List V) (f : V → Nat) : V → Nat :=
  fun v => if v ∈ ts then 0 else f v

def counted (xs ts : List V) : Nat :=
  (xs.filter fun v => decide (v ∈ ts)).length

theorem discount_keeps_twos {ts : List V} {f : V → Nat}
    (h1 : ∀ v ∈ ts, f v = 1) {u : V} (hu : f u = 2) :
    discount ts f u = 2 := by
  have hn : u ∉ ts := fun h => by have he := h1 u h; omega
  simp [discount, hn, hu]

theorem discount_rdf {xs ts : List V} {A : Adj V} {f : V → Nat}
    (hf : RDF xs A f) (h1 : ∀ v ∈ ts, f v = 1)
    (hd : ∀ v ∈ ts, ∃ u ∈ xs, A v u = true ∧ f u = 2) :
    RDF xs A (discount ts f) := by
  intro v hv
  constructor
  · by_cases ht : v ∈ ts
    · simp [discount, ht]
    · simpa [discount, ht] using (hf v hv).1
  · intro hz
    by_cases ht : v ∈ ts
    · obtain ⟨u, hu, ha, h2⟩ := hd v ht
      exact ⟨u, hu, ha, discount_keeps_twos h1 h2⟩
    · have hzero : f v = 0 := by simpa [discount, ht] using hz
      obtain ⟨u, hu, ha, h2⟩ := (hf v hv).2 hzero
      exact ⟨u, hu, ha, discount_keeps_twos h1 h2⟩

theorem discount_wt {xs ts : List V} {f : V → Nat}
    (h1 : ∀ v ∈ ts, f v = 1) :
    wt xs (discount ts f) + counted xs ts = wt xs f := by
  induction xs with
  | nil => simp [wt, counted]
  | cons v xs ih =>
    by_cases hv : v ∈ ts
    · have h := h1 v hv
      simp [wt, counted, discount, hv, h] at ih ⊢
      omega
    · simp [wt, counted, discount, hv] at ih ⊢
      omega

theorem rdf_ones (xs : List V) (A : Adj V) : RDF xs A (fun _ => 1) := by
  intro v hv
  simp

theorem rdf_exists_min (xs : List V) (A : Adj V) :
    ∃ f, RDF xs A f ∧ ∀ g, RDF xs A g → wt xs f ≤ wt xs g := by
  let P := fun k : Nat => ∃ f, RDF xs A f ∧ wt xs f = k
  have hleast : ∀ k, P k → ∃ j, P j ∧ ∀ l, P l → j ≤ l := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro hk
      by_cases h : ∃ l, l < k ∧ P l
      · obtain ⟨l, hl, hp⟩ := h
        exact ih l hl hp
      · exact ⟨k, hk, fun l hl => by
          by_cases hkl : k ≤ l
          · exact hkl
          · exact False.elim (h ⟨l, by omega, hl⟩)⟩
  obtain ⟨j, ⟨f, hf, he⟩, hj⟩ := hleast (wt xs (fun _ => 1)) ⟨_, rdf_ones xs A, rfl⟩
  refine ⟨f, hf, fun g hg => ?_⟩
  rw [he]
  exact hj (wt xs g) ⟨g, hg, rfl⟩

noncomputable def opt (xs : List V) (A : Adj V) : V → Nat :=
  Classical.choose (rdf_exists_min xs A)

noncomputable def gamma (xs : List V) (A : Adj V) : Nat := wt xs (opt xs A)

theorem gamma_le {xs : List V} {A : Adj V} {f : V → Nat} (h : RDF xs A f) :
    gamma xs A ≤ wt xs f := (Classical.choose_spec (rdf_exists_min xs A)).2 f h

theorem gamma_le_discount {xs ts : List V} {A : Adj V} {f : V → Nat}
    (hf : RDF xs A f) (h1 : ∀ v ∈ ts, f v = 1)
    (hd : ∀ v ∈ ts, ∃ u ∈ xs, A v u = true ∧ f u = 2) :
    gamma xs A + counted xs ts ≤ wt xs f := by
  have h := gamma_le (discount_rdf hf h1 hd)
  have hw := discount_wt (xs := xs) h1
  omega

-- The two orientations choose independent feasible labelings and target lists.
-- B is a pre-discount weight budget (e.g. the sum of local minima), sigma its
-- integral slack relative to the original bound. No relation between target
-- lists or centers across colors is required.
theorem two_color_discount {xs ts us : List V} {A B : Adj V}
    {f g : V → Nat} {budget sigma : Nat}
    (hf : RDF xs A f) (hg : RDF xs B g)
    (hf1 : ∀ v ∈ ts, f v = 1) (hg1 : ∀ v ∈ us, g v = 1)
    (hfd : ∀ v ∈ ts, ∃ u ∈ xs, A v u = true ∧ f u = 2)
    (hgd : ∀ v ∈ us, ∃ u ∈ xs, B v u = true ∧ g u = 2)
    (hbudget : wt xs f + wt xs g + sigma ≤ budget) :
    gamma xs A + gamma xs B + counted xs ts + counted xs us + sigma ≤ budget := by
  have h := gamma_le_discount hf hf1 hfd
  have h' := gamma_le_discount hg hg1 hgd
  omega

-- Arithmetic conclusion of the independent two-center regularity argument.
theorem smaller_degree_eq_two {d m : Nat} (hd : 2 ≤ d) (hm : 2*d+1 ≤ m)
    (hc : (d-1)*(m-d-1) ≤ d) : d = 2 ∧ m = 5 := by
  have hs : d ≤ m-d-1 := by omega
  have hdd : (d-1)*d ≤ d := Nat.le_trans (Nat.mul_le_mul_left (d-1) hs) hc
  have hd2 : d = 2 := by
    by_cases h : d = 2
    · exact h
    · have h3 : 2 ≤ d-1 := by omega
      have hh := Nat.mul_le_mul_right d h3
      omega
  subst d
  simp at hc
  omega

#print axioms discount_rdf
#print axioms discount_wt
#print axioms gamma_le_discount
#print axioms two_color_discount
#print axioms smaller_degree_eq_two
end RomanDiscount20
