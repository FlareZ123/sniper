import Std

namespace BellSubmonoidsAgent3

structure OrderedDM2 where
  add : Nat → Nat → Nat
  zero : ∀ x, add x 0 = x
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  infl : ∀ x y, max x y ≤ add x y
  del : ∀ {x y z}, x ≤ y → y ≤ z → add x (add y z) = add y z

variable (d : OrderedDM2)

theorem sortedPair (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c) :
    d.add (d.add a b) c = d.add b c := by
  rw [d.assoc, d.del hab hbc]

theorem rotate (a b c : Nat) : d.add (d.add a b) c = d.add (d.add a c) b := by
  rw [d.assoc, d.comm b c, ← d.assoc]

theorem fourPairs (a b c e : Nat) :
    ∃ x y, (x = a ∨ x = b ∨ x = c ∨ x = e) ∧
      (y = a ∨ y = b ∨ y = c ∨ y = e) ∧
      d.add (d.add a b) (d.add c e) = d.add x y := by
  -- First orient the two internal pairs, then orient their maxima.
  suffices ordered : ∀ a b c e : Nat, a ≤ b → c ≤ e → b ≤ e →
      ∃ x, (x = b ∨ x = c) ∧ d.add (d.add a b) (d.add c e) = d.add x e by
    rcases Nat.le_total a b with hab | hba <;> rcases Nat.le_total c e with hce | hec
    · rcases Nat.le_total b e with hbe | heb
      · obtain ⟨x,hx,h⟩ := ordered a b c e hab hce hbe
        exact ⟨x,e,by rcases hx with rfl|rfl <;> simp,by simp,h⟩
      · obtain ⟨x,hx,h⟩ := ordered c e a b hce hab heb
        exact ⟨x,b,by rcases hx with rfl|rfl <;> simp,by simp,by rw [d.comm (d.add a b),h]⟩
    · rw [d.comm c e]
      rcases Nat.le_total b c with hbc | hcb
      · obtain ⟨x,hx,h⟩ := ordered a b e c hab hec hbc
        exact ⟨x,c,by rcases hx with rfl|rfl <;> simp,by simp,h⟩
      · obtain ⟨x,hx,h⟩ := ordered e c a b hec hab hcb
        exact ⟨x,b,by rcases hx with rfl|rfl <;> simp,by simp,by rw [d.comm (d.add a b),h]⟩
    · rw [d.comm a b]
      rcases Nat.le_total a e with hae | hea
      · obtain ⟨x,hx,h⟩ := ordered b a c e hba hce hae
        exact ⟨x,e,by rcases hx with rfl|rfl <;> simp,by simp,h⟩
      · obtain ⟨x,hx,h⟩ := ordered c e b a hce hba hea
        exact ⟨x,a,by rcases hx with rfl|rfl <;> simp,by simp,by rw [d.comm (d.add b a),h]⟩
    · rw [d.comm a b,d.comm c e]
      rcases Nat.le_total a c with hac | hca
      · obtain ⟨x,hx,h⟩ := ordered b a e c hba hec hac
        exact ⟨x,c,by rcases hx with rfl|rfl <;> simp,by simp,h⟩
      · obtain ⟨x,hx,h⟩ := ordered e c b a hec hba hca
        exact ⟨x,a,by rcases hx with rfl|rfl <;> simp,by simp,by rw [d.comm (d.add b a),h]⟩
  intro a b c e hab hce hbe
  have h : d.add (d.add a b) (d.add c e) = d.add (d.add (d.add a b) e) c := by
    rw [d.comm c e, ← d.assoc]
  rw [h, sortedPair d a b e hab hbe]
  rcases Nat.le_total b c with hbc | hcb
  · rw [rotate d b e c, sortedPair d b c e hbc hce]
    exact ⟨c,Or.inr rfl,rfl⟩
  · rw [rotate d b e c, d.comm b c, sortedPair d c b e hcb hbe]
    exact ⟨b,Or.inl rfl,rfl⟩

def pairHull (S : Nat → Prop) (z : Nat) : Prop :=
  ∃ x y, S x ∧ S y ∧ d.add x y = z

theorem hull_contains {S : Nat → Prop} (h0 : S 0) {x : Nat} (hx : S x) : pairHull d S x :=
  ⟨x,0,hx,h0,d.zero x⟩

theorem hull_closed {S : Nat → Prop} {u v : Nat} (hu : pairHull d S u) (hv : pairHull d S v) :
    pairHull d S (d.add u v) := by
  obtain ⟨a,b,ha,hb,rfl⟩ := hu
  obtain ⟨c,e,hc,he,rfl⟩ := hv
  obtain ⟨x,y,hx,hy,h⟩ := fourPairs d a b c e
  refine ⟨x,y,?_,?_,h.symm⟩
  · rcases hx with rfl|rfl|rfl|rfl <;> assumption
  · rcases hy with rfl|rfl|rfl|rfl <;> assumption

theorem hull_least {S T : Nat → Prop} (hST : ∀ x, S x → T x)
    (hT : ∀ x y, T x → T y → T (d.add x y)) {z : Nat} (hz : pairHull d S z) : T z := by
  obtain ⟨x,y,hx,hy,rfl⟩ := hz
  exact hT x y (hST x hx) (hST y hy)

theorem hull_antiExchange {S : Nat → Prop} {x y : Nat} (hxy : x ≠ y)
    (hx : ¬ pairHull d S x) (hy : ¬ pairHull d S y)
    (h : pairHull d (fun z => S z ∨ z = y) x) :
    ¬ pairHull d (fun z => S z ∨ z = x) y := by
  have above : ∀ u v : Nat, ¬ pairHull d S u →
      pairHull d (fun z => S z ∨ z = v) u → v ≤ u := by
    intro u v hu hv
    obtain ⟨a,b,ha,hb,hab⟩ := hv
    have hi := d.infl a b
    rcases ha with ha|rfl <;> rcases hb with hb|rfl
    · exact False.elim (hu ⟨a,b,ha,hb,hab⟩)
    · omega
    · omega
    · omega
  intro h'
  exact hxy (Nat.le_antisymm (above y x hy h') (above x y hx h))

#print axioms fourPairs
#print axioms hull_closed
#print axioms hull_antiExchange

end BellSubmonoidsAgent3
