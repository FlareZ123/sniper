import Std

/-! Core geometric and arithmetic invariants for the reverse-anchor
scoped-factor transfer. These are local lemmas, not the whole compiler. -/
namespace PQReverseAnchor55

def Edge (h e : Nat → Nat) (u v : Nat) : Prop :=
  u < v ∧ v ≤ e u ∧ h u < h v

theorem crossing (h e : Nat → Nat) {a b c d : Nat}
    (hab : a < b) (hbc : b < c) (hcd : c < d)
    (hac : Edge h e a c) (hbd : Edge h e b d) :
    Edge h e a b ∨ Edge h e b c := by
  rcases hac with ⟨_, hacE, hacH⟩
  rcases hbd with ⟨_, hbdE, _⟩
  by_cases q : h a < h b
  · exact Or.inl ⟨hab, by omega, q⟩
  · exact Or.inr ⟨hbc, by omega, by omega⟩

theorem covering_left_high (h e : Nat → Nat) {a b c : Nat}
    (hab : a < b) (hbc : b < c) (hac : Edge h e a c)
    (noab : ¬ Edge h e a b) (distinct : h a ≠ h b) : h b < h a := by
  rcases hac with ⟨_, hacE, _⟩
  by_cases q : h a < h b
  · exact False.elim (noab ⟨hab, by omega, q⟩)
  · omega

theorem suffix_pin (h e : Nat → Nat) {u v θ M : Nat}
    (huv : u < v) (hv : θ < h v) (hu : h u ≤ θ)
    (hreach : v ≤ M) (hmax : M = e u) : Edge h e u v := by
  exact ⟨huv, by omega, by omega⟩

theorem forgotten (h e : Nat → Nat) {u v m M : Nat}
    (hmin : m ≤ v) (hcut : M < m) (hend : e u ≤ M) :
    ¬ Edge h e u v := by
  intro he
  exact (by omega : ¬ v ≤ e u) he.2.1

theorem live_nested_impossible (h e : Nat → Nat) {a b u θ M : Nat}
    (hau : u < a) (hba : h b < h a) (habove : θ < h b)
    (hacross : a ≤ M) (hstem : h u ≤ θ) (hend : M = e u) :
    Edge h e u a := by
  exact suffix_pin h e hau (by omega) hstem hacross hend

theorem emission_partition {v oldM newM : Nat} (mono : newM ≤ oldM) :
    (newM < v) ↔ (oldM < v ∨ (newM < v ∧ v ≤ oldM)) := by omega

theorem reverse_threshold_order {u v oldM newM : Nat}
    (hu : oldM < u) (hv : newM < v ∧ v ≤ oldM) : v < u := by omega

theorem color_other_unique {a b p q : Nat}
    (ha : a < 3) (hb : b < 3) (hp : p < 3) (hq : q < 3)
    (hab : a ≠ b) (hpa : p ≠ a) (hpb : p ≠ b)
    (hqa : q ≠ a) (hqb : q ≠ b) : p = q := by omega

theorem forced_color_consistency {a b p q : Nat}
    (ha : a < 3) (hb : b < 3) (hp : p < 3) (hq : q < 3)
    (hab : a ≠ b) (hpa : p ≠ a) (hpb : p ≠ b)
    (hqa : q ≠ a) (hqb : q ≠ b) : p = q :=
  color_other_unique ha hb hp hq hab hpa hpb hqa hqb

theorem pair_color_forced {a b c d : Nat} (ha : a < 3) (hb : b < 3)
    (hc : c < 3) (hd : d < 3) (hab : a ≠ b)
    (hca : c ≠ a) (hcb : c ≠ b) (hda : d ≠ a) (hdb : d ≠ b) : c = d := by omega

/- Connected bipartite components: propagate equality of orientations along
   a walk.  This uses only the proper two-palette edge property. -/
inductive Walk (E : Nat → Nat → Prop) : Nat → Nat → Prop
  | nil (x : Nat) : Walk E x x
  | cons {x y z : Nat} : E x y → Walk E y z → Walk E x z

theorem orientation_step {a b c d : Bool}
    (hab : a ≠ b) (hcd : c ≠ d) (hac : a = c) : b = d := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    first | rfl | exact False.elim (hab rfl) | exact False.elim (hcd rfl) | contradiction

theorem orientation_walk {E : Nat → Nat → Prop} (f g : Nat → Bool)
    (hf : ∀ u v, E u v → f u ≠ f v)
    (hg : ∀ u v, E u v → g u ≠ g v)
    {u v : Nat} (p : Walk E u v) (hu : f u = g u) : f v = g v := by
  induction p with
  | nil x => exact hu
  | @cons x y z exy _ ih =>
    exact ih (orientation_step (hf x y exy) (hg x y exy) hu)

end PQReverseAnchor55
