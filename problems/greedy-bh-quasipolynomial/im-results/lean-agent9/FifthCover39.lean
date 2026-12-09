import FifthCoverBase9
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false
namespace GreedyBh9
theorem layer3 (n a b c : Int) (hn : 1 ≤ n) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (hc1 : c ≤ (6*n+(3))) (hb : b < (6*n+(3)) ∨ (b = (6*n+(3)) ∧ c = 0)) (ha : a < (3*n+(3))-1 ∨ (a = (3*n+(3))-1 ∧ (b < (6*n+(3))-(3*n+(2)) ∨ (b = (6*n+(3))-(3*n+(2)) ∧ c ≤ (3*n+(1)))))) :
  ∃ s u v : Int, Good (6*n+(3)) ((4*n+(2))-1) (3*n+(3)) (3*n+(2)) (3*n+(1)) a b c s u v := by
  rcases hb with hb | ⟨hb, hbc⟩
  all_goals rcases ha with ha | ⟨ha, hab | ⟨hab, hac⟩⟩
  · cover_replay "s,6,6,-1,0,-1;s,4,6,0,-1,-1;s,4,6,-1,-1,0;s,8,12,-1,-1,-1;h,2,2,0;s,-3,-8,1,1,0;s,-1,-5,0,1,0;h,1,1,1;s,-1,-2,1,0,0;h,0,1,1;h,1,2,0;h,1,2,0;s,6,9,-1,-1,-1;s,-1,-5,0,1,0;h,1,1,1;h,0,1,1;s,1,-2,0,1,0;h,2,1,0;s,-1,-2,1,0,0;h,0,1,1;h,1,1,0;s,1,-2,0,1,0;h,2,1,0;h,1,1,0;s,2,0,-1,0,-1;s,-1,-2,1,0,0;s,5,6,0,-1,-1;h,0,1,1;s,1,0,0,-1,-1;s,-1,-2,0,1,0;s,-1,-2,1,1,0;s,2,0,0,0,-1;h,0,0,1;h,0,0,0;s,3,3,-1,-1,-1;h,1,1,0;s,-2,-2,1,0,1;s,2,0,0,-1,-1;h,0,1,0;h,0,0,0;h,2,1,-1;s,-3,-2,0,0,1;s,-2,-2,1,0,1;h,0,1,0;s,-2,-5,0,1,0;h,1,1,0;h,2,2,-1;h,1,1,0;h,0,0,0;s,2,3,0,-1,0;s,3,6,-1,-1,0;s,5,6,0,-1,-1;s,6,9,-1,-1,-1;h,1,2,0;s,-2,-5,0,1,0;h,1,1,0;h,2,2,-1;s,-2,-5,0,1,0;h,1,1,0;h,2,2,-1;h,1,1,0;s,1,0,0,-1,-1;s,3,3,-1,-1,-1;h,1,1,0;h,2,1,-1;h,2,1,-1;s,1,0,0,-1,0;s,2,0,0,-1,-1;h,0,1,0;h,0,0,0;h,0,0,0"
  · cover_replay "s,6,6,-1,0,-1;s,4,6,0,-1,-1;h,1,1,1;s,1,-2,0,1,0;h,2,1,0;h,1,1,0;s,1,0,0,-1,-1;h,1,1,0;h,2,1,-1"
  · cover_replay "h,1,1,0"
  · cover_replay "s,-1,-2,1,0,0;h,0,1,0;h,2,2,-1"
  · cover_replay "f"
  · cover_replay "f"
#print axioms layer3

theorem prefix3 (n a b c : Int) (hn : 1 ≤ n) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (hc1 : c ≤ (6*n+(3))) (hb : b < (6*n+(3)) ∨ (b = (6*n+(3)) ∧ c = 0)) (ha : a < (3*n+(3))-1 ∨ (a = (3*n+(3))-1 ∧ (b < (6*n+(3))-(3*n+(2)) ∨ (b = (6*n+(3))-(3*n+(2)) ∧ c ≤ (3*n+(1)))))) (hp : a < (1*n+(0)) ∨ (a = (1*n+(0)) ∧ (b < (1*n+(1)) ∨ (b = (1*n+(1)) ∧ c < (5*n+(3)))))) :
  ∃ s u v : Int, Good (6*n+(3)) (4*n+(2)) (3*n+(3)) (3*n+(2)) (3*n+(1)) a b c s u v := by
  rcases hb with hb | ⟨hb, hbc⟩
  all_goals rcases ha with ha | ⟨ha, hab | ⟨hab, hac⟩⟩
  all_goals rcases hp with hp | ⟨hp, hpb | ⟨hpb, hpc⟩⟩
  · cover_replay "s,2,0,-1,0,-1;s,3,0,0,0,-1;s,5,6,0,-1,-1;h,0,1,1;s,0,-2,0,1,0;s,0,-2,1,1,0;h,0,0,1;s,3,3,-1,-1,-1;h,1,1,0;h,0,1,0;s,-2,-2,0,0,1;s,-1,-2,1,0,1;h,0,1,0;h,1,1,0;h,1,1,0;s,1,0,0,-1,0;s,2,0,0,-1,-1;h,0,1,0;h,0,0,0;h,0,0,0;s,1,0,0,-1,0;s,2,0,0,-1,-1;h,0,1,0;h,0,0,0;h,0,0,0"
  · cover_replay "s,2,0,-1,0,-1;s,1,0,0,-1,-1;s,2,0,0,0,-1;h,0,0,1;h,0,0,0;h,0,0,0;h,0,0,0"
  · cover_replay "s,-1,-2,1,0,1;h,0,1,0;h,1,1,0"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "h,0,1,0"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
  · cover_replay "f"
#print axioms prefix3


end GreedyBh9
