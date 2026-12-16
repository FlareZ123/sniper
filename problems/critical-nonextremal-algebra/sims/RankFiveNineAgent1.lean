import Std

/-! Arithmetic exclusions in the rank-five two-ended quotient proof.
The tensor contractions, rank-space classification and small-cutoff
induction are analytic dependencies, not formalized here. -/
namespace RankFiveNineAgent1

theorem line_case (d e c t : Int) (hd : 9 ≤ d) (he : d-6 ≤ e)
    (hc : c ≤ 5) (ht : 1 ≤ t) (hct : c=e*t)
    (hdouble : d-t ≤ (5-c)*4) : d=9 ∧ e=3 ∧ c=3 ∧ t=1 := by
  have he3 : 3 ≤ e := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right he3 (show 0 ≤ t by omega)
  have ht1 : t=1 := by omega
  subst t
  simp at hct hdouble
  omega

theorem plane_case (d e m c t : Int) (hd : 9 ≤ d) (he : d-3 ≤ e)
    (hem : e ≤ 2*m) (hmc : m ≤ c) (hc : c ≤ 5) (ht : 1 ≤ t)
    (htrim : (e-m)*t ≤ c) (hdouble : d-t ≤ (5-c)*3) : False := by
  have hm : 3 ≤ m := by omega
  by_cases hm5 : m=5
  · have h1 : 1 ≤ e-m := by omega
    have hh := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ t by omega)
    omega
  · by_cases hm4 : m=4
    · have h2 : 2 ≤ e-m := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h2 (show 0 ≤ t by omega)
      omega
    · have h3 : 3 ≤ e-m := by omega
      have hh := Int.mul_le_mul_of_nonneg_right h3 (show 0 ≤ t by omega)
      omega

theorem triple_noninjective_small_c (d c p b t : Int) (hd : 9 ≤ d)
    (hc : c ≤ 4) (hp1 : 1 ≤ p) (hp3 : p ≤ 3) (he : d-1 ≤ 2*c)
    (hb : b ≤ 2*(c+1)-(d-1)) (ht : t ≤ p*b)
    (hdouble : d-t ≤ (5-c)*(5-p)) : False := by
  have hc4 : c=4 := by omega
  subst c
  have hb2 : b ≤ 2 := by omega
  have hh := Int.mul_le_mul_of_nonneg_left hb2 (show 0 ≤ p by omega)
  omega

theorem triple_noninjective_large_c (d p b t : Int) (hd : 9 ≤ d)
    (hp1 : 1 ≤ p) (hp3 : p ≤ 3) (hb : b ≤ 12-(d-1))
    (ht : t ≤ p*b) (hdouble : d ≤ t) : p=3 ∧ 3 ≤ b ∧ b ≤ 4 := by
  have hb4 : b ≤ 4 := by omega
  have hh := Int.mul_le_mul_of_nonneg_left hb4 (show 0 ≤ p by omega)
  have hp : p=3 := by omega
  subst p
  omega

theorem full_plane (d c t : Int) (hd : 9 ≤ d) (hc : d-1 ≤ 2*c)
    (ht : t ≤ c) (hdouble : d-t ≤ (5-c)*3) : False := by omega

theorem full_triple (d c t : Int) (hd : 9 ≤ d) (hc : d-1 ≤ 3*c)
    (ht : t ≤ c) (hdouble : d-t ≤ (5-c)*2) : False := by omega

theorem length_nine (w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat)
    (h1 : 9 ≤ w1) (h2 : 6 ≤ w2) (h3 : 6 ≤ w3) (h4 : 6 ≤ w4)
    (h5 : 5 ≤ w5) (h6 : 4 ≤ w6) (h7 : 4 ≤ w7) (h8 : 4 ≤ w8) (h9 : 1 ≤ w9) :
    45 ≤ w1+w2+w3+w4+w5+w6+w7+w8+w9 := by omega

theorem endpoint_budget (w1 w2 w3 w4 w5 w6 w7 w8 w9 : Nat)
    (h1 : 9 ≤ w1) (h2 : 6 ≤ w2) (h3 : 6 ≤ w3) (h4 : 6 ≤ w4)
    (h5 : 5 ≤ w5) (h6 : 4 ≤ w6) (h7 : 3 ≤ w7) (_h8 : 2 ≤ w8) (h9 : 1 ≤ w9)
    (hs : w1+w2+w3+w4+w5+w6+w7+w8+w9 ≤ 44) : w8 ≤ 4 := by omega

end RankFiveNineAgent1

#print axioms RankFiveNineAgent1.line_case
#print axioms RankFiveNineAgent1.plane_case
#print axioms RankFiveNineAgent1.triple_noninjective_small_c
#print axioms RankFiveNineAgent1.triple_noninjective_large_c
#print axioms RankFiveNineAgent1.full_plane
#print axioms RankFiveNineAgent1.full_triple
#print axioms RankFiveNineAgent1.length_nine
#print axioms RankFiveNineAgent1.endpoint_budget
