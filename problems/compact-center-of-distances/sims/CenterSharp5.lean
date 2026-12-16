import Std

namespace CenterSharp5

/-- Literal two-hole missing-distance predicate. -/
def witness (K : Rat → Prop) (a b c d t : Rat) : Prop :=
  ∃ x, K x ∧ a < x-t ∧ x-t < b ∧ c < x+t ∧ x+t < d

def leftAccum (P : Rat → Prop) (g : Rat) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ t, g-ε < t ∧ t < g ∧ P t

/-- A nonterminal right endpoint must be strictly inside the translation phase. -/
theorem translation_phase (K : Rat → Prop) (a b c d g : Rat)
    (hab : a < b) (hbc : b ≤ c) (hcd : c < d)
    (hw : b-a ≤ d-c)
    (hl : leftAccum (witness K a b c d) g)
    (hm : ¬ witness K a b c d g)
    (hr : ∃ t, g < t ∧ witness K a b c d t) :
    (c-a)/2 < g ∧ g < (d-b)/2 := by
  constructor
  · apply Classical.byContradiction
    intro hn
    obtain ⟨t, ht1, ht2, x, hx, h1, h2, h3, h4⟩ := hl 1 (by decide)
    apply hm
    exact ⟨x, hx, by grind⟩
  · apply Classical.byContradiction
    intro hn
    obtain ⟨t, ht, x, hx, h1, h2, h3, h4⟩ := hr
    apply hm
    exact ⟨x, hx, by grind⟩

/-- Open containment implies weak endpoint bounds, including equality. -/
theorem open_containment (l r u v : Rat) (hlr : l < r)
    (h : ∀ x, l < x → x < r → u < x ∧ x < v) : u ≤ l ∧ r ≤ v := by
  constructor
  · apply Classical.byContradiction
    intro hn
    let x := (l + min r u)/2
    have hx : l < x ∧ x < r ∧ x < u := by
      simp only [x, Rat.min_def]
      split <;> grind
    have h' := h x hx.1 hx.2.1
    grind
  · apply Classical.byContradiction
    intro hn
    let x := (max l v + r)/2
    have hx : l < x ∧ x < r ∧ v < x := by
      simp only [x, Rat.max_def]
      split <;> grind
    have h' := h x hx.1 hx.2.1
    grind

/-- Nonterminal endpoint charge conditional on the containing open hole. -/
theorem right_charge (K : Rat → Prop) (a b c d g u v : Rat)
    (hab : a < b) (hbc : b ≤ c) (hcd : c < d)
    (hw : b-a ≤ d-c) (hg : 0 < g)
    (hl : leftAccum (witness K a b c d) g)
    (hm : ¬ witness K a b c d g)
    (hr : ∃ t, g < t ∧ witness K a b c d t)
    (hwindow : ∀ x, a+g < x → x < b+g → u < x ∧ x < v)
    (hhole : ∀ x, u < x → x < v → ¬ K x)
    (hsecond : ∀ x, c < x → x < d → ¬ K x) :
    g = u-a ∧ b-a ≤ v-u ∧ v > b ∧ u < c := by
  obtain ⟨hα,hβ⟩ := translation_phase K a b c d g hab hbc hcd hw hl hm hr
  obtain ⟨hu,hv⟩ := open_containment (a+g) (b+g) u v (by grind) hwindow
  have heq : u = a+g := by
    apply Classical.byContradiction
    intro hn
    have hh : u < a+g := by grind
    obtain ⟨t, ht1, ht2, x, hx, h1, h2, h3, h4⟩ := hl (a+g-u) (by grind)
    exact hhole x (by grind) (by grind) hx
  have huc : u < c := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨t, ht, x, hx, h1, h2, h3, h4⟩ := hr
    exact hsecond x (by grind) (by grind) hx
  exact ⟨by grind,by grind,by grind,huc⟩

theorem width_charge (a b u v : Rat) :
    (b-a ≤ v-u → min (u-a) (v-b) = u-a) ∧
    (v-u ≤ b-a → min (u-a) (v-b) = v-b) := by
  constructor <;> intro h <;> simp only [Rat.min_def] <;> split <;> grind

def exteriorWitness (K : Rat → Prop) (a b B t : Rat) : Prop :=
  ∃ x, K x ∧ a < x-t ∧ x-t < b ∧ B < x+t

theorem exterior_right_charge (K : Rat → Prop) (a b B g u v : Rat)
    (hab : a < b) (hbB : b ≤ B)
    (hl : leftAccum (exteriorWitness K a b B) g)
    (hm : ¬ exteriorWitness K a b B g)
    (hwindow : ∀ x, a+g < x → x < b+g → u < x ∧ x < v)
    (hhole : ∀ x, u < x → x < v → ¬ K x) :
    (B-a)/2 < g ∧ g = u-a ∧ b-a ≤ v-u := by
  have hphase : (B-a)/2 < g := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨t, ht1, ht2, x, hx, h1, h2, h3⟩ := hl 1 (by decide)
    exact hm ⟨x, hx, by grind⟩
  obtain ⟨hu,hv⟩ := open_containment (a+g) (b+g) u v (by grind) hwindow
  have heq : u = a+g := by
    apply Classical.byContradiction
    intro hn
    have hh : u < a+g := by grind
    obtain ⟨t, ht1, ht2, x, hx, h1, h2, h3⟩ := hl (a+g-u) (by grind)
    exact hhole x (by grind) (by grind) hx
  exact ⟨hphase, by grind, by grind⟩

theorem witness_reflect (K : Rat → Prop) (a b c d t : Rat) :
    witness K a b c d t ↔ witness (fun x => K (-x)) (-d) (-c) (-b) (-a) t := by
  constructor
  · rintro ⟨x,hx,h1,h2,h3,h4⟩
    refine ⟨-x, ?_, by grind⟩
    have he : -(-x) = x := by grind
    simpa only [he] using hx
  · rintro ⟨x,hx,h1,h2,h3,h4⟩
    exact ⟨-x, hx, by grind⟩

theorem exterior_midpoint (A B a b τ : Rat) (hab : a < b)
    (hτ : τ = (B-A)/2) : ¬ (b-A ≤ τ ∧ B-a ≤ τ) := by grind

theorem exterior_central_hole (A B a b c d τ : Rat) (hab : a < b)
    (hτ : τ = min (d-A) (B-c))
    (h : b ≤ c ∨ d ≤ a ∨ (a=c ∧ b=d)) :
    b-A ≤ τ → B-a ≤ τ → b-A = B-a := by
  intro h1 h2
  rw [hτ] at h1 h2
  simp only [Rat.min_def] at h1 h2
  split at h1 <;> split at h2 <;> grind

def pairMap (f : α → α → β) : List α → List β
  | [] => []
  | x :: xs => xs.map (f x) ++ pairMap f xs

theorem pairMap_count (f : α → α → β) (xs : List α) :
    2*(pairMap f xs).length + xs.length = xs.length * xs.length := by
  induction xs with
  | nil => simp [pairMap]
  | cons x xs ih =>
    simp only [pairMap, List.length_append, List.length_map, List.length_cons]
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

/-- A distinct endpoint list covered by two pair catalogs and one hole
    catalog has at most h^2 entries; no finite numerical cutoff. -/
theorem endpoint_catalog_bound (holes : List α) (endpoints : List β)
    (nonterminal terminal : α → α → β) (exterior : α → β)
    (hd : endpoints.Nodup)
    (hsub : endpoints ⊆ pairMap nonterminal holes ++ pairMap terminal holes ++ holes.map exterior) :
    endpoints.length ≤ holes.length * holes.length := by
  have h := List.Nodup.length_le_of_subset hd hsub
  have h1 := pairMap_count nonterminal holes
  have h2 := pairMap_count terminal holes
  simp only [List.length_append,List.length_map] at h
  omega

end CenterSharp5

#print axioms CenterSharp5.translation_phase
#print axioms CenterSharp5.open_containment
#print axioms CenterSharp5.right_charge
#print axioms CenterSharp5.width_charge
#print axioms CenterSharp5.exterior_right_charge
#print axioms CenterSharp5.witness_reflect
#print axioms CenterSharp5.exterior_midpoint
#print axioms CenterSharp5.exterior_central_hole
#print axioms CenterSharp5.pairMap_count
#print axioms CenterSharp5.endpoint_catalog_bound
