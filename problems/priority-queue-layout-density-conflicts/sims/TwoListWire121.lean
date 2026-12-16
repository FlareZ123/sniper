import Std

namespace TwoListWire121

variable {X : Type}
def Sub (A B : X -> Prop) : Prop := forall x, A x -> B x
def Disj (A B : X -> Prop) : Prop := forall x, A x -> B x -> False
def Lam (A B : X -> Prop) : Prop := Sub A B \/ Sub B A \/ Disj A B
def Over (A B : X -> Prop) : Prop :=
  (exists x, A x /\ B x) /\ (exists x, A x /\ Not (B x)) /\
  (exists x, B x /\ Not (A x))

-- If an outside laminar set contains one member of an overlap component,
-- it contains each neighbor in that component.
theorem propagate_containment (A B S : X -> Prop) (h : Over A B)
    (ha : Sub A S) (hb : Lam B S) : Sub B S := by
  rcases h with ⟨⟨x, hax, hbx⟩, ⟨y, hay, hby⟩, _⟩
  rcases hb with h | h | h
  · exact h
  · exfalso; exact hby (h y (ha y hay))
  · exfalso; exact h x hbx (ha x hax)

-- An outside set not containing any member lies in one membership cell.
theorem cell_const {I : Type} (A : I -> X -> Prop) (S : X -> Prop)
    (lam : forall i, Lam (A i) S) (notContains : forall i, Not (Sub (A i) S))
    (x y : X) (hx : S x) (hy : S y) (i : I) : A i x <-> A i y := by
  rcases lam i with h | h | h
  · exact False.elim (notContains i h)
  · exact ⟨fun _ => h y hy, fun _ => h x hx⟩
  · exact ⟨fun h1 => False.elim (h x h1 hx), fun h1 => False.elim (h y h1 hy)⟩

-- A noncrossing pair of nonempty base-oriented feature sets is laminar.
theorem missing_pattern_laminar (A B : X -> Prop)
    (h : Not (Over A B)) : Lam A B := by
  classical
  by_cases hab : Sub A B
  · exact Or.inl hab
  by_cases hba : Sub B A
  · exact Or.inr (Or.inl hba)
  right; right
  intro x hx hy
  have ha : exists y, A y /\ Not (B y) := by
    apply Classical.byContradiction; intro hn
    apply hab
    intro y hAy
    apply Classical.byContradiction; intro hBy
    exact hn ⟨y, hAy, hBy⟩
  have hb : exists y, B y /\ Not (A y) := by
    apply Classical.byContradiction; intro hn
    apply hba
    intro y hBy
    apply Classical.byContradiction; intro hAy
    exact hn ⟨y, hBy, hAy⟩
  exact h ⟨⟨x,hx,hy⟩,ha,hb⟩

-- A single Boolean class flip is safe when no unsatisfied outgoing
-- implication points to another class still differing from the target.
variable {V : Type} [DecidableEq V]
def Sat (bad : V -> Bool -> V -> Bool -> Prop) (f : V -> Bool) : Prop :=
  forall u v, bad u (f u) v (f v) -> False

def flip (f g : V -> Bool) (c : V) (v : V) : Bool :=
  if v = c then g v else f v

theorem safe_flip (bad : V -> Bool -> V -> Bool -> Prop)
    (f g : V -> Bool) (c : V) (hf : Sat bad f) (hg : Sat bad g)
    (out : forall d, Not (d = c) -> Not (f d = g d) -> Not (bad c (g c) d (f d)))
    (inc : forall d, Not (d = c) -> Not (f d = g d) -> Not (bad d (f d) c (g c))) :
    Sat bad (flip f g c) := by
  intro u v h
  by_cases hu : u = c <;> by_cases hv : v = c
  · subst u; subst v; exact hg c c (by simpa [flip] using h)
  · subst u
    have h1 : bad c (g c) v (f v) := by simpa [flip,hv] using h
    by_cases he : f v = g v
    · rw [he] at h1; exact hg c v h1
    · exact out v hv he h1
  · subst v
    have h1 : bad u (f u) c (g c) := by simpa [flip,hu] using h
    by_cases he : f u = g u
    · rw [he] at h1; exact hg u c h1
    · exact inc u hu he h1
  · exact hf u v (by simpa [flip,hu,hv] using h)

-- Equality of two decoders means that a flip outside at least one of
-- their supports cannot change the decoded value.
omit [DecidableEq V] in theorem decoder_flip_invariant {S : Type} (f g : V -> Bool)
    (A B : V -> Prop) (a b : (V -> Bool) -> S)
    (depA : (forall v, A v -> f v = g v) -> a f = a g)
    (depB : (forall v, B v -> f v = g v) -> b f = b g)
    (eqf : a f = b f) (eqg : a g = b g)
    (c : V) (outside : Not (A c /\ B c))
    (agree : forall v, Not (v = c) -> f v = g v) : a f = a g := by
  classical
  by_cases ha : A c
  · have hb : Not (B c) := fun h => outside ⟨ha,h⟩
    have he : b f = b g := depB (by
      intro v hv; apply agree v; intro h; subst v; exact hb hv)
    exact eqf.trans (he.trans eqg.symm)
  · exact depA (by
      intro v hv; apply agree v; intro h; subst v; exact ha hv)

end TwoListWire121
#print axioms TwoListWire121.propagate_containment
#print axioms TwoListWire121.cell_const
#print axioms TwoListWire121.missing_pattern_laminar
#print axioms TwoListWire121.safe_flip
#print axioms TwoListWire121.decoder_flip_invariant
