import Lean

/-! Arithmetic lemmas for the analytic proper-conductor restriction proof.
The Fourier, CRT and additive classification arguments are not formalized here. -/
namespace OddConductor150

theorem proper_odd_mixed_cost (d phi w cost : Nat)
    (hd : 3 <= d) (hp : d < 2*phi) (hc : phi <= cost) (hw : 2 <= w) :
    d-2 < (cost-1)*w := by
  have h : (phi-1)*2 <= (cost-1)*w := Nat.mul_le_mul (by omega) hw
  omega

theorem odd_distinct_full_cost (m q fm fq : Nat)
    (hm : 3 <= m) (hq : 5 <= q)
    (hfm : 3*fm >= 2*m) (hfq : 5*fq >= 4*q) :
    m+q <= fm*fq := by
  have hf : 2 <= fm := by omega
  have hg : 4 <= fq := by omega
  obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le hf
  obtain ⟨v, hv⟩ := Nat.exists_eq_add_of_le hg
  subst fm
  subst fq
  simp only [Nat.add_mul, Nat.mul_add] at *
  omega

theorem odd_distinct_separate_cost (m q fm fq : Nat)
    (hm : 3 <= m) (hq : 3 <= q)
    (hfm : 3*fm >= 2*m) (hfq : 3*fq >= 2*q) :
    m+q < 2*fm+2*fq := by omega

theorem dominant_odd_cost (m q fm w : Nat)
    (hq : 3*m <= q) (hfm : 3*fm >= 2*q) (hw : 2 <= w) :
    m+q <= fm*w := by
  have h : fm*2 <= fm*w := Nat.mul_le_mul_left fm hw
  omega

theorem support_budget (q d w1 e : Nat)
    (hd : d <= q) (h : q-d+1 <= w1) (he : w1-1+e <= q-2) (hq : 2 <= d) :
    e <= d-2 := by omega

#print axioms proper_odd_mixed_cost
#print axioms odd_distinct_full_cost
#print axioms odd_distinct_separate_cost
#print axioms dominant_odd_cost
#print axioms support_budget
end OddConductor150
