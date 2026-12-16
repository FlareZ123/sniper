import WellSplitting16

namespace WellSplittingPath38
open WellSplitting16
noncomputable section

-- A genuine edge slide associated with an initially legal PSD force.
def LegalSlide {V : Type} (G : Rel V) (B S : VSet V) : Prop :=
  ∃ (C : VSet V) (u v : V), Conn G C ∧ Disj B C ∧ ClosedOff G B C ∧
    B u ∧ C v ∧ G u v ∧ (∀ w, C w → G u w → w = v) ∧ S = Swap B u v

-- Exact number of slides, with every intermediate state itself PSD forcing.
inductive SlidePath {V : Type} (G : Rel V) : VSet V → VSet V → Nat → Prop
  | nil {B : VSet V} (hB : PSD G B) : SlidePath G B B 0
  | cons {B S T : VSet V} {l : Nat} (hB : PSD G B)
      (hslide : LegalSlide G B S) (htail : SlidePath G S T l) :
      SlidePath G B T (l+1)

theorem slide_psd_card {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) {B S : VSet V} (hB : PSD G B) (hslide : LegalSlide G B S) :
    PSD G S ∧ card U S = card U B := by
  obtain ⟨C,u,v,_,hd,hcl,hu,hv,he,huniq,rfl⟩ := hslide
  exact ⟨swap_psd hs hB hcl hd hu hv he huniq, card_swap U hn hU hu (fun h => hd v h hv)⟩

theorem path_card {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) {B S : VSet V} {l : Nat} (h : SlidePath G B S l) :
    card U S = card U B := by
  induction h with
  | nil => rfl
  | cons hB hslide _ ih => exact ih.trans (slide_psd_card hn hU hs hB hslide).2

theorem path_end_psd {V : Type} {G : Rel V} {B S : VSet V} {l : Nat}
    (h : SlidePath G B S l) : PSD G S := by
  induction h with
  | nil hB => exact hB
  | cons _ _ _ ih => exact ih

-- Every state along the path is PSD by construction. The bound m may be the
-- true maximum residual component order, or any upper bound on it.
theorem balanced_slide_path_aux {V : Type} {U : List V} (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    {G : Rel V} (hs : Symm G) (k m : Nat) :
    ∀ B : VSet V, PSD G B → card U B = k → Bound U G B m →
      ∃ (S : VSet V) (l : Nat), SlidePath G B S l ∧
        l ≤ m - (U.length-k+1)/2 ∧ Bound U G S ((U.length-k+1)/2) := by
  classical
  induction m with
  | zero =>
    intro B hB hk hbound
    refine ⟨B,0,SlidePath.nil hB,by omega,?_⟩
    intro C hc hd
    have h := hbound C hc hd
    omega
  | succ m ih =>
    intro B hB hk hbound
    by_cases hsmall : m+1 ≤ (U.length-k+1)/2
    · refine ⟨B,0,SlidePath.nil hB,by omega,?_⟩
      intro C hc hd
      have h := hbound C hc hd
      omega
    · by_cases hmax : ∃ C : VSet V, Conn G C ∧ Disj B C ∧ card U C = m+1
      · obtain ⟨C,hc,hdis,hm⟩ := hmax
        have hcl := maximal_closed hn hU hs hbound hc hdis hm
        obtain ⟨u,v,hu0,hv,he,huniq⟩ := hB C hc hdis
        have hu : B u := hcl v u hv hu0 (hs u v he)
        have hv0 : ¬ B v := fun h => hdis v h hv
        have hB' := swap_psd hs hB hcl hdis hu hv he huniq
        have hk' : card U (Swap B u v) = k := (card_swap U hn hU hu hv0).trans hk
        have hbig : (U.length-k+1)/2 < m+1 := by omega
        have hb' := swap_improves hn hU hs hcl hdis hu hv huniq hk hm hbig
        obtain ⟨S,l,hpath,hlen,hb⟩ := ih (Swap B u v) hB' hk' (by simpa using hb')
        refine ⟨S,l+1,SlidePath.cons hB ⟨C,u,v,hc,hdis,hcl,hu,hv,he,huniq,rfl⟩ hpath,?_,hb⟩
        omega
      · have hb : Bound U G B m := by
          intro C hc hd
          have h := hbound C hc hd
          have hne : card U C ≠ m+1 := fun e => hmax ⟨C,hc,hd,e⟩
          omega
        obtain ⟨S,l,hpath,hlen,hb⟩ := ih B hB hk hb
        exact ⟨S,l,hpath,by omega,hb⟩

theorem balanced_slide_path {V : Type} (U : List V) (hn : U.Nodup) (hU : ∀ x, x ∈ U)
    (G : Rel V) (hs : Symm G) (B : VSet V) (hB : Run G B) (m : Nat) (hm : Bound U G B m) :
    ∃ (S : VSet V) (l : Nat), SlidePath G B S l ∧ Run G S ∧ card U S = card U B ∧
      l ≤ m - (U.length-card U B+1)/2 ∧ Bound U G S ((U.length-card U B+1)/2) := by
  obtain ⟨S,l,hpath,hlen,hb⟩ := balanced_slide_path_aux hn hU hs (card U B) m B (run_psd hB) rfl hm
  exact ⟨S,l,hpath,psd_run hn hU hs (path_end_psd hpath),path_card hn hU hs hpath,hlen,hb⟩

#print axioms slide_psd_card
#print axioms path_card
#print axioms path_end_psd
#print axioms balanced_slide_path_aux
#print axioms balanced_slide_path

end
end WellSplittingPath38
