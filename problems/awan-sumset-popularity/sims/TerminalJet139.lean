import Std
namespace TerminalJet139
theorem second_jet_identity (s b U V Up Vp : Rat) :
  s*s*Up+(s*U+b*V)^2-b*b*Vp =
  s*s*Up+s*s*U*U+2*s*U*b*V+b*b*(V*V-Vp) := by grind

theorem second_jet_positive (s b U V Up Vp : Rat)
    (hs : 0 < s) (hb : 0 < b) (hU : 0 ≤ U) (hUp : 0 ≤ Up)
    (hV : 1 ≤ V) (hVp : Vp ≤ V) (hn : 0 < U ∨ 1 < V) :
    0 < s*s*Up+(s*U+b*V)^2-b*b*Vp := by
  have ss := Rat.mul_pos hs hs
  have bb := Rat.mul_pos hb hb
  have t0 := Rat.mul_nonneg (Rat.le_of_lt ss) hUp
  have uu := Rat.mul_nonneg hU hU
  have t1 := Rat.mul_nonneg (Rat.le_of_lt ss) uu
  have t2 := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ (2:Rat) by decide) (Rat.le_of_lt hs)) hU) (Rat.mul_nonneg (Rat.le_of_lt hb) (show 0 ≤ V by grind))
  have vv : V ≤ V*V := by
    have h := Rat.mul_le_mul_of_nonneg_right hV (show 0 ≤ V by grind)
    grind
  have t3 := Rat.mul_nonneg (Rat.le_of_lt bb) (show 0 ≤ V*V-Vp by grind)
  rcases hn with h | h
  · have uup := Rat.mul_pos h h
    have pp := Rat.mul_pos ss uup
    rw [second_jet_identity]
    grind
  · have vv' := Rat.mul_lt_mul_of_pos_right h (show 0 < V by grind)
    have pp := Rat.mul_pos bb (show 0 < V*V-Vp by grind)
    rw [second_jet_identity]
    grind

theorem rank_one_K (p K Z W : Rat) (hp : 0 < p) (hW : 0 < W)
    (hZW : W < Z) (h : K*(Z-W)=p*Z) : p < K := by
  have w := Rat.mul_pos hp hW
  have d : 0 < Z-W := by grind
  have he : (K-p)*(Z-W)=p*W := by grind
  by_cases hn : p < K
  · exact hn
  · have hnon : K-p ≤ 0 := by grind
    have neg := Rat.mul_le_mul_of_nonneg_right hnon (Rat.le_of_lt d)
    grind

theorem distinct_even_moments (u v A B : Rat) (hu : 0 < u)
    (hA : 0 < A) (hAB : A < B) (h0 : u=v) : u*A*A ≠ v*B*B := by
  have ab := Rat.mul_lt_mul_of_pos_right hAB hA
  have ba := Rat.mul_lt_mul_of_pos_left hAB (show 0 < B by grind)
  have hsq : A*A < B*B := by grind
  have hmul := Rat.mul_lt_mul_of_pos_left hsq hu
  intro he
  have he' : u*(A*A)=u*(B*B) := by
    calc
      u*(A*A) = u*A*A := by grind
      _ = v*B*B := he
      _ = u*(B*B) := by rw [← h0]; grind
  rw [he'] at hmul
  grind
#print axioms second_jet_identity
#print axioms second_jet_positive
#print axioms rank_one_K
#print axioms distinct_even_moments
end TerminalJet139
