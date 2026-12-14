import Std

namespace MPFRectangleCritic

variable {X Y : Type} (F : X → X → Prop) (G : Y → Y → Prop)
variable (A : X → Prop) (B : Y → Prop)

def keep (x : X × Y) : Prop := ¬ (A x.1 ∧ B x.2)
def red (x z : X × Y) : Prop := F x.1 z.1 ∧ x.2 = z.2
def blue (z y : X × Y) : Prop := z.1 = y.1 ∧ G z.2 y.2
def target (x y : X × Y) : Prop := F x.1 y.1 ∧ G x.2 y.2
def witness (x y z : X × Y) : Prop := keep A B z ∧ red F x z ∧ blue G z y

-- The literal retained witnesses, including uniqueness, not a surrogate count.
theorem witness_iff (x y z : X × Y) :
    witness F G A B x y z ↔
      z = (y.1, x.2) ∧ target F G x y ∧ keep A B (y.1, x.2) := by
  rcases x with ⟨i,j⟩
  rcases y with ⟨k,l⟩
  rcases z with ⟨p,q⟩
  constructor
  · rintro ⟨hz, ⟨hf, he⟩, ⟨he', hg⟩⟩
    dsimp at he he' hf hg hz
    subst p; subst q
    exact ⟨rfl, ⟨hf,hg⟩, hz⟩
  · rintro ⟨he, ht, hk⟩
    cases he
    exact ⟨hk, ⟨ht.1,rfl⟩, ⟨rfl,ht.2⟩⟩

theorem unique_witness (x y z w : X × Y)
    (hz : witness F G A B x y z) (hw : witness F G A B x y w) : z = w := by
  exact ((witness_iff F G A B x y z).mp hz).1.trans
    ((witness_iff F G A B x y w).mp hw).1.symm

theorem exists_witness_iff (x y : X × Y) :
    (∃ z, witness F G A B x y z) ↔ target F G x y ∧ keep A B (y.1,x.2) := by
  constructor
  · rintro ⟨z,hz⟩
    exact ((witness_iff F G A B x y z).mp hz).2
  · rintro ⟨ht,hk⟩
    exact ⟨(y.1,x.2), (witness_iff F G A B x y _).mpr ⟨rfl,ht,hk⟩⟩

-- Since no entry has more than one witness, this predicate is exactly
-- disagreement of the integer product entry with the 0/1 target entry.
def error (x y : X × Y) : Prop :=
    (target F G x y ∧ ¬ ∃ z, witness F G A B x y z) ∨
    (¬ target F G x y ∧ ∃ z, witness F G A B x y z)

theorem error_iff_cut (x y : X × Y) (hx : keep A B x) (hy : keep A B y) :
    error F G A B x y ↔
      F x.1 y.1 ∧ ¬ A x.1 ∧ A y.1 ∧
      G x.2 y.2 ∧ B x.2 ∧ ¬ B y.2 := by
  classical
  constructor
  · intro he
    rcases he with ⟨ht, hn⟩ | ⟨hnt, he⟩
    · have hnot : ¬ keep A B (y.1,x.2) := by
        intro h
        exact hn ((exists_witness_iff F G A B x y).mpr ⟨ht,h⟩)
      have hab : A y.1 ∧ B x.2 := Classical.byContradiction hnot
      exact ⟨ht.1, fun h => hx ⟨h,hab.2⟩, hab.1, ht.2, hab.2,
        fun h => hy ⟨hab.1,h⟩⟩
    · exact False.elim (hnt ((exists_witness_iff F G A B x y).mp he).1)
  · rintro ⟨hf,hna,ha,hg,hb,hnb⟩
    exact Or.inl ⟨⟨hf,hg⟩, fun h =>
      ((exists_witness_iff F G A B x y).mp h).2 ⟨ha,hb⟩⟩

-- The cuts are directed complement-to-inside for F, inside-to-complement for G.
theorem unique_bridge_error (fo fi : X) (gi go : Y)
    (hfo : ¬ A fo) (hfi : A fi) (hgi : B gi) (hgo : ¬ B go)
    (hf : F fo fi) (hg : G gi go)
    (cutF : ∀ i j, F i j → ¬ A i → A j → i = fo ∧ j = fi)
    (cutG : ∀ i j, G i j → B i → ¬ B j → i = gi ∧ j = go)
    (x y : X × Y) (hx : keep A B x) (hy : keep A B y) :
    error F G A B x y ↔ x = (fo,gi) ∧ y = (fi,go) := by
  rw [error_iff_cut F G A B x y hx hy]
  constructor
  · rintro ⟨hf',hna,ha,hg',hb,hnb⟩
    obtain ⟨h1,h2⟩ := cutF _ _ hf' hna ha
    obtain ⟨h3,h4⟩ := cutG _ _ hg' hb hnb
    exact ⟨Prod.ext h1 h3, Prod.ext h2 h4⟩
  · rintro ⟨rfl,rfl⟩
    exact ⟨hf,hfo,hfi,hg,hgi,hgo⟩

theorem bridge_error_exists (fo fi : X) (gi go : Y)
    (hfo : ¬ A fo) (hfi : A fi) (hgi : B gi) (hgo : ¬ B go)
    (hf : F fo fi) (hg : G gi go) :
    keep A B (fo,gi) ∧ keep A B (fi,go) ∧ error F G A B (fo,gi) (fi,go) := by
  have hx : keep A B (fo,gi) := fun h => hfo h.1
  have hy : keep A B (fi,go) := fun h => hgo h.2
  exact ⟨hx,hy,(error_iff_cut F G A B _ _ hx hy).mpr ⟨hf,hfo,hfi,hg,hgi,hgo⟩⟩

#print axioms witness_iff
#print axioms unique_witness
#print axioms exists_witness_iff
#print axioms error_iff_cut
#print axioms unique_bridge_error
#print axioms bridge_error_exists

end MPFRectangleCritic
