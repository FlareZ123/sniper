import FifthCoverBase9
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false
namespace GreedyBh9
theorem layer0 (n a b c : Int) (hn : 1 ≤ n) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (hc1 : c ≤ (6*n+(0))) (hb : b < (6*n+(0)) ∨ (b = (6*n+(0)) ∧ c = 0)) (ha : a < (3*n+(1))-1 ∨ (a = (3*n+(1))-1 ∧ (b < (6*n+(0))-(3*n+(0)) ∨ (b = (6*n+(0))-(3*n+(0)) ∧ c ≤ (3*n+(0)))))) :
  ∃ s u v : Int, Good (6*n+(0)) ((4*n+(0))-1) (3*n+(1)) (3*n+(0)) (3*n+(0)) a b c s u v := by
  rcases hb with hb | ⟨hb, hbc⟩
  all_goals rcases ha with ha | ⟨ha, hab | ⟨hab, hac⟩⟩
  · cover_replay "s,3,6,-1,0,-1;s,1,-8,1,1,0;s,1,-2,0,1,0;h,2,1,0;s,2,6,0,-1,-1;s,0,-2,1,0,0;h,0,1,1;s,2,9,-1,-1,-1;s,1,-5,0,1,0;h,1,1,1;s,3,12,-1,-1,-1;h,2,2,0;h,1,2,0;h,1,1,0;h,1,1,0;s,3,12,-1,-1,-1;h,2,2,0;h,1,2,0;s,2,0,-1,0,-1;s,0,-2,1,0,0;s,3,0,0,0,-1;s,2,6,0,-1,-1;h,0,1,1;s,0,-2,0,1,0;s,0,-2,1,1,0;h,0,0,1;s,2,3,-1,-1,-1;h,1,1,0;s,-1,-2,1,0,1;h,0,1,0;h,2,1,-1;s,-2,-2,0,0,1;s,-1,-2,1,0,1;h,0,1,0;s,0,-5,0,1,0;h,1,1,0;h,2,2,-1;h,1,1,0;s,-1,-2,1,0,1;s,2,0,0,-1,-1;s,1,0,0,-1,0;h,0,1,0;h,0,0,0;h,0,0,0;s,0,-2,0,1,0;s,0,-2,1,1,0;h,0,0,1;s,2,3,-1,-1,-1;h,1,1,0;h,2,1,-1;s,0,-5,0,1,0;h,1,1,0;h,2,2,-1;s,1,3,0,-1,0;s,0,6,-1,-1,0;s,3,6,0,-1,-1;s,2,9,-1,-1,-1;h,1,2,0;s,0,-5,0,1,0;h,1,1,0;h,2,2,-1;s,0,-5,0,1,0;h,1,1,0;h,2,2,-1;h,1,1,0;s,2,0,0,-1,-1;s,2,3,-1,-1,-1;h,1,1,0;h,2,1,-1;h,2,1,-1;s,1,0,0,-1,0;s,2,0,0,-1,-1;h,0,1,0;h,0,0,0;h,0,0,0"
  · cover_replay "s,3,6,-1,0,-1;s,2,6,0,-1,-1;h,1,1,1;s,1,-2,0,1,0;h,2,1,0;h,1,1,0;s,2,0,0,-1,-1;h,1,1,0;h,2,1,-1"
  · cover_replay "h,1,1,0"
  · cover_replay "s,0,-2,1,0,0;h,0,1,0;h,2,2,-1"
  · cover_replay "f"
  · cover_replay "f"
#print axioms layer0

theorem prefix0 (n a b c : Int) (hn : 1 ≤ n) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (hc1 : c ≤ (6*n+(0))) (hb : b < (6*n+(0)) ∨ (b = (6*n+(0)) ∧ c = 0)) (ha : a < (3*n+(1))-1 ∨ (a = (3*n+(1))-1 ∧ (b < (6*n+(0))-(3*n+(0)) ∨ (b = (6*n+(0))-(3*n+(0)) ∧ c ≤ (3*n+(0)))))) (hp : a < (1*n+(0)) ∨ (a = (1*n+(0)) ∧ (b < (1*n+(0)) ∨ (b = (1*n+(0)) ∧ c < (1*n+(1)))))) :
  ∃ s u v : Int, Good (6*n+(0)) (4*n+(0)) (3*n+(1)) (3*n+(0)) (3*n+(0)) a b c s u v := by
  rcases hb with hb | ⟨hb, hbc⟩
  all_goals rcases ha with ha | ⟨ha, hab | ⟨hab, hac⟩⟩
  all_goals rcases hp with hp | ⟨hp, hpb | ⟨hpb, hpc⟩⟩
  · cover_replay "s,2,0,-1,0,-1;s,3,0,0,0,-1;s,2,6,0,-1,-1;h,0,1,1;s,1,-2,0,1,0;s,1,-2,1,1,0;h,0,0,1;s,2,3,-1,-1,-1;h,1,1,0;h,0,1,0;s,-1,-2,0,0,1;s,0,-2,1,0,1;h,0,1,0;h,1,1,0;h,1,1,0;s,2,0,0,-1,-1;s,1,0,0,-1,0;h,0,1,0;h,0,0,0;h,0,0,0;s,1,0,0,-1,0;s,2,0,0,-1,-1;h,0,1,0;h,0,0,0;h,0,0,0"
  · cover_replay "s,2,0,-1,0,-1;s,2,0,0,0,-1;h,0,0,1;h,0,0,0;h,0,0,0"
  · cover_replay "s,0,-2,1,1,1;h,0,0,0;h,0,1,0"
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
#print axioms prefix0


end GreedyBh9
