import Std

/-! Independent graph-theoretic gateway reduction. Local is already the
reflexive/transitive within-region reachability relation. Each literal cross
move is replaceable by Local-to-X, a canonical X-to-E edge, Local-from-E.
The mathematical lift and clipping proof supplies these hypotheses. -/
namespace Gateway22
universe u v
variable {V : Type u} {I : Type v}

inductive Walk (step : V → V → Prop) : V → V → Prop where
  | refl (a : V) : Walk step a a
  | tail {a b c : V} : Walk step a b → step b c → Walk step a c

theorem Walk.trans {step : V → V → Prop} {a b c : V}
    (hab : Walk step a b) (hbc : Walk step b c) : Walk step a c := by
  induction hbc with
  | refl => exact hab
  | tail _ h ih => exact Walk.tail ih h

def iterate (pred : I → I) : Nat → I → I
  | 0, i => i
  | n+1, i => iterate pred n (pred i)

structure Model (V : Type u) (I : Type v) where
  reg : V → I
  pred : I → I
  lo : I → V
  hi : I → V
  entry : I → V
  exit : I → V
  loc : V → V → Prop
  gate : I → Prop
  local_refl : ∀ a, loc a a
  local_trans : ∀ {a b c}, loc a b → loc b c → loc a c
  local_region : ∀ {a b}, loc a b → reg a = reg b
  reg_lo : ∀ i, reg (lo i) = i
  reg_hi : ∀ i, reg (hi i) = i
  reg_entry : ∀ i, reg (entry i) = i
  reg_exit : ∀ i, reg (exit i) = i
  from_lo : ∀ a, loc (lo (reg a)) a
  to_hi : ∀ a, loc a (hi (reg a))

namespace Model
variable (M : Model V I)

def Step (a b : V) : Prop := M.loc a b ∨
    ∃ i, M.gate i ∧ a = M.exit i ∧ b = M.entry (M.pred i)

def Strong : Prop := ∀ a b, Walk M.Step a b

def Good (i : I) : Prop := M.gate i ∧ M.loc (M.hi i) (M.exit i) ∧
  M.loc (M.entry i) (M.lo i)

theorem localWalk {a b : V} (h : M.loc a b) : Walk M.Step a b :=
  Walk.tail (Walk.refl a) (Or.inl h)

theorem gateWalk {i : I} (h : M.gate i) :
    Walk M.Step (M.exit i) (M.entry (M.pred i)) :=
  Walk.tail (Walk.refl _) (Or.inr ⟨i,h,rfl,rfl⟩)

-- Exact modeling bridge: adding arbitrary literal crossings that have the
-- required canonical factorization does not change reachability.
theorem literal_to_canonical {edge : V → V → Prop}
    (factor : ∀ {a b}, edge a b → M.loc a b ∨
      ∃ i, M.gate i ∧ M.loc a (M.exit i) ∧ M.loc (M.entry (M.pred i)) b)
    {a b : V} (h : Walk edge a b) : Walk M.Step a b := by
  induction h with
  | refl => exact Walk.refl _
  | tail _ hab ih =>
    rcases factor hab with hl | ⟨i,hg,hx,he⟩
    · exact ih.trans (M.localWalk hl)
    · exact ((ih.trans (M.localWalk hx)).trans (M.gateWalk hg)).trans (M.localWalk he)

theorem canonical_to_literal {edge : V → V → Prop}
    (hl : ∀ {a b}, M.loc a b → Walk edge a b)
    (hg : ∀ {i}, M.gate i → edge (M.exit i) (M.entry (M.pred i)))
    {a b : V} (h : Walk M.Step a b) : Walk edge a b := by
  induction h with
  | refl => exact Walk.refl _
  | tail _ hs ih =>
    rcases hs with hs | ⟨i,hg',rfl,rfl⟩
    · exact ih.trans (hl hs)
    · exact Walk.tail ih (hg hg')

-- A path starting at the high state either stays locally attainable or
-- has already enabled the canonical first departure from its region.
theorem first_departure (i : I) {a : V} (h : Walk M.Step (M.hi i) a) :
    (M.loc (M.hi i) a ∧ M.reg a = i) ∨
    (M.gate i ∧ M.loc (M.hi i) (M.exit i)) := by
  induction h with
  | refl => exact Or.inl ⟨M.local_refl _,M.reg_hi i⟩
  | tail _ hs ih =>
    rcases ih with ⟨hl,hr⟩ | he
    · rcases hs with hs | ⟨j,hg,hx,hy⟩
      · exact Or.inl ⟨M.local_trans hl hs,(M.local_region hs).symm.trans hr⟩
      · have hj : j = i := by rw [hx,M.reg_exit] at hr; exact hr
        subst j
        exact Or.inr ⟨hg,hx ▸ hl⟩
    · exact Or.inr he

-- A path from a canonical entry that returns to the same region cannot
-- improve its local reachability: the last arrival is that entry again.
theorem entry_return (i : I) {a : V} (h : Walk M.Step (M.entry i) a) :
    M.reg a = i → M.loc (M.entry i) a := by
  induction h with
  | refl => intro _; exact M.local_refl _
  | tail _ hs ih =>
    intro hr
    rcases hs with hs | ⟨j,_,_,hy⟩
    · exact M.local_trans (ih ((M.local_region hs).trans hr)) hs
    · have hji : M.pred j = i := by rw [hy,M.reg_entry] at hr; exact hr
      rw [hy,hji]
      exact M.local_refl _

theorem good_entry_step (i : I) (h : M.Good i) :
    Walk M.Step (M.entry i) (M.entry (M.pred i)) := by
  have hmid : M.loc (M.lo i) (M.hi i) := by
    have z := M.from_lo (M.hi i)
    rw [M.reg_hi] at z
    exact z
  exact (M.localWalk (M.local_trans (M.local_trans h.2.2 hmid) h.2.1)).trans
    (M.gateWalk h.1)

theorem good_orbit (allGood : ∀ i, M.Good i) (n : Nat) (i : I) :
    Walk M.Step (M.entry i) (M.entry (iterate M.pred n i)) := by
  induction n generalizing i with
  | zero => exact Walk.refl _
  | succ n ih => exact (M.good_entry_step i (allGood i)).trans (ih (M.pred i))

theorem strong_of_good (orbit : ∀ i j, ∃ n, iterate M.pred n i = j)
    (allGood : ∀ i, M.Good i) : M.Strong := by
  intro a b
  let i := M.reg a
  let j := M.reg b
  have hi := allGood i
  have hj := allGood j
  have hstart := M.localWalk (M.local_trans (M.to_hi a) hi.2.1)
  have he := hstart.trans (M.gateWalk hi.1)
  obtain ⟨n,hn⟩ := orbit (M.pred i) j
  have hp := M.good_orbit allGood n (M.pred i)
  rw [hn] at hp
  have hend := M.localWalk (M.local_trans hj.2.2 (M.from_lo b))
  exact (he.trans hp).trans hend

theorem good_of_strong (other : ∀ i : I, ∃ j : I, j ≠ i)
    (strong : M.Strong) (i : I) : M.Good i := by
  obtain ⟨j,hj⟩ := other i
  rcases M.first_departure i (strong (M.hi i) (M.hi j)) with h | h
  · exact False.elim (hj ((M.reg_hi j).symm.trans h.2))
  · exact ⟨h.1,h.2,M.entry_return i (strong (M.entry i) (M.lo i)) (M.reg_lo i)⟩

-- For two or more regions with the predecessor orbit covering all regions,
-- exactly two local reachability tests and one gate test per region suffice.
theorem strong_iff_linear (orbit : ∀ i j, ∃ n, iterate M.pred n i = j)
    (other : ∀ i : I, ∃ j : I, j ≠ i) : M.Strong ↔ ∀ i, M.Good i :=
  ⟨M.good_of_strong other,M.strong_of_good orbit⟩

-- One region: a locally strong graph needs no boundary crossing at all.
theorem strong_iff_single (i : I) (one : ∀ j : I, j = i) :
    M.Strong ↔ M.loc (M.hi i) (M.lo i) ∨ M.Good i := by
  constructor
  · intro hs
    rcases M.first_departure i (hs (M.hi i) (M.lo i)) with h | h
    · exact Or.inl h.1
    · exact Or.inr ⟨h.1,h.2,M.entry_return i (hs (M.entry i) (M.lo i)) (M.reg_lo i)⟩
  · intro h a b
    have ha := M.to_hi a
    rw [one (M.reg a)] at ha
    have hb := M.from_lo b
    rw [one (M.reg b)] at hb
    rcases h with h | h
    · exact M.localWalk (M.local_trans (M.local_trans ha h) hb)
    · have hg := M.gateWalk h.1
      rw [one (M.pred i)] at hg
      exact ((M.localWalk (M.local_trans ha h.2.1)).trans hg).trans
        (M.localWalk (M.local_trans h.2.2 hb))

#print axioms literal_to_canonical
#print axioms canonical_to_literal
#print axioms strong_iff_linear
#print axioms strong_iff_single
end Model
end Gateway22
