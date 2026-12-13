import RichCurve1_2_08
import RichCurve1_2_18
import RichCurve1_2_28
import RichCurve1_8_08
import RichCurve2_1_08
import RichCurve2_1_18
import RichCurve2_1_28
import RichCurve2_3_08
import RichCurve3_0_08
import RichCurve3_5_08
import RichCurve6_1_08
import RichCurve6_2_08
import RichCurve6_2_18
import RichCurve6_2_28
open RichPlane8 RichCurveCover8
namespace RichCurveAll8
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option Elab.async false
theorem cover_1_2 : covers 1 2 [none,(some (0,6)),(some (0,11))] = true := by decide +kernel
#print axioms cover_1_2
theorem cover_1_8 : covers 1 8 [none] = true := by decide +kernel
#print axioms cover_1_8
theorem cover_2_1 : covers 2 1 [none,(some (0,1)),(some (0,16))] = true := by decide +kernel
#print axioms cover_2_1
theorem cover_2_3 : covers 2 3 [none] = true := by decide +kernel
#print axioms cover_2_3
theorem cover_3_0 : covers 3 0 [none] = true := by decide +kernel
#print axioms cover_3_0
theorem cover_3_5 : covers 3 5 [none] = true := by decide +kernel
#print axioms cover_3_5
theorem cover_6_1 : covers 6 1 [none] = true := by decide +kernel
#print axioms cover_6_1
theorem cover_6_2 : covers 6 2 [none,(some (0,6)),(some (0,11))] = true := by decide +kernel
#print axioms cover_6_2
def cases : List (Nat × Nat × List (EPoint × Certificate)) := [
  (1,2,[(none,RichCurve1_2_08.cert),((some (0,6)),RichCurve1_2_18.cert),((some (0,11)),RichCurve1_2_28.cert)]),
  (1,8,[(none,RichCurve1_8_08.cert)]),
  (2,1,[(none,RichCurve2_1_08.cert),((some (0,1)),RichCurve2_1_18.cert),((some (0,16)),RichCurve2_1_28.cert)]),
  (2,3,[(none,RichCurve2_3_08.cert)]),
  (3,0,[(none,RichCurve3_0_08.cert)]),
  (3,5,[(none,RichCurve3_5_08.cert)]),
  (6,1,[(none,RichCurve6_1_08.cert)]),
  (6,2,[(none,RichCurve6_2_08.cert),((some (0,6)),RichCurve6_2_18.cert),((some (0,11)),RichCurve6_2_28.cert)])
]
theorem all_curves : ∀ a b cs, (a,b,cs) ∈ cases → covers a b (cs.map Prod.fst) = true ∧ ∀ R c, (R,c) ∈ cs → Valid a b R c := by
  intro a b cs h
  simp only [cases,List.mem_cons,List.mem_nil_iff,or_false] at h
  rcases h with h | h | h | h | h | h | h | h
  · cases h
    refine ⟨cover_1_2,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    rcases hc with hc | hc | hc
    · cases hc
      exact RichCurve1_2_08.verified
    · cases hc
      exact RichCurve1_2_18.verified
    · cases hc
      exact RichCurve1_2_28.verified
  · cases h
    refine ⟨cover_1_8,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    cases hc
    exact RichCurve1_8_08.verified
  · cases h
    refine ⟨cover_2_1,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    rcases hc with hc | hc | hc
    · cases hc
      exact RichCurve2_1_08.verified
    · cases hc
      exact RichCurve2_1_18.verified
    · cases hc
      exact RichCurve2_1_28.verified
  · cases h
    refine ⟨cover_2_3,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    cases hc
    exact RichCurve2_3_08.verified
  · cases h
    refine ⟨cover_3_0,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    cases hc
    exact RichCurve3_0_08.verified
  · cases h
    refine ⟨cover_3_5,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    cases hc
    exact RichCurve3_5_08.verified
  · cases h
    refine ⟨cover_6_1,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    cases hc
    exact RichCurve6_1_08.verified
  · cases h
    refine ⟨cover_6_2,?_⟩
    intro R c hc
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hc
    rcases hc with hc | hc | hc
    · cases hc
      exact RichCurve6_2_08.verified
    · cases hc
      exact RichCurve6_2_18.verified
    · cases hc
      exact RichCurve6_2_28.verified
theorem case_reps : cases.map (fun x => (x.1,x.2.1)) = largeReps := by rw [large_reps]; rfl
#print axioms all_curves
#print axioms case_reps
end RichCurveAll8
