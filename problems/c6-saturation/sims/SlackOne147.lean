import Std.Tactic

-- Only arithmetic consequences of the analytic graph reductions.
theorem slack_gap147 (b r H W s f e rL : Int)
    (hf : f = 2*b-2+2*r-s) (he : e = b+2*r-2+W)
    (hr : rL = r+H) : f-e-rL = b-r-H-W-s := by omega

theorem incidence_gap147 (b r H W s g : Int) (h : H >= b-g) :
    b-r-H-W-s <= g-r-W-s := by omega

theorem short_nonbridge_paid147 (b r H W : Int)
    (hh : H >= b-2) (hr : r >= 1) (hw : W >= 0) :
    b-r-H-W-1 <= 0 := by omega

theorem short_bridge_residual147 (b r H W : Int)
    (hh : H >= b-2) (hr : r >= 0) (hw : W >= 0)
    (hp : b-r-H-W-1 > 0) : r = 0 ∧ W = 0 ∧ H = b-2 := by omega

theorem degree_four_paid147 (b r H W : Int)
    (hh : H >= b-2) (hr : r >= 2) (hw : W >= 0) :
    b-r-H-W-1 <= -1 := by omega

theorem pendant_two_groups147 (b r H W : Int)
    (hh : H >= b-2) (hr : r >= 0) (hw : W >= 0)
    (hp : b-r-H-W-1 > 0) : r = 0 ∧ W = 0 ∧ H = b-2 ∧
      b-r-H-W-1 = 1 := by omega

theorem pendant_three_groups_cyclic147 (b r H W : Int)
    (hh : H >= b-3) (hr : r >= 1) (hw : W >= 0)
    (hp : b-r-H-W-1 > 0) : r = 1 ∧ W = 0 ∧ H = b-3 := by omega

theorem three_B_nonL_residual147 (H W : Int) (hh : H >= 1) (hw : W >= 0)
    (hp : 2-H-W > 0) : H = 1 ∧ W = 0 := by omega

theorem excess_with_added_cycles147 (f E rho rbad n : Int)
    (hf : f <= E+rbad+n) (hr : rbad+n <= rho) : f <= E+rho := by omega

theorem marked_incidence_count147 (t p W g m : Int)
    (hw : W = 2*t-p) (hp : p <= m) (hm : m <= t+g) :
    t <= W+g ∧ m <= W+2*g := by omega

#print axioms slack_gap147
#print axioms incidence_gap147
#print axioms short_nonbridge_paid147
#print axioms short_bridge_residual147
#print axioms degree_four_paid147
#print axioms pendant_two_groups147
#print axioms pendant_three_groups_cyclic147
#print axioms three_B_nonL_residual147
#print axioms excess_with_added_cycles147
#print axioms marked_incidence_count147
