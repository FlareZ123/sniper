import LiteralCoefficientBridge117
import CharacterBridge117
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
set_option linter.unusedSimpArgs false

/-! From an actual compressed CRT atom, not a freely assumed cubic, to the
116 cubic character classes used in the frozen Family-B classification. -/
namespace DavenportAtomCubic117
open DavenportExact42 DavenportCoefficient117 DavenportCentered117 DavenportCharacter117 DavenportLiteralCoefficient117

def selected (u : C) (i : Fin 12) : Bool := parity8 (alpha i &&& u)
def bin (i : Fin 12) (k : Fin 4) : Fin 2 := ⟨((i.val+4)/2^k.val)%2, by omega⟩
def singletonList (ys : Fin 12 → V) : List CRTVec := idxs.map fun i => (bin i,ys i)
def selectedList (ys : Fin 12 → V) (u : C) : List CRTVec := (idxs.filter (selected u)).map fun i => (bin i,ys i)

theorem selected_sublist (ys : Fin 12 → V) (u : C) : (selectedList ys u).Sublist (singletonList ys) := by
  exact (List.filter_sublist (p := selected u) (l := idxs)).map _

theorem binary_kernel (u : C) (k : Fin 4) : coordSum ((idxs.filter (selected u)).map bin) k % 2 = 0 := by
  revert u k; decide

theorem selected_binary_zero (ys : Fin 12 → V) (u : C) : zeroSum ((selectedList ys u).map Prod.fst) := by
  intro k; simpa only [selectedList,List.map_map,Function.comp_def] using binary_kernel u k

theorem binary_empty (u : C) : (idxs.filter (selected u)).length=0 ↔ u=0 := by
  revert u; decide

theorem binary_full (u : C) : (idxs.filter (selected u)).length=idxs.length ↔ u=255 := by
  revert u; decide

theorem selected_empty (ys : Fin 12 → V) (u : C) : selectedList ys u=[] ↔ u=0 := by
  rw [← List.length_eq_zero_iff, selectedList,List.length_map,binary_empty]

theorem selected_full (ys : Fin 12 → V) (u : C) : (selectedList ys u).length=(singletonList ys).length ↔ u=255 := by
  simp only [selectedList,singletonList,List.length_map,binary_full]

theorem sign_half (u : C) (i : Fin 12) : (3:F)*chi (alpha i) u = 3-(if selected u i then 1 else 0) := by
  unfold chi selected; cases parity8 (alpha i &&& u) <;> decide

theorem signedVec_selected (ys : Fin 12 → V) (is : List (Fin 12)) (u : C) :
    signedVec ys is u = subV (halfV (sumV (is.map ys))) (sumV ((is.filter (selected u)).map ys)) := by
  induction is with
  | nil => funext k; rfl
  | cons i is ih =>
    funext k
    simp only [signedVec,List.map_cons,sumV,addV,subV,halfV,mulV] at ih ⊢
    have he := congrFun ih k
    simp only [addV,subV,halfV,mulV] at he
    rw [sign_half]
    cases h : selected u i <;> simp [h,List.filter_cons,List.map_cons,sumV,addV,he] <;> grind

theorem actual_center (ps : List CRTVec) (ys : Fin 12 → V) (ha : atomCRT (ps++singletonList ys)) (u : C) :
    addV (halfV (sumV (ps.map Prod.snd))) (signedVec ys idxs u) = negativeOddSum (selectedList ys u) := by
  rw [signedVec_selected]
  have hs := full_hit ps (singletonList ys) ha
  simp only [negativeOddSum,singletonList,List.map_map,Function.comp_def] at hs
  rw [← hs]
  funext k; simp only [negativeOddSum,selectedList,List.map_map,Function.comp_def,addV,subV,halfV,zeroV]; grind

theorem atom_forces_all_cubic_classes (ps : List CRTVec) (ys : Fin 12 → V)
    (ha : atomCRT (ps++singletonList ys)) (hp : ∀ x ∈ ps, x.1=fun _ => 0) (hlen : ps.length=13) :
    ∃ p : Poly, (∀ u, tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u) + lin p (signedVec ys idxs u)=target u) ∧
      ∀ t : Tr, distinct t=true → sumOver (sortedTriples.filter (fun s => tc s==tc t)) (contraction p ys)=1 := by
  obtain ⟨q,hq,he,hi⟩ := atom_cubic_interpolation ps (singletonList ys) ha hp hlen (by simp [singletonList]; decide)
  obtain ⟨p,hp'⟩ := coeff_centered_trilinear (ps.map Prod.snd) (by simp [hlen])
  have hc : ∀ u, tri p (signedVec ys idxs u) (signedVec ys idxs u) (signedVec ys idxs u)+lin p (signedVec ys idxs u)=target u := by
    intro u
    rw [← hp',actual_center ps ys ha u,← he,hi _ (selected_sublist ys u) (selected_binary_zero ys u)]
    simp only [selected_empty,selected_full,target]
  exact ⟨p,hc,fun t ht => all_cubic_class_equations p ys hc t ht⟩

#print axioms binary_kernel
#print axioms signedVec_selected
#print axioms actual_center
#print axioms atom_forces_all_cubic_classes
end DavenportAtomCubic117
