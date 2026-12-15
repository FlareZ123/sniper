import Std

set_option warningAsError true

namespace CollisionGraph52

-- The complement-of-cycle argument, isolated from the additive-group
-- application. A label equality holds on every nonadjacent pair in E.
-- At most two neighbors and no square force any nonconstant labeling on
-- at least three vertices to have exactly three vertices around one center.
theorem triple_of_nonconstant {V B : Type} (E : V → Prop) (adj : V → V → Prop)
    (label : V → B)
    (symm : ∀ a b, adj a b → adj b a)
    (degreeTwo : ∀ a b c d, adj a b → adj a c → adj a d → b = c ∨ b = d ∨ c = d)
    (noSquare : ∀ a b c d, a ≠ c → b ≠ d → a ≠ b → a ≠ d → c ≠ b → c ≠ d →
      adj a b → adj a d → adj c b → adj c d → False)
    (equalOnNonedge : ∀ a b, E a → E b → ¬adj a b → label a = label b)
    (three : ∃ a b c, E a ∧ E b ∧ E c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c)
    (different : ∃ a b, E a ∧ E b ∧ label a ≠ label b) :
    ∃ a b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ adj b a ∧ adj b c ∧
      (∀ x, E x ↔ x = a ∨ x = b ∨ x = c) := by
  classical
  obtain ⟨a,b,ha,hb,hab⟩ := different
  have ane : a ≠ b := fun h => hab (congrArg label h)
  have ab : adj a b := by
    by_cases h : adj a b
    · exact h
    · exact False.elim (hab (equalOnNonedge a b ha hb h))
  have cross : ∀ x y, E x → E y → label x = label a → label y ≠ label a → adj x y := by
    intro x y hx hy hx' hy'
    by_cases h : adj x y
    · exact h
    · exact False.elim (hy' ((equalOnNonedge x y hx hy h).symm.trans hx'))
  have other : ∃ c, E c ∧ c ≠ a ∧ c ≠ b := by
    obtain ⟨u,v,w,hu,hv,hw,uv,uw,vw⟩ := three
    by_cases ua : u = a
    · by_cases va : v = a
      · exact False.elim (uv (ua.trans va.symm))
      · by_cases vb : v = b
        · exact ⟨w,hw,fun wa => uw (ua.trans wa.symm),fun wb => vw (vb.trans wb.symm)⟩
        · exact ⟨v,hv,va,vb⟩
    · by_cases ub : u = b
      · by_cases va : v = a
        · exact ⟨w,hw,fun wa => vw (va.trans wa.symm),fun wb => uw (ub.trans wb.symm)⟩
        · exact ⟨v,hv,va,fun vb => uv (ub.trans vb.symm)⟩
      · exact ⟨u,hu,ua,ub⟩
  obtain ⟨c,hc,cna,cnb⟩ := other
  by_cases ca : label c = label a
  · have cb : adj c b := cross c b hc hb ca (Ne.symm hab)
    refine ⟨a,b,c,ane,Ne.symm cna,Ne.symm cnb,symm a b ab,symm c b cb,?_⟩
    intro x
    constructor
    · intro hx
      by_cases xa : label x = label a
      · have xb : adj x b := cross x b hx hb xa (Ne.symm hab)
        rcases degreeTwo b a c x (symm a b ab) (symm c b cb) (symm x b xb) with h|h|h
        · exact False.elim (cna h.symm)
        · exact Or.inl h.symm
        · exact Or.inr (Or.inr h.symm)
      · by_cases xb : x = b
        · exact Or.inr (Or.inl xb)
        · have ax : adj a x := cross a x ha hx rfl xa
          have cx : adj c x := cross c x hc hx ca xa
          have nax : a ≠ x := fun h => xa (congrArg label h.symm)
          have ncx : c ≠ x := fun h => xa ((congrArg label h.symm).trans ca)
          exact False.elim (noSquare a b c x (Ne.symm cna) (Ne.symm xb) ane nax cnb ncx ab ax cb cx)
    · rintro (rfl|rfl|rfl)
      · exact ha
      · exact hb
      · exact hc
  · have ac : adj a c := cross a c ha hc rfl ca
    refine ⟨b,a,c,Ne.symm ane,Ne.symm cnb,Ne.symm cna,ab,ac,?_⟩
    intro x
    constructor
    · intro hx
      by_cases xa : label x = label a
      · by_cases ex : x = a
        · exact Or.inr (Or.inl ex)
        · have xb : adj x b := cross x b hx hb xa (Ne.symm hab)
          have xc : adj x c := cross x c hx hc xa ca
          have nxb : x ≠ b := fun h => hab (xa.symm.trans (congrArg label h))
          have nxc : x ≠ c := fun h => ca ((congrArg label h.symm).trans xa)
          exact False.elim (noSquare a b x c (Ne.symm ex) (Ne.symm cnb) ane (Ne.symm cna) nxb nxc ab ac xb xc)
      · have ax : adj a x := cross a x ha hx rfl xa
        rcases degreeTwo a b c x ab ac ax with h|h|h
        · exact False.elim (cnb h.symm)
        · exact Or.inl h.symm
        · exact Or.inr (Or.inr h.symm)
    · rintro (rfl|rfl|rfl)
      · exact hb
      · exact ha
      · exact hc

-- Cyclic adjacency on bounded natural residues, including the wrap edge.
def cycleAdj {n : Nat} (a b : Fin n) : Prop :=
  a.val + 1 = b.val ∨ b.val + 1 = a.val ∨
    (a.val + 1 = n ∧ b.val = 0) ∨ (b.val + 1 = n ∧ a.val = 0)

theorem cycleSymm {n : Nat} (a b : Fin n) : cycleAdj a b → cycleAdj b a := by
  unfold cycleAdj
  intro h
  rcases h with h|h|h|h
  · exact Or.inr (Or.inl h)
  · exact Or.inl h
  · exact Or.inr (Or.inr (Or.inr h))
  · exact Or.inr (Or.inr (Or.inl h))

theorem cycleDegreeTwo {n : Nat} (a b c d : Fin n) :
    cycleAdj a b → cycleAdj a c → cycleAdj a d → b = c ∨ b = d ∨ c = d := by
  have ba := b.isLt
  have ca := c.isLt
  have da := d.isLt
  have aa := a.isLt
  simp only [cycleAdj, Fin.ext_iff]
  omega

theorem cycleNoSquare {n : Nat} (hn : 5 ≤ n) (a b c d : Fin n) :
    a ≠ c → b ≠ d → a ≠ b → a ≠ d → c ≠ b → c ≠ d →
    cycleAdj a b → cycleAdj a d → cycleAdj c b → cycleAdj c d → False := by
  have aa := a.isLt
  have ba := b.isLt
  have ca := c.isLt
  have da := d.isLt
  simp only [cycleAdj, ne_eq, Fin.ext_iff]
  omega

theorem cycle_triple {n : Nat} (hn : 5 ≤ n) {B : Type} (E : Fin n → Prop) (label : Fin n → B)
    (equalOnNonedge : ∀ a b, E a → E b → ¬cycleAdj a b → label a = label b)
    (three : ∃ a b c, E a ∧ E b ∧ E c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c)
    (different : ∃ a b, E a ∧ E b ∧ label a ≠ label b) :
    ∃ a b c, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ cycleAdj b a ∧ cycleAdj b c ∧
      (∀ x, E x ↔ x = a ∨ x = b ∨ x = c) :=
  triple_of_nonconstant E cycleAdj label cycleSymm cycleDegreeTwo (cycleNoSquare hn)
    equalOnNonedge three different

#print axioms triple_of_nonconstant
#print axioms cycleSymm
#print axioms cycleDegreeTwo
#print axioms cycleNoSquare
#print axioms cycle_triple
end CollisionGraph52
