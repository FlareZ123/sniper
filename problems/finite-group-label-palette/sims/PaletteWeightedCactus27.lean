import Std

namespace PaletteWeightedCactus27

-- The degree coordinate must be reduced modulo eight, not modulo four.
def delta (g : Fin 2) (d : Nat) : Nat :=
  if g.val = 1 ∨ d % 2 = 1 then 1 else 0

def valid (g : Fin 2) (d : Nat) (a D : Fin 4) : Prop :=
  D.val % 2 = g.val ∧ ∃ e : Fin 2,
    (a.val + d / 2 + delta g d) % 4 = (D.val + e.val) % 4

theorem valid_periodic (g : Fin 2) (d : Nat) (a D : Fin 4) :
    valid g d a D ↔ valid g (d % 8) a D := by
  have h₁ : d % 2 = d % 8 % 2 := by omega
  have h₂ : delta g d = delta g (d % 8) := by unfold delta; rw [← h₁]
  unfold valid
  constructor <;> intro ⟨h, e, he⟩ <;> refine ⟨h, e, ?_⟩ <;> omega

instance (g : Fin 2) (d : Nat) (a D : Fin 4) : Decidable (valid g d a D) := by
  unfold valid
  infer_instance

theorem unique_residue_finite : ∀ (g : Fin 2) (d : Fin 8) (a : Fin 4),
    ∃ D : Fin 4, valid g d.val a D ∧ ∀ E : Fin 4, valid g d.val a E → E = D := by
  decide

theorem unique_residue (g : Fin 2) (d : Nat) (a : Fin 4) :
    ∃ D : Fin 4, valid g d a D ∧ ∀ E : Fin 4, valid g d a E → E = D := by
  obtain ⟨D, hD, hU⟩ := unique_residue_finite g ⟨d % 8, Nat.mod_lt _ (by decide)⟩ a
  exact ⟨D, (valid_periodic g d a D).mpr hD,
    fun E hE => hU E ((valid_periodic g d a E).mp hE)⟩

-- Local set-valued relation operations used in the lower-cover induction.
abbrev Rel (α β : Type) := α → β → Prop

def sub {α β : Type} (A B : Rel α β) : Prop := ∀ i j, A i j → B i j

def comp {α β γ : Type} (A : Rel α β) (B : Rel β γ) : Rel α γ :=
  fun i k => ∃ j, A i j ∧ B j k

theorem comp_mono {α β γ : Type} {A A' : Rel α β} {B B' : Rel β γ}
    (hA : sub A A') (hB : sub B B') : sub (comp A B) (comp A' B') := by
  intro i k h
  obtain ⟨j, h₁, h₂⟩ := h
  exact ⟨j, hA i j h₁, hB j k h₂⟩

def join (A B : Rel (Fin 4) (Fin 4)) : Rel (Fin 4) (Fin 4) :=
  fun r s => ∃ i j : Fin 4, A r i ∧ B r j ∧ (i.val + j.val) % 4 = s.val

theorem join_mono {A A' B B' : Rel (Fin 4) (Fin 4)}
    (hA : sub A A') (hB : sub B B') : sub (join A B) (join A' B') := by
  intro r s h
  obtain ⟨i, j, h₁, h₂, he⟩ := h
  exact ⟨i, j, hA r i h₁, hB r j h₂, he⟩

def allowed (A : Rel (Fin 4) (Fin 4)) (a : Fin 4) (b : Nat) (r : Fin 4) : Prop :=
  ∃ s : Fin 4, A r s ∧ (a.val + b + s.val) % 4 = r.val

theorem allowed_mono {A A' : Rel (Fin 4) (Fin 4)} (hA : sub A A')
    (a : Fin 4) (b : Nat) (r : Fin 4) : allowed A a b r → allowed A' a b r := by
  intro ⟨s, hs, he⟩
  exact ⟨s, hA r s hs, he⟩

def bridge (A : Rel (Fin 4) (Fin 4)) (a : Fin 4) : Rel (Fin 4) (Fin 2) :=
  fun r x => ∃ u : Fin 4, u ≠ r ∧ allowed A a x.val u

theorem bridge_mono {A A' : Rel (Fin 4) (Fin 4)} (hA : sub A A') (a : Fin 4) :
    sub (bridge A a) (bridge A' a) := by
  intro r x h
  obtain ⟨u, hu, ha⟩ := h
  exact ⟨u, hu, allowed_mono hA a x.val u ha⟩

abbrev State := Fin 2 × Fin 4

def vertex (A : Rel (Fin 4) (Fin 4)) (a : Fin 4) : Rel State State :=
  fun i j => i.2 ≠ j.2 ∧ allowed A a (i.1.val + j.1.val) j.2

theorem vertex_mono {A A' : Rel (Fin 4) (Fin 4)} (hA : sub A A') (a : Fin 4) :
    sub (vertex A a) (vertex A' a) := by
  intro i j h
  exact ⟨h.1, allowed_mono hA a (i.1.val + j.1.val) j.2 h.2⟩

def cycle (W : Rel State State) : Rel (Fin 4) (Fin 4) :=
  fun r s => ∃ x y : Fin 2, ∃ u : Fin 4,
    W (x,r) (y,u) ∧ u ≠ r ∧ x.val + y.val = s.val

theorem cycle_mono {W W' : Rel State State} (hW : sub W W') : sub (cycle W) (cycle W') := by
  intro r s h
  obtain ⟨x, y, u, h, hne, he⟩ := h
  exact ⟨x, y, u, hW (x,r) (y,u) h, hne, he⟩

def safe (A : Rel (Fin 4) (Fin 4)) (a : Fin 4) : Prop :=
  ∃ r : Fin 4, allowed A a 0 r

theorem safe_mono {A A' : Rel (Fin 4) (Fin 4)} (hA : sub A A') (a : Fin 4) :
    safe A a → safe A' a := by
  intro ⟨r, hr⟩
  exact ⟨r, allowed_mono hA a 0 r hr⟩

#print axioms valid_periodic
#print axioms unique_residue_finite
#print axioms unique_residue
#print axioms comp_mono
#print axioms join_mono
#print axioms allowed_mono
#print axioms bridge_mono
#print axioms vertex_mono
#print axioms cycle_mono
#print axioms safe_mono

end PaletteWeightedCactus27
