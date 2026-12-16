import KingGrid110Upper
import KingGrid110Small

namespace KingGrid110

def heightFourExactFormula (B : Int) : Int :=
  if B = 3 then 6 else if B ≤ 7 then 5 else heightFourFormula B

theorem height_four_exact {B : Int} (hB : 3≤B) :
    (∃ s : List Point, s.Nodup ∧ (∀ a ∈ s, box B 3 a) ∧
      resolves B 3 s ∧ (s.length:Int)=heightFourExactFormula B) ∧
    (∀ s : List Point, s.Nodup → (∀ a ∈ s, box B 3 a) →
      resolves B 3 s → heightFourExactFormula B ≤ (s.length:Int)) := by
  by_cases hl : 8≤B
  · simpa [heightFourExactFormula, show B≠3 by omega, show ¬ B≤7 by omega] using height_four_exact_large hl
  · let n := (B+1).toNat
    have he : (n:Int)-1=B := by dsimp [n]; omega
    have hn1 : 4≤n := by omega
    have hn2 : n≤8 := by omega
    obtain ⟨hu,hlow⟩ := KingGrid110Small.height_four_exact_small hn1 hn2
    have hf : (KingGrid110Small.smallFormula n : Int) = heightFourExactFormula B := by
      unfold KingGrid110Small.smallFormula heightFourExactFormula
      by_cases hb : B=3
      · have hn : n=4 := by omega
        simp [hb,hn]
      · have hn : n≠4 := by omega
        simp [hb,hn,show B≤7 by omega]
    constructor
    · obtain ⟨s,hs,hb,hr,hsize⟩ := hu
      refine ⟨s,hs,?_,?_,?_⟩
      · intro a ha
        have ht := hb a ha
        change box ((n:Int)-1) 3 a at ht
        simpa [he] using ht
      · change resolves ((n:Int)-1) 3 s at hr
        simpa [he] using hr
      · omega
    · intro s hs hb hr
      have hb' : ∀ a∈s, KingGrid110Small.box ((n:Int)-1) 3 a := by
        intro a ha
        change box ((n:Int)-1) 3 a
        simpa [he] using hb a ha
      have hr' : KingGrid110Small.resolves ((n:Int)-1) 3 s := by
        change resolves ((n:Int)-1) 3 s
        simpa [he] using hr
      have := hlow s hs hb' hr'
      omega

#print axioms height_four_exact
end KingGrid110
