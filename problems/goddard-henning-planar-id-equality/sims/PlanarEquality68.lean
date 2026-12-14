import Std
namespace PlanarEquality68

universe u
variable {V : Type u}

-- All sets are predicates. The finite vertex list is an exact enumeration.
def Indep (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ x y, S x → S y → ¬ E x y

def Covered (E : V → V → Prop) (S : V → Prop) (x : V) : Prop :=
  S x ∨ ∃ y, S y ∧ E x y

def ID (E : V → V → Prop) (S : V → Prop) : Prop :=
  Indep E S ∧ ∀ x, Covered E S x

def Sub (S T : V → Prop) : Prop := ∀ x, S x → T x

def BipOn (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∃ c : V → Bool, ∀ x y, S x → S y → E x y → c x ≠ c y

def Proper (E : V → V → Prop) (c : V → Fin 4) : Prop :=
  ∀ x y, E x y → c x ≠ c y

def Dynamic (E : V → V → Prop) (c : V → Fin 4) : Prop :=
  ∀ x, ∃ y z, E x y ∧ E x z ∧ c y ≠ c z

noncomputable def card (L : List V) (S : V → Prop) : Nat := by
  classical
  exact (L.map (fun x => if S x then 1 else 0)).sum

theorem covered_mono {E : V → V → Prop} {S T : V → Prop}
    (h : Sub S T) {x : V} (hx : Covered E S x) : Covered E T x := by
  rcases hx with hx | ⟨y,hy,he⟩
  · exact Or.inl (h x hx)
  · exact Or.inr ⟨y,h y hy,he⟩

theorem extend_finite (E : V → V → Prop) (hsym : ∀ x y, E x y → E y x)
    (hloop : ∀ x, ¬ E x x) (L : List V) (S : V → Prop) (hi : Indep E S) :
    ∃ T : V → Prop, Indep E T ∧ Sub S T ∧ ∀ x ∈ L, Covered E T x := by
  induction L generalizing S with
  | nil => exact ⟨S,hi,fun _ h => h, by simp⟩
  | cons v L ih =>
    classical
    by_cases hcov : Covered E S v
    · obtain ⟨T,ht,hsub,hall⟩ := ih S hi
      refine ⟨T,ht,hsub,?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with h | h
      · subst x; exact covered_mono hsub hcov
      · exact hall x h
    · let S' : V → Prop := fun x => S x ∨ x = v
      have hind : Indep E S' := by
        intro x y hx hy he
        rcases hx with hx | hx <;> rcases hy with hy | hy
        · exact hi x y hx hy he
        · subst y; exact hcov (Or.inr ⟨x,hx,hsym x v he⟩)
        · subst x; exact hcov (Or.inr ⟨y,hy,he⟩)
        · subst x; subst y; exact hloop v he
      obtain ⟨T,ht,hsub,hall⟩ := ih S' hind
      refine ⟨T,ht,fun x hx => hsub x (Or.inl hx),?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with h | h
      · subst x; exact Or.inl (hsub v (Or.inr rfl))
      · exact hall x h

theorem extension_ID (E : V → V → Prop) (hsym : ∀ x y, E x y → E y x)
    (hloop : ∀ x, ¬ E x x) (L : List V) (henum : ∀ x, x ∈ L)
    (S : V → Prop) (hi : Indep E S) : ∃ T, ID E T ∧ Sub S T := by
  obtain ⟨T,hI,hS,hD⟩ := extend_finite E hsym hloop L S hi
  exact ⟨T,⟨hI,fun x => hD x (henum x)⟩,hS⟩

-- A proper four-colouring has four independent classes; each extends to an ID set.
theorem extend_colours (E : V → V → Prop) (hsym : ∀ x y, E x y → E y x)
    (hloop : ∀ x, ¬ E x x) (L : List V) (henum : ∀ x, x ∈ L)
    (c : V → Fin 4) (hp : Proper E c) :
    ∃ D : Fin 4 → V → Prop, (∀ j, ID E (D j)) ∧ ∀ x, D (c x) x := by
  classical
  have h : ∀ j : Fin 4, ∃ T, ID E T ∧ Sub (fun x => c x = j) T := by
    intro j
    apply extension_ID E hsym hloop L henum
    intro x y hx hy he
    exact hp x y he (hx.trans hy.symm)
  let D := fun j => Classical.choose (h j)
  exact ⟨D,fun j => (Classical.choose_spec (h j)).1,
    fun x => (Classical.choose_spec (h (c x))).2 x rfl⟩

noncomputable def bit (p : Prop) : Nat := by
  classical
  exact if p then 1 else 0

noncomputable def mult (D : Fin 4 → V → Prop) (x : V) : Nat :=
  bit (D 0 x) + bit (D 1 x) + bit (D 2 x) + bit (D 3 x)

-- Two distinct neighbour colours cannot belong to the membership mask of x.
theorem mult_at_most_two (E : V → V → Prop) (c : V → Fin 4)
    (hd : Dynamic E c) (D : Fin 4 → V → Prop)
    (hi : ∀ j, Indep E (D j)) (hext : ∀ x, D (c x) x) (x : V) : mult D x ≤ 2 := by
  classical
  obtain ⟨y,z,hy,hz,hneq⟩ := hd x
  have hny : ¬ D (c y) x := fun h => hi (c y) x y h (hext y) hy
  have hnz : ¬ D (c z) x := fun h => hi (c z) x z h (hext z) hz
  let a := c y
  let b := c z
  have hna : ¬ D a x := hny
  have hnb : ¬ D b x := hnz
  have hab : a ≠ b := hneq
  -- The only finite case split in this theorem is the two forbidden colour indices.
  have hf : ∀ t : Fin 4, t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 := by
    intro t; omega
  rcases hf a with ha|ha|ha|ha <;> rcases hf b with hb|hb|hb|hb <;>
    rw [ha] at hna hab <;> rw [hb] at hnb hab <;>
    simp_all [mult, bit] <;>
    by_cases h0 : D 0 x <;> by_cases h1 : D 1 x <;>
    by_cases h2 : D 2 x <;> by_cases h3 : D 3 x <;> simp_all

-- Saturated two-of-four membership masks across an edge are complementary.
theorem saturated_opposite (E : V → V → Prop) (D : Fin 4 → V → Prop)
    (hi : ∀ j, Indep E (D j)) {x y : V} (he : E x y)
    (hx : mult D x = 2) (hy : mult D y = 2) : D 0 x ↔ ¬ D 0 y := by
  classical
  have h0 : ¬ (D 0 x ∧ D 0 y) := fun h => hi 0 x y h.1 h.2 he
  have h1 : ¬ (D 1 x ∧ D 1 y) := fun h => hi 1 x y h.1 h.2 he
  have h2 : ¬ (D 2 x ∧ D 2 y) := fun h => hi 2 x y h.1 h.2 he
  have h3 : ¬ (D 3 x ∧ D 3 y) := fun h => hi 3 x y h.1 h.2 he
  by_cases a0 : D 0 x <;> by_cases a1 : D 1 x <;> by_cases a2 : D 2 x <;> by_cases a3 : D 3 x <;>
    by_cases b0 : D 0 y <;> by_cases b1 : D 1 y <;> by_cases b2 : D 2 y <;> by_cases b3 : D 3 y <;>
    simp_all [mult, bit]

theorem saturated_bipartite (E : V → V → Prop) (D : Fin 4 → V → Prop)
    (hi : ∀ j, Indep E (D j)) : BipOn E (fun x => mult D x = 2) := by
  classical
  refine ⟨fun x => if D 0 x then true else false,?_⟩
  intro x y hx hy he
  have h := saturated_opposite E D hi he hx hy
  by_cases a : D 0 x <;> by_cases b : D 0 y <;> simp_all

-- Counting lemma: sums of the four set sizes equal the sum of membership multiplicities.
theorem double_count (L : List V) (D : Fin 4 → V → Prop) :
    card L (D 0) + card L (D 1) + card L (D 2) + card L (D 3) = (L.map (mult D)).sum := by
  classical
  induction L with
  | nil => simp [card]
  | cons v L ih =>
    simp only [card, List.map_cons, List.sum_cons] at ih ⊢
    change (bit (D 0 v) + (L.map (fun x => if D 0 x then 1 else 0)).sum) +
      (bit (D 1 v) + (L.map (fun x => if D 1 x then 1 else 0)).sum) +
      (bit (D 2 v) + (L.map (fun x => if D 2 x then 1 else 0)).sum) +
      (bit (D 3 v) + (L.map (fun x => if D 3 x then 1 else 0)).sum) = mult D v + (L.map (mult D)).sum
    rw [show mult D v = bit (D 0 v) + bit (D 1 v) + bit (D 2 v) + bit (D 3 v) from rfl]
    omega

theorem deficit_count (L : List V) (D : Fin 4 → V → Prop)
    (hm : ∀ x, mult D x ≤ 2) :
    (L.map (mult D)).sum + card L (fun x => mult D x < 2) ≤ 2 * L.length := by
  classical
  induction L with
  | nil => simp [card]
  | cons v L ih =>
    simp only [card, List.map_cons, List.sum_cons, List.length_cons] at ih ⊢
    have hv := hm v
    by_cases h : mult D v < 2 <;> simp [h] <;> omega

-- Exact finite combinatorial theorem underlying the new bound. The parameters i and tau
-- can be the minima of the respective cardinalities; using lower bounds is stronger.
theorem dynamic_transversal_bound (E : V → V → Prop)
    (hsym : ∀ x y, E x y → E y x) (hloop : ∀ x, ¬ E x x)
    (L : List V) (henum : ∀ x, x ∈ L) (_hnodup : L.Nodup)
    (c : V → Fin 4) (hp : Proper E c) (hd : Dynamic E c)
    (i tau : Nat) (hi : ∀ S, ID E S → i ≤ card L S)
    (ht : ∀ T, BipOn E (fun x => ¬ T x) → tau ≤ card L T) :
    4*i + tau ≤ 2*L.length := by
  classical
  obtain ⟨D,hD,hext⟩ := extend_colours E hsym hloop L henum c hp
  have hm := mult_at_most_two E c hd D (fun j => (hD j).1) hext
  have hb := saturated_bipartite E D (fun j => (hD j).1)
  have hT : BipOn E (fun x => ¬ mult D x < 2) := by
    obtain ⟨b,hb⟩ := hb
    exact ⟨b,fun x y hx hy h => hb x y (by have := hm x; omega) (by have := hm y; omega) h⟩
  have ht' := ht (fun x => mult D x < 2) hT
  have h0 := hi (D 0) (hD 0)
  have h1 := hi (D 1) (hD 1)
  have h2 := hi (D 2) (hD 2)
  have h3 := hi (D 3) (hD 3)
  have hdc := double_count L D
  have hdef := deficit_count L D hm
  omega

#print axioms extend_finite
#print axioms extend_colours
#print axioms mult_at_most_two
#print axioms saturated_opposite
#print axioms saturated_bipartite
#print axioms double_count
#print axioms deficit_count
#print axioms dynamic_transversal_bound
end PlanarEquality68
