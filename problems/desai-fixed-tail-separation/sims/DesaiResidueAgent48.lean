import Std.Tactic

/-! Kernel arithmetic for the L=2 residue sieve. The analytic asymptotic
    hypotheses are established in the accompanying manuscript, not in Lean. -/

theorem desai_stage4 (M c4 k : Int)
    (hm : M = 2 + 3*k) (lo : 3 <= 6*c4-M) (hi : 6*c4-M <= 5) :
    6*c4-M = 4 := by omega

theorem desai_stage5 (M c4 c5 : Int)
    (h4 : 6*c4-M = 4) (lo : -52 <= 30*c5-M) (hi : 30*c5-M <= -47) :
    30*c5-M = -50 := by omega

theorem desai_stage6 (M c5 c6 : Int)
    (h5 : 30*c5-M = -50) (lo : 231 <= 90*c6-M) (hi : 90*c6-M <= 240) :
    False := by omega

theorem desai_L2_impossible (M k c4 c5 c6 : Int)
    (hm : M = 2+3*k)
    (h4lo : 3 <= 6*c4-M) (h4hi : 6*c4-M <= 5)
    (h5lo : -52 <= 30*c5-M) (h5hi : 30*c5-M <= -47)
    (h6lo : 231 <= 90*c6-M) (h6hi : 90*c6-M <= 240) : False := by
  have h4 := desai_stage4 M c4 k hm h4lo h4hi
  have h5 := desai_stage5 M c4 c5 h4 h5lo h5hi
  exact desai_stage6 M c5 c6 h5 h6lo h6hi

#print axioms desai_stage4
#print axioms desai_stage5
#print axioms desai_stage6
#print axioms desai_L2_impossible
