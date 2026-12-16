import Std

namespace MonomialV104

-- A ray extracted from g^H times slack has no higher-degree factors.
theorem pure_minimum_ray_cost (excess slack norm gen : Nat)
    (hdeg : excess = 0) (hnorm : norm = slack+gen) :
    excess+slack ≤ norm := by omega

theorem improved_global_threshold (k B Q cost E : Nat)
    (hk : B+Q ≤ k) (hE : E < B+1) (hc : cost ≤ E) :
    Q ≤ k-cost := by omega

-- General rational-support compression: h residual distinguished rows.
theorem unmatched_bound (R h J : Nat) (hJ : 1 ≤ J)
    (hR : R ≤ (h+1)*(J-1)) : R+h+1 ≤ (h+1)*J := by
  have he : J-1+1=J := by omega
  have hm : (h+1)*(J-1)+(h+1)=(h+1)*J := by
    calc
      (h+1)*(J-1)+(h+1) = (h+1)*(J-1)+(h+1)*1 := by rw [Nat.mul_one]
      _ = (h+1)*((J-1)+1) := by rw [Nat.mul_add]
      _ = (h+1)*J := by rw [he]
  omega

theorem support_count (K r H J h outside inside : Nat)
    (hH : 1 ≤ H) (hJ : 1 ≤ J) (_hr : 1 ≤ r)
    (hh : h+1 ≤ r) (ho : outside+1 ≤ (h+1)*J)
    (hi : inside ≤ r*(H-1)) (hK : K=outside+inside) :
    K+1 ≤ r*(H+J-1) := by
  have hm := Nat.mul_le_mul_right J hh
  have he : H-1+J=H+J-1 := by omega
  rw [← he, Nat.mul_add]
  omega

theorem compression_threshold (K r dim H J : Nat)
    (h : r ≤ dim) (hk : dim*(H+J-1) ≤ K) :
    ¬ K+1 ≤ r*(H+J-1) := by
  have := Nat.mul_le_mul_right (H+J-1) h
  omega

-- Balanced cyclic residual distribution: ceil average is bounded by D.
theorem residual_row_degree (r h D q : Nat) (hh : 1 ≤ h)
    (hr : r ≤ h*D) (hq : q*h ≤ r) : q ≤ D := by
  by_cases ht : q ≤ D
  · exact ht
  · have hq' : D+1 ≤ q := by omega
    have hmul := Nat.mul_le_mul_right h hq'
    rw [Nat.add_mul, Nat.one_mul] at hmul
    rw [Nat.mul_comm D h] at hmul
    omega

theorem residual_ceil_degree (r h D q : Nat) (_hh : 1 ≤ h)
    (hr : r ≤ h*D) (hq : q*h < r) : q+1 ≤ D := by
  by_cases ht : q+1 ≤ D
  · exact ht
  · have hq' : D ≤ q := by omega
    have hmul := Nat.mul_le_mul_right h hq'
    rw [Nat.mul_comm D h] at hmul
    omega

-- Costs may be negative for local slopes exceeding the global minimum.
theorem local_positive_count (E pos neg Eupper negupper : Int)
    (hE : E=pos-neg) (he : E < Eupper) (hn : neg ≤ negupper) :
    pos < Eupper+negupper := by omega

theorem equal_slope_abundance (k low high equal M CpB CmM Q : Nat)
    (hk : Q+CpB+CmM+M ≤ k) (hpart : k=low+high+equal)
    (hl : low ≤ M) (hh : high ≤ CpB+CmM) : Q ≤ equal := by omega

theorem bounded_seed_with_negatives (beta low M B gamma : Nat)
    (hb : beta ≤ B) (hl : low ≤ M) (hg : gamma ≤ beta+low) :
    gamma ≤ B+M := by omega

theorem cost_retention (bpos gpos bneg gneg : Int)
    (hp : gpos ≤ bpos) (hn : gneg=bneg) :
    gpos-gneg ≤ bpos-bneg := by omega

theorem local_upper_threshold (Q B M CpB CmM : Nat)
    (h : B ≤ CpB) : B+M ≤ Q+CpB+CmM+M := by omega

theorem equal_slope_line (a : Int) (k q z : Nat) (E : Int)
    (hk : k=q+z) : a*(q:Int)+E+a*(z:Int)=a*(k:Int)+E := by
  rw [hk, Int.natCast_add, Int.mul_add]
  omega

#print axioms pure_minimum_ray_cost
#print axioms improved_global_threshold
#print axioms unmatched_bound
#print axioms support_count
#print axioms compression_threshold
#print axioms residual_row_degree
#print axioms residual_ceil_degree
#print axioms local_positive_count
#print axioms equal_slope_abundance
#print axioms bounded_seed_with_negatives
#print axioms cost_retention
#print axioms local_upper_threshold
#print axioms equal_slope_line
end MonomialV104
