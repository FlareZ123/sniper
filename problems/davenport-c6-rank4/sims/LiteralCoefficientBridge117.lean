import Compression42
import Coefficient117
open Lean.Grind

namespace DavenportLiteralCoefficient117
open DavenportExact42 DavenportCoefficient117

-- The coefficient module uses exactly the coordinate sums in the original
-- Davenport statement, not an alternative group or an unordered value set.
theorem sumV_coord (xs : List V) (k : Fin 4) : (sumV xs k).val=coordSum xs k % 5 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [sumV,addV,Fin.val_add,coordSum,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih]; omega

theorem sumV_zero (xs : List V) : sumV xs=zeroV ↔ zeroSum xs := by
  constructor
  · intro h k
    rw [← sumV_coord]
    have he := congrFun h k
    rw [he]; rfl
  · intro h; funext k; apply Fin.ext
    rw [sumV_coord]; exact h k

theorem sumV_append (xs ys : List V) : sumV (xs++ys)=addV (sumV xs) (sumV ys) := by
  induction xs with
  | nil => funext k; simp only [List.nil_append,sumV,addV,zeroV]; grind
  | cons a xs ih =>
    simp only [List.cons_append,sumV,ih]
    funext k; simp only [addV]; grind

def negativeOddSum (ys : List CRTVec) : V := subV zeroV (sumV (ys.map Prod.snd))

theorem hit_zero_odd (u v : List CRTVec)
    (h : sumV (u.map Prod.snd)=negativeOddSum v) : zeroSum ((u++v).map Prod.snd) := by
  apply (sumV_zero _).mp
  simp only [List.map_append,sumV_append,h,negativeOddSum]
  funext k; simp only [addV,subV,zeroV]; grind

theorem hit_extremes (ps ys : List CRTVec) (ha : atomCRT (ps++ys))
    (hp : ∀ x ∈ ps, x.1=fun _ => 0) (v : List CRTVec) (hv : v.Sublist ys)
    (hb : zeroSum (v.map Prod.fst)) (us : List V) (hu : us.Sublist (ps.map Prod.snd))
    (he : sumV us=negativeOddSum v) : (us=[] ∧ v=[]) ∨ (us=ps.map Prod.snd ∧ v=ys) := by
  obtain ⟨u,hup,rfl⟩ := List.sublist_map_iff.mp hu
  have hz := pair_singleton_zero u v (fun x hx => hp x (hup.subset hx)) hb (hit_zero_odd u v he)
  rcases combined_zero_only_extremes ps ys u v ha hup hv hz with h|h
  · exact Or.inl ⟨by simp [h.1],h.2⟩
  · exact Or.inr ⟨by rw [h.1],h.2⟩

theorem full_hit (ps ys : List CRTVec) (ha : atomCRT (ps++ys)) :
    negativeOddSum ys=sumV (ps.map Prod.snd) := by
  have hz := (sumV_zero _).mpr ha.2.1.2
  simp only [List.map_append,sumV_append] at hz
  funext k; have he := congrFun hz k
  simp only [negativeOddSum,addV,subV,zeroV] at he ⊢; grind

-- Literal 13-pair signed coefficient on every binary-zero singleton sublist.
-- The empty and full selection are each counted once, even with repeated
-- odd-coordinate values and arbitrary input list order.
theorem atom_cubic_interpolation (ps ys : List CRTVec) (ha : atomCRT (ps++ys))
    (hp : ∀ x ∈ ps, x.1=fun _ => 0) (hlen : ps.length=13) (hy : ys ≠ []) :
    ∃ p : Poly, degreeLE 3 p ∧ (∀ x, eval p x=coeff (ps.map Prod.snd) x) ∧
      (∀ v : List CRTVec, v.Sublist ys → zeroSum (v.map Prod.fst) →
        eval p (negativeOddSum v)=(if v=[] then 1 else if v.length=ys.length then -1 else 0)) := by
  classical
  obtain ⟨p,hd,he⟩ := thirteen_cubic (ps.map Prod.snd) (by simp [hlen])
  refine ⟨p,hd,he,?_⟩
  intro v hv hb
  rw [he]
  by_cases h0 : v=[]
  · subst v; simp
    apply coeff_only_empty
    · funext k; simp only [negativeOddSum,List.map_nil,sumV,subV,zeroV]; decide
    · intro us hu hhit
      rcases hit_extremes ps ys ha hp [] hv hb us hu hhit with h|h
      · exact h.1
      · exact False.elim (hy h.2.symm)
  · by_cases hf : v.length=ys.length
    · have hfull := hv.eq_of_length hf
      subst v; simp [h0]
      have hs := coeff_only_full (ps.map Prod.snd) (negativeOddSum ys) (full_hit ps ys ha)
        (fun us hu hhit => by
          rcases hit_extremes ps ys ha hp ys hv hb us hu hhit with h|h
          · exact False.elim (hy h.2)
          · exact h.1)
      simpa only [List.length_map,hlen,sign13] using hs
    · simp only [ite_eq_right h0,ite_eq_right hf]
      apply signedCount_no_hit
      intro us hu hhit
      rcases hit_extremes ps ys ha hp v hv hb us hu hhit with h|h
      · exact h0 h.2
      · exact hf (congrArg List.length h.2)

-- General proper-subsequence bridge: includes the deleted-pair evaluation
-- and a duplicate-binary-column endpoint kept as an extra singleton, once
-- the corresponding actual blocks form a proper sublist of a compressed atom.
theorem proper_hit_empty (full ps ys : List CRTVec) (ha : atomCRT full)
    (hsub : (ps++ys).Sublist full) (hlt : (ps++ys).length < full.length)
    (hp : ∀ x ∈ ps, x.1=fun _ => 0) (v : List CRTVec) (hv : v.Sublist ys)
    (hb : zeroSum (v.map Prod.fst)) (us : List V) (hu : us.Sublist (ps.map Prod.snd))
    (he : sumV us=negativeOddSum v) : us=[] ∧ v=[] := by
  obtain ⟨u,hup,rfl⟩ := List.sublist_map_iff.mp hu
  have hz := pair_singleton_zero u v (fun x hx => hp x (hup.subset hx)) hb (hit_zero_odd u v he)
  have heq : u++v=[] := by
    by_cases hn : u++v=[]
    · exact hn
    · exfalso
      have heq := ha.2.2 _ ((hup.append hv).trans hsub) hn hz
      have hlen := (hup.append hv).length_le
      rw [heq] at hlen; omega
  obtain ⟨hu0,hv0⟩ := List.append_eq_nil_iff.mp heq
  exact ⟨by simp [hu0],hv0⟩

theorem proper_quartic_interpolation (full ps ys : List CRTVec) (ha : atomCRT full)
    (hsub : (ps++ys).Sublist full) (hlt : (ps++ys).length < full.length)
    (hp : ∀ x ∈ ps, x.1=fun _ => 0) (hlen : ps.length=12) :
    ∃ p : Poly, degreeLE 4 p ∧ (∀ x, eval p x=coeff (ps.map Prod.snd) x) ∧
      (∀ v : List CRTVec, v.Sublist ys → zeroSum (v.map Prod.fst) →
        eval p (negativeOddSum v)=(if v=[] then 1 else 0)) := by
  obtain ⟨p,hd,he⟩ := twelve_quartic (ps.map Prod.snd) (by simp [hlen])
  refine ⟨p,hd,he,?_⟩
  intro v hv hb; rw [he]
  by_cases h0 : v=[]
  · subst v; simp
    apply coeff_only_empty
    · funext k; simp only [negativeOddSum,List.map_nil,sumV,subV,zeroV]; decide
    · intro us hu hhit
      exact (proper_hit_empty full ps ys ha hsub hlt hp [] hv hb us hu hhit).1
  · simp only [ite_eq_right h0]
    apply signedCount_no_hit
    intro us hu hhit
    exact h0 (proper_hit_empty full ps ys ha hsub hlt hp v hv hb us hu hhit).2

#print axioms sumV_coord
#print axioms hit_extremes
#print axioms atom_cubic_interpolation
#print axioms proper_quartic_interpolation
end DavenportLiteralCoefficient117
