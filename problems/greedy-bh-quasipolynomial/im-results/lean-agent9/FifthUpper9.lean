import FifthBridge9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

theorem target_bounds (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
  W4 n r < target5 n r ∧ H n r*W4 n r < 2*target5 n r := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  have v := canonical_value n r hn hr (I n r) (J n r) (K n r) (target_canonical n r hn hr)
  have t := Int.mul_lt_mul_of_pos_right (show (1:Int) < Q n r by omega) (show 0 < W4 n r by omega)
  have t2 := Int.mul_lt_mul_of_pos_right (show H n r < 2*Q n r by omega) (show 0 < W4 n r by omega)
  rw [Int.one_mul] at t
  rw [Int.mul_assoc] at t2
  unfold target5; omega

-- A symmetric interval is preserved under multiplication by a nonnegative weight.
theorem mul_interval (e R w : Int) (he : -R ≤ e ∧ e ≤ R) (hw : 0 ≤ w) :
    -(R*w) ≤ e*w ∧ e*w ≤ R*w := by
  have h1 := Int.mul_le_mul_of_nonneg_right he.1 hw
  rw [Int.neg_mul] at h1
  exact ⟨h1,Int.mul_le_mul_of_nonneg_right he.2 hw⟩

theorem strict_cancel (e w R : Int) (hw : 0 < w)
    (he : -R*w < e*w ∧ e*w < R*w) : -R < e ∧ e < R :=
  ⟨Int.lt_of_mul_lt_mul_right he.1 (by omega),Int.lt_of_mul_lt_mul_right he.2 (by omega)⟩

theorem s_radius (h a b c : Int) (hh : 6 ≤ h) (ha : h+2 ≤ 2*a) (hc : 0 ≤ c) :
    2*h*(W3 h+W2 h+1) < 6*(a*(h*h)+h+c+1) := by
  have hsq := Int.mul_nonneg (show 0 ≤ h by omega) (show 0 ≤ h by omega)
  have hcube := Int.mul_nonneg hsq (show 0 ≤ h by omega)
  have hcmp := Int.mul_le_mul_of_nonneg_right ha hsq
  have he : (h+2)*(h*h) = h*h*h+2*(h*h) := by grind
  have hf : 2*a*(h*h) = 2*(a*(h*h)) := by grind
  rw [he,hf] at hcmp
  have hg : 2*h*(W3 h+W2 h+1) = 2*(h*h*h)+4*(h*h)+6*h := by unfold W3 W2; grind
  rw [hg]
  omega

theorem u_radius (h b c : Int) (hh : 6 ≤ h) (hb : 2*b ≤ h+1) (hc : 2*c ≤ h) :
    (2*h+5*b)*W2 h+(2*h+5*c) < 6*W3 h := by
  have hw : 0 ≤ W2 h := by unfold W2; omega
  have hcmp := Int.mul_le_mul_of_nonneg_right (show 4*h+10*b ≤ 9*h+5 by omega) hw
  have he : (4*h+10*b)*W2 h = 2*((2*h+5*b)*W2 h) := by grind
  rw [he] at hcmp
  have hpoly := Int.mul_nonneg (show 0 ≤ h by omega) (show 0 ≤ 3*h-11 by omega)
  have hpos : 0 < 12*W3 h-((9*h+5)*W2 h+9*h) := by
    have he : 12*W3 h-((9*h+5)*W2 h+9*h) = h*(3*h-11)+7 := by unfold W3 W2; grind
    omega
  omega

theorem v_radius (h c : Int) (hh : 6 ≤ h) (hc : 2*c ≤ h) :
    2*h+5*c+5 < 5*W2 h := by unfold W2; omega

theorem exact_carry_bounds (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6)
    (e4 e3 e2 e1 : Int) (he : target5 n r = W4 n r*e4+W3 (H n r)*e3+W2 (H n r)*e2+e1)
    (hp : pos [e4,e3,e2,e1] ≤ H n r) (hm : neg [e4,e3,e2,e1] ≤ H n r-1) :
    ∃ s u v : Int, (-5 ≤ s ∧ s ≤ 5) ∧ (-5 ≤ u ∧ u ≤ 5) ∧ (-4 ≤ v ∧ v ≤ 4) ∧
      e4=Q n r+s ∧ e3=I n r-A n r*s+u ∧ e2=J n r+B n r*s-H n r*u+v ∧
      e1=K n r-C n r*s-u-(H n r+1)*v := by
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  simp [pos,neg] at hp hm
  have e3b : -(H n r) ≤ e3 ∧ e3 ≤ H n r := by omega
  have e2b : -(H n r) ≤ e2 ∧ e2 ≤ H n r := by omega
  have e1b : -(H n r) ≤ e1 ∧ e1 ≤ H n r := by omega
  let s := e4-Q n r
  let u := e3-I n r+A n r*s
  let v := e2-J n r-B n r*s+H n r*u
  have hS : s*W4 n r = (I n r-e3)*W3 (H n r)+(J n r-e2)*W2 (H n r)+(K n r-e1) := by
    unfold target5 at he
    dsimp [s]
    rw [Int.sub_mul,Int.sub_mul,Int.sub_mul]
    have he4 : e4*W4 n r=W4 n r*e4 := Int.mul_comm _ _
    have he3 : e3*W3 (H n r)=W3 (H n r)*e3 := Int.mul_comm _ _
    have he2 : e2*W2 (H n r)=W2 (H n r)*e2 := Int.mul_comm _ _
    omega
  have hS1 := mul_interval (I n r-e3) (2*H n r) (W3 (H n r)) (by omega) (by omega)
  have hS2 := mul_interval (J n r-e2) (2*H n r) (W2 (H n r)) (by omega) (by omega)
  have hS3 : -(2*H n r) ≤ K n r-e1 ∧ K n r-e1 ≤ 2*H n r := by omega
  have hSr := s_radius (H n r) (A n r) (B n r) (C n r) (by omega) (by omega) (by omega)
  have w4c := W4_closed n r hn hr
  have hw4c : W4 n r = A n r*(H n r*H n r)+H n r+C n r+1 := by
    rw [w4c]; grind
  have hSr' : 2*H n r*(W3 (H n r)+W2 (H n r)+1) < 6*W4 n r := by rw [hw4c]; omega
  simp only [Int.mul_add,Int.mul_one] at hSr'
  have hs : -5 ≤ s ∧ s ≤ 5 := by
    have hh := strict_cancel s (W4 n r) 6 (by omega) (by omega)
    omega
  have hU : u*W3 (H n r) = (J n r-e2+B n r*s)*W2 (H n r)+(K n r-e1-C n r*s) := by
    unfold W4 at hS
    dsimp [u]; grind
  have hSB := mul_interval s 5 (B n r) (by omega) (by omega)
  have hSC := mul_interval s 5 (C n r) (by omega) (by omega)
  rw [Int.mul_comm s (B n r)] at hSB
  rw [Int.mul_comm s (C n r)] at hSC
  have hU1 := mul_interval (J n r-e2+B n r*s) (2*H n r+5*B n r) (W2 (H n r)) (by omega) (by omega)
  have hU2 : -(2*H n r+5*C n r) ≤ K n r-e1-C n r*s ∧ K n r-e1-C n r*s ≤ 2*H n r+5*C n r := by omega
  have hUr := u_radius (H n r) (B n r) (C n r) (by omega) (by omega) (by omega)
  have hu : -5 ≤ u ∧ u ≤ 5 := by
    have hh := strict_cancel u (W3 (H n r)) 6 (by omega) (by omega)
    omega
  have hV : v*W2 (H n r) = K n r-e1-C n r*s-u := by
    unfold W3 at hU
    dsimp [v]; grind
  have hVr := v_radius (H n r) (C n r) (by omega) (by omega)
  have hv : -4 ≤ v ∧ v ≤ 4 := by
    have hh := strict_cancel v (W2 (H n r)) 5 (by omega) (by omega)
    omega
  refine ⟨s,u,v,hs,hu,hv,?_,?_,?_,?_⟩
  · dsimp [s]; omega
  · dsimp [u]; omega
  · dsimp [v]; omega
  · have w2 : W2 (H n r) = H n r+1 := rfl
    rw [w2,Int.mul_comm v (H n r+1)] at hV
    omega

theorem target_admissible (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6) :
    ¬ Forbidden (H n r) (weights4 n r) (target5 n r) := by
  intro hf
  have p := residue_params n r hn hr
  have w := weight_bounds n r hn hr
  have w' := all_weights_bounded n r hn hr
  have ht := target_bounds n r hn hr
  obtain ⟨q,e,hq,hqh,he,hp,hm,hd⟩ := hf
  have hb := dot_upper (weights4 n r) e (W4 n r) w'.1 w'.2
  have hb' := Int.mul_le_mul_of_nonneg_left hp w'.1
  have hq1 : q=1 := by
    by_cases hnq : q=1
    · exact hnq
    · exfalso
      have hprod := Int.mul_le_mul_of_nonneg_right (show 2 ≤ q by omega) (show 0 ≤ target5 n r by omega)
      have hc : H n r*W4 n r=W4 n r*H n r := Int.mul_comm _ _
      omega
  subst q
  simp [weights4] at he
  rcases e with _|⟨e4,e⟩
  · simp at he
  rcases e with _|⟨e3,e⟩
  · simp at he
  rcases e with _|⟨e2,e⟩
  · simp at he
  rcases e with _|⟨e1,e⟩
  · simp at he
  have he0 : e=[] := by simp at he; exact he
  subst e
  simp only [dot,weights4,Int.one_mul,Int.zero_add,Int.add_zero] at hd
  have hd' : target5 n r = W4 n r*e4+W3 (H n r)*e3+W2 (H n r)*e2+e1 := by omega
  obtain ⟨s,u,v,hs,hu,hv,hd4,hd3,hd2,hd1⟩ := exact_carry_bounds n r hn hr e4 e3 e2 e1 hd' hp hm
  apply relaxed_no_carry r hr n s u v hn hs hu hv
  rw [← hd4,← hd3,← hd2,← hd1]
  unfold Relaxed
  simp [pos,neg] at hp hm
  omega

-- Exact conditional fifth term: the old weights must form the preceding B_h prefix.
-- No additional combinatorial or arithmetic hypothesis is assumed.
theorem fifth_exact (n : Int) (r : Nat) (hn : 1 ≤ n) (hr : r < 6)
    (hold : Bh (H n r) (weights4 n r)) :
    W4 n r < target5 n r ∧ Bh (H n r) (target5 n r :: weights4 n r) ∧
    ∀ x : Int, W4 n r < x → x < target5 n r → ¬ Bh (H n r) (x :: weights4 n r) := by
  have ht := target_bounds n r hn hr
  have w := weight_bounds n r hn hr
  refine ⟨ht.1,(prepend_Bh_iff _ _ _).mpr ⟨hold,target_admissible n r hn hr⟩,?_⟩
  intro x hx hx'
  exact forbidden_not_Bh _ _ _ (all_below_forbidden n r hn hr x ⟨by omega,hx'⟩)

#print axioms exact_carry_bounds
#print axioms target_admissible
#print axioms fifth_exact
end GreedyBh9
