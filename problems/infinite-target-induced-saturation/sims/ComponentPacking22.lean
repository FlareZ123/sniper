import Std

namespace ComponentPacking22

-- A graph is represented by its adjacency relation. The arguments work for
-- any binary relational structures, with the disjoint-union relation below.
abbrev Graph (V : Type) := V → V → Prop

structure Emb {V W : Type} (G : Graph V) (H : Graph W) where
  fn : V → W
  inj : Function.Injective fn
  adj : ∀ v w, H (fn v) (fn w) ↔ G v w

def Emb.comp {U V W : Type} {G : Graph U} {H : Graph V} {J : Graph W}
    (b : Emb H J) (a : Emb G H) : Emb G J where
  fn := b.fn ∘ a.fn
  inj := fun _ _ h => a.inj (b.inj h)
  adj := fun v w => (b.adj (a.fn v) (a.fn w)).trans (a.adj v w)

def union {V W : Type} (G : Graph V) (H : Graph W) : Graph (V ⊕ W)
  | .inl v, .inl w => G v w
  | .inr v, .inr w => H v w
  | _, _ => False

-- Two disjoint, mutually anticomplete image sets combine into a packing.
def pack {U V W : Type} {G : Graph U} {H : Graph V} {J : Graph W}
    (a : Emb G J) (b : Emb H J)
    (disj : ∀ v w, a.fn v ≠ b.fn w)
    (cross : ∀ v w, ¬ J (a.fn v) (b.fn w) ∧ ¬ J (b.fn w) (a.fn v)) :
    Emb (union G H) J where
  fn := Sum.elim a.fn b.fn
  inj := by
    intro v w h
    cases v with
    | inl v =>
      cases w with
      | inl w => exact congrArg Sum.inl (a.inj h)
      | inr w => exact False.elim (disj v w h)
    | inr v =>
      cases w with
      | inl w => exact False.elim (disj w v h.symm)
      | inr w => exact congrArg Sum.inr (b.inj h)
  adj := by
    intro v w
    cases v with
    | inl v =>
      cases w with
      | inl w => exact a.adj v w
      | inr w => exact ⟨(cross v w).1, False.elim⟩
    | inr v =>
      cases w with
      | inl w => exact ⟨(cross w v).2, False.elim⟩
      | inr w => exact b.adj v w

-- D+P embeds into D if P and Q have anticomplete images in D and D embeds Q.
def collisionAbsorption {U V W : Type} {P : Graph U} {Q : Graph V} {D : Graph W}
    (p : Emb P D) (q : Emb Q D) (back : Emb D Q)
    (disj : ∀ v w, p.fn v ≠ q.fn w)
    (cross : ∀ v w, ¬ D (p.fn v) (q.fn w) ∧ ¬ D (q.fn w) (p.fn v)) :
    Emb (union D P) D :=
  pack (q.comp back) p (fun v w h => disj w (back.fn v) h.symm)
    (fun v w => ⟨(cross w (back.fn v)).2, (cross w (back.fn v)).1⟩)

-- If D absorbs P, it absorbs every induced subgraph of P.
def absorptionDown {U V W : Type} {P : Graph U} {C : Graph V} {D : Graph W}
    (a : Emb (union D P) D) (c : Emb C P) : Emb (union D C) D := by
  let left : Emb D (union D P) := {fn := Sum.inl, inj := fun _ _ h => Sum.inl.inj h, adj := fun _ _ => Iff.rfl}
  let right : Emb P (union D P) := {fn := Sum.inr, inj := fun _ _ h => Sum.inr.inj h, adj := fun _ _ => Iff.rfl}
  exact a.comp (pack left (right.comp c) (by intro v w h; cases h) (by intro v w; exact ⟨id,id⟩))

-- Two absorptions into the same D can be combined while preserving both
-- stored summands. This is the finite-grouping step.
def combineAbsorption {U V W : Type} {P : Graph U} {C : Graph V} {D : Graph W}
    (a : Emb (union D P) D) (b : Emb (union D C) D) :
    Emb (union (union D C) P) D := by
  let left : Emb D (union D P) := {fn := Sum.inl, inj := fun _ _ h => Sum.inl.inj h, adj := fun _ _ => Iff.rfl}
  let right : Emb P (union D P) := {fn := Sum.inr, inj := fun _ _ h => Sum.inr.inj h, adj := fun _ _ => Iff.rfl}
  exact a.comp (pack (left.comp b) right (by intro v w h; cases h)
    (by intro v w; exact ⟨id,id⟩))

-- Abstract orbit arguments. R is induced embeddability, A is absorption.
theorem reaches {I : Type} (R : I → I → Prop)
    (refl : ∀ i, R i i) (trans : ∀ i j k, R i j → R j k → R i k)
    (x : Nat → I) (step : ∀ n, R (x n) (x (n+1))) :
    ∀ m n, m ≤ n → R (x m) (x n) := by
  intro m n h
  induction n with
  | zero =>
    have he : m = 0 := by omega
    subst m
    exact refl _
  | succ n ih =>
    by_cases he : m = n+1
    · subst m; exact refl _
    · exact trans _ _ _ (ih (by omega)) (step n)

-- A repeated trajectory not returning to its start has a genuine merger:
-- two different predecessor indices mapping to a common later index.
theorem entryCollision {I : Type} (x : Nat → I)
    (noReturn : ∀ n, 0 < n → x n ≠ x 0) :
    ∀ m n, m < n → x m = x n →
      ∃ a b, a < b ∧ x a ≠ x b ∧ x (a+1) = x (b+1) := by
  classical
  intro m
  induction m with
  | zero =>
    intro n h he
    exact False.elim (noReturn n h he.symm)
  | succ m ih =>
    intro n h he
    cases n with
    | zero => omega
    | succ n =>
      by_cases hp : x m = x n
      · exact ih n (by omega) hp
      · exact ⟨m,n,by omega,hp,he⟩

-- Given the cycle-return case excluded, omission implies an infinite
-- distinct chain or a different absorbing component. The merger predicate
-- uses the semantic packing above and the return embedding from the orbit.
theorem escapeOrAbsorb {I : Type} (R A : I → I → Prop)
    (refl : ∀ i, R i i) (trans : ∀ i j k, R i j → R j k → R i k)
    (down : ∀ i p d, R i p → A p d → A i d)
    (x : Nat → I) (step : ∀ n, R (x n) (x (n+1)))
    (noReturn : ∀ n, 0 < n → x n ≠ x 0)
    (merge : ∀ a b, a < b → x a ≠ x b → x (a+1) = x (b+1) →
        R (x (a+1)) (x b) → A (x a) (x (a+1))) :
    Function.Injective x ∨ ∃ d, d ≠ x 0 ∧ A (x 0) d := by
  classical
  by_cases h : Function.Injective x
  · exact Or.inl h
  · right
    have ex : ∃ m n, m ≠ n ∧ x m = x n := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro m n he
      apply Classical.byContradiction
      intro hne
      exact hn ⟨m,n,hne,he⟩
    obtain ⟨m,n,hmn,he⟩ := ex
    have col : ∃ a b, a < b ∧ x a ≠ x b ∧ x (a+1) = x (b+1) := by
      by_cases hlt : m < n
      · exact entryCollision x noReturn m n hlt he
      · exact entryCollision x noReturn n m (by omega) he.symm
    obtain ⟨a,b,hab,hdiff,hmerge⟩ := col
    have hback := reaches R refl trans x step (a+1) b (by omega)
    exact ⟨x (a+1), noReturn (a+1) (by omega),
      down _ _ _ (reaches R refl trans x step 0 a (by omega)) (merge a b hab hdiff hmerge hback)⟩

-- Every vertex can be individually avoided iff every finite set can be
-- avoided; list formulation needs only composability and injectivity.
theorem finiteAvoid {V : Type} (P : (V → V) → Prop)
    (id_ok : P id) (comp_ok : ∀ f g, P f → P g → P (f ∘ g))
    (inj : ∀ f, P f → Function.Injective f)
    (one : ∀ v, ∃ f, P f ∧ ∀ x, f x ≠ v) :
    ∀ l : List V, ∃ f, P f ∧ ∀ v, v ∈ l → ∀ x, f x ≠ v := by
  classical
  intro l
  induction l with
  | nil => exact ⟨id,id_ok,by simp⟩
  | cons v l ih =>
    obtain ⟨f,hf,ha⟩ := ih
    by_cases hv : ∃ x, f x = v
    · obtain ⟨b,hb⟩ := hv
      obtain ⟨g,hg,hgavoid⟩ := one b
      refine ⟨f ∘ g,comp_ok f g hf hg,?_⟩
      intro w hw x
      simp only [List.mem_cons] at hw
      rcases hw with he | hm
      · subst w
        intro he
        exact hgavoid x (inj f hf (he.trans hb.symm))
      · exact ha w hm (g x)
    · refine ⟨f,hf,?_⟩
      intro w hw x
      simp only [List.mem_cons] at hw
      rcases hw with he | hm
      · subst w; exact fun h => hv ⟨x,h⟩
      · exact ha w hm x

#print axioms pack
#print axioms collisionAbsorption
#print axioms absorptionDown
#print axioms combineAbsorption
#print axioms reaches
#print axioms entryCollision
#print axioms escapeOrAbsorb
#print axioms finiteAvoid

end ComponentPacking22
