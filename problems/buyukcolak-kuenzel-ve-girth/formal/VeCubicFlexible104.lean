import Std

namespace VeCubicFlexible104

-- The two selected vertices in the rotation whose unique hole is i.
def distance (i j : Fin 7) : Nat :=
  min ((i.val + 7 - j.val) % 7) ((j.val + 7 - i.val) % 7)
def selected (hole v : Fin 7) : Bool := distance hole v == 2

theorem select_dist_three (i j : Fin 7) : distance i j = 3 ↔
    ∃ h : Fin 7, selected h i = true ∧ selected h j = true ∧ i ≠ j := by
  revert i j
  decide

theorem dist_two_hole : ∀ i j : Fin 7, distance i j = 2 → selected i j = true := by decide

theorem three_boundary_positions : ∀ a b c : Fin 7,
    distance a b ≥ 2 → distance a c ≥ 2 → distance b c ≥ 2 →
    ((selected a b = true ∧ selected a c = true) ∨
     (selected b a = true ∧ selected b c = true) ∨
     (selected c a = true ∧ selected c b = true)) := by decide

theorem rotation_overlap : ∀ i j : Fin 7, distance i j = 3 →
    (∃ t : Fin 7, selected i t = true ∧ selected j t = true) ∧
    (∃ t : Fin 7, selected i t = true ∧ selected j t = false) := by decide

inductive Activity where
  | one : Bool → Activity
  | two : Activity
  deriving DecidableEq

def hits (a : Activity) (i : Bool) : Prop :=
  match a with
  | .one j => j = i
  | .two => True

variable {C : Type} (act : C → Activity) (link : C → C → Prop)

-- Saturation means that three distinct centers at a hole exhaust its neighbors.
def Saturation : Prop := ∀ (i : Bool) (a b c : C),
  a ≠ b → a ≠ c → b ≠ c → hits (act a) i → hits (act b) i → hits (act c) i →
  ∀ d, hits (act d) i → d = a ∨ d = b ∨ d = c

def OnePartner : Prop := ∀ c i, act c = .one i →
  ∃ d, d ≠ c ∧ link c d ∧ act d = .one i

def TwoPartners : Prop := ∀ c, act c = .two →
  ∃ d e, d ≠ c ∧ e ≠ c ∧ d ≠ e ∧ link c d ∧ link c e

def NoTriangle : Prop := ∀ a b c, a ≠ b → a ≠ c → b ≠ c →
  link a b → link a c → link b c → False

theorem double_double_impossible
    (sat : Saturation act) (tp : TwoPartners act link)
    (tri : NoTriangle link)
    {v h k : C} (vh : v ≠ h) (vk : v ≠ k) (hk : h ≠ k)
    (lh : link v h) (lk : link v k)
    (av : act v = .two) (ah : act h = .two) (ak : act k = .two) : False := by
  obtain ⟨d,e,dh,eh,de,hd,he⟩ := tp h ah
  have sat0 := sat false v h k vh vk hk (by simp [av,hits]) (by simp [ah,hits]) (by simp [ak,hits])
  -- Every eligible partner of h must hit at least one of the two holes.
  have all : ∀ x : C, x = v ∨ x = h ∨ x = k := by
    intro x
    cases hx : act x with
    | two => exact sat0 x (by simp [hx,hits])
    | one i =>
      exact sat i v h k vh vk hk (by simp [av,hits]) (by simp [ah,hits]) (by simp [ak,hits]) x (by simp [hx,hits])
  have dk : d = k ∨ e = k := by
    rcases all d with dv|dh'|dk
    · rcases all e with ev|eh'|ek
      · exact False.elim (de (dv.trans ev.symm))
      · exact False.elim (eh eh')
      · exact Or.inr ek
    · exact False.elim (dh dh')
    · exact Or.inl dk
  rcases dk with hdk|hek
  · subst d; exact tri v h k vh vk hk lh lk hd
  · subst e; exact tri v h k vh vk hk lh lk he

theorem double_tight_impossible
    (sat : Saturation act) (op : OnePartner act link)
    {v h k : C} (vh : v ≠ h) (vk : v ≠ k) (hk : h ≠ k)
    (av : act v = .two) (ah : act h = .two) {i : Bool} (ak : act k = .one i) : False := by
  obtain ⟨d,dk,_,ad⟩ := op k i ak
  rcases sat i v h k vh vk hk (by simp [av,hits]) (by simp [ah,hits]) (by simp [ak,hits]) d (by simp [ad,hits]) with dv|dh|dk'
  · subst d; rw [av] at ad; contradiction
  · subst d; rw [ah] at ad; contradiction
  · exact dk dk'

theorem tight_same_impossible
    (sat : Saturation act) (op : OnePartner act link)
    (tri : NoTriangle link)
    {v h k : C} (vh : v ≠ h) (vk : v ≠ k) (hk : h ≠ k)
    (lh : link v h) (lk : link v k)
    (av : act v = .two) {i : Bool} (ah : act h = .one i) (ak : act k = .one i) : False := by
  obtain ⟨d,dh,hd,ad⟩ := op h i ah
  rcases sat i v h k vh vk hk (by simp [av,hits]) (by simp [ah,hits]) (by simp [ak,hits]) d (by simp [ad,hits]) with dv|dh'|dk
  · subst d; rw [av] at ad; contradiction
  · exact dh dh'
  · subst d; exact tri v h k vh vk hk lh lk hd

theorem double_neighbors_split
    (sat : Saturation act) (op : OnePartner act link) (tp : TwoPartners act link)
    (tri : NoTriangle link)
    {v h k : C} (vh : v ≠ h) (vk : v ≠ k) (hk : h ≠ k)
    (lh : link v h) (lk : link v k) (av : act v = .two) :
    (act h = .one false ∧ act k = .one true) ∨ (act h = .one true ∧ act k = .one false) := by
  cases ah : act h with
  | two =>
    cases ak : act k with
    | two => exact False.elim (double_double_impossible act link sat tp tri vh vk hk lh lk av ah ak)
    | one i => exact False.elim (double_tight_impossible act link sat op vh vk hk av ah ak)
  | one i =>
    cases ak : act k with
    | two => exact False.elim (double_tight_impossible act link sat op vk vh (Ne.symm hk) av ak ah)
    | one j =>
      cases i <;> cases j
      · exact False.elim (tight_same_impossible act link sat op tri vh vk hk lh lk av ah ak)
      · exact Or.inl ⟨rfl,rfl⟩
      · exact Or.inr ⟨rfl,rfl⟩
      · exact False.elim (tight_same_impossible act link sat op tri vh vk hk lh lk av ah ak)

#print axioms select_dist_three
#print axioms dist_two_hole
#print axioms three_boundary_positions
#print axioms rotation_overlap
#print axioms double_double_impossible
#print axioms double_tight_impossible
#print axioms tight_same_impossible
#print axioms double_neighbors_split
end VeCubicFlexible104
