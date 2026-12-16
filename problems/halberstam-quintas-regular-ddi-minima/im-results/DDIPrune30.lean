import Std
namespace DDIPrune30

/-- Equal finite sizes turn containment into equality of membership. -/
theorem equal_of_subset {α : Type} (xs ys : List α) (hx : xs.Nodup)
    (hlen : xs.length = ys.length) (hsub : xs ⊆ ys) : ∀ z, z ∈ xs ↔ z ∈ ys := by
  classical
  intro z
  constructor
  · exact fun h => hsub h
  · intro hz
    apply Classical.byContradiction
    intro hn
    have hnd : (z :: xs).Nodup := List.nodup_cons.mpr ⟨hn, hx⟩
    have hs : (z :: xs) ⊆ ys := by
      intro y hy
      rcases List.mem_cons.mp hy with h | h
      · simpa [h] using hz
      · exact hsub h
    have h := List.Nodup.length_le_of_subset hnd hs
    simp only [List.length_cons] at h
    omega

structure RegGraph (α : Type) (d : Nat) where
  adj : α → α → Prop
  symm : ∀ {u v}, adj u v → adj v u
  irrefl : ∀ u, ¬ adj u u
  nbr : α → List α
  spec : ∀ u v, v ∈ nbr u ↔ adj u v
  nodup : ∀ u, (nbr u).Nodup
  reg : ∀ u, (nbr u).length = d
  noOpen : ∀ u v, (∀ z, adj u z ↔ adj v z) → u = v
  noClosed : ∀ u v, (∀ z, (z = u ∨ adj u z) ↔ (z = v ∨ adj v z)) → u = v

def DistTwo {α : Type} {d : Nat} (G : RegGraph α d) (v z : α) : Prop :=
  z ≠ v ∧ ¬ G.adj v z ∧ ∃ x, G.adj v x ∧ G.adj x z

/-- Containment of closed neighborhoods of adjacent vertices forces equality. -/
theorem closed_subset {α : Type} {d : Nat} (G : RegGraph α d) (u v : α)
    (h : ∀ z, z = u ∨ G.adj u z → z = v ∨ G.adj v z) : u = v := by
  have nd (x : α) : (x :: G.nbr x).Nodup :=
    List.nodup_cons.mpr ⟨fun h => G.irrefl x ((G.spec x x).mp h), G.nodup x⟩
  have sp (x z : α) : z ∈ x :: G.nbr x ↔ z = x ∨ G.adj x z := by
    rw [List.mem_cons, G.spec]
  have len : (u :: G.nbr u).length = (v :: G.nbr v).length := by simp [G.reg]
  have sub : (u :: G.nbr u) ⊆ (v :: G.nbr v) := by
    intro z hz
    exact (sp v z).mpr (h z ((sp u z).mp hz))
  apply G.noClosed
  intro z
  rw [← sp u z, ← sp v z]
  exact equal_of_subset _ _ (nd u) len sub z

/-- Containment of equal-sized open neighborhoods forces equality. -/
theorem open_subset {α : Type} {d : Nat} (G : RegGraph α d) (u v : α)
    (h : ∀ z, G.adj u z → G.adj v z) : u = v := by
  have sub : G.nbr u ⊆ G.nbr v := by
    intro z hz
    exact (G.spec v z).mpr (h z ((G.spec u z).mp hz))
  have len : (G.nbr u).length = (G.nbr v).length := by simp [G.reg]
  apply G.noOpen
  intro z
  rw [← G.spec u z, ← G.spec v z]
  exact equal_of_subset _ _ (G.nodup u) len sub z

/-- Every neighbor has a neighbor outside the given closed neighborhood. -/
theorem external_neighbor {α : Type} {d : Nat} (G : RegGraph α d) (v x : α)
    (hx : G.adj v x) : ∃ z, DistTwo G v z ∧ G.adj x z := by
  classical
  apply Classical.byContradiction
  intro hn
  have h : ∀ z, z = x ∨ G.adj x z → z = v ∨ G.adj v z := by
    intro z hz
    rcases hz with h | h
    · exact Or.inr (h ▸ hx)
    · by_cases hv : z = v
      · exact Or.inl hv
      · by_cases ha : G.adj v z
        · exact Or.inr ha
        · exact False.elim (hn ⟨z, ⟨hv, ha, x, hx, h⟩, h⟩)
  have eq := closed_subset G x v h
  exact G.irrefl v (eq ▸ hx)

/-- In a twin-free positive-degree regular graph every vertex has two
    distinct distance-two vertices. -/
theorem two_distance_two {α : Type} {d : Nat} (G : RegGraph α d) (hd : 0 < d) (v : α) :
    ∃ a b, a ≠ b ∧ DistTwo G v a ∧ DistTwo G v b := by
  classical
  have hpos : 0 < (G.nbr v).length := by simpa [G.reg] using hd
  obtain ⟨x, hx⟩ : ∃ x, x ∈ G.nbr v := by
    cases h : G.nbr v with
    | nil => simp [h] at hpos
    | cons x xs => exact ⟨x, by simp⟩
  obtain ⟨a, ha, _⟩ := external_neighbor G v x ((G.spec v x).mp hx)
  apply Classical.byContradiction
  intro hn
  have sole : ∀ z, DistTwo G v z → z = a := by
    intro z hz
    apply Classical.byContradiction
    intro hne
    exact hn ⟨z, a, hne, hz, ha⟩
  have sub : ∀ z, G.adj v z → G.adj a z := by
    intro z hz
    obtain ⟨b, hb, hzb⟩ := external_neighbor G v z hz
    have eq := sole b hb
    exact G.symm (eq ▸ hzb)
  exact ha.1 (open_subset G v a sub).symm

/-- A pair at distance at least four has disjoint closed neighborhoods,
    and one closed neighborhood misses the other's closed two-ball. -/
theorem far_disjoint {α : Type} (R : α → α → Prop)
    (u v : α) (h0 : u ≠ v) (h1 : ¬ R u v)
    (h2 : ∀ x, R u x → ¬ R x v)
    (h3 : ∀ x y, R u x → R x y → ¬ R y v)
    (sym : ∀ {a b}, R a b → R b a) :
    ∀ z, (z = u ∨ R u z ∨ ∃ x, R u x ∧ R x z) → ¬ (z = v ∨ R v z) := by
  intro z hz hz'
  rcases hz with h | h | ⟨x, hx, hxz⟩ <;> rcases hz' with h' | h'
  · exact h0 (h.symm.trans h')
  · exact h1 (sym (h ▸ h'))
  · exact h1 (h' ▸ h)
  · exact h2 z h (sym h')
  · exact h2 x hx (h' ▸ hxz)
  · exact h3 x z hx hxz (sym h')

/-- The distinct short profile capacity gives the seven-long-vertices rule. -/
theorem long_capacity (n d short long : Nat) (hs : short ≤ n - d - 2)
    (ht : short + long = n) (hn : d + 2 ≤ n) : d + 2 ≤ long := by omega

#print axioms equal_of_subset
#print axioms closed_subset
#print axioms open_subset
#print axioms external_neighbor
#print axioms two_distance_two
#print axioms far_disjoint
#print axioms long_capacity
end DDIPrune30
