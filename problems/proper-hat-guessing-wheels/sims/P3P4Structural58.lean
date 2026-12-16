import Std
namespace P3P4Structural58

-- A local middle table exists precisely when each view has at most one demand.
theorem functional_demands {V B : Type} (D : V → B → Prop) (fallback : V → B) :
    (∃ f : V → B, ∀ v b, D v b → f v = b) ↔
    ∀ v b c, D v b → D v c → b = c := by
  classical
  constructor
  · rintro ⟨f, hf⟩ v b c hb hc
    exact (hf v b hb).symm.trans (hf v c hc)
  · intro h
    let f : V → B := fun v => if p : ∃ b, D v b then Classical.choose p else fallback v
    refine ⟨f, ?_⟩
    intro v b hb
    have p : ∃ b, D v b := ⟨b,hb⟩
    simp only [f, dite_eq_left p]
    exact h v _ b (Classical.choose_spec p) hb

-- Specialization to fixed left-half misses and the free endpoint table.
theorem fixed_side {A B C : Type} (miss : A → B → C → Prop)
    (chooseSide : B → C → Prop) (L : B → A) (fallback : A × C → B) :
    (∃ M : A × C → B, ∀ a b c, miss a b c → chooseSide b c →
       L b ≠ a → M (a,c) = b) ↔
    ∀ a b d c, b ≠ d → miss a b c → miss a d c → chooseSide b c →
       chooseSide d c → L b = a ∨ L d = a := by
  classical
  constructor
  · rintro ⟨M, hM⟩ a b d c hbd hb hd sb sd
    by_cases hnb : L b = a
    · exact Or.inl hnb
    · by_cases hnd : L d = a
      · exact Or.inr hnd
      · exact False.elim (hbd ((hM a b c hb sb hnb).symm.trans (hM a d c hd sd hnd)))
  · intro h
    let D : A × C → B → Prop := fun v b => miss v.1 b v.2 ∧ chooseSide b v.2 ∧ L b ≠ v.1
    have uniq : ∀ v b d, D v b → D v d → b = d := by
      intro v b d hb hd
      by_cases ne : b = d
      · exact ne
      · rcases h v.1 b d v.2 ne hb.1 hd.1 hb.2.1 hd.2.1 with e | e
        · exact False.elim (hb.2.2 e)
        · exact False.elim (hd.2.2 e)
    obtain ⟨M,hM⟩ := (functional_demands D fallback).2 uniq
    exact ⟨M, fun a b c hb sb nb => hM (a,c) b ⟨hb,sb,nb⟩⟩

-- Four-rim left/right separation uses independent outer coordinates.
theorem independent_sides {A B : Type} (L : A → Prop) (R : B → Prop) :
    (∀ a b, L a ∨ R b) ↔ (∀ a, L a) ∨ (∀ b, R b) := by
  classical
  constructor
  · intro h
    by_cases hL : ∀ a, L a
    · exact Or.inl hL
    · obtain ⟨a,ha⟩ := Classical.not_forall.mp hL
      exact Or.inr (fun b => (h a b).resolve_left ha)
  · rintro (h|h) a b
    · exact Or.inl (h a)
    · exact Or.inr (h b)

-- For a fixed view in the complete bipartite three-rim separator,
-- at most one of n active centers is hit by the root. Four partners
-- have at most four middle hits, and center equality removes at most r pairs.
theorem cross_local (n r e : Nat) (hr : n ≤ r+1)
    (hc : 3*r ≤ e+4) : 2*n ≤ e+4 := by
  by_cases h : r ≤ 1
  · omega
  · omega

theorem cross_flow (xin xout yin e : Nat)
    (h : 16+4*xout+2*xin+2*yin ≤ e)
    (he : e ≤ 9*xin+4*xout) : 3 ≤ xin := by omega

-- K4 edge coloring: either a monochromatic triangle, or each side
-- contains a disjoint pair of edges. Edges 01,02,03,12,13,23.
def monoTri (m : Fin 64) (v : Bool) : Bool :=
  let e (i : Nat) := m.val.testBit i == v
  (e 0 && e 1 && e 3) || (e 0 && e 2 && e 4) ||
  (e 1 && e 2 && e 5) || (e 3 && e 4 && e 5)
def matching (m : Fin 64) (v : Bool) : Bool :=
  let e (i : Nat) := m.val.testBit i == v
  (e 0 && e 5) || (e 1 && e 4) || (e 2 && e 3)
theorem k4_coloring : ∀ m : Fin 64,
    (monoTri m true || monoTri m false ||
     (matching m true && matching m false)) = true := by decide

-- Outside-neighbor center demand forces at least two polarized mixed cells.
theorem polarized_cells (z o : Nat) (hz : z ≤ 32)
    (hd : 132+3*(32-z) ≤ o) (hc : o ≤ 224) : 2 ≤ z := by omega
theorem total_center_demand (z d : Nat) (hz : 2 ≤ z)
    (hd : 360+2*z ≤ d) : 364 ≤ d := by omega

#print axioms functional_demands
#print axioms fixed_side
#print axioms independent_sides
#print axioms cross_local
#print axioms cross_flow
#print axioms k4_coloring
#print axioms polarized_cells
#print axioms total_center_demand
end P3P4Structural58
