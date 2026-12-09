import Std

/-! Independent kernel check of the odd-block hexagonal-snake anchor obstruction.
The source proof's exact distance-table bridge is analytic; this file checks
its unbounded finite-invariance argument, not only individual residues. -/
namespace HexAnchor14

inductive Kind where | L | C | R deriving DecidableEq, Repr
open Kind

def half (h x : Nat) : Nat := if x%2=0 then x/2 else (x+h)/2

theorem half_internal (hh : h%2=1) (hx : 0<x) (hx' : x<h) :
    0<half h x ∧ half h x<h := by
  unfold half
  split <;> omega

theorem half_injective (hh : h%2=1) (hx : 0<x) (hx' : x<h)
    (hy : 0<y) (hy' : y<h) (e : half h x=half h y) : x=y := by
  unfold half at e
  split at e <;> split at e <;> omega

-- A finite forward-closed subset of an injection is also inverse-closed.
theorem inverse_closed (h : Nat) (hh : h%2=1) (P : Nat → Prop)
    (hf : ∀ x, 0<x → x<h → P x → P (half h x)) :
    ∀ y, 0<y → y<h → P y → ∃ x, 0<x ∧ x<h ∧ P x ∧ half h x=y := by
  classical
  let l := (List.range h).filter (fun x => decide (0<x ∧ P x))
  have hm : ∀ x, x∈l ↔ 0<x ∧ x<h ∧ P x := by
    intro x
    dsimp [l]
    rw [List.mem_filter,List.mem_range]
    simp only [decide_eq_true_eq]
    constructor
    · rintro ⟨hx,hp,hP⟩; exact ⟨hp,hx,hP⟩
    · rintro ⟨hp,hx,hP⟩; exact ⟨hx,hp,hP⟩
  have hn : l.Nodup := by
    exact List.Pairwise.filter _ List.nodup_range
  have hmap : (l.map (half h)).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem (l:=l) (R:=fun a b => a≠b) (S:=fun a b => half h a≠half h b) _ hn
    intro a b ha hb hne e
    have ha' := (hm a).mp ha
    have hb' := (hm b).mp hb
    exact hne (half_injective hh ha'.1 ha'.2.1 hb'.1 hb'.2.1 e)
  have hsub : l.map (half h) ⊆ l := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hx
    have hy' := (hm y).mp hy
    have hint := half_internal hh hy'.1 hy'.2.1
    exact (hm _).mpr ⟨hint.1,hint.2,hf y hy'.1 hy'.2.1 hy'.2.2⟩
  intro y hy hyh hP
  have hym : y∈l := (hm y).mpr ⟨hy,hyh,hP⟩
  have hymap : y∈l.map (half h) := by
    apply Classical.byContradiction
    intro hnot
    have hn' : (y::l.map (half h)).Nodup := List.nodup_cons.mpr ⟨hnot,hmap⟩
    have hsub' : y::l.map (half h) ⊆ l := by
      intro x hx
      rcases List.mem_cons.mp hx with e | e
      · rwa [e]
      · exact hsub e
    have hlen := hn'.length_le_of_subset hsub'
    simp at hlen
    omega
  obtain ⟨x,hx,e⟩ := List.mem_map.mp hymap
  have hx' := (hm x).mp hx
  exact ⟨x,hx'.1,hx'.2.1,hx'.2.2,e⟩

-- The central/side witnesses are the exact L/C/R projections of the
-- table at z=-6,-4,0,4,6. The two anchor groups are x=0 and x=h.
def Transitions (h : Nat) (s : Nat → Option Kind) : Prop :=
  ∀ x k, 0<x → x<h → s x=some k →
    if x%2=0 then
      if k=R then s (half h x)=some C
      else s (half h x)=some L ∧ s (half h x-1)=some R
    else
      if k=L then s (half h x)=some C
      else s (half h x)=some R ∧ s (half h x+1)=some L

theorem central_selected (ht : Transitions h s) (hx : 0<x) (hx' : x<h)
    (hk : s x=some k) : ∃ q, s (half h x)=some q := by
  have h := ht x k hx hx' hk
  by_cases he : x%2=0
  · by_cases hr : k=R
    · simp [he,hr] at h; exact ⟨C,h⟩
    · simp [he,hr] at h; exact ⟨L,h.1⟩
  · by_cases hl : k=L
    · simp [he,hl] at h; exact ⟨C,h⟩
    · simp [he,hl] at h; exact ⟨R,h.1⟩

theorem left_below (hh : h%2=1) (ht : Transitions h s)
    (hy : 0<y) (hy' : y<h) (hL : s y=some L) : 2*y<h := by
  let P := fun x => ∃ k, s x=some k
  have hf : ∀ x, 0<x → x<h → P x → P (half h x) := by
    rintro x hx hx' ⟨k,hk⟩
    exact central_selected ht hx hx' hk
  obtain ⟨x,hx,hx',⟨k,hk⟩,e⟩ := inverse_closed h hh P hf y hy hy' ⟨L,hL⟩
  have hc := ht x k hx hx' hk
  rw [e] at hc
  by_cases he : x%2=0
  · unfold half at e
    simp [he] at e
    omega
  · by_cases hkL : k=L
    · simp [he,hkL,hL] at hc
    · simp [he,hkL,hL] at hc

theorem right_above (hh : h%2=1) (ht : Transitions h s)
    (hy : 0<y) (hy' : y<h) (hR : s y=some R) : h<2*y := by
  let P := fun x => ∃ k, s x=some k
  have hf : ∀ x, 0<x → x<h → P x → P (half h x) := by
    rintro x hx hx' ⟨k,hk⟩
    exact central_selected ht hx hx' hk
  obtain ⟨x,hx,hx',⟨k,hk⟩,e⟩ := inverse_closed h hh P hf y hy hy' ⟨R,hR⟩
  have hc := ht x k hx hx' hk
  rw [e] at hc
  by_cases he : x%2=0
  · by_cases hkR : k=R
    · simp [he,hkR,hR] at hc
    · simp [he,hkR,hR] at hc
  · unfold half at e
    simp [he] at e
    omega

theorem even_only_R (hh : h%2=1) (ht : Transitions h s) (h0 : s 0=some L)
    (hx : 0<x) (hx' : x<h) (he : x%2=0) (hk : s x=some k) : k=R := by
  by_cases e : k=R
  · exact e
  · have hc := ht x k hx hx' hk
    simp [he,e] at hc
    have hhalf := half_internal hh hx hx'
    have hs : s (half h x-1)=some R := hc.2
    by_cases hz : half h x-1=0
    · rw [hz,h0] at hs; contradiction
    · have hR := right_above hh ht (by omega : 0<half h x-1) (by omega : half h x-1<h) hs
      unfold half at hR
      simp [he] at hR
      omega

theorem odd_only_L (hh : h%2=1) (ht : Transitions h s) (hhR : s h=some R)
    (hx : 0<x) (hx' : x<h) (he : x%2≠0) (hk : s x=some k) : k=L := by
  by_cases e : k=L
  · exact e
  · have hc := ht x k hx hx' hk
    simp [he,e] at hc
    have hhalf := half_internal hh hx hx'
    have hs : s (half h x+1)=some L := hc.2
    by_cases hz : half h x+1=h
    · rw [hz,hhR] at hs; contradiction
    · have hL := left_below hh ht (by omega : 0<half h x+1) (by omega : half h x+1<h) hs
      unfold half at hL
      simp [he] at hL
      omega

theorem no_internal (hh : h%2=1) (ht : Transitions h s) (h0 : s 0=some L)
    (hhR : s h=some R) (hx : 0<x) (hx' : x<h) : s x=none := by
  cases e : s x with
  | none => rfl
  | some k =>
    have hc := ht x k hx hx' e
    have hC : s (half h x)=some C := by
      by_cases he : x%2=0
      · have hk := even_only_R hh ht h0 hx hx' he e
        simpa [he,hk] using hc
      · have hk := odd_only_L hh ht hhR hx hx' he e
        simpa [he,hk] using hc
    have hhalf := half_internal hh hx hx'
    by_cases hpar : half h x%2=0
    · have e := even_only_R hh ht h0 hhalf.1 hhalf.2 hpar hC
      contradiction
    · have e := odd_only_L hh ht hhR hhalf.1 hhalf.2 hpar hC
      contradiction

#print axioms inverse_closed
#print axioms no_internal
end HexAnchor14
