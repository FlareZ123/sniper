import Std

/-! Finite-delay code conversion, including a strong-product catalyst.
Only the finite combinatorial implication is formalized here, not the
analytic compactness and spectrum-duality steps in the dossier. -/
namespace Delay120

variable {G H K X : Type}

-- Distinguishability is represented as an arbitrary binary relation.
def strongD (dg : G → G → Prop) (dh : H → H → Prop)
    (dk : K → K → Prop) (a b : G × H × K) : Prop :=
  dg a.1 b.1 ∨ dh a.2.1 b.2.1 ∨ dk a.2.2 b.2.2

def lexD (dg : G → G → Prop) (dh : H → H → Prop)
    (dk : K → K → Prop) (a b : G × H × K) : Prop :=
  dg a.1 b.1 ∨ (a.1 = b.1 ∧ dh a.2.1 b.2.1) ∨ dk a.2.2 b.2.2

def delayed {t n : Nat} (c : X → Fin n → G × H × K)
    (g0 : Fin n → G) (h0 : Fin n → H) (k0 : Fin n → K)
    (u : Fin t → X) (i : Fin (t+1)) (p : Fin n) : G × H × K :=
  (if h : i.val > 0 then (c (u ⟨i.val-1, by omega⟩) p).1 else g0 p,
   if h : i.val < t then (c (u ⟨i.val, h⟩) p).2.1 else h0 p,
   if h : i.val < t then (c (u ⟨i.val, h⟩) p).2.2 else k0 p)

/-- The code has t+1 output blocks for t input blocks, without a
    finite-graph or symmetry assumption on the underlying relations. -/
theorem delay_separates {t n : Nat}
    (dg : G → G → Prop) (dh : H → H → Prop) (dk : K → K → Prop)
    (c : X → Fin n → G × H × K)
    (sep : ∀ a b : X, a ≠ b → ∃ p, strongD dg dh dk (c a p) (c b p))
    (g0 : Fin n → G) (h0 : Fin n → H) (k0 : Fin n → K)
    (u v : Fin t → X) (hne : u ≠ v) :
    ∃ (i : Fin (t+1)) (p : Fin n),
      lexD dg dh dk (delayed c g0 h0 k0 u i p) (delayed c g0 h0 k0 v i p) := by
  classical
  apply Classical.byContradiction
  intro hn
  apply hne
  funext j
  have hall : ∀ q : Nat, ∀ hq : q < t, u ⟨q,hq⟩ = v ⟨q,hq⟩ := by
    intro q
    induction q using Nat.strongRecOn with
    | ind q ih =>
      intro hq
      apply Classical.byContradiction
      intro hd
      obtain ⟨p,hp⟩ := sep _ _ hd
      let i : Fin (t+1) := ⟨q, by omega⟩
      let iNext : Fin (t+1) := ⟨q+1, by omega⟩
      have hOuter : (delayed c g0 h0 k0 u i p).1 = (delayed c g0 h0 k0 v i p).1 := by
        by_cases hz : q = 0
        · simp [delayed,i,hz]
        · have hpos : q > 0 := by omega
          have he := ih (q-1) (by omega) (by omega)
          simp [delayed,i,hpos,he]
      have hInnerU : (delayed c g0 h0 k0 u i p).2.1 = (c (u ⟨q,hq⟩) p).2.1 := by
        simp [delayed,i,hq]
      have hInnerV : (delayed c g0 h0 k0 v i p).2.1 = (c (v ⟨q,hq⟩) p).2.1 := by
        simp [delayed,i,hq]
      have hCatU : (delayed c g0 h0 k0 u i p).2.2 = (c (u ⟨q,hq⟩) p).2.2 := by
        simp [delayed,i,hq]
      have hCatV : (delayed c g0 h0 k0 v i p).2.2 = (c (v ⟨q,hq⟩) p).2.2 := by
        simp [delayed,i,hq]
      have hNextU : (delayed c g0 h0 k0 u iNext p).1 = (c (u ⟨q,hq⟩) p).1 := by
        simp [delayed,iNext]
      have hNextV : (delayed c g0 h0 k0 v iNext p).1 = (c (v ⟨q,hq⟩) p).1 := by
        simp [delayed,iNext]
      rcases hp with hg | hh | hk
      · apply hn
        refine ⟨iNext,p,Or.inl ?_⟩
        rw [hNextU,hNextV]
        exact hg
      · apply hn
        refine ⟨i,p,Or.inr (Or.inl ⟨hOuter,?_⟩)⟩
        rw [hInnerU,hInnerV]
        exact hh
      · apply hn
        refine ⟨i,p,Or.inr (Or.inr ?_)⟩
        rw [hCatU,hCatV]
        exact hk
  exact hall j.val j.isLt

end Delay120

#print axioms Delay120.delay_separates
