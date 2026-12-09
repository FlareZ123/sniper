import Std

namespace PalettePairedEar45

set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Offset := Fin 4

def alternate (a : Offset) : Offset := ⟨3-a.val, by omega⟩
def change (a : Offset) (x : Bool) : Offset := if x then alternate a else a
-- Orbit {0,3} or {1,2}; side records lower/higher numerical member.
def orbit (a : Offset) : Bool := decide (a.val = 1 ∨ a.val = 2)
def side (a : Offset) : Bool := decide (2 ≤ a.val)

theorem alternate_involution : ∀ a : Offset, alternate (alternate a) = a := by decide

theorem alternate_orbit : ∀ a : Offset, orbit (alternate a) = orbit a := by decide

theorem alternate_side : ∀ a : Offset, side (alternate a) = !(side a) := by decide

theorem exact_comparison : ∀ (a b : Offset) (x y : Bool),
    change a x ≠ change b y ↔
      orbit a ≠ orbit b ∨
        xor x y = !(xor (side a) (side b)) := by decide

theorem shared_variable : ∀ (a b : Offset) (x : Bool),
    change a x ≠ change b x ↔ a ≠ b := by decide

theorem lower_or_upper : ∀ (d : Fin 4) (e : Bool), d.val % 2 = 1 →
    let lower : Offset := ⟨(d.val+2)%4, by omega⟩
    let upper : Offset := ⟨(d.val+3)%4, by omega⟩
    change lower e = if e then upper else lower := by decide

theorem two_row_lock : ∀ (d1 d2 : Fin 4) (x y : Bool),
    d1.val % 2 = 1 → d2.val % 2 = 1 →
    let a : Offset := ⟨(d1.val+2)%4, by omega⟩
    let b : Offset := ⟨(d2.val+2)%4, by omega⟩
    change a x = change b y ↔ d1 = d2 ∧ x = y := by decide

theorem bxor_comm : ∀ x y : Bool, xor x y = xor y x := by decide

def SameSupport (a b c d : Nat) : Prop :=
  (a=c ∧ b=d) ∨ (a=d ∧ b=c)

def realizes (z : Nat → Bool) (a b : Nat) (s : Bool) : Prop :=
  xor (z a) (z b) = s

theorem private_endpoint (a b c d : Nat) (hab : a ≠ b)
    (h : ¬ SameSupport a b c d) :
    ∃ u, (u=a ∨ u=b) ∧ u≠c ∧ u≠d := by
  by_cases ha : a=c ∨ a=d
  · by_cases hb : b=c ∨ b=d
    · exfalso
      rcases ha with ha | ha <;> rcases hb with hb | hb
      · exact hab (ha.trans hb.symm)
      · exact h (Or.inl ⟨ha,hb⟩)
      · exact h (Or.inr ⟨ha,hb⟩)
      · exact hab (ha.trans hb.symm)
    · exact ⟨b,Or.inr rfl,fun hb' => hb (Or.inl hb'),fun hb' => hb (Or.inr hb')⟩
  · exact ⟨a,Or.inl rfl,fun ha' => ha (Or.inl ha'),fun ha' => ha (Or.inr ha')⟩

theorem support_symm (a b c d : Nat) : SameSupport a b c d ↔ SameSupport c d a b := by
  constructor <;> intro h <;> rcases h with h | h
  · exact Or.inl ⟨h.1.symm,h.2.symm⟩
  · exact Or.inr ⟨h.2.symm,h.1.symm⟩
  · exact Or.inl ⟨h.1.symm,h.2.symm⟩
  · exact Or.inr ⟨h.2.symm,h.1.symm⟩

theorem one_private (a b u : Nat) (hab : a≠b) (hu : u=a ∨ u=b)
    (s : Bool) : realizes (fun i => if i=u then s else false) a b s := by
  rcases hu with hu | hu
  · subst u
    simp [realizes,Ne.symm hab]
  · subst u
    simp [realizes,hab]

-- If the supports differ, one private variable on each side suffices.
theorem distinct_support_two (a b c d : Nat) (hab : a≠b) (hcd : c≠d)
    (h : ¬ SameSupport a b c d) (s t : Bool) :
    ∃ u v, ∃ z : Nat → Bool,
      (∀ i, z i = (if i=u then s else if i=v then t else false)) ∧
      realizes z a b s ∧ realizes z c d t := by
  obtain ⟨u,hu,huc,hud⟩ := private_endpoint a b c d hab h
  have h' : ¬ SameSupport c d a b := fun h'' => h ((support_symm a b c d).mpr h'')
  obtain ⟨v,hv,hva,hvb⟩ := private_endpoint c d a b hcd h'
  let z : Nat → Bool := fun i => if i=u then s else if i=v then t else false
  refine ⟨u,v,z,fun _ => rfl,?_ ,?_⟩
  · have hza : z a = (if a=u then s else false) := by simp [z,Ne.symm hva]
    have hzb : z b = (if b=u then s else false) := by simp [z,Ne.symm hvb]
    unfold realizes
    rw [hza,hzb]
    exact one_private a b u hab hu s
  · have hzc : z c = (if c=v then t else false) := by simp [z,Ne.symm huc]
    have hzd : z d = (if d=v then t else false) := by simp [z,Ne.symm hud]
    unfold realizes
    rw [hzc,hzd]
    exact one_private c d v hcd hv t

theorem equal_support (a b c d : Nat) (h : SameSupport a b c d)
    (z : Nat → Bool) : xor (z a) (z b) = xor (z c) (z d) := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · rw [h1,h2]
  · rw [h1,h2,bxor_comm (z d) (z c)]

-- Exact compatibility of two affine xor equations; the witness can be
-- chosen with at most two nonzero variables (one when supports coincide).
theorem two_equations_iff (a b c d : Nat) (hab : a≠b) (hcd : c≠d) (s t : Bool) :
    (∃ z : Nat → Bool, realizes z a b s ∧ realizes z c d t) ↔
      (¬ SameSupport a b c d ∨ s=t) := by
  constructor
  · rintro ⟨z,h1,h2⟩
    by_cases h : SameSupport a b c d
    · right
      exact h1.symm.trans ((equal_support a b c d h z).trans h2)
    · exact Or.inl h
  · intro h
    by_cases hs : SameSupport a b c d
    · have hst : s=t := h.resolve_left (fun hn => hn hs)
      let z : Nat → Bool := fun i => if i=a then s else false
      have h1 : realizes z a b s := one_private a b a hab (Or.inl rfl) s
      refine ⟨z,h1,?_⟩
      unfold realizes at *
      rw [← equal_support a b c d hs z,h1,hst]
    · obtain ⟨u,v,z,hz,h1,h2⟩ := distinct_support_two a b c d hab hcd hs s t
      exact ⟨z,h1,h2⟩

-- The two cross-splicings of two disjoint matched pairs have no common
-- introduced pair. Thus any previously unmatched adjacency cannot be
-- introduced by both splice choices.
def pairEq (a b c d : Nat) : Prop := SameSupport a b c d

theorem cross_disjoint (a b c d u v : Nat)
    (hab : a≠b) (hac : a≠c) (had : a≠d)
    (hbc : b≠c) (hbd : b≠d) (hcd : c≠d) :
    ¬ ((pairEq u v a c ∨ pairEq u v b d) ∧
       (pairEq u v a d ∨ pairEq u v b c)) := by
  intro h
  unfold pairEq SameSupport at h
  rcases h with ⟨h1,h2⟩
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;>
    rcases h1 with ⟨h1,h2'⟩ | ⟨h1,h2'⟩ <;>
    rcases h2 with ⟨h3,h4⟩ | ⟨h3,h4⟩ <;> omega

#print axioms alternate_involution
#print axioms alternate_orbit
#print axioms alternate_side
#print axioms exact_comparison
#print axioms shared_variable
#print axioms lower_or_upper
#print axioms two_row_lock
#print axioms private_endpoint
#print axioms support_symm
#print axioms one_private
#print axioms distinct_support_two
#print axioms equal_support
#print axioms two_equations_iff
#print axioms cross_disjoint

end PalettePairedEar45
