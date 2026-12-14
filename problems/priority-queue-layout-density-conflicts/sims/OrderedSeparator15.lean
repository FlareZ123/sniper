/-
Ordered separator transfer: formal core (Lean 4.36.0-rc2, Std only).
The first theorem establishes preservation of the alternating-anchor exclusion
when saturating a separator with two full components. The final lemmas establish
combinatorial accounting and the matrix-free distributive elimination identity.
The manuscript proves the interval-cut/ghost-anchor and chordal-width steps.
-/
import Std

namespace OrderedSeparator15
universe u
variable {V : Type u}
abbrev SetOf (V : Type u) := V → Prop
abbrev Graph (V : Type u) := V → V → Prop

def union (A B : SetOf V) : SetOf V := fun x => A x ∨ B x
def disjoint (A B : SetOf V) : Prop := ∀ x, A x → ¬ B x
def anti (E : Graph V) (A B : SetOf V) : Prop := ∀ x y, A x → B y → ¬ E x y
def avoids (A S : SetOf V) : Prop := ∀ x, A x → ¬ S x
def sat (E : Graph V) (S : SetOf V) : Graph V := fun x y => E x y ∨ (S x ∧ S y)

inductive Walk (E : Graph V) (A : SetOf V) : V → V → Prop
  | nil {x} : A x → Walk E A x x
  | cons {x y z} : A x → E x y → Walk E A y z → Walk E A x z

namespace Walk
variable {E F : Graph V} {A B : SetOf V} {x y z : V}
theorem start (p : Walk E A x y) : A x := by
  cases p with
  | nil h => exact h
  | cons h _ _ => exact h

theorem finish (p : Walk E A x y) : A y := by
  induction p with
  | nil h => exact h
  | cons _ _ _ ih => exact ih

theorem append (p : Walk E A x y) (q : Walk E A y z) : Walk E A x z := by
  induction p with
  | nil _ => exact q
  | cons h e _ ih => exact .cons h e (ih q)

theorem mono (p : Walk E A x y) (hA : ∀ a, A a → B a)
    (hE : ∀ a b, E a b → F a b) : Walk F B x y := by
  induction p with
  | nil h => exact .nil (hA _ h)
  | cons h e _ ih => exact .cons (hA _ h) (hE _ _ e) ih

theorem reverse (sym : ∀ a b, E a b → E b a) (p : Walk E A x y) : Walk E A y x := by
  induction p with
  | nil h => exact .nil h
  | cons h e _ ih => exact ih.append (.cons ih.finish (sym _ _ e) (.nil h))

end Walk

def connected (E : Graph V) (A : SetOf V) : Prop :=
  (∃ x, A x) ∧ ∀ x y, A x → A y → Walk E A x y

def component (E : Graph V) (S D : SetOf V) : Prop :=
  connected E D ∧ avoids D S ∧ ∀ x y, D x → E x y → ¬ S y → D y

def full (E : Graph V) (S D : SetOf V) : Prop :=
  ∀ s, S s → ∃ d, D d ∧ E s d

theorem avoid_walk {E : Graph V} {S A : SetOf V} {x y : V}
    (h : avoids A S) (p : Walk (sat E S) A x y) : Walk E A x y := by
  induction p with
  | nil ha => exact .nil ha
  | cons ha e _ ih =>
    rcases e with e | ⟨hs, _⟩
    · exact .cons ha e ih
    · exact False.elim (h _ ha hs)

theorem avoid_connected {E : Graph V} {S A : SetOf V}
    (h : avoids A S) (hc : connected (sat E S) A) : connected E A :=
  ⟨hc.1, fun x y hx hy => avoid_walk h (hc.2 x y hx hy)⟩

theorem component_walk {E : Graph V} {S D A : SetOf V} {x y : V}
    (hD : component E S D) (hA : avoids A S) (hx : D x)
    (p : Walk E A x y) : D y := by
  induction p with
  | nil _ => exact hx
  | cons _ e p ih => exact ih (hD.2.2 _ _ hx e (hA _ p.start))

theorem component_contains {E : Graph V} {S D A : SetOf V}
    (hD : component E S D) (hA : avoids A S) (hc : connected E A)
    (hmeet : ∃ x, A x ∧ D x) : ∀ x, A x → D x := by
  obtain ⟨x, hx, hd⟩ := hmeet
  exact fun y hy => component_walk hD hA hd (hc.2 x y hx hy)

theorem component_anti {E : Graph V} {S D B : SetOf V}
    (hD : component E S D) (hB : avoids B S) (hd : disjoint D B) : anti E D B := by
  intro x y hx hy e
  exact hd y (hD.2.2 x y hx e (hB y hy)) hy

theorem find_disjoint_full {E : Graph V} {S D1 D2 B : SetOf V}
    (h1 : component E S D1) (h2 : component E S D2)
    (hf1 : full E S D1) (hf2 : full E S D2) (hd : disjoint D1 D2)
    (hb : avoids B S) (hc : connected E B) :
    ∃ D : SetOf V, connected E D ∧ full E S D ∧ disjoint D B ∧ anti E D B := by
  classical
  by_cases hm : ∃ x, B x ∧ D1 x
  · have sub := component_contains h1 hb hc hm
    have dis : disjoint D2 B := fun x hx hy => hd x (sub x hy) hx
    exact ⟨D2, h2.1, hf2, dis, component_anti h2 hb dis⟩
  · have dis : disjoint D1 B := fun x hx hy => hm ⟨x, hy, hx⟩
    exact ⟨D1, h1.1, hf1, dis, component_anti h1 hb dis⟩

theorem replace_sat_walk {E : Graph V} {S D A : SetOf V} {x y : V}
    (sym : ∀ a b, E a b → E b a) (hc : connected E D) (hf : full E S D)
    (p : Walk (sat E S) A x y) : Walk E (union A D) x y := by
  induction p with
  | nil ha => exact .nil (Or.inl ha)
  | @cons a b c ha e p ih =>
    rcases e with e | ⟨hs, ht⟩
    · exact .cons (Or.inl ha) e ih
    · obtain ⟨d, hd, ed⟩ := hf a hs
      obtain ⟨f, hf, ef⟩ := hf b ht
      have mid := (hc.2 d f hd hf).mono (B := union A D) (F := E)
        (fun _ hz => Or.inr hz) (fun _ _ hz => hz)
      exact .cons (Or.inl ha) ed (mid.append (.cons (Or.inr hf) (sym _ _ ef) ih))

theorem restore_connected {E : Graph V} {S D A : SetOf V}
    (sym : ∀ a b, E a b → E b a) (hc : connected E D) (hf : full E S D)
    (ha : connected (sat E S) A) (hs : ∃ x, A x ∧ S x) : connected E (union A D) := by
  obtain ⟨s, has, hss⟩ := hs
  obtain ⟨d, hdd, esd⟩ := hf s hss
  have toD : ∀ x, union A D x → Walk E (union A D) x d := by
    intro x hx
    rcases hx with hx | hx
    · exact (replace_sat_walk sym hc hf (ha.2 x s hx has)).append
        (.cons (Or.inl has) esd (.nil (Or.inr hdd)))
    · exact (hc.2 x d hx hdd).mono (fun _ hz => Or.inr hz) (fun _ _ hz => hz)
  exact ⟨⟨d, Or.inr hdd⟩, fun x y hx hy => (toD x hx).append ((toD y hy).reverse sym)⟩

-- An alternating witness is symmetric in the two sets. The anchor word can
-- repeat vertices. No distinct-vertex assumption is used.
def pattern (w : Nat → V) (A B : SetOf V) : Prop :=
  ∃ i j k l : Nat, i < j ∧ j < k ∧ k < l ∧ A (w i) ∧ B (w j) ∧ A (w k) ∧ B (w l)
def alt (w : Nat → V) (A B : SetOf V) : Prop := pattern w A B ∨ pattern w B A

theorem pattern_mono {w : Nat → V} {A B C D : SetOf V}
    (ha : ∀ x, A x → C x) (hb : ∀ x, B x → D x) (h : pattern w A B) : pattern w C D := by
  obtain ⟨i,j,k,l,hij,hjk,hkl,hi,hj,hk,hl⟩ := h
  exact ⟨i,j,k,l,hij,hjk,hkl,ha _ hi,hb _ hj,ha _ hk,hb _ hl⟩

theorem alt_mono {w : Nat → V} {A B C D : SetOf V}
    (ha : ∀ x, A x → C x) (hb : ∀ x, B x → D x) (h : alt w A B) : alt w C D :=
  h.elim (fun h => Or.inl (pattern_mono ha hb h)) (fun h => Or.inr (pattern_mono hb ha h))

def nonalt (E : Graph V) (w : Nat → V) : Prop :=
  ∀ A B, connected E A → connected E B → disjoint A B → anti E A B → ¬ alt w A B

theorem sat_side {E : Graph V} {S D1 D2 A B : SetOf V} {w : Nat → V}
    (sym : ∀ a b, E a b → E b a) (hn : nonalt E w)
    (h1 : component E S D1) (h2 : component E S D2)
    (hf1 : full E S D1) (hf2 : full E S D2) (hd : disjoint D1 D2)
    (ha : connected (sat E S) A) (hb : connected (sat E S) B)
    (hab : disjoint A B) (hanti : anti (sat E S) A B)
    (havoid : avoids B S) : ¬ alt w A B := by
  classical
  intro halt
  have hb' := avoid_connected havoid hb
  by_cases hs : ∃ x, A x ∧ S x
  · obtain ⟨D, hc, hf, hdb, hda⟩ := find_disjoint_full h1 h2 hf1 hf2 hd havoid hb'
    have hconn := restore_connected sym hc hf ha hs
    have hdis : disjoint (union A D) B := by
      intro x hx hy
      rcases hx with hx | hx
      · exact hab x hx hy
      · exact hdb x hx hy
    have hant : anti E (union A D) B := by
      intro x y hx hy e
      rcases hx with hx | hx
      · exact hanti x y hx hy (Or.inl e)
      · exact hda x y hx hy e
    exact hn _ _ hconn hb' hdis hant (alt_mono (fun _ h => Or.inl h) (fun _ h => h) halt)
  · have av : avoids A S := fun x hx hxs => hs ⟨x,hx,hxs⟩
    exact hn A B (avoid_connected av ha) hb' hab
      (fun x y hx hy e => hanti x y hx hy (Or.inl e)) halt

-- Main invariant theorem: two full components suffice, with no assumption
-- about chordality, distinct anchors, or the sizes of the separator and graph.
theorem saturate_preserves_nonalt {E : Graph V} {S D1 D2 : SetOf V} {w : Nat → V}
    (sym : ∀ a b, E a b → E b a) (hn : nonalt E w)
    (h1 : component E S D1) (h2 : component E S D2)
    (hf1 : full E S D1) (hf2 : full E S D2) (hd : disjoint D1 D2) :
    nonalt (sat E S) w := by
  classical
  intro A B ha hb hab hant halt
  by_cases hs : ∃ x, A x ∧ S x
  · obtain ⟨x,hax,hsx⟩ := hs
    have hbav : avoids B S := fun y hy hsy => hant x y hax hy (Or.inr ⟨hsx,hsy⟩)
    exact sat_side sym hn h1 h2 hf1 hf2 hd ha hb hab hant hbav halt
  · have haav : avoids A S := fun x hx hxs => hs ⟨x,hx,hxs⟩
    have hba : disjoint B A := fun x hx hy => hab x hy hx
    have hanti : anti (sat E S) B A := by
      intro x y hx hy e
      rcases e with e | ⟨ex,ey⟩
      · exact hant y x hy hx (Or.inl (sym _ _ e))
      · exact hant y x hy hx (Or.inr ⟨ey,ex⟩)
    exact sat_side sym hn h1 h2 hf1 hf2 hd hb ha hba hanti haav (halt.elim Or.inr Or.inl)

-- Every proper split decreases the sum of child nonedge potentials, since
-- separator vertices are a clique and the nonempty sides are anticomplete.
theorem split_potential (l r ml mr ms : Nat) (hl : 0 < l) (hr : 0 < r)
    (hm : ml + mr + l*r ≤ ms) : ml+mr+1 ≤ ms := by
  have hp := Nat.mul_pos hl hr
  omega

theorem split_node_bound (ml mr ms tl tr : Nat)
    (hl : tl ≤ 2*ml+1) (hr : tr ≤ 2*mr+1) (h : ml+mr+1 ≤ ms) :
    tl+tr+1 ≤ 2*ms+1 := by omega

-- Distributive factor elimination on an arbitrary additive/multiplicative
-- structure, not assuming multiplication commutes. The list enumerates the
-- internal assignments; a conditional separator table is its ordered sum.
def sumList {M : Type u} [Zero M] [Add M] : List M → M
  | [] => 0
  | x :: xs => x + sumList xs

theorem ordered_elimination {M : Type u} [Zero M] [Add M] [Mul M]
    (p s : M) (xs : List M)
    (hzeroL : p * 0 = 0) (hzeroR : (0 : M) * s = 0)
    (hL : ∀ x y : M, p * (x+y) = p*x+p*y)
    (hR : ∀ x y : M, (x+y)*s = x*s+y*s) :
    p * sumList xs * s = sumList (xs.map (fun x => p*x*s)) := by
  induction xs with
  | nil => simp [sumList,hzeroL,hzeroR]
  | cons x xs ih => simp only [sumList,List.map_cons,hL,hR,ih]

#print axioms saturate_preserves_nonalt
#print axioms split_potential
#print axioms split_node_bound
#print axioms ordered_elimination
end OrderedSeparator15
